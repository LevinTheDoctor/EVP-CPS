#import "../Template/Lernzettel.typ": *
= Einflussfaktoren & Nachhaltigkeit

== Treiber der IoT-Entwicklung

Dass CPS und IoT heute überall eingesetzt werden, liegt vor allem an drei technischen Entwicklungen, die sich gegenseitig verstärken.

=== Rechenleistung steigt

- Nach dem *Mooreschen Gesetz* verdoppelt sich die Zahl der Transistoren auf einem Chip etwa alle zwei Jahre.
- Kleine und sparsame Prozessoren (Mikrocontroller, SBC) sind heute so leistungsfähig wie früher ganze PCs.
- Datenverarbeitung ist dadurch direkt am Gerät möglich (*Edge Computing*), sogar KI-Auswertungen per #abk("NPU").
- Gleichzeitig steht in der *Cloud* nahezu unbegrenzte Rechen- und Speicherkapazität bereit.

=== Konnektivität wird flächendeckender

- Mobilfunk (4G/LTE, 5G) und WLAN sind fast überall verfügbar.
- Spezielle IoT-Funktechniken (LPWAN wie LoRaWAN, NB-IoT) erreichen auch abgelegene Orte und Keller.
- *IPv6* stellt genug Adressen bereit, damit jedes Gerät eine eigene IP-Adresse erhalten kann.
- Datenübertragung wird immer günstiger.

=== Kosten und Größe der Hardware sinken

- Sensoren, Funkmodule und Mikrocontroller kosten oft nur noch wenige Euro oder Cent.
- Bauteile werden immer kleiner und stromsparender, Geräte laufen jahrelang mit einer Batterie.
- Dadurch lohnt sich die Vernetzung auch für einfache Alltagsgegenstände.

#merksatz(title: [Treiber auf einen Blick])[
  Mehr Rechenleistung + bessere Vernetzung + günstigere, kleinere Hardware = IoT und CPS werden für fast jeden Anwendungsfall wirtschaftlich.
]

== Entwicklung der IoT-Geräte (2015 bis 2025)

Die Zahl der vernetzten IoT-Geräte ist im letzten Jahrzehnt stark gestiegen. Je nach Quelle und Zählweise (mit oder ohne Smartphones/PCs) unterscheiden sich die Zahlen deutlich.

#stdtable(
  columns: (auto, 1fr),
  header: ([Jahr], [Vernetzte IoT-Geräte weltweit (ca.)]),
  [2015], [rund 3,6 Mrd.],
  [2020], [rund 11 Mrd.],
  [2023], [rund 16,6 Mrd.],
  [2025], [rund 21 Mrd. (Prognose)],
)

#warnbox(title: [Prognosen vs. Realität])[
  Ältere Prognosen (z. B. von Statista aus dem Jahr 2016) gingen für 2025 von über *75 Mrd.* Geräten aus. Diese Werte haben sich nicht bestätigt; aktuelle Zählungen (z. B. IoT Analytics) liegen bei rund 20 Mrd. Der Trend bleibt aber eindeutig: Die Zahl wächst jedes Jahr deutlich, bei manchen Quellen um etwa 10 bis 15 Prozent jährlich.
]

== Rebound-Effekt (Definition + Beispiel)

#merksatz(title: [Rebound-Effekt])[
  Der Rebound-Effekt beschreibt, dass Einsparungen durch eine effizientere Technik ganz oder teilweise wieder aufgehoben werden, weil die Technik dadurch *häufiger oder intensiver genutzt* wird. Übersteigt der Mehrverbrauch die Einsparung, spricht man von *Backfire*.
]

#stdtable(
  columns: (auto, 1fr),
  header: ([Art], [Erklärung]),
  [Direkter Rebound], [Das effizientere Produkt selbst wird mehr genutzt (sparsames Auto → mehr Kilometer).],
  [Indirekter Rebound], [Das eingesparte Geld wird für andere energieintensive Dinge ausgegeben (gesparte Stromkosten → Flugreise).],
  [Gesamtwirtschaftlich], [Effizienz senkt Preise, wodurch die Nachfrage im ganzen Markt steigt.],
)

