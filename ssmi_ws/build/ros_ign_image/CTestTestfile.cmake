# CMake generated Testfile for 
# Source directory: /home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/ros_gz/ros_ign_image
# Build directory: /home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/ros_ign_image
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(_ctest_ros_ign_image_rostest_test_ros_subscriber.test "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/ros_ign_image/catkin_generated/env_cached.sh" "/usr/bin/python3" "/opt/ros/noetic/share/catkin/cmake/test/run_tests.py" "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/ros_ign_image/test_results/ros_ign_image/rostest-test_ros_subscriber.xml" "--return-code" "/usr/bin/python3 /opt/ros/noetic/share/rostest/cmake/../../../bin/rostest --pkgdir=/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/ros_gz/ros_ign_image --package=ros_ign_image --results-filename test_ros_subscriber.xml --results-base-dir \"/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/ros_ign_image/test_results\" /home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/ros_gz/ros_ign_image/test/ros_subscriber.test ")
set_tests_properties(_ctest_ros_ign_image_rostest_test_ros_subscriber.test PROPERTIES  _BACKTRACE_TRIPLES "/opt/ros/noetic/share/catkin/cmake/test/tests.cmake;160;add_test;/opt/ros/noetic/share/rostest/cmake/rostest-extras.cmake;52;catkin_run_tests_target;/opt/ros/noetic/share/rostest/cmake/rostest-extras.cmake;80;add_rostest;/opt/ros/noetic/share/rostest/cmake/rostest-extras.cmake;100;_add_rostest_google_test;/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/ros_gz/ros_ign_image/CMakeLists.txt;95;add_rostest_gtest;/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/ros_gz/ros_ign_image/CMakeLists.txt;0;")
subdirs("gtest")
