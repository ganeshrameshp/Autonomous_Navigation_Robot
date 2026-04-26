#!/usr/bin/env python3

import json
from pathlib import Path

import yaml
from PIL import Image, ImageDraw, ImageFont


ROOT = Path(__file__).resolve().parents[1]
MAP_YAML = ROOT / "warehouse_map.yaml"
ROUTE_JSON = ROOT / "src" / "donar_robot_description" / "config" / "warehouse_route.json"
OUTPUT = ROOT / "warehouse_route_marked.png"
SCALE = 2
PADDING = 22


def load_map_metadata(path: Path) -> dict:
    with path.open("r", encoding="utf-8") as infile:
        return yaml.safe_load(infile)


def load_goals(path: Path) -> list[dict]:
    with path.open("r", encoding="utf-8") as infile:
        return json.load(infile)["goals"]


def world_to_pixel(
    world_x: float,
    world_y: float,
    *,
    origin_x: float,
    origin_y: float,
    resolution: float,
    height: int,
) -> tuple[int, int]:
    pixel_x = int(round((world_x - origin_x) / resolution))
    pixel_y = int(round(height - ((world_y - origin_y) / resolution)))
    return pixel_x, pixel_y


def fit_label(anchor_x: int, anchor_y: int, text_w: int, text_h: int, width: int, height: int) -> tuple[int, int]:
    candidate_offsets = [
        (14, -text_h - 10),
        (14, 10),
        (-text_w - 14, -text_h - 10),
        (-text_w - 14, 10),
        (18, -(text_h // 2)),
        (-text_w - 18, -(text_h // 2)),
    ]
    for offset_x, offset_y in candidate_offsets:
        left = anchor_x + offset_x
        top = anchor_y + offset_y
        if left >= 0 and top >= 0 and left + text_w <= width and top + text_h <= height:
            return left, top
    left = min(max(anchor_x + 12, 0), max(width - text_w, 0))
    top = min(max(anchor_y - text_h - 8, 0), max(height - text_h, 0))
    return left, top


def measure_text(draw: ImageDraw.ImageDraw, text: str, font: ImageFont.ImageFont) -> tuple[int, int]:
    try:
        bbox = draw.textbbox((0, 0), text, font=font)
        return bbox[2] - bbox[0], bbox[3] - bbox[1]
    except Exception:
        return draw.textsize(text, font=font)


def main() -> None:
    map_meta = load_map_metadata(MAP_YAML)
    image_path = ROOT / map_meta["image"]
    map_image = Image.open(image_path).convert("RGB")
    width, height = map_image.size

    goals = load_goals(ROUTE_JSON)
    resolution = float(map_meta["resolution"])
    origin_x, origin_y, _ = map_meta["origin"]

    resample_nearest = getattr(Image, "Resampling", Image).NEAREST
    base = map_image.resize((width * SCALE, height * SCALE), resample_nearest)
    canvas = Image.new(
        "RGB",
        (base.width + PADDING * 2, base.height + PADDING * 2),
        (240, 240, 240),
    )
    canvas.paste(base, (PADDING, PADDING))
    draw = ImageDraw.Draw(canvas)
    font = ImageFont.load_default()

    points = []
    for goal in goals:
        pixel_x, pixel_y = world_to_pixel(
            float(goal["x"]),
            float(goal["y"]),
            origin_x=float(origin_x),
            origin_y=float(origin_y),
            resolution=resolution,
            height=height,
        )
        points.append(
            {
                "name": str(goal["name"]),
                "transit": bool(goal.get("transit", False)),
                "x": PADDING + pixel_x * SCALE,
                "y": PADDING + pixel_y * SCALE,
            }
        )

    route_color = (240, 82, 56)
    goal_color = (222, 48, 42)
    transit_color = (54, 108, 229)
    start_outline = (44, 158, 74)
    text_bg = (255, 255, 255)
    text_border = (0, 0, 0)

    for start, end in zip(points, points[1:]):
        draw.line((start["x"], start["y"], end["x"], end["y"]), fill=route_color, width=4)

    for index, point in enumerate(points, start=1):
        radius = 9 if point["transit"] else 11
        fill = transit_color if point["transit"] else goal_color
        draw.ellipse(
            (
                point["x"] - radius,
                point["y"] - radius,
                point["x"] + radius,
                point["y"] + radius,
            ),
            fill=fill,
            outline=(255, 255, 255),
            width=2,
        )
        if index == 1:
            draw.ellipse(
                (
                    point["x"] - radius - 5,
                    point["y"] - radius - 5,
                    point["x"] + radius + 5,
                    point["y"] + radius + 5,
                ),
                outline=start_outline,
                width=3,
            )

        label = point["name"]
        raw_text_w, raw_text_h = measure_text(draw, label, font)
        text_w = raw_text_w + 10
        text_h = raw_text_h + 6
        text_x, text_y = fit_label(point["x"], point["y"], text_w, text_h, canvas.width, canvas.height)
        draw.rectangle(
            (text_x, text_y, text_x + text_w, text_y + text_h),
            fill=text_bg,
            outline=text_border,
            width=1,
        )
        draw.text((text_x + 5, text_y + 3), label, fill=(0, 0, 0), font=font)

    legend_x = PADDING + 10
    legend_y = PADDING + 10
    legend_items = [
        ("Goal points", goal_color),
        ("Transient points", transit_color),
        ("Route path", route_color),
        ("Start point", start_outline),
    ]
    legend_width = 180
    legend_height = 24 * len(legend_items) + 14
    draw.rectangle(
        (legend_x - 8, legend_y - 8, legend_x + legend_width, legend_y + legend_height),
        fill=(255, 255, 255),
        outline=(0, 0, 0),
        width=1,
    )

    for idx, (text, color) in enumerate(legend_items):
        item_y = legend_y + idx * 24
        if text == "Route path":
            draw.line((legend_x, item_y + 8, legend_x + 16, item_y + 8), fill=color, width=4)
        elif text == "Start point":
            draw.ellipse((legend_x, item_y, legend_x + 16, item_y + 16), outline=color, width=3)
        else:
            draw.rectangle((legend_x, item_y, legend_x + 16, item_y + 16), fill=color, outline=(0, 0, 0), width=1)
        draw.text((legend_x + 24, item_y + 2), text, fill=(0, 0, 0), font=font)

    canvas.save(OUTPUT)
    print(f"Saved annotated map to {OUTPUT}")


if __name__ == "__main__":
    main()
