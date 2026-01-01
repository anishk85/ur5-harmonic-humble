#!/bin/bash

# Set the project root
PROJECT_ROOT="/home/anish/ur5_sim8/ROS2_pick_and_place_UR5/robotiq_description/world"

# Define the model paths to include
# We include the specific model directory for pick_place where most assets are located.
MODEL_PATHS="${PROJECT_ROOT}/models"

# Export the Gazebo System Resource Path
# Check if GZ_SIM_RESOURCE_PATH is already set
if [ -z "$GZ_SIM_RESOURCE_PATH" ]; then
    export GZ_SIM_RESOURCE_PATH="$MODEL_PATHS"
else
    export GZ_SIM_RESOURCE_PATH="$MODEL_PATHS:$GZ_SIM_RESOURCE_PATH"
fi

echo "GZ_SIM_RESOURCE_PATH set to include local model directories."

# Launch the world
# Using gz sim (Gazebo Harmonic)
echo "Launching warehouse_arm_harmonic.world..."
gz sim "${PROJECT_ROOT}/warehouse_arm_harmonic.world"
