#import "../Template/Lernzettel.typ": *
= Grundlagen CPS

== Was ist ein cyber-physisches System?

Ein #abk("CPS") verbindet die *physische Welt* (Maschinen, Gebäude, Fahrzeuge, Menschen) mit der *digitalen Welt* (Software, Datenverarbeitung, Netzwerke). Sensoren erfassen Zustände der realen Welt, eingebettete Rechner verarbeiten die Daten und kommunizieren über Netzwerke, Aktoren wirken wieder auf die reale Welt zurück. So entsteht ein geschlossener Regelkreis.

#merksatz(title: [Definition CPS])[
  Ein cyber-physisches System ist ein Verbund aus mechanischen bzw. elektronischen Komponenten (physisch) und Software (cyber), der über ein Netzwerk – meist das Internet – kommuniziert, Daten in Echtzeit verarbeitet und selbstständig auf seine Umgebung reagiert.
]

=== Bestandteile

#stdtable(
  columns: (auto, 1fr, 1fr),
  header: ([Baustein], [Aufgabe], [Beispiele]),
  [Sensoren], [Erfassen physikalische Größen und wandeln sie in elektrische Signale um], [Temperatur, Druck, Licht, Kamera, Beschleunigung],
  [Eingebettetes System], [Verarbeitet die Messwerte, trifft Entscheidungen], [Mikrocontroller, #abk("SBC"), #abk("SPS")],
  [Kommunikation], [Vernetzt Systeme untereinander und mit der Cloud], [WLAN, Ethernet, 5G, LPWAN, Bluetooth],
  [Aktoren], [Setzen digitale Befehle in physische Aktionen um], [Motor, Ventil, Relais, Lautsprecher, Display],
  [Dienste / Cloud], [Speichern, auswerten, visualisieren, steuern], [Dashboards, Datenanalyse, KI-Modelle],
)

=== Grundprinzip

#process(
  [*Erfassen:* Sensoren messen den Zustand der Umgebung.],
  [*Verarbeiten:* Das eingebettete System wertet die Daten aus (lokal oder in der Cloud).],
  [*Kommunizieren:* Daten werden mit anderen Systemen, Menschen oder der Cloud ausgetauscht.],
  [*Handeln:* Aktoren greifen in die physische Welt ein – der Kreislauf beginnt von vorn.],
)


#abbildung(image("/Assets/Images/cps-regelkreis.svg", width: 85%), titel: [Grundprinzip eines cyber-physischen Systems]) <abb-cps-regelkreis>

=== Typische Merkmale

