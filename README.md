# autoupsh

!!!!!!!!!!!!!

pacman-auto-update.sh:

Das Skript führt täglich zur eingestellten Uhrzeit (TARGET_TIME="03:00") ein System-Update mit pacman -Syyu --noconfirm durch, protokolliert alle Vorgänge in /var/log/pacman-auto-update.log (automatisch gekürzt auf 1.000 Zeilen), bereinigt anschließend den Paketcache über paccache und startet das System automatisch neu, sobald ein Kernel-Update erkannt wurde.

Installation auf deinem System

Da deine ursprüngliche install.sh die Datei ohne Endung unter dem Namen pacman-auto-update erwartet, kannst du das heruntergeladene Skript direkt mit diesen Befehlen installieren:

```sh
chmod +x pacman-auto-update.sh
sudo cp pacman-auto-update.sh /usr/bin/pacman-auto-update
sudo systemctl restart pacman-auto-update.service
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

Finish ! 
