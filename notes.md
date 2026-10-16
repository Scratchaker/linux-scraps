### Enable linger
```
loginctl enable-linger
```
### Enable WOL
```
sudo systemctl daemon-reload
sudo systemctl enable --now wol.service
```
### Install Flatpak GTK theme
```
# Let apps access system theme configuration
flatpak override --user --filesystem=xdg-config/gtk-3.0:ro
flatpak override --user --filesystem=xdg-config/gtk-4.0:ro
flatpak override --user --filesystem=$HOME/.themes:ro
flatpak override --user --filesystem=$HOME/.local/share/themes:ro
flatpak override --user --filesystem=/usr/share/themes:ro
# Install Breeze theme
flatpak install flathub org.gtk.Gtk3theme.Breeze org.gtk.Gtk3theme.Breeze-Dark
```