- *Vernetzung:* Systeme kommunizieren untereinander (Machine-to-Machine, #abk("M2M")).
- *Echtzeitfähigkeit:* Reaktion innerhalb fest definierter Zeitgrenzen.
- *Autonomie:* Systeme treffen in gewissem Rahmen eigene Entscheidungen.
- *Adaptivität:* Anpassung an veränderte Umgebungsbedingungen.
- *Verteiltheit:* Viele Komponenten an verschiedenen Orten arbeiten zusammen.
- *Mensch-Maschine-Interaktion:* Menschen überwachen und steuern über Schnittstellen.

== Abgrenzung: Eingebettetes System, IoT, CPS, CPPS, IIoT

#stdtable(
  columns: (auto, 1fr),
  header: ([Begriff], [Bedeutung]),
  [Eingebettetes System], [Rechner, der in ein technisches Gerät integriert ist und dort eine feste Aufgabe erfüllt (z. B. Steuerung einer Waschmaschine). Nicht zwingend vernetzt.],
  [#abk("IoT")], [Vernetzung von Alltagsgegenständen und Geräten über das Internet, damit sie Daten austauschen. Fokus liegt auf der *Vernetzung*.],
  [CPS], [Eingebettetes System + Vernetzung + Rückwirkung auf die physische Welt. Fokus liegt auf dem *Zusammenspiel* von realer und digitaler Welt (Regelkreis).],
  [#abk("CPPS")], [Cyber-physisches *Produktionssystem*: CPS in der Fertigung. Maschinen, Werkstücke und Lager kommunizieren miteinander und organisieren die Produktion teilweise selbst (Kern von Industrie 4.0).],
  [#abk("IIoT")], [Industrielles Internet der Dinge: IoT-Technik in der Industrie. Fokus auf Datenerfassung und -analyse von Maschinen und Anlagen (z. B. Predictive Maintenance), hohe Anforderungen an Zuverlässigkeit und Sicherheit.],
)

#infobox(title: [Unterschied CPPS und IIoT])[
  Beide Begriffe beschreiben die Digitalisierung der Industrie und überschneiden sich stark.
  - *CPPS* betont das *System*: Physische Produktionsanlage und digitale Steuerung bilden eine Einheit, die sich selbst organisiert und regelt.
  - *IIoT* betont die *Vernetzung und Daten*: Maschinen werden ans Netz angebunden, Daten werden gesammelt, in der Cloud ausgewertet und für Optimierungen genutzt.

  Vereinfacht: IIoT ist die Kommunikationsinfrastruktur, CPPS ist das Produktionssystem, das darauf aufbaut.
]

#merksatz(title: [Merkhilfe])[
  Eingebettetes System #sym.subset CPS. \
  IoT = Vernetzung von Dingen, CPS = vernetzte Dinge, die die physische Welt steuern. \
  CPPS und IIoT sind die Industrie-Varianten.
]

== Industrielle Revolutionen (Industrie 1.0 bis 4.0)

#stdtable(
  columns: (auto, auto, 1fr, 1fr),
  header: ([Stufe], [Zeit], [Kennzeichen], [Schlüsseltechnologie]),
  [Industrie 1.0], [ab ca. 1780], [Mechanisierung der Produktion], [Dampfmaschine, mechanischer Webstuhl],
  [Industrie 2.0], [ab ca. 1870], [Massenproduktion und Arbeitsteilung], [Elektrizität, Fließband (Ford, 1913)],
  [Industrie 3.0], [ab ca. 1970], [Automatisierung der Produktion], [Elektronik, IT, #abk("SPS"), Industrieroboter],
  [Industrie 4.0], [ab ca. 2011], [Vernetzte, intelligente Produktion], [CPS/CPPS, IoT, Cloud, KI, Big Data],
)


#abbildung(image("/Assets/Images/industrielle-revolutionen.svg", width: 100%), titel: [Die vier industriellen Revolutionen]) <abb-industrielle-revolutionen>

#infobox(title: [Industrie 4.0])[
  Der Begriff wurde 2011 auf der Hannover Messe geprägt und ist ein Zukunftsprojekt der deutschen Bundesregierung. Ziel ist die *Smart Factory*: Maschinen, Produkte und Menschen sind vernetzt, Produktionsprozesse organisieren sich weitgehend selbst, Produkte lassen sich bis zur *Losgröße 1* individuell und trotzdem wirtschaftlich fertigen.
]

== Automatisierungspyramide

Die Automatisierungspyramide teilt die Informationsverarbeitung in einem Unternehmen in Ebenen ein. Nach unten nehmen die *Echtzeitanforderungen* zu, nach oben die *Datenmenge pro Vorgang* und die *Zeithorizonte* (von Millisekunden bis Monate).

#stdtable(
  columns: (auto, auto, 1fr, auto),
  header: ([Ebene], [Name], [Aufgabe / Systeme], [Zeitbereich]),
  [5], [Unternehmensebene], [Planung von Aufträgen, Personal, Finanzen – #abk("ERP") (z. B. SAP)], [Wochen bis Monate],
  [4], [Betriebsleitebene], [Steuerung und Überwachung der Produktion, Feinplanung, Qualität – #abk("MES")], [Stunden bis Tage],
  [3], [Prozessleitebene], [Bedienen und Beobachten der Anlage, Visualisierung – #abk("SCADA"), Leitstand], [Sekunden bis Minuten],
  [2], [Steuerungsebene], [Steuerung und Regelung der Maschinen – SPS, Industrie-PC], [Millisekunden],
  [1], [Feldebene], [Ein-/Ausgabe zum Prozess über Feldbusse], [Millisekunden],
  [0], [Prozessebene], [Sensoren und Aktoren direkt am Prozess], [Echtzeit],
)


#abbildung(image("/Assets/Images/automatisierungspyramide.svg", width: 100%), titel: [Automatisierungspyramide]) <abb-automatisierungspyramide>

#infobox(title: [Wandel durch Industrie 4.0])[
  Klassisch läuft die Kommunikation streng hierarchisch von Ebene zu Ebene. Mit CPS wird die starre Pyramide zunehmend *aufgelöst* und zu einem *vernetzten Modell*. Jede Komponente – vom Sensor bis zum ERP-System – kann direkt mit jeder anderen kommunizieren (z. B. über OPC UA oder MQTT). Daten aus der Feldebene stehen so ohne Umwege in der Cloud zur Verfügung.
]

*Bewertung der klassischen Pyramide:*

#procon(
  pro: (
    [Klare Struktur und Zuständigkeiten],
    [Bewährt, stabil, gut beherrschbar],
    [Trennung der Netze erhöht die Sicherheit],
  ),
  con: (
    [Starre Hierarchie, Daten müssen jede Ebene durchlaufen],
    [Viele Schnittstellen und Medienbrüche],
    [Schlecht geeignet für flexible, vernetzte Produktion],
  ),
)
