#import "../Template/Lernzettel.typ": *
= LPWAN

== Was ist LPWAN?

#abk("LPWAN") ist ein Oberbegriff für Funktechniken, die speziell für IoT-Geräte entwickelt wurden. Sie übertragen *kleine Datenmengen* über *große Entfernungen* bei *sehr geringem Energieverbrauch*.

#merksatz(title: [Die drei Kerneigenschaften von LPWAN])[
  - *Low Power:* Geräte laufen mit einer Batterie oft 5 bis 10 Jahre.
  - *Wide Area:* Reichweiten von mehreren Kilometern in der Stadt bis über 10 km auf dem Land.
  - *Geringe Datenrate:* Nur wenige Bytes pro Nachricht, z. B. ein Messwert oder ein Status.
]

=== Warum nicht einfach WLAN oder Mobilfunk?

- *WLAN* und *Bluetooth* haben nur eine geringe Reichweite (wenige bis ca. 100 m).
- *Klassischer Mobilfunk* (3G/4G/5G) hat eine hohe Reichweite, verbraucht aber viel Energie und ist für ein paar Bytes am Tag zu teuer.
- LPWAN schließt diese Lücke: weit, sparsam und günstig – dafür langsam.

=== Typische Einsatzgebiete

Smart Metering (Zähler für Strom, Gas, Wasser), Parkplatzsensoren, Füllstandsmessung von Mülltonnen, Umwelt- und Wettersensoren, Ortung von Containern und Paletten, Landwirtschaft (Bodenfeuchte), Rauchmelder.

=== Funktionsweise

- Endgeräte schlafen fast die ganze Zeit und wachen nur zum Senden kurz auf.
- Die Daten gehen per Funk an eine *Basisstation* bzw. ein *Gateway*, von dort über das Internet an einen *Netzwerkserver* und weiter an die Anwendung (Cloud).
- Meist *Sterntopologie*: Alle Geräte funken direkt zur Basisstation, kein Mesh.
- Viele LPWAN-Techniken nutzen *lizenzfreie Frequenzen* (in Europa das 868-MHz-Band). Dort gilt ein *Duty Cycle* von meist 1 %, ein Gerät darf also nur 1 % der Zeit senden.


#abbildung(image("/Assets/Images/lpwan-architektur.svg", width: 100%), titel: [Aufbau eines LPWAN-Netzes]) <abb-lpwan-architektur>

== Sigfox

Sigfox ist eine proprietäre LPWAN-Technik des gleichnamigen französischen Unternehmens (gegründet 2010). Sigfox betreibt das Netz selbst oder über Partner pro Land, Kunden kaufen nur Geräte und ein Abo. Nach der Insolvenz 2022 wurde Sigfox vom Unternehmen *UnaBiz* übernommen und wird als „0G-Netz" weitergeführt.

#stdtable(
  columns: (auto, 1fr),
  header: ([Merkmal], [Sigfox]),
  [Frequenz], [868 MHz (Europa), lizenzfrei],
  [Modulation], [Ultra-Narrow-Band (#abk("UNB")), sehr schmales Funksignal],
  [Datenrate], [ca. 100 bit/s],
  [Nutzdaten], [max. 12 Byte pro Uplink-Nachricht],
  [Nachrichten], [max. 140 Uplinks und 4 Downlinks (je 8 Byte) pro Tag],
  [Reichweite], [ca. 3–10 km in der Stadt, bis ca. 40 km auf dem Land],
  [Netz], [Betreibernetz, kein eigenes Netz möglich],
)

=== Einsatzfelder

- Ortung von Gütern, Containern und Paletten (Logistik)
- Smart Metering und Füllstandsüberwachung
- Alarm- und Statusmeldungen (z. B. Rauchmelder, Türkontakte)
- Überwachung von Maschinen und Infrastruktur mit seltenen Meldungen

=== Netzabdeckung in Deutschland

- Der Netzaufbau in Deutschland begann 2016. Abgedeckt sind vor allem *Ballungsräume*, Städte und wichtige Verkehrswege; im ländlichen Raum gibt es Lücken.
- Da Sigfox ein *Betreibernetz* ist, kann man fehlende Abdeckung nicht selbst durch ein eigenes Gateway schließen.
- Durch die Insolvenz 2022 und die Übernahme durch UnaBiz ist die Zukunft des Netzes unsicherer als bei LoRaWAN oder NB-IoT. Die aktuelle Abdeckung zeigt die Karte des Netzbetreibers.

=== Vor- und Nachteile

#procon(
  pro: (
    [Sehr geringer Energieverbrauch, lange Batterielaufzeit],
    [Große Reichweite],
    [Sehr günstige Module und Abos],
    [Einfache Inbetriebnahme, kein eigenes Netz nötig],
  ),
  con: (
    [Sehr kleine Nutzlast (12 Byte) und wenige Nachrichten pro Tag],
    [Kaum Downlink, keine Firmware-Updates per Funk],
    [Abhängig von einem einzigen Netzbetreiber (Vendor Lock-in)],
    [Lückenhafte Abdeckung, unsichere Zukunft nach Insolvenz],
  ),
)

== LoRaWAN

#abk("LoRaWAN") ist ein offenes Netzwerkprotokoll der *LoRa Alliance*. Es baut auf der Funktechnik *LoRa* (Long Range) der Firma Semtech auf.

