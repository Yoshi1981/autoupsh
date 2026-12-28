# autoupsh

```sh
sudo pacman -S --needed pacman-contrib
```

!!!!!!!!!!!!!!!!

install.sh:

Das Installationsskript prüft und installiert automatisch pacman-contrib für die Cache-Bereinigung (paccache), erkennt sowohl pacman-auto-update.sh als auch pacman-auto-update im selben Ordner, setzt die nötigen Ausführungsrechte (chmod +x) und richtet den systemd-Dienst sauber mit Type=simple und automatischem Neustart bei Fehlern ein.

Installation ausführen

Lege beide heruntergeladenen Dateien (install.sh und pacman-auto-update.sh) in denselben Ordner und führe dort folgende Befehle aus:

```sh
chmod +x install.sh
sudo ./install.sh
```

!!!!!!!!!!!!!!!!

Letzte Einträge prüfen:

```sh
cat /var/log/pacman-auto-update.log
```

oder:

Live mitverfolgen (während ein Update läuft):

```sh
tail -f /var/log/pacman-auto-update.log
```
!!!!!!!!!!!!!!!
