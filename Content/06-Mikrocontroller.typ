#import "../Template/Lernzettel.typ": *
= Mikrocontroller

== Definition & Merkmale

#merksatz(title: [Definition Mikrocontroller])[
  Ein Mikrocontroller (#abk("MCU")) ist ein *Ein-Chip-Computer*: Prozessorkern, Arbeitsspeicher (RAM), Programmspeicher (Flash) und Ein-/Ausgabe-Schnittstellen sitzen auf einem einzigen Chip. Er führt *ein einzelnes Programm* direkt auf der Hardware aus – ohne Betriebssystem oder mit einem kleinen Echtzeitbetriebssystem (#abk("RTOS")).
]

=== Typische Merkmale

- Geringe Taktfrequenz (wenige MHz bis ca. 600 MHz) und wenig Speicher (KB bis wenige MB).
- Sehr *geringer Stromverbrauch* (Milliwatt, im Schlafmodus Mikrowatt), batteriebetrieben jahrelang einsetzbar.
- *Echtzeitfähig:* Reaktion auf Ereignisse über Interrupts in Mikrosekunden.
- Programm startet sofort nach dem Einschalten.
- Viele Peripherie-Funktionen integriert: GPIO, #abk("ADC"), PWM, Timer, I²C, SPI, UART.
- Programmierung meist in C/C++ (z. B. Arduino-IDE) oder MicroPython.
- Sehr günstig (Chips ab wenigen Cent, Boards ab wenigen Euro).

== Vergleich (Arduino Mega, micro:bit V2, Teensy)

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr, 1fr),
    header: ([Merkmal], [Arduino Mega 2560], [BBC micro:bit V2], [Teensy 4.1]),
    [Mikrocontroller], [ATmega2560 (8 Bit, AVR)], [nRF52833 (32 Bit, ARM Cortex-M4)], [i.MX RT1062 (32 Bit, ARM Cortex-M7)],
    [Takt], [16 MHz], [64 MHz], [600 MHz],
    [Flash], [256 KB], [512 KB], [8 MB],
    [RAM], [8 KB], [128 KB], [1 MB],
    [Ein-/Ausgänge], [54 digitale I/O (15 PWM), 16 analoge Eingänge], [25 Pins am Platinenrand], [55 digitale I/O, 18 analoge Eingänge],
    [Funk / Netzwerk], [keins], [Bluetooth Low Energy, Funk], [Ethernet (nachrüstbar), kein Funk],
    [Onboard], [–], [5×5-LED-Matrix, Taster, Beschleunigungssensor, Kompass, Mikrofon, Lautsprecher], [microSD-Slot, USB-Host],
    [Programmierung], [Arduino (C/C++)], [MakeCode (Blöcke), MicroPython], [Arduino (C/C++)],
    [Einsatz], [Projekte mit vielen Pins, 3D-Drucker], [Schule und Einstieg], [Rechenintensive Echtzeitaufgaben, Audio],
  ),
  titel: [Vergleich ausgewählter Mikrocontroller-Boards],
)

== Typische Einsatzbereiche

- *Haushaltsgeräte:* Waschmaschine, Mikrowelle, Fernbedienung.
- *Sensorknoten im IoT:* Messen und per Funk (z. B. LoRaWAN) senden, batteriebetrieben.
- *Automobil:* Steuergeräte (Airbag, ABS, Motorsteuerung) – ein Auto enthält oft über 50 Mikrocontroller.
- *Motor- und Robotersteuerung:* Schrittmotoren, Servos, 3D-Drucker, Drohnen.
- *Medizintechnik:* Blutzuckermessgerät, Fitness-Tracker.
- *Bildung und Prototyping:* Arduino und micro:bit.

== SBC vs. Mikrocontroller (Betriebssystem, Leistung, Strom, Echtzeit, Preis)

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr),
    header: ([Kriterium], [Single Board Computer], [Mikrocontroller]),
    [Betriebssystem], [Vollwertiges OS (meist Linux)], [Kein OS (Bare Metal) oder kleines RTOS],
    [Leistung], [Hoch: mehrere GHz, mehrere Kerne, GB RAM], [Gering: MHz-Bereich, KB RAM],
    [Stromverbrauch], [Hoch (ca. 5–25 W)], [Sehr gering (mW, im Schlafmodus µW)],
    [Echtzeit], [Keine harte Echtzeit], [Harte Echtzeit möglich],
    [Startzeit], [Sekunden bis Minuten], [Sofort (Millisekunden)],
    [Programmierung], [Viele Sprachen (Python, Java, C\#…), Multitasking], [Meist C/C++ oder MicroPython, ein Programm],
    [Schnittstellen], [USB, HDMI, Ethernet, WLAN, GPIO], [GPIO, ADC, PWM, I²C, SPI, UART],
    [Preis], [ca. 50–300 €], [ca. 1–40 €],
    [Typischer Einsatz], [Gateway, Server, KI, Bildverarbeitung, Oberfläche], [Sensoren auslesen, Aktoren steuern, Batteriebetrieb],
  ),
  titel: [Gegenüberstellung SBC und Mikrocontroller],
)

#merksatz(title: [Faustregel])[
  *Mikrocontroller* für einfache, stromsparende und zeitkritische Aufgaben direkt an der Hardware. \
  *SBC* für rechenintensive Aufgaben, Netzwerkdienste, Oberflächen und KI. \
  In der Praxis arbeiten beide oft zusammen: Der Mikrocontroller erfasst die Sensordaten in Echtzeit, der SBC verarbeitet sie weiter und schickt sie in die Cloud.
]
