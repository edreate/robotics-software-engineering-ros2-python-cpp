# Robotics Software Engineering - Edreate: Docker Setup
\# ROS 2 Docker Workspace  
  
This repository provides a simple ROS 2 development setup using Docker.  
  
The goal is to:  
\- keep the host system clean  
\- build and run ROS 2 software inside Docker  
\- use the same workspace structure for Python and C++ ROS 2 packages  
\- verify ROS 2 communication across separate container instances  
  
This setup can be used on:  
\- Raspberry Pi running Linux  
\- Linux laptop or desktop  
\- any Linux machine with Docker and Docker Compose installed  
  
\---  
  
\## Repository Structure  
  
\`\`\`text  
robotics-software-engineering-ros2-python-cpp/  
├── src/  
├── Dockerfile  
├── docker-compose.yml  
├── .dockerignore  
├── .gitignore  
├── README.md  
└── LICENSE
```

### Purpose of each file

-   **src/**  
    Contains your ROS 2 packages. This is where your Python and C++ ROS 2 nodes should live.
    
-   **Dockerfile**  
    Defines the Docker image used for ROS 2 development. It installs ROS 2 Jazzy, build tools, and useful dependencies.
    
-   **docker-compose.yml**  
    Defines how the ROS 2 container is started. It mounts this repository into the container and uses host networking so ROS 2 nodes can discover each other.
    
-   **.dockerignore**  
    Prevents unnecessary files such as `build`, `install`, and `log` from being sent into the Docker build context.
    
-   **.gitignore**  
    Prevents generated ROS 2 workspace files and editor files from being tracked by git.
    
-   **README.md**  
    Explains the repository structure and how to build and run the workspace.
    
-   **LICENSE**  
    Defines the license for this repository.
    

---

## Prerequisites

Make sure the host machine has:

-   Docker
    
-   Docker Compose plugin
    

You should also be able to run Docker without `sudo`.

Check with:

```
Bash

docker \--version  
docker compose version  
docker run \--rm hello-world
```

### Remove the need for `sudo` with Docker

Add your user to the `docker` group:

```
Bash

sudo usermod \-aG docker $USER  
newgrp docker
```

If needed, log out and log back in, then test again:

```
Bash

docker run \--rm hello-world
```

If this works without `sudo`, your Docker setup is ready.

---

## Build the Docker image

From the repository root:

```
Bash

docker compose build \--no-cache
```

Later, once everything is working, you can usually rebuild with:

```
Bash

docker compose build
```

---

## Start a ROS 2 container

From the repository root:

```
Bash

docker compose run \--rm edreate-rse
```

Inside the container, source ROS 2:

```
Bash

source /opt/ros/jazzy/setup.bash
```

If you have your own packages in `src/`, build them with:

```
Bash

cd /workspaces/ros2\_ws  
colcon build \--symlink-install  
source install/setup.bash
```

---

## Verify ROS 2 installation and container-to-container communication

A simple way to verify the installation is to run demo ROS 2 nodes in two separate container instances.

### Terminal 1: start the talker

From the repository root:

```
Bash

docker compose run \--rm ros2
```

Inside the container:

```
Bash

source /opt/ros/jazzy/setup.bash  
ros2 run demo\_nodes\_cpp talker
```

You should see messages being published continuously.

### Terminal 2: start the listener

Open a second terminal on the host machine, go to the repository root, and run:

```
Bash

docker compose run \--rm edreate-rse
```

Inside the second container:

```
Bash

source /opt/ros/jazzy/setup.bash  
edreate-rse run demo\_nodes\_py listener
```

If everything is working, the listener should start printing messages received from the talker.

This confirms:

-   ROS 2 is installed correctly
    
-   DDS discovery is working
    
-   communication works across separate container instances
    

---

## Day-to-day workflow

Typical development workflow:

```
Bash

docker compose run \--rm ros2
```

Then inside the container:

```
Bash

source /opt/ros/jazzy/setup.bash  
cd /workspaces/ros2\_ws  
colcon build \--symlink-install  
source install/setup.bash
```

After that, run your own ROS 2 nodes from packages inside `src/`.

---

## Notes

-   This setup uses **host networking** so ROS 2 nodes in different containers can discover each other.
    
-   The repository is mounted into the container, so changes made on the host are immediately visible inside Docker.
    
-   Generated folders such as `build/`, `install/`, and `log/` are ignored by git.
