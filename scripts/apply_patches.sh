#!/bin/bash
# Apply UASBot modifications to existing TurtleBot3 workspace
# Usage: TB3_WS=/path/to/workspace ./apply_patches.sh

set -e

echo "========================================"
echo "Applying UASBot Modifications"
echo "========================================"

if [ -z "$TB3_WS" ]; then
    echo "ERROR: TB3_WS environment variable not set!"
    echo "Set it to: export TB3_WS=/root/tb3_ws"
    exit 1
fi

if [ ! -d "$TB3_WS/src" ]; then
    echo "ERROR: Workspace not found at $TB3_WS"
    exit 1
fi

echo "Workspace: $TB3_WS"
echo ""

echo "1. Applying teleop modifications..."
cp -r turtlebot3_teleop/ "$TB3_WS/src/turtlebot3/"
echo "   ✓ Teleop arrow keys added"

echo "2. Applying URDF color changes..."
cp turtlebot3_description/urdf/turtlebot3_waffle.urdf \
   "$TB3_WS/src/turtlebot3/turtlebot3_description/urdf/"
echo "   ✓ RViz colors updated"

echo "3. Applying Gazebo SDF changes..."
cp -r turtlebot3_gazebo/models/turtlebot3_waffle/ \
   "$TB3_WS/src/turtlebot3_simulations/turtlebot3_gazebo/models/"
echo "   ✓ Gazebo model colors updated"

echo "4. Applying Gazebo URDF changes..."
cp turtlebot3_gazebo/urdf/turtlebot3_waffle.urdf \
   "$TB3_WS/src/turtlebot3_simulations/turtlebot3_gazebo/urdf/"
echo "   ✓ Gazebo URDF updated"

echo ""
echo "========================================"
echo "Rebuilding packages..."
echo "========================================"

cd "$TB3_WS"
colcon build --symlink-install \
  --packages-select \
  turtlebot3_description \
  turtlebot3_gazebo \
  turtlebot3_teleop

echo ""
echo "========================================"
echo "SUCCESS! Modifications applied."
echo "========================================"
echo ""
echo "To use: source $TB3_WS/install/setup.bash"
