#!/usr/bin/env bash
# =====================================================================
#   ___  _   _ ____   ___  ____   ___  ____   ___  ____  
#  / _ \| | | |  _ \ / _ \| __ ) / _ \|  _ \ / _ \/ ___| 
# | | | | | | | |_) | | | |  _ \| | | | |_) | | | \___ \ 
# | |_| | |_| |  _ <| |_| | |_) | |_| |  _ <| |_| |___) |
#  \___/ \___/|_| \_\\___/|____/ \___/|_| \_\\___/|____/ 
#
#  Label   : Ouroboros
#  Repo    : https://github.com/WhereIsRooot/fedora-bootstrap-Spear
#  License : GPLv3(yea, fuck AI)
# =====================================================================
echo "MADE BY OUROBOROS A.K.A. WHEREISROOOT?"

#(Install script line)
#1.Distrohoping
#2.FINGER PRINT
#3.Is Gnome installed?
#4.REPOS
#5.FLATPAK
#6.PKGs
#7.OS settings
#8.Gnome-Settings
#8.APPEARANCE
#10.APP MENU CLEANUP & custom icons
#11.Apply & Reboot

#Distrohoping
distro=$(. /etc/os-release && echo "$PRETTY_NAME")

if [[ "$distro" == *Fedora* ]]; then              ##################################         FEDORA (main CYCLE)
echo "Distro detected: $distro" 

# FINGERPRINT now disabled
#fingerprint=$(lsusb | grep -iE 'finger|biometric|synaptics|goodix|validity|elan|authentec|egis|focal')
#if [[ "$fingerprint" == *Bus* ]]; then
#  echo "Oh, you have a fingerprint reader!"
#  read -r -p "Do you want to use your fingerprint? (y/n): " $answer
#if [[ "$answer" == [Yy]  "$answer" == [Yy][Ee][Ss] ]]; then
#    fprintd-enroll
#else
#  echo "Fair enough, skipping."
#fi
#else
#  echo "Sorry, you do not have a fingerprint reader :("
#fi

# Is GNOME installed?
if command -v gnome-shell >/dev/null 2>&1; then
  gnomeVER=$(gnome-shell --version | awk '{print $3}')
  echo "GNOME version: $gnomeVER"
  echo "GNOME already installed"
else
  echo "GNOME not found; installing Fedora Workstation environment..."
  sudo dnf install @workstation-product-environment -y
fi

#REPOS
echo "Adding RPM Fusion (free) repo..."
sudo dnf install https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm -y
echo "Adding RPM Fusion (non-free) repo..."
sudo dnf install https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y
sudo dnf upgrade --refresh -y
echo "Tweaking DNF config..."
sudo dnf config-manager setopt max_parallel_downloads=10 fastestmirror=True defaultyes=True

# PACKAGES
echo "Installing core packages..."
sudo dnf install -C telegram-desktop strace nmap dig podman-compose vim wayland-devel wayland-protocols-devel libxkbcommon-devel pixman-devel -y
sudo dnf install -C mesa-libGL-devel glslang wayland-utils git git-lfs gdb valgrind cmake -y 
sudo dnf install prusa-slicer CuraEngine -y #3D?
sudo dnf install -C curl ninja-build htop btop gcc make pkgconf -y
echo "Nuking malcontent..."
sudo dnf remove malcontent-control -y
echo "Installing VSCodium..."
sudo tee -a /etc/yum.repos.d/vscodium.repo << 'EOF'
[gitlab.com_paulcarroty_vscodium_repo]
name=gitlab.com_paulcarroty_vscodium_repo
baseurl=https://paulcarroty.gitlab.io/vscodium-deb-rpm-repo/rpms/
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg
metadata_expire=1h
EOF
sudo dnf install -C codium -y
sudo dnf install -C telegram-desktop strace nmap dig podman-compose vim wayland-devel wayland-protocols-devel libxkbcommon-devel pixman-devel -y
sudo dnf install -C mesa-libGL-devel glslang wayland-utils git git-lfs gdb valgrind cmake -y 
sudo dnf install prusa-slicer CuraEngine -y #3D?
sudo dnf install -C curl ninja-build htop btop gcc make pkgconf -y
echo "Nuking malcontent..."
sudo dnf remove malcontent-control -y
echo "Installing VSCodium..."
sudo tee -a /etc/yum.repos.d/vscodium.repo << 'EOF'
[gitlab.com_paulcarroty_vscodium_repo]
name=gitlab.com_paulcarroty_vscodium_repo
baseurl=https://paulcarroty.gitlab.io/vscodium-deb-rpm-repo/rpms/
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg
metadata_expire=1h
EOF
sudo dnf install -C codium -y

# FLATPAK
echo "Setting up Flathub..."
flatpak remote-add --if-not-exists flathub https://flathub.org

# OS SETTINGS
echo "Setting hostname to SPEAR..."
sudo hostnamectl set-hostname spear

# GNOME SETTINGS
echo "Making GNOME actually usable..."
gsettings set org.gnome.desktop.interface font-name 'JetBrains Mono 10'
gsettings set org.gnome.desktop.interface document-font-name 'JetBrains Mono 10'
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrains Mono 10'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
sudo systemctl --global mask gnome-initial-setup-first-login.service
sudo dnf remove gnome-tour -y
gsettings set org.gnome.mutter edge-tiling false
gsettings set org.gnome.desktop.interface enable-hot-corners false
gsettings set org.gnome.desktop.interface accent-color 'slate'
gdbus call --system   --dest org.freedesktop.Accounts   --object-path /org/freedesktop/Accounts/User$(id -u)  --method org.freedesktop.Accounts.User.SetIconFile  "$PWD/avatar.jpg"

# APPEARANCE & TERMINAL
echo "Installing JetBrains Mono fonts..."
sudo dnf install jetbrains-mono-fonts -y
echo "Setting wallpaper... we will eat the moon! <3"
WALLPAPER="$(realpath moon.jpg)"
gsettings set org.gnome.desktop.background picture-uri "file://$WALLPAPER"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$WALLPAPER"
gsettings set org.gnome.desktop.background picture-options 'zoom'
echo "Applying terminal theme..."
UUID=$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d "'")
dconf write "/org/gnome/Ptyxis/Profiles/$UUID/palette" "'Linux'"
echo "if [ "$EUID" -eq 0 ]; then
  PS1='\[\e[1;38;2;20;20;22;48;2;225;228;232m\] \u@\h:\w \# \[\e[0m\] '
else
  PS1='\[\e[1;38;2;218;220;224m\]\u@\h:\[\e[0;38;2;168;172;178m\]\w\[\e[1;38;2;255;255;255m\] \$ \[\e[0m\]'
fi" >> ~/.bashrc


# APP MENU CLEANUP
echo "Decluttering the app menu..."
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/btop.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/htop.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applicatiions/org.gnome.Weather.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Maps.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Characters.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.fedoraproject.MediaWriter.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Contacts.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.TextEditor.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Calendar.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.clocks.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Connections.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.DiskUtility.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.SystemMonitor.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.SimpleScan.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Software.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Logs.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.baobab.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Decibels.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Papers.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.font-viewer.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Loupe.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-mime-msi.desktop'   
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-notepad.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-oleview.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-regedit.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-uni

nstaller.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-wineboot.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-cfg.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-wordpad.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-winhelp.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-winefile.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Yelp.desktop'
sudo rm -f /usr/share/applications/wine-winecfg.desktop
sudo rm -f /usr/share/applications/org.gnome.Papers.desktop

# REBOOT
read -r -p "Reboot now? (y/n): " answer
if [[ "$answer" == [Yy] ]]; then
    echo "Rebooting..."
    sudo reboot
else 
    echo "No worries, enjoy your setup!"
    curl ascii.live/rick
fi

elif [[ "$distro" == *Debian* ]]; then                ##########################      DEBIAN
echo "Distro detected: $distro"

# FINGERPRINT
#fingerprint=$(lsusb | grep -iE 'finger|biometric|synaptics|goodix|validity|elan|authentec|egis|focal')
#if [[ "$fingerprint" == *Bus* ]]; then
#  echo "Oh, you have a fingerprint reader!"
#  read -r -p "Do you want to use your fingerprint? (y/n): " answer
#if [[ "$answer" == [Yy]  "$answer" == [Yy][Ee][Ss] ]]; then
#    fprintd-enroll
#else
#  echo "Fair enough, skipping."
#fi
#else
#  echo "Sorry, you do not have a fingerprint reader :("
#fi

# Is GNOME installed?
if command -v gnome-shell >/dev/null 2>&1; then
  gnomeVER=$(gnome-shell --version | awk '{print $3}')
  echo "GNOME version: $gnomeVER"
  echo "GNOME already installed"
else
  echo "GNOME not found; installing Fedora Workstation environment..."
  sudo apt update
  sudo apt install task-desktop task-gnome-desktop
fi

# APPEARANCE & TERMINAL
echo "Installing JetBrains Mono fonts..."
sudo dnf install jetbrains-mono-fonts -y
echo "Setting wallpaper... we will eat the moon! <3"
WALLPAPER="$(realpath moon.jpg)"
gsettings set org.gnome.desktop.background picture-uri "file://$WALLPAPER"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$WALLPAPER"
gsettings set org.gnome.desktop.background picture-options 'zoom'
echo "Applying terminal theme..."
UUID=$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d "'")
dconf write "/org/gnome/Ptyxis/Profiles/$UUID/palette" "'Linux'"
echo "if [ "$EUID" -eq 0 ]; then
  PS1='\[\e[1;38;2;20;20;22;48;2;225;228;232m\] \u@\h:\w \# \[\e[0m\] '
else
  PS1='\[\e[1;38;2;218;220;224m\]\u@\h:\[\e[0;38;2;168;172;178m\]\w\[\e[1;38;2;255;255;255m\] \$ \[\e[0m\]'
fi" >> ~/.bashrc

# APP MENU CLEANUP
echo "Decluttering the app menu..."
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/btop.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/htop.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applicatiions/org.gnome.Weather.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Maps.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Characters.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.fedoraproject.MediaWriter.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Contacts.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.TextEditor.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Calendar.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.clocks.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Connections.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.DiskUtility.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.SystemMonitor.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.SimpleScan.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Software.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Logs.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.baobab.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Decibels.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Papers.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.font-viewer.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Loupe.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-mime-msi.desktop'   
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-notepad.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-oleview.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-regedit.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-uninstaller.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-wineboot.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-cfg.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-wordpad.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-winhelp.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-winefile.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Yelp.desktop'
sudo rm -f /usr/share/applications/wine-winecfg.desktop
sudo rm -f /usr/share/applications/org.gnome.Papers.desktop

# REBOOT
read -r -p "Reboot now? (y/n): " answer
if [[ "$answer" == [Yy] ]]; then
    echo "Rebooting..."
    sudo reboot
else 
    echo "No worries, enjoy your setup!"
    curl ascii.live/rick
fi

elif [[ "$distro" == *Arch* ]]; then                  #########################       ARCH
echo "Distro detected: $distro"

# FINGERPRINT
#fingerprint=$(lsusb | grep -iE 'finger|biometric|synaptics|goodix|validity|elan|authentec|egis|focal')
#if [[ "$fingerprint" == *Bus* ]]; then
#  echo "Oh, you have a fingerprint reader!"
#  read -r -p "Do you want to use your fingerprint? (y/n): " answer
#if [[ "$answer" == [Yy] || "$answer" == [Yy][Ee][Ss] ]]; then
#    fprintd-enroll
#else
#  echo "Fair enough, skipping."
#fi
#else
#  echo "Sorry, you do not have a fingerprint reader :("
#fi

# Is GNOME installed?
if command -v gnome-shell >/dev/null 2>&1; then
  gnomeVER=$(gnome-shell --version | awk '{print $3}')
  echo "GNOME version: $gnomeVER"
  echo "GNOME already installed"
else
  echo "GNOME not found; installing Fedora Workstation environment..."
  sudo pacman -S gnome firefox libreoffice-fresh \
  networkmanager network-manager-applet \
  pipewire pipewire-pulse pipewire-alsa
  sudo systemctl enable --now gdm
fi

# APPEARANCE & TERMINAL
echo "Installing JetBrains Mono fonts..."
sudo pacman -S jetbrains-mono-fonts -y
echo "Setting wallpaper... we will eat the moon! <3"
WALLPAPER="$(realpath moon.jpg)"
gsettings set org.gnome.desktop.background picture-uri "file://$WALLPAPER"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$WALLPAPER"
gsettings set org.gnome.desktop.background picture-options 'zoom'
echo "Applying terminal theme..."
UUID=$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d "'")
dconf write "/org/gnome/Ptyxis/Profiles/$UUID/palette" "'Linux'"
echo "if [ "$EUID" -eq 0 ]; then
  PS1='\[\e[1;38;2;20;20;22;48;2;225;228;232m\] \u@\h:\w \# \[\e[0m\] '
else
  PS1='\[\e[1;38;2;218;220;224m\]\u@\h:\[\e[0;38;2;168;172;178m\]\w\[\e[1;38;2;255;255;255m\] \$ \[\e[0m\]'
fi" >> ~/.bashrc

# APP MENU CLEANUP
echo "Decluttering the app menu..."
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/btop.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/htop.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applicatiions/org.gnome.Weather.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Maps.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Characters.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.fedoraproject.MediaWriter.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Contacts.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.TextEditor.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Calendar.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.clocks.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Connections.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.DiskUtility.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.SystemMonitor.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.SimpleScan.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Software.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Logs.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.baobab.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Decibels.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Papers.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.font-viewer.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Loupe.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-mime-msi.desktop'   
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-notepad.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-oleview.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-regedit.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-uninstaller.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-wineboot.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-cfg.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-wordpad.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-winhelp.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/wine-winefile.desktop'
sudo bash -c 'echo "NoDisplay=true" >> /usr/share/applications/org.gnome.Yelp.desktop'
sudo rm -f /usr/share/applications/wine-winecfg.desktop
sudo rm -f /usr/share/applications/org.gnome.Papers.desktop

# REBOOT
read -r -p "Reboot now? (y/n): " answer
if [[ "$answer" == [Yy] ]]; then
    echo "Rebooting..."
    sudo reboot
else 
    echo "No worries, enjoy your setup!"
    curl ascii.live/rick
fi
fi
