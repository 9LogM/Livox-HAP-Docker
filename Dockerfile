FROM ros:humble-ros-base

RUN apt-get update && apt-get install -y \
    ros-humble-pcl-conversions \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /tmp
RUN git clone https://github.com/Livox-SDK/Livox-SDK2.git && \
    cd Livox-SDK2 && mkdir -p build && cd build && \
    cmake .. && make -j"$(nproc)" && make install && \
    ldconfig

WORKDIR /ws_livox/src
RUN git clone https://github.com/Livox-SDK/livox_ros_driver2.git

WORKDIR /ws_livox/src/livox_ros_driver2
RUN /bin/bash -c "set -e; \
    source /opt/ros/humble/setup.bash && \
    chmod +x ./build.sh && \
    ./build.sh humble"

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]