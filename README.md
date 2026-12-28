# autoupsh

Für Catsostv am besten das untere verwenden wget:

!!!!!!!!!!!!!!!!!

```sh
sudo pacman -S --needed pacman-contrib
```

!!!!!!!!!!!!!!!!

install.sh:

Das Installationsskript prüft und installiert automatisch pacman-contrib für die Cache-Bereinigung (paccache), erkennt sowohl pacman-auto-update.sh als auch pacman-auto-update im selben Ordner, setzt die nötigen Ausführungsrechte (chmod +x) und richtet den systemd-Dienst sauber mit Type=simple und automatischem Neustart bei Fehlern ein.

Das Skript führt täglich zur eingestellten Uhrzeit (TARGET_TIME="20:00") ein System-Update mit pacman -Syyu --noconfirm durch, protokolliert alle Vorgänge in /var/log/pacman-auto-update.log (automatisch gekürzt auf 1.000 Zeilen), bereinigt anschließend den Paketcache über paccache und startet das System automatisch neu, sobald ein Kernel-Update erkannt wurde.

Uhrzeit kann natürlich angepasst werden !

Installation ausführen

Lege beide heruntergeladenen Dateien (install.sh und pacman-auto-update.sh) in denselben Ordner und führe dort folgende Befehle aus:

```sh
chmod +x install.sh
sudo ./install.sh
```

!!!!!!!!!!!!!!!!

Für Catsostv am besten das verwenden:

```sh
sudo pacman -S --needed pacman-contrib
```

```sh
cd ..
```

```sh
cd ..
```

```sh
sudo wget https://github.com/user-attachments/files/36916521/pacman-auto-update.sh && sudo wget https://github.com/user-attachments/files/36916498/install.sh && sudo chmod +x install.sh && sudo ./install.sh
```

!!!!!!!!!!!!!!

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
