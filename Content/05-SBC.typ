#import "../Template/Lernzettel.typ": *
= Single Board Computer (SBC)

== Definition & Merkmale

#merksatz(title: [Definition SBC])[
  Ein Single Board Computer ist ein *vollständiger Computer auf einer einzigen Platine*. Prozessor, Arbeitsspeicher, Schnittstellen und meist auch Grafik und Netzwerk sind auf einem Board vereint. Ein SBC läuft mit einem *vollwertigen Betriebssystem* (meist Linux).
]

=== Typische Merkmale

- *System on a Chip* (#abk("SoC")): CPU, GPU und oft eine #abk("NPU") für KI in einem Chip, meist ARM-Architektur.
- Arbeitsspeicher fest verlötet (typisch 2 bis 32 GB).
- Speicher über microSD-Karte, eMMC oder M.2-SSD (NVMe).
- Anschlüsse wie bei einem PC: USB, HDMI, Ethernet, oft WLAN und Bluetooth.
- *GPIO-Pins* (General Purpose Input/Output) zum Anschluss von Sensoren und Aktoren, dazu Busse wie I²C, SPI und UART.
- Klein, günstig und stromsparend (ca. 5 bis 25 W).
- Bekanntester Vertreter: *Raspberry Pi*.

#procon(
  pro: (
    [Vollwertiges Betriebssystem, viele Programmiersprachen und Bibliotheken],
    [Hohe Rechenleistung, Multitasking, Netzwerk und Grafik],
    [Klein und günstig im Vergleich zum PC],
    [GPIO für direkte Hardwareanbindung],
  ),
  con: (
    [Keine harte Echtzeit (Betriebssystem verzögert)],
    [Höherer Stromverbrauch als ein Mikrocontroller],
    [Längere Bootzeit, Dateisystem kann bei Stromausfall beschädigt werden],
    [Pflegeaufwand: Updates und Sicherheit des Betriebssystems],
  ),
)

== Vergleich (Orange Pi 5, Radxa ROCK 5B, Jetson Orin Nano)

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr, 1fr),
    header: ([Merkmal], [Orange Pi 5], [Radxa ROCK 5B], [NVIDIA Jetson Orin Nano]),
    [SoC], [Rockchip RK3588S], [Rockchip RK3588], [NVIDIA Orin],
    [CPU], [8 Kerne: 4× Cortex-A76 (2,4 GHz) + 4× Cortex-A55], [8 Kerne: 4× Cortex-A76 (2,4 GHz) + 4× Cortex-A55], [6 Kerne Cortex-A78AE],
    [GPU], [Mali-G610], [Mali-G610], [Ampere-GPU mit 1024 CUDA-Kernen],
    [KI-Leistung], [NPU mit 6 TOPS], [NPU mit 6 TOPS], [40 TOPS, als „Super"-Variante bis 67 TOPS],
    [RAM], [4 bis 32 GB LPDDR4X], [4 bis 32 GB LPDDR4X], [8 GB LPDDR5],
    [Speicher], [microSD, M.2 NVMe], [microSD, eMMC, M.2 NVMe (PCIe 3.0 x4)], [microSD, M.2 NVMe],
    [Netzwerk], [1 Gbit/s Ethernet], [2,5 Gbit/s Ethernet], [1 Gbit/s Ethernet, WLAN],
    [Besonderheit], [Sehr gutes Preis-Leistungs-Verhältnis, kompakt], [Mehr Schnittstellen, HDMI-Eingang, schnelleres Netzwerk], [Für KI und Computer Vision optimiert, CUDA-Ökosystem],
    [Leistungsaufnahme], [ca. 5–15 W], [ca. 5–15 W], [ca. 7–25 W],
    [Preis (ca.)], [günstig (ab ca. 100 €)], [mittel (ab ca. 150 €)], [hoch (ca. 250–300 €)],
  ),
  titel: [Vergleich ausgewählter Single Board Computer],
)

#infobox(title: [Kurz zusammengefasst])[
  - *Orange Pi 5:* günstiger, leistungsstarker Allrounder, z. B. für Heimserver und Mediacenter.
  - *Radxa ROCK 5B:* gleiche CPU-Leistung, aber mehr und schnellere Schnittstellen – gut für NAS, Router und Edge-Server.
  - *Jetson Orin Nano:* deutlich stärkste KI-Leistung – erste Wahl für Bilderkennung, Robotik und autonome Systeme.
]

== Typische Einsatzbereiche

- *Edge Computing und IoT-Gateways:* Sammeln Daten von vielen Sensoren, werten sie vor Ort aus und leiten sie an die Cloud weiter.
- *KI und Computer Vision:* Objekterkennung mit Kameras, z. B. Qualitätskontrolle in der Produktion (vor allem Jetson).
- *Robotik:* Steuerung von Robotern und autonomen Fahrzeugen, oft mit #abk("ROS").
- *Heimserver:* Smart-Home-Zentrale (z. B. Home Assistant), NAS, Mediaserver, Werbeblocker (Pi-hole), VPN.
- *Digital Signage:* Anzeigetafeln und Infobildschirme.
- *Bildung und Prototyping:* Lernen von Linux, Programmierung und Elektronik.
- *Industrie:* Visualisierung, Datenerfassung und Retrofitting von Bestandsanlagen.
