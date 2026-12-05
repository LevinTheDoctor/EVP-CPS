#import "../Template/Lernzettel.typ": *
= Anwendungsfelder von CPS

== Überblick (Smart Home, Factory, City, Health, Landwirtschaft, Handel)

#stdtable(
  columns: (auto, 1fr, 1fr),
  header: ([Bereich], [Beispiele], [Nutzen]),
  [Smart Home], [Smarte Heizungsthermostate, Licht, Rollläden, Türklingel mit Kamera, Rauchmelder, Saugroboter], [Komfort, Energieeinsparung, Sicherheit],
  [Smart Factory], [Vernetzte Maschinen, fahrerlose Transportsysteme, Predictive Maintenance, digitaler Zwilling, kollaborierende Roboter], [Flexible Produktion bis Losgröße 1, weniger Ausfälle, höhere Qualität],
  [Smart City], [Intelligente Ampeln, Parkplatzsensoren, Straßenbeleuchtung nach Bedarf, Füllstand von Mülltonnen, Luftqualitätsmessung], [Weniger Verkehr und Emissionen, effiziente Verwaltung],
  [Smart Health], [Fitness-Tracker, Smartwatch mit EKG, Fernüberwachung von Patienten, Insulinpumpen, Herzschrittmacher], [Frühe Erkennung, Pflege zu Hause, Entlastung von Kliniken],
  [Smart Farming], [Bodenfeuchtesensoren, automatische Bewässerung, GPS-gesteuerte Traktoren, Drohnen, Tierüberwachung], [Weniger Wasser, Dünger und Pflanzenschutzmittel, höherer Ertrag],
  [Smart Retail (Handel)], [Elektronische Preisschilder, kassenlose Geschäfte, RFID-Lagerverwaltung, Kühlkettenüberwachung], [Aktuelle Preise, weniger Personalaufwand, transparente Lieferkette],
  [Mobilität und Logistik], [Autonomes Fahren, Car-to-X-Kommunikation, Sendungsverfolgung, Flottenmanagement], [Sicherheit, effiziente Routen],
  [Energie], [Smart Grid, Smart Meter, Steuerung von Wallboxen und Photovoltaik], [Netzstabilität, Integration erneuerbarer Energien],
)

== Schema: Sensor → Verarbeitung/Vernetzung → Aktor

Jedes CPS lässt sich nach demselben Grundmuster beschreiben:

#process(
  [*Sensor (Eingabe):* erfasst eine physikalische Größe, z. B. Temperatur, Bewegung, Licht, Druck.],
  [*Verarbeitung:* ein Mikrocontroller, SBC oder eine SPS wertet die Daten aus und entscheidet anhand von Regeln oder Modellen.],
  [*Vernetzung:* Daten werden über ein Netzwerk (WLAN, LPWAN, 5G, Ethernet) an andere Geräte, die Cloud oder eine App übertragen.],
  [*Aktor (Ausgabe):* setzt die Entscheidung physisch um, z. B. Ventil öffnen, Motor starten, Licht schalten, Benachrichtigung anzeigen.],
)

#beispiel(title: [Smarte Heizung])[
  Temperatursensor misst 18 °C → Thermostat vergleicht mit Sollwert 21 °C → Meldung an die App, Abgleich mit Kalender und Wetterdaten → Stellmotor öffnet das Heizungsventil.
]

== Eigenes Beispiel (UniFi-Türklingel)

Die *UniFi Protect Türklingel* (G4 Doorbell) von Ubiquiti ist ein CPS aus dem Smart-Home-Bereich.

#stdtable(
  columns: (auto, 1fr),
  header: ([Baustein], [Umsetzung]),
  [Sensoren], [Klingeltaster, Kamera, Bewegungssensor (PIR), Mikrofon],
  [Verarbeitung], [Eingebetteter Prozessor in der Klingel (Bewegungs- und Personenerkennung), Auswertung und Speicherung der Videos auf dem lokalen UniFi-Controller (z. B. UniFi Dream Machine oder Cloud Key)],
  [Vernetzung], [WLAN bzw. #abk("PoE") ins Heimnetz, Fernzugriff per App über das Internet],
  [Aktoren], [Gong im Haus, Push-Benachrichtigung auf dem Smartphone, Lautsprecher und Display an der Klingel für Gegensprechen und Nachrichten, optional Türöffner],
)

#process(
  [Besucher drückt den Klingeltaster oder der Bewegungssensor erkennt eine Person.],
  [Die Klingel startet die Videoaufnahme und erkennt, ob es sich um eine Person oder ein Paket handelt.],
  [Das Ereignis wird an den UniFi-Controller und per Internet an die App gesendet.],
  [Gong ertönt, das Smartphone zeigt das Livebild, der Bewohner kann sprechen oder die Tür öffnen.],
)

== Retrofitting

=== Definition

#merksatz(title: [Retrofitting])[
  Retrofitting bedeutet die *Nachrüstung bestehender Maschinen und Anlagen* mit moderner Technik (Sensoren, Steuerungen, Kommunikationsmodulen), um sie in vernetzte Systeme einzubinden – ohne die Anlage komplett zu ersetzen.
]

- Viele Maschinen in der Industrie laufen 20 bis 30 Jahre und mehr. Sie sind mechanisch noch gut, aber nicht vernetzt.
- Durch Nachrüsten werden sie „Industrie-4.0-fähig" (*Brownfield*), anstatt eine komplett neue Fabrik zu bauen (*Greenfield*).
- Typisches Vorgehen: Ist-Zustand analysieren → Ziel festlegen (welche Daten?) → Sensoren und Gateway nachrüsten → Daten an MES oder Cloud anbinden → auswerten und optimieren.

#procon(
  pro: (
    [Deutlich günstiger als eine Neuanschaffung],
    [Lebensdauer bestehender Maschinen wird verlängert (Nachhaltigkeit)],
    [Schneller umsetzbar, bekannte Anlagen bleiben erhalten],
    [Schrittweise Digitalisierung möglich],
  ),
  con: (
    [Alte Steuerungen haben oft keine passenden Schnittstellen],
    [Fehlende Dokumentation der Altanlage],
    [Neue Sicherheitslücken durch Vernetzung alter Systeme],
    [Nicht jede Funktion einer neuen Anlage nachrüstbar],
  ),
)

=== Beispiele nach Branche

#stdtable(
  columns: (auto, 1fr),
  header: ([Branche], [Beispiel für Retrofitting]),
  [Industrie / Produktion], [Alte Drehmaschine erhält Vibrations- und Stromsensoren sowie ein IoT-Gateway, um Verschleiß zu erkennen (Predictive Maintenance) und Laufzeiten zu erfassen.],
  [Gebäude / Smart Home], [Klassische Heizkörperthermostate werden durch smarte Thermostate ersetzt, Lichtschalter durch Funkaktoren, eine alte Klingel durch eine Video-Türklingel.],
  [Energie], [Analoge Strom- und Gaszähler erhalten einen Aufsatz, der den Zählerstand optisch ausliest und per Funk überträgt.],
  [Landwirtschaft], [Ältere Traktoren werden mit GPS-Lenksystemen und Sensoren für präzises Ausbringen von Dünger nachgerüstet.],
  [Logistik], [Bestehende Container und Paletten erhalten GPS- bzw. LPWAN-Tracker zur Ortung und Temperaturüberwachung.],
  [Verkehr / Stadt], [Vorhandene Straßenlaternen bekommen Bewegungssensoren und Funkmodule für bedarfsgerechtes Licht.],
)
