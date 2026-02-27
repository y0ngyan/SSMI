# Repository Guidelines

## Project Structure & Module Organization
This repository is a ROS Noetic demo workspace centered on `ssmi_ws/`.
- `ssmi_ws/src/car_control`: local C++/Python controller nodes and configs.
- `ssmi_ws/src/semantic_segmentation_husky`: launch files, SDF assets, and helper scripts.
- `ssmi_ws/src/SSMI` and `ssmi_ws/src/ros_gz`: upstream git submodules (treat as external unless intentionally updating submodule refs).
- `ssmi_ws/scripts`: tmux-based demo orchestration (`launch_ssmi_example.sh`, `kill_ssmi_example.sh`).
- `ssmi_ws/build`, `ssmi_ws/devel`, `ssmi_ws/logs`: generated artifacts; do not edit manually.

## Build, Test, and Development Commands
- `git submodule update --init --recursive`: fetch pinned upstream dependencies.
- `source /opt/ros/noetic/setup.bash`: load ROS environment.
- `cd ssmi_ws && rosdep install -r --from-paths src -i -y --rosdistro noetic`: install package dependencies.
- `cd ssmi_ws && catkin build`: compile all packages in the workspace.
- `cd ssmi_ws && source devel/setup.bash`: overlay workspace packages for runtime.
- `./ssmi_ws/scripts/launch_ssmi_example.sh`: start the full demo stack in tmux.
- `./ssmi_ws/scripts/kill_ssmi_example.sh`: stop the tmux demo session.
- `docker compose build && docker compose up`: run the demo in the provided container flow.

## Coding Style & Naming Conventions
Follow the style already present in the package you touch.
- C++: class names in `PascalCase` (for example `DDControl`), files/nodes in `snake_case` (for example `dd_control_node.cpp`).
- Python: module/function names in `snake_case`; keep ROS node scripts executable and parameter-driven.
- ROS naming: prefer lowercase topic/parameter names and keep launch/config names descriptive (`*_gains.yaml`, `*.launch`).
- No repo-wide formatter config is enforced; keep changes minimal and consistent with adjacent code.

## Testing Guidelines
There are no first-party unit test directories in this demo overlay. Minimum validation for contributions:
- `catkin build` must pass for touched packages.
- Run a smoke test: launch demo (or affected nodes) and confirm nodes start, topics publish, and no immediate runtime errors appear.
- When modifying submodules, follow each upstream package’s own test instructions.

## Commit & Pull Request Guidelines
Git history favors short, imperative subjects (for example: `update Dockerfile`, `add docker`, `Add Planning`).
- Keep commit subjects concise and action-oriented; explain rationale in the body when needed.
- Separate local code changes from submodule pointer updates when possible.
- PRs should include: summary, environment used (Ubuntu/ROS/Gazebo), exact run/test commands, and screenshots/log snippets for behavior changes.
