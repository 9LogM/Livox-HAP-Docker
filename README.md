# Livox-HAP-Docker

Run Livox HAP (TX) with ROS 2 Humble using livox_ros_driver2 inside Docker, backed by Livox-SDK2.

This repo builds everything in a container and publishes LiDAR data as ROS 2 topics.


## Requirements

- Ubuntu host with Docker + Docker Compose plugin
- A wired Ethernet interface connected to the LiDAR
- Livox HAP configured on the same subnet as your host (example: `192.168.1.100/24`)


## Setup

The driver binds UDP sockets to the host IP specified in the JSON config. If that IP is not actually assigned to your host interface, the SDK will fail to initialize.

1. Identify your wired interface:

    Examples: `eno1`, `enp3s0`, `enx...`

    ```bash
    ip -4 addr
    ```

2. Assign a static IP on the LiDAR subnet:

    If your LiDAR is `192.168.1.100/24`, pick an unused host IP such as `192.168.1.29/24`:

    ```bash
    sudo ip link set eno1 up
    sudo ip addr flush dev eno1
    sudo ip addr add 192.168.1.29/24 dev eno1
    ```

    Verify reachability:

    ```bash
    ping -c 2 192.168.1.100
    ip neigh | grep 192.168.1.100 || true
    ```

3. Configure `HAP_config.json`:

    Edit `config/HAP_config.json` to match your environment:

## Start

- Build

    ```bash
    docker compose build
    ```

- Run

    ```bash
    docker compose up
    ```

## ROS 2 Topics

When running successfully, the driver publishes:

- `/livox/lidar` — Livox **custom** point cloud format
- `/livox/imu` — IMU messages