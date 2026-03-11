FROM ros:jazzy-ros-base

SHELL ["/bin/bash", "-c"]

ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=jazzy
ENV LANG=en_GB.UTF-8
ENV LC_ALL=en_GB.UTF-8

RUN apt-get update && apt-get install -y \
    locales \
    build-essential \
    cmake \
    git \
    nano \
    vim \
    curl \
    wget \
    python3-pip \
    python3-colcon-common-extensions \
    python3-rosdep \
    python3-vcstool \
    python3-opencv \
    libopencv-dev \
    iputils-ping \
    net-tools \
    usbutils \
    udev \
    v4l-utils \
    ros-jazzy-demo-nodes-cpp \
    ros-jazzy-demo-nodes-py \
    && locale-gen en_GB.UTF-8 \
    && update-locale LANG=en_GB.UTF-8 LC_ALL=en_GB.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

RUN rosdep init || true

WORKDIR /workspaces/ros2_ws

COPY ./src /workspaces/ros2_ws/src

RUN source /opt/ros/${ROS_DISTRO}/setup.bash && \
    rosdep update && \
    rosdep install --from-paths src --ignore-src -r -y || true

RUN source /opt/ros/${ROS_DISTRO}/setup.bash && \
    colcon build --symlink-install || true

RUN echo "source /opt/ros/${ROS\_DISTRO}/setup.bash" >> /root/.bashrc && \\  
    echo "cd /workspaces/ros2\_ws" >> /root/.bashrc && \\  
    echo "if \[ -f /workspaces/ros2\_ws/install/setup.bash \]; then source /workspaces/ros2\_ws/install/setup.bash; fi" >> /root/.bashrc

CMD ["/bin/bash"]
