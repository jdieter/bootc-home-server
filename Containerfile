FROM quay.io/fedora/fedora-bootc:45

RUN dnf -y update \
    && dnf -y install avahi avahi-tools bindfs btop cadaver certbot dbus-daemon \
        duperemove iotop lm_sensors lshw nfs-utils nginx mosquitto podman-docker \
        python3-certbot-dns-cloudflare python3-certbot-nginx python3-pyparsing \
        rclone tmux hdparm rsync setroubleshoot-server smartmontools sysstat \
        udisks2 vim-enhanced wireguard-tools parted \
    && rm -rf /var/cache/dnf/*
RUN rm /usr/local -rf && ln -s /var/usrlocal /usr/local && rm -f /etc/machine-id
