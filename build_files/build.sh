#!/bin/bash

set -ouex pipefail

### Remove Packages
dnf remove -y \
    plasma-discover-rpm-ostree \
    toolbox \
    plasma-discover

dnf update -y

## Add RPM Fusion Repositories and working media/libheif codecs
dnf install -y \
    https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm 

### Add Codecs and HW Acceleration
sudo dnf swap ffmpeg-free ffmpeg --allowerasing -y
sudo dnf install @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin -y

sudo dnf install mesa-va-drivers-freeworld -y
sudo dnf swap mesa-vulkan-drivers{,-freeworld} -y

dnf install -y libheif-freeworld

### Install packages (Distrobox, Fish, Backup Solution)
dnf install distrobox ksshaskpass fish borgbackup solaar fluidsynth lm_sensors podman-compose -y

### Install KDE Apps
dnf install -y kmail merkuro krdc krita digikam elisa-player kcalc gwenview okular qbittorrent k3b kamoso skanpage

### Install Virtualization
dnf install virt-install libvirt-daemon-kvm libvirt-daemon-config-network qemu-kvm swtpm -y

## Enable workaround for qemu/kwm swtpm issue
systemctl enable swtpm-workaround
systemctl mask iscsi.service