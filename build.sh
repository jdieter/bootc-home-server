set -euo pipefail
podman build --arch amd64 -t jdieter-home-server-x86_64 .
podman build --arch arm64 -t jdieter-home-server-arm64 .
podman image rm jdieter-home-server > /dev/null 2>&1 || /bin/true
podman manifest rm jdieter-home-server > /dev/null 2>&1 || /bin/true
podman manifest create jdieter-home-server
podman manifest add jdieter-home-server jdieter-home-server-x86_64
podman manifest add jdieter-home-server jdieter-home-server-arm64
podman tag jdieter-home-server docker.io/jdieter/jdieter-home-server
podman manifest push docker.io/jdieter/jdieter-home-server
