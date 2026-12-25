#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Existing repos
dnf5 install -y \
    nvim \
    zsh \
    google-roboto-mono-fonts \
    papirus-icon-theme

# VSCode
dnf5 config-manager addrepo --from-repofile="https://packages.microsoft.com/yumrepos/vscode/config.repo"
dnf5 config-manager setopt vscode-yum.enabled=0
dnf5 install --enable-repo="vscode-yum" -y code

### Remove packages
dnf5 -y remove \
    lutris \
    waydroid-nvidia \
    fish \
    glow \
    gum \
    webapp-manager \
    cockpit-networkmanager \
    cockpit-podman \
    cockpit-system \
    cockpit-files \
    cockpit-storaged \
