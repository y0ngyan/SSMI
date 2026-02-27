execute_process(COMMAND "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/python_distutils_install.sh" RESULT_VARIABLE res)

if(NOT res EQUAL 0)
  message(FATAL_ERROR "execute_process(/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/catkin_generated/python_distutils_install.sh) returned error code ")
endif()
