#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source /opt/ros/jazzy/setup.bash


# Remove any stale neural_controller_parameters from a previous build.
# The build checks for both versions of this file, so if there is a
# stale one, it could take precedence.
# 
rm -f ./build/neural_controller/include/neural_controller/neural_controller_parameters.hpp
rm -f ./build/neural_controller/include/neural_controller_parameters.hpp


cd "$SCRIPT_DIR" || exit
export PKG_CONFIG_PATH=/home/pi/.local/lib/aarch64-linux-gnu/pkgconfig
colcon build --symlink-install --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DPython3_EXECUTABLE=/usr/bin/python3 -DCMAKE_CXX_FLAGS="-g0"
source "$SCRIPT_DIR/install/local_setup.bash"
