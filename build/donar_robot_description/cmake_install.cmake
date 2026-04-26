# Install script for directory: /home/ganesh/Autonomous_RObot/src/donar_robot_description

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/ganesh/Autonomous_RObot/install/donar_robot_description")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE DIRECTORY FILES
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/launch"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/urdf"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/meshes"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/config"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/worlds"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/models"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/donar_robot_description" TYPE PROGRAM FILES
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/capture_obstacle_points.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/capture_goal_poses.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/cmd_vel_relay.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/dynamic_obstacle_controller.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/goal_pose_relay.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/initial_pose_publisher.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/mission_planner.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/nav2_activator.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/odometry_tf_broadcaster.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/robot_description_publisher.py"
    "/home/ganesh/Autonomous_RObot/src/donar_robot_description/scripts/scan_relay.py"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/ament_index/resource_index/package_run_dependencies" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_index/share/ament_index/resource_index/package_run_dependencies/donar_robot_description")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/ament_index/resource_index/parent_prefix_path" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_index/share/ament_index/resource_index/parent_prefix_path/donar_robot_description")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description/environment" TYPE FILE FILES "/opt/ros/humble/share/ament_cmake_core/cmake/environment_hooks/environment/ament_prefix_path.sh")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description/environment" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/ament_prefix_path.dsv")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description/environment" TYPE FILE FILES "/opt/ros/humble/share/ament_cmake_core/cmake/environment_hooks/environment/path.sh")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description/environment" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/path.dsv")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/local_setup.bash")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/local_setup.sh")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/local_setup.zsh")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/local_setup.dsv")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_environment_hooks/package.dsv")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/ament_index/resource_index/packages" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_index/share/ament_index/resource_index/packages/donar_robot_description")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description/cmake" TYPE FILE FILES
    "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_core/donar_robot_descriptionConfig.cmake"
    "/home/ganesh/Autonomous_RObot/build/donar_robot_description/ament_cmake_core/donar_robot_descriptionConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/donar_robot_description" TYPE FILE FILES "/home/ganesh/Autonomous_RObot/src/donar_robot_description/package.xml")
endif()

if(CMAKE_INSTALL_COMPONENT)
  set(CMAKE_INSTALL_MANIFEST "install_manifest_${CMAKE_INSTALL_COMPONENT}.txt")
else()
  set(CMAKE_INSTALL_MANIFEST "install_manifest.txt")
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
file(WRITE "/home/ganesh/Autonomous_RObot/build/donar_robot_description/${CMAKE_INSTALL_MANIFEST}"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
