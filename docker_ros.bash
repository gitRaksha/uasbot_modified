#!/bin/bash
xhost +local:docker
docker run -it --rm \
  -e TURTLEBOT3_MODEL=waffle \
  --env DISPLAY=$DISPLAY \
  --env QT_X11_NO_MITSHM=1 \
  --env LIBGL_ALWAYS_SOFTWARE=1 \
  --volume /tmp/.X11-unix:/tmp/.X11-unix:rw \
  uasbot_modified
