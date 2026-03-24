# Containerized claude-code

#### This project builds and runs `claude-code` in Docker container.

A lot of stuff was taken from [Pavel's](https://www.pavelp.cz/posts/eng-podman-claude/) blog. Check it out, it covers a bit more than this README.

The difference is that Pavel uses `opensuse/leap:16` image, while this project uses `debian:trixie`, along with bind-mount requirement.


> [!NOTE]
> I'm running Podman on my machine, but feel free to replace `podman` with `docker` if you are using Docker.

Clone this project and build the image:
```bash
podman build \
  --build-arg UID=$(id -u) \
  --build-arg GID=$(id -g) \
  -t dev-claude-ai:latest .
```


> [!CAUTION]
> Be careful about project directory on host, symlinks etc. Symlinks might expose more than you expect. Also, keep a backup of your project since Claude can modify files and directories.

The idea is to bind-mount the working directory from the host and allow `claude-code` to access it from container. 

Run container with bind-mount:
```bash
podman run -it --rm \
    --userns=keep-id \
    -v /path/to/project/on/host:/home/claude/project:Z \
    dev-claude-ai:latest
```

This command will run the container and it will remove the container when it exits. If you want to preserve the container upon exit, remove `--rm` from run command.

If you want to keep container running on exit, use command:
```bash
podman run -d \
    name claude-dev \
    --userns=keep-id \
    -v /path/to/project/on/host:/home/claude/project:Z \
    dev-claude-ai:latest \
    sleep infinity
```
Then connect with:
```bash
podman exec -it claude-dev bash
```
