
#!/bin/bash

gsettings set org.gnome.desktop.wm.preferences button-layout ":minimize,maximize,close"
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# configure gnome packages
sudo dnf remove gnome-tour gnome-font-viewer gnome-characters gnome-boxes gnome-maps gnome-help gnome-system-monitor libreoffice-core mediawriter simple-scan malcontent-control
sudo dnf copr enable atim/resources
sudo dnf install python3 fastfetch gnome-tweaks gnome-extensions-app resources
sudo dnf autoremove
sudo dnf update

# configure extensions
mv -f extensions ~/.local/share/gnome-shell
dconf load /org/gnome/shell/extensions/ < extensions.dconf
python3 dtp-monitors.py
gsettings set org.gnome.shell enabled-extensions "['Vitals@CoreCoding.com', 'arcmenu@arcmenu.com', 'dash-to-panel@jderose9.github.com', 'user-accent-colors@fabito02', 'clipboard-indicator@tudmotu.com', 'appindicatorsupport@rgcjonas.gmail.com',]"

echo Done, log out and back in to enable the extensions.
