# Robotics Software Engineering - Edreate

## Typical development workflow

Start the container:

```
Bash

docker compose run \--rm edreate-rse
```

Inside the container:

```
Bash

cd /workspaces/ros2\_ws  
colcon build \--symlink-install  
source install/setup.bash
```

Then run your nodes, for example:

```
Bash

ros2 run <your\_package> <your\_node>
```

---

## Useful commands

### Build image

```
Bash

docker compose build
```

### Rebuild without cache

```
Bash

docker compose build \--no-cache
```

### Start interactive container

```
Bash

docker compose run \--rm edreate-rse
```

### Start container in detached mode

```
Bash

docker compose up \-d
```

### Stop detached containers

```
Bash

docker compose down
```

### List running containers

```
Bash

docker ps
```

### List images

```
Bash

docker images
```

### Remove unused Docker data

```
Bash

docker system prune
```

### Check ROS 2 topics

Inside container:

```
Bash

ros2 topic list
```

### Echo a topic

Inside container:

```
Bash

ros2 topic echo /chatter
```

### List ROS 2 packages

Inside container:

```
Bash

ros2 pkg list
```

---

## Workspace notes

-   Put your own ROS 2 packages inside `src/`
    
-   Build from `/workspaces/ros2_ws`
    
-   This setup uses host networking so ROS 2 nodes can discover each other easily
    
-   The repository is mounted into the container, so local file changes are visible inside the container
    

---

## Generated folders

The following folders are usually created after building and are ignored by git:

-   `build/`
    
-   `install/`
    
-   `log/`
    

---

## Exit the container

To leave the container shell:

```
Bash

exit
```

or press `Ctrl + D`.

If started with `docker compose run --rm edreate-rse`, the container is removed automatically after exit.

```
\---  
  
\## How to source the underlay automatically inside the container  
  
Yes — the best way is to add it in the \`Dockerfile\` to \`/root/.bashrc\`.  
  
Add these lines near the end of your \`Dockerfile\`:  
  
\`\`\`dockerfile  
RUN echo "source /opt/ros/${ROS\_DISTRO}/setup.bash" >> /root/.bashrc && \\  
    echo "cd /workspaces/ros2\_ws" >> /root/.bashrc && \\  
    echo "if \[ -f /workspaces/ros2\_ws/install/setup.bash \]; then source /workspaces/ros2\_ws/install/setup.bash; fi" >> /root/.bashrc
```

### What this does

-   sources the **underlay** automatically:
    
    -   `/opt/ros/jazzy/setup.bash`
        
-   moves you into the workspace folder automatically:
    
    -   `/workspaces/ros2_ws`
        
-   sources the **overlay** automatically if it exists:
    
    -   `/workspaces/ros2_ws/install/setup.bash`
        

So every time you open the container shell, ROS 2 is ready.

