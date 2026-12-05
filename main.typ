// =============================================================================
// Lernzettel – Einstiegspunkt
// =============================================================================
// Kompilieren:  typst compile main.typ lernzettel.pdf
// Live-Vorschau: typst watch main.typ lernzettel.pdf
//
// Hier wird nur konfiguriert und eingebunden. Die Bausteine liegen unter
// Template/, die Farben unter Config/Styles.typ, die Kapitel unter Content/.

#import "Template/Lernzettel.typ": *
#import "Config/Author.typ": author, date
#import "Config/Topic.typ": description, subject, subtitel, titel

#show: lernzettel.with(
  // --- Deckblatt ---------------------------------------------------------------
  titel: titel,
  subtitel: subtitel,
  subject: subject,
  description: description,
  autor: author,
  datum: date,

  // --- Seitenlayout (frei einstellbar) ------------------------------------------
  papier: "a4", // "a4", "a5", "us-letter", ...
  raender: (top: 2cm, bottom: 2cm, left: 2cm, right: 2cm),
  schriftgroesse: 11pt,
  spalten: 1, // 2 = zweispaltiger Fließtext
  blocksatz: false,

  // --- Struktur ------------------------------------------------------------------
  // Jedes Verzeichnis lässt sich einzeln abschalten; Abbildungs- und
  // Tabellenverzeichnis erscheinen ohnehin nur, wenn es etwas zu listen gibt.
  deckblatt: true,
  inhaltsverzeichnis-anzeigen: true,

  // --- Zitieren --------------------------------------------------------------------
  zitierweise: "chicago", // "chicago" = Fußnoten, "harvard"/"apa" = im Text

  // --- Abkürzungen ------------------------------------------------------------------
  // Im Text mit #abk("KI") verwenden. Die erste Verwendung schreibt die Langform
  // aus; das Abkürzungsverzeichnis listet nur, was auch benutzt wurde.
  abkuerzungen: (
    "3GPP": "3rd Generation Partnership Project",
    "ADC": "Analog-Digital-Converter",
    "CPPS": "Cyber-physisches Produktionssystem",
    "CPS": "Cyber-physisches System",
    "DSGVO": "Datenschutz-Grundverordnung",
    "eMBB": "Enhanced Mobile Broadband",
    "ERP": "Enterprise Resource Planning",
    "IIoT": "Industrial Internet of Things",
    "IoT": "Internet of Things",
    "LoRaWAN": "Long Range Wide Area Network",
    "LPWAN": "Low Power Wide Area Network",
    "M2M": "Machine-to-Machine",
    "MCU": "Microcontroller Unit",
    "MES": "Manufacturing Execution System",
    "mMTC": "Massive Machine Type Communication",
    "NB-IoT": "Narrowband IoT",
    "NPU": "Neural Processing Unit",
    "PoE": "Power over Ethernet",
    "QoS": "Quality of Service",
    "ROS": "Robot Operating System",
    "RTOS": "Real-Time Operating System",
    "SBC": "Single Board Computer",
    "SCADA": "Supervisory Control and Data Acquisition",
    "SoC": "System on a Chip",
    "SPS": "Speicherprogrammierbare Steuerung",
    "UNB": "Ultra-Narrow-Band",
    "URLLC": "Ultra-Reliable Low Latency Communication",
  ),
)

// --- Kapitel ---------------------------------------------------------------------------
#include "Content/01-Grundlagen-CPS.typ"
#include "Content/02-Einfluss-Faktoren-Nachhaltigkeit.typ"
#include "Content/03-LPWAN.typ"
#include "Content/04-Anwendungsfelder.typ"
#include "Content/05-SBC.typ"
#include "Content/06-Mikrocontroller.typ"

// --- Literaturverzeichnis ---------------------------------------------------------------
// Aktuell ohne Quellenbelege – bei Bedarf wieder einkommentieren.
// #literaturverzeichnis(datei: "/Bibliography/literatur.bib")
