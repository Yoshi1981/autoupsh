#!/bin/bash

# Installation script for Pacman Auto Update Service

if [[ $(id -u) -ne 0 ]]; then
    echo "You must run it as root (sudo) to be able to install."
    exit 1
fi

# Install required dependency (pacman-contrib for paccache)
echo "Checking dependencies (pacman-contrib)..."
pacman -S --needed --noconfirm pacman-contrib

# Support both 'pacman-auto-update.sh' and 'pacman-auto-update' as source file
if [[ -f "pacman-auto-update.sh" ]]; then
    SCRIPT_SOURCE="pacman-auto-update.sh"
elif [[ -f "pacman-auto-update" ]]; then
    SCRIPT_SOURCE="pacman-auto-update"
else
    echo "Error: Could not find 'pacman-auto-update.sh' or 'pacman-auto-update' in the current directory."
    exit 1
fi

SCRIPT_DESTINATION="/usr/bin/pacman-auto-update"
SERVICE_NAME="pacman-auto-update.service"
SERVICE_DESTINATION="/etc/systemd/system/$SERVICE_NAME"
SERVICE_CONTENT="[Unit]
Description=Pacman Auto Update Service
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
ExecStart=$SCRIPT_DESTINATION
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target"

cp "$SCRIPT_SOURCE" "$SCRIPT_DESTINATION"
chmod +x "$SCRIPT_DESTINATION"
echo "$SERVICE_CONTENT" > "$SERVICE_DESTINATION"

systemctl daemon-reload
systemctl enable "$SERVICE_NAME"
systemctl restart "$SERVICE_NAME"

echo "Installation complete! Service '$SERVICE_NAME' is active."
