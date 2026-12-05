# Voidlinux + hyprland + alacritty 
## Voidlinux  : https://voidlinux.org
## hyprland : third party repo : https://github.com/Event-Horizon-VL/blackhole-vl 
```bash
sudo cp /usr/share/xbps.d/00-repository-main.conf /etc/xbps.d/
sudo sed -i "1i repository=https://mirror.black-hole.dev/$(xbps-uhelper arch)" /etc/xbps.d/00-repository-main.conf
sudo xbps-install -S hyprland hyprlauncher xdg-desktop-portal-hyprland hyprland-guiutils
```
# Alacittry : https://github.com/alacritty/alacritty
```bash 
sudo xbps-install -S alacritty
```
