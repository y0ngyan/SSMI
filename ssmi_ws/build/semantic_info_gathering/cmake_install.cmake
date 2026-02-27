# Install script for directory: /home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "RELEASE")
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

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  
      if (NOT EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}")
        file(MAKE_DIRECTORY "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}")
      endif()
      if (NOT EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/.catkin")
        file(WRITE "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/.catkin" "")
      endif()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/_setup_util.py")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/_setup_util.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/env.sh")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/env.sh")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/setup.bash;/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/local_setup.bash")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE FILE FILES
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/setup.bash"
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/local_setup.bash"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/setup.sh;/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/local_setup.sh")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE FILE FILES
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/setup.sh"
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/local_setup.sh"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/setup.zsh;/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/local_setup.zsh")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE FILE FILES
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/setup.zsh"
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/local_setup.zsh"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/setup.fish;/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/local_setup.fish")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE FILE FILES
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/setup.fish"
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/local_setup.fish"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/.rosinstall")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" TYPE FILE FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/.rosinstall")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/semantic_info_gathering.pc")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/semantic_info_gathering/cmake" TYPE FILE FILES
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/semantic_info_gatheringConfig.cmake"
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/semantic_info_gatheringConfig-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/semantic_info_gathering" TYPE FILE FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning/package.xml")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/semantic_info_gathering" TYPE DIRECTORY FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning/launch" FILES_MATCHING REGEX "/[^/]*\\.launch$")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/semantic_info_gathering" TYPE DIRECTORY FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning/params" FILES_MATCHING REGEX "/[^/]*\\.yaml$")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/semantic_info_gathering" TYPE DIRECTORY FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning/rviz" FILES_MATCHING REGEX "/[^/]*\\.rviz$")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  include("/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/safe_execute_install.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/semantic_exploration_node.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/path_navigation_node_position.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/collision_cpp.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/footprint_points.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/footprints.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/costmap.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/astar_cpp.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE PROGRAM FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/installspace/utils.py")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering/_exploration_cpp.so" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering/_exploration_cpp.so")
    file(RPATH_CHECK
         FILE "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering/_exploration_cpp.so"
         RPATH "")
  endif()
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering" TYPE SHARED_LIBRARY FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/devel/.private/semantic_info_gathering/lib/python3/dist-packages/_exploration_cpp.so")
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering/_exploration_cpp.so" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering/_exploration_cpp.so")
    if(CMAKE_INSTALL_DO_STRIP)
      execute_process(COMMAND "/usr/bin/strip" "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/semantic_info_gathering/_exploration_cpp.so")
    endif()
  endif()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/semantic_info_gathering" TYPE DIRECTORY FILES "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning/src/cpp/inc" FILES_MATCHING REGEX "/[^/]*\\.h$" REGEX "/[^/]*\\.hpp$")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for each subdirectory.
  include("/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/gtest/cmake_install.cmake")

endif()

if(CMAKE_INSTALL_COMPONENT)
  set(CMAKE_INSTALL_MANIFEST "install_manifest_${CMAKE_INSTALL_COMPONENT}.txt")
else()
  set(CMAKE_INSTALL_MANIFEST "install_manifest.txt")
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
file(WRITE "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/${CMAKE_INSTALL_MANIFEST}"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
