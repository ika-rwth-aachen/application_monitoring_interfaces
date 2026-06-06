cmake_minimum_required(VERSION 3.8)
project(shadow_mode_detection_eval_msgs)

find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  msg/AggregatedMetrics.msg
  msg/DetectionEvalMetrics.msg
  msg/FrameMetrics.msg
  msg/ModelInfo.msg
  DEPENDENCIES
    std_msgs
)

ament_export_dependencies(rosidl_default_runtime)

ament_package()
