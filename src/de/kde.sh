# Source the script from src/cmd.sh
source src/cmd.sh

# Function to install KDE applications
function install_kde() {
    # Define a list of KDE applications to install
    local -r inlst="
        konsole
        kwrite
        dolphin
        ark
        xdg-desktop-portal-kde
        okular
        print-manager
        gwenview
        spectacle
        partitionmanager
        ffmpegthumbs
        qt6-multimedia
        qt6-multimedia-gstreamer
        qt6-multimedia-ffmpeg
        qt6-wayland
        kdeplasma-addons
        kcalc
        plasma-systemmonitor
        kwalletmanager
        plasma-login-manager
    "

    # Call the install_lst function to install the listed applications
    install_lst "${inlst}"

    # Disable legacy SDDM if enabled and enable Plasma Login Manager
    if systemctl is-enabled sddm.service &>/dev/null; then
        exec_log "sudo systemctl disable sddm.service" "$(eval_gettext "Disabling SDDM service")"
    fi
    exec_log "sudo systemctl enable plasmalogin.service" "$(eval_gettext "Enabling Plasma Login Manager service")"

    # Enable NumLock on startup for Plasma Login Manager
    exec_log "sudo mkdir -p /var/lib/plasmalogin/.config/kdedefaults" "$(eval_gettext "Creating Plasma Login Manager config directory")"
    exec_log "sudo tee /var/lib/plasmalogin/.config/kdedefaults/kcminputrc > /dev/null << 'EOF'
[Keyboard]
NumLock=0
EOF" "$(eval_gettext "Enabling NumLock for Plasma Login Manager")"
    exec_log "sudo chown -R plasmalogin:plasmalogin /var/lib/plasmalogin" "$(eval_gettext "Setting ownership for Plasma Login Manager config")"
}
