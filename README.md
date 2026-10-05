# Application Monitoring Interfaces

ROS 2 message definitions for monitoring applications at runtime, e.g. deployed ML models. The messages describe how an application behaves in operation, so that this behavior can be evaluated live, stored, and used to trigger data recordings.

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

## Adding a New Message Package

- Name the package after its use case: `<use_case>_msgs`.
- Publish one top-level message per topic, starting with a `std_msgs/Header`.
- Keep the messages independent of a specific publisher or consumer implementation; document their semantics (categories, units, sign and frame conventions, special values) in the package README.
- A changed message layout requires rebuilding all publishers and subscribers of the messages, so that all of them use the same message version.
