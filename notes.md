### Enable linger
```
loginctl enable-linger
```
### Enable WOL
```
sudo systemctl daemon-reload
sudo systemctl enable --now wol.service
```
### Install Flatpak dark theme
```
flatpak install flathub org.gtk.Gtk3theme.Breeze-Dark
```
