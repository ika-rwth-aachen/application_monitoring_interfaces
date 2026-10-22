# Application Monitoring Interfaces

ROS 2 message definitions for monitoring applications at runtime, e.g. deployed ML models. The messages describe how an application behaves in operation, so that this behavior can be evaluated live, stored, and used to trigger data recordings.

> [!IMPORTANT]
> This repository is open-sourced and maintained by the [**Institute for Automotive Engineering (ika) at RWTH Aachen University**](https://www.ika.rwth-aachen.de/).
> We cover a wide variety of research topics within our [*Vehicle Intelligence & Automated Driving*](https://www.ika.rwth-aachen.de/en/competences/fields-of-research/vehicle-intelligence-automated-driving.html) domain.
> If you would like to learn more about how we can support your automated driving or robotics efforts, feel free to reach out to us!
> :email: ***opensource@ika.rwth-aachen.de***

## Repository Structure

```
application_monitoring_interfaces
└── shadow_mode_detection_eval_msgs   # live shadow-mode evaluation of 3D object detection models
```

## Packages

| Package | Purpose |
| --- | --- |
| [shadow_mode_detection_eval_msgs](shadow_mode_detection_eval_msgs/README.md) | Discrepancy between a baseline and a candidate object detection model running in shadow mode: per-object categories, frame metrics, trigger decisions, run-level discrepancy rate |

## Data Flow

```
monitored application ──► evaluator ──► monitoring topic
                                          ├─► storage (e.g. database)
                                          └─► triggered raw-data recording (e.g. rosbag)
```
