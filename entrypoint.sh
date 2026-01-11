#!/usr/bin/env bash

set -e

source /opt/ros/humble/setup.bash
source /ws_livox/install/setup.sh

exec "$@"