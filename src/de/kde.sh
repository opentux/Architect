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
    "

    # Call the install_lst function to install the listed applications
    install_lst "${inlst}"

    # Configure SDDM Breeze theme and Numlock via a drop-in file
    exec_log "sudo mkdir -p /etc/sddm.conf.d" "$(eval_gettext "Creating /etc/sddm.conf.d")"
    exec_log "sudo tee /etc/sddm.conf.d/architect.conf > /dev/null << 'EOF'
[Theme]
Current=breeze

[General]
Numlock=on
EOF" "$(eval_gettext "Configuring SDDM theme and Numlock")"
}