- *LoRa* = physikalische Funkschicht (Modulation: Chirp Spread Spectrum), *LoRaWAN* = Netzwerkprotokoll darüber.
- Frequenz: 868 MHz in Europa (lizenzfrei).
- Datenrate: ca. 0,3 bis 50 kbit/s, Nutzlast bis ca. 240 Byte.
- Reichweite: ca. 2–5 km in der Stadt, über 15 km auf dem Land.
- Architektur: Endgeräte → *Gateway* → Netzwerkserver → Anwendungsserver.
- Jeder kann *eigene Gateways* und damit ein *privates Netz* betreiben. Daneben gibt es Community-Netze (*The Things Network*) und Netze von Stadtwerken.
- Verschlüsselung mit AES-128 auf Netzwerk- und Anwendungsebene.
- Geräteklassen: *A* (am sparsamsten, Empfang nur direkt nach dem Senden), *B* (zusätzlich feste Empfangsfenster), *C* (dauerhaft empfangsbereit, höchster Verbrauch).

#procon(
  pro: (
    [Offener Standard, viele Hersteller],
    [Eigenes Netz möglich, unabhängig von Anbietern],
    [Geringer Energieverbrauch, große Reichweite],
    [Bidirektionale Kommunikation],
  ),
  con: (
    [Duty Cycle begrenzt die Sendezeit],
    [Lizenzfreies Band: Störungen durch andere Funker möglich],
    [Eigenes Netz verursacht Aufwand für Aufbau und Betrieb],
    [Geringe Datenrate],
  ),
)

== NB-IoT

#abk("NB-IoT") ist ein LPWAN-Standard der Mobilfunk-Standardisierung #abk("3GPP") (seit 2016, Release 13). Es nutzt das *lizenzierte* Mobilfunkspektrum und wird von Mobilfunkanbietern (in Deutschland u. a. Telekom und Vodafone) über das bestehende LTE- bzw. 5G-Netz betrieben.

- Schmales Frequenzband von 180 kHz, Datenrate bis ca. 250 kbit/s.
- Sehr gute *Gebäudedurchdringung*: funktioniert auch in Kellern (z. B. Zähler).
- Benötigt eine SIM-Karte (bzw. eSIM) und einen Mobilfunkvertrag.
- Stromsparmodi *PSM* (Power Saving Mode) und *eDRX* ermöglichen jahrelangen Batteriebetrieb.
- Lizenziertes Spektrum: keine Störungen durch Fremdfunk, garantierte Servicequalität.
- Verwandte Technik: *LTE-M* (höhere Datenrate, Mobilität und Sprache möglich).

#procon(
  pro: (
    [Hohe Zuverlässigkeit durch lizenziertes Spektrum],
    [Sehr gute Indoor-Abdeckung],
    [Nutzt vorhandene Mobilfunknetze, zukunftssicher (Teil von 5G)],
    [Höhere Datenrate als Sigfox und LoRaWAN],
  ),
  con: (
    [Laufende Kosten für den Mobilfunkvertrag],
    [Abhängig vom Mobilfunkbetreiber, kein eigenes Netz],
    [Etwas höherer Energieverbrauch als Sigfox/LoRaWAN],
    [Wenig geeignet für sich schnell bewegende Geräte],
  ),
)

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr, 1fr),
    header: ([Merkmal], [Sigfox], [LoRaWAN], [NB-IoT]),
    [Spektrum], [lizenzfrei], [lizenzfrei], [lizenziert],
    [Datenrate], [ca. 100 bit/s], [0,3–50 kbit/s], [bis ca. 250 kbit/s],
    [Nutzlast], [12 Byte], [bis ca. 240 Byte], [bis 1600 Byte],
    [Reichweite], [sehr hoch], [hoch], [mittel bis hoch],
    [Eigenes Netz], [nein], [ja], [nein],
    [Kosten], [sehr niedrig], [niedrig], [mittel],
    [Indoor], [mittel], [mittel], [sehr gut],
  ),
  titel: [Vergleich der LPWAN-Techniken],
)

== Vergleich LPWAN vs. Mobilfunk (3G/4G/5G)

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr),
    header: ([Kriterium], [LPWAN], [Mobilfunk (3G/4G/5G)]),
    [Datenrate], [sehr gering (bit/s bis kbit/s)], [hoch bis sehr hoch (Mbit/s bis Gbit/s)],
    [Energieverbrauch], [sehr gering, Batterie hält Jahre], [hoch, Akku muss regelmäßig geladen werden],
    [Reichweite], [sehr hoch, gute Gebäudedurchdringung], [hoch, aber abhängig von dichtem Zellnetz],
    [Latenz], [hoch (Sekunden), oft nicht echtzeitfähig], [gering, bei 5G ca. 1 ms],
    [Kosten pro Gerät], [sehr gering (Modul und Vertrag)], [höher (Modem, Datenvertrag)],
    [Geräte pro Zelle], [sehr viele], [begrenzt (bei 5G mMTC sehr viele)],
    [Typische Anwendung], [Sensorwerte, Zählerstände, Ortung], [Video, Sprache, Echtzeitsteuerung, mobiles Internet],
  ),
  titel: [LPWAN im Vergleich zu klassischem Mobilfunk],
)

#merksatz(title: [Merke])[
  LPWAN wählt man, wenn *wenige Daten selten* und *batteriebetrieben über große Entfernung* übertragen werden sollen. Mobilfunk wählt man, wenn *viele Daten schnell* oder in *Echtzeit* übertragen werden müssen.
]

3G (UMTS) wurde in Deutschland bis 2021 abgeschaltet; neue IoT-Projekte setzen deshalb auf 4G/LTE, LTE-M, NB-IoT oder 5G.