#beispiel(title: [Rebound-Effekt bei IoT])[
  - *Smart Home:* Smarte Thermostate sparen Heizenergie. Gleichzeitig laufen dutzende vernetzte Geräte rund um die Uhr im Standby, Router, Hubs und Cloud-Server verbrauchen dauerhaft Strom.
  - *LED-Beleuchtung:* LEDs brauchen viel weniger Strom als Glühbirnen. Deshalb werden mehr Lampen installiert und länger eingeschaltet gelassen (z. B. Gartenbeleuchtung).
  - *Streaming und Cloud:* Effizientere Rechenzentren machen Dienste billiger, dadurch steigt die Nutzung und der Gesamtverbrauch wächst.
]

=== Nachhaltigkeit von CPS

#procon(
  pro: (
    [Effizientere Prozesse (Energie, Material, Wasser)],
    [Bedarfsgerechte Steuerung, z. B. Heizen nur bei Anwesenheit],
    [Predictive Maintenance verlängert die Lebensdauer von Maschinen],
    [Weniger Wege durch Fernüberwachung],
  ),
  con: (
    [Herstellung der Geräte verbraucht Rohstoffe (seltene Erden)],
    [Elektroschrott durch kurze Lebenszyklen und fehlende Updates],
    [Dauerhafter Stromverbrauch von Geräten, Netzen und Rechenzentren],
    [Rebound-Effekt hebt Einsparungen teilweise wieder auf],
  ),
)

== 5G und digitale Transformation

*5G* ist die fünfte Mobilfunkgeneration und ein wichtiger Wegbereiter für CPS und Industrie 4.0. 5G deckt drei Einsatzszenarien ab:

#stdtable(
  columns: (auto, 1fr, 1fr),
  header: ([Szenario], [Eigenschaft], [Anwendung]),
  [#abk("eMBB")], [Sehr hohe Datenraten (bis 10 Gbit/s)], [Video-Streaming, AR/VR],
  [#abk("URLLC")], [Sehr geringe Latenz (ca. 1 ms) und hohe Zuverlässigkeit], [Autonomes Fahren, Robotersteuerung, Telemedizin],
  [#abk("mMTC")], [Sehr viele Geräte pro Fläche (bis ca. 1 Mio. pro km²)], [Massen-IoT, Smart City, Sensornetze],
)

- *Campusnetze:* Unternehmen können eigene, private 5G-Netze auf ihrem Gelände betreiben (in Deutschland über Frequenzen im Bereich 3,7–3,8 GHz).
- *Network Slicing:* Ein physisches Netz wird in mehrere virtuelle Netze mit unterschiedlicher Qualität aufgeteilt.
- *Digitale Transformation* bedeutet den grundlegenden Wandel von Geschäftsprozessen und Geschäftsmodellen durch digitale Technik, z. B. vom Verkauf einer Maschine hin zu „Maschine als Dienstleistung" mit Abrechnung nach Nutzung.

== Herausforderungen (Konnektivität, Sicherheit, Servicequalität)

#stdtable(
  columns: (auto, 1fr),
  header: ([Herausforderung], [Beschreibung]),
  [Konnektivität], [Lückenhafte Netzabdeckung (Funklöcher, Keller, ländliche Gebiete), viele unterschiedliche Standards und Protokolle, fehlende Interoperabilität zwischen Herstellern, Energiebedarf der Funkmodule.],
  [Sicherheit], [Jedes vernetzte Gerät ist ein möglicher Angriffspunkt. Probleme: Standardpasswörter, fehlende Updates, unverschlüsselte Kommunikation, Botnetze (z. B. Mirai). Dazu kommen Datenschutz (#abk("DSGVO")) und Schutz kritischer Infrastrukturen.],
  [Servicequalität], [Verfügbarkeit, Zuverlässigkeit und geringe Latenz müssen garantiert sein (#abk("QoS")). Ausfälle können in der Produktion oder Medizin schwere Folgen haben. Abhängigkeit von Cloud-Anbietern und langfristige Wartung der Geräte.],
)

#warnbox(title: [Security by Design])[
  Sicherheit muss schon bei der Entwicklung eingeplant werden: Verschlüsselung, individuelle Passwörter, regelmäßige Updates (auch über Funk, *OTA*), Netzsegmentierung und Rechtevergabe nach dem Minimalprinzip.
]
