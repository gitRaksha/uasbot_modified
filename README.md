# UASBot - Modified TurtleBot3

## Changes:
1. Robot colors: Green/Silver theme
2. Teleop: Arrow key support (↑↓←→) + WASD
3. Works with house/world environments

## Quick Start:
```bash
# 1. Build image
docker build -t uasbot_modified .

# 2. Run (with X11 for GUI)
xhost +local:docker
./docker_ros.bash

# 3. Inside container:
ros2 launch turtlebot3_gazebo turtlebot3_house.launch.py
# In another terminal:
docker exec -it <ID> bash
ros2 run turtlebot3_teleop teleop_keyboard
# Create docker_ros.bash
cat > /root/uasbot_patches/docker_ros.bash << 'EOF'
#!/bin/bash
xhost +local:docker
docker run -it --rm \
  -e TURTLEBOT3_MODEL=waffle \
  --env DISPLAY=$DISPLAY \
  --env QT_X11_NO_MITSHM=1 \
  --env LIBGL_ALWAYS_SOFTWARE=1 \
  --volume /tmp/.X11-unix:/tmp/.X11-unix:rw \
  uasbot_modified
