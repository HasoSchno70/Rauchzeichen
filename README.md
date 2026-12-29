# Rauchzeichen

*A writing program for books, letters and articles; its interface and documentation are in German only.*

**Schreiben, planen, prüfen und als fertiges Buch ausgeben, alles auf dem eigenen Rechner.**

[![Neueste Fassung](https://img.shields.io/github/v/release/HasoSchno70/Rauchzeichen?label=Fassung&color=c2571a)](https://github.com/HasoSchno70/Rauchzeichen/releases/latest)
[![Drachenhauch 2026.62+](https://img.shields.io/badge/Drachenhauch-2026.62%2B-ff8a3d)](https://github.com/HasoSchno70/Drachenhauch/releases/latest)
![GTK 3](https://img.shields.io/badge/GTK-3-4a90d9)
![Lizenz: MIT oder Apache-2.0](https://img.shields.io/badge/Lizenz-MIT%20oder%20Apache--2.0-green)

![Eine Szene auf dem Blatt, links die Gliederung, rechts ihre Angaben](docs/bilder/schreiben.png)

Rauchzeichen ist ein Schreibprogramm für Briefe, Notizen und Artikel und vor
allem für ganze Bücher. Ein Buch ist ein Ordner mit einer Textdatei je Szene,
lesbar mit jedem Editor. Der Name kommt vom Drachen,
der kein Feuer spucken konnte und stattdessen Zeichen in den Himmel hauchte.

Geschrieben in [Drachenhauch](https://github.com/HasoSchno70/Drachenhauch),
einem modernen BASIC. Ein Verwandter ist
[Ahnenglut](https://github.com/HasoSchno70/Ahnenglut) für die Ahnenforschung.

## Bilder

| | |
|---|---|
| **Pinnwand: Szenen als Karten zum Schieben**<br>![Pinnwand](docs/bilder/pinnwand.png) | **Zeitstrahl mit Handlungssträngen**<br>![Zeitstrahl](docs/bilder/zeitstrahl.png) |
| **Wer zu wem wie steht, Kapitel für Kapitel**<br>![Beziehungen](docs/bilder/beziehungen.png) | **Figuren, Orte und Dinge, farbig im Text**<br>![Karten](docs/bilder/karten.png) |
| **Rechtschreibung, Zeichen und Grammatik**<br>![Korrektur](docs/bilder/korrektur.png) | **Wie viel an welchem Tag entstand**<br>![Statistik](docs/bilder/statistik.png) |

**Das fertige Buch:** Titel, Inhalt und das erste Kapitel, wie sie im PDF stehen

![Vier Seiten des Buchs](docs/bilder/buch.png)

**Bei Nacht**, rechts die Recherche

![Nacht](docs/bilder/nacht.png)

Das Buch auf den Bildern ist erfunden und liegt als
[Beispiel](beispiel/Nebel%20%C3%BCber%20Kalmar) bei.

## Was es kann

- **Schreiben:** ein ruhiges Blatt ohne Ablenkung, Bilder, Tabellen, Fußnoten
  und Briefe im Text, zwei Texte nebeneinander, Änderungen verfolgen. Hell, bei
  Nacht oder in eigenen Farben.
- **Planen:** Teile, Kapitel und Szenen, dazu Übersicht, Pinnwand, Zeitstrahl,
  Beziehungsbrett, Karten für Figuren und Orte, Recherche und Exposé.
- **Prüfen:** Rechtschreibung, Zeichensetzung, Grammatik, Stil, andere Wörter
  und einheitliche Schreibweisen über das ganze Buch.
- **Bewahren:** Es sichert von selbst, hält auf Wunsch Fassungen einer Szene
  fest und legt Sicherungen des ganzen Buchs an.
- **Ausgeben:** PDF, EPUB, HTML und Normseite, dazu druckfertige Vorlagen samt
  Umschlag für den Selbstverlag. Word, OpenDocument und RTF liest und schreibt
  es, Projekte aus Scrivener übernimmt es.
- **Zuhören:** den Text vorlesen lassen oder als Hörbuch in MP3 oder Opus
  speichern, auf Wunsch mit einer Stimme, die fast nach einem Menschen klingt.

Der Text bleibt auf dem Rechner. Auch das gründliche Lesen mit Gemma und die
Hörbuchstimme von Qwen laufen hier und nicht im Netz; beide lädt man nur, wenn
man sie haben will.

**Wie alles geht, steht im [Handbuch](docs/handbuch.md)**, auch wie man
[LanguageTool und Gemma](docs/handbuch.md#grammatik) oder die
[Hörbuchstimmen](docs/handbuch.md#hörbuch-mit-qwen) einrichtet.

## Starten

**Unter Windows** `Rauchzeichen-Setup-<Fassung>.exe` von der
[Release-Seite](https://github.com/HasoSchno70/Rauchzeichen/releases/latest)
nehmen; mehr braucht es nicht.

**Aus dem Quelltext** braucht es
[Drachenhauch 2026.62 oder neuer](https://github.com/HasoSchno70/Drachenhauch/releases/latest)
und GTK 3 (unter Linux meist schon da, unter Windows bringen es Inkscape oder
GIMP mit):

```
git clone https://github.com/HasoSchno70/Rauchzeichen
cd Rauchzeichen
dhrt paket hole
dhrt run main.dh
```

Zum Ausprobieren mit dem Beispielbuch:

```
dhrt run main.dh -- "beispiel/Nebel über Kalmar"
```

Geschrieben und geprüft wird Rauchzeichen unter Windows.

## Die wichtigsten Tasten

| Taste | |
|---|---|
| `Strg+Umschalt+P`, `Strg+Umschalt+Eingabe` | neues Projekt, neue Szene |
| `F5`, `Umschalt+F5`, `Strg+F5` | Übersicht, Pinnwand, Zeitstrahl |
| `F7`, `F8` | Angaben zur Szene, Karten |
| `Strg+K` | aus dem markierten Namen eine Karte machen |
| `Strg+F4` | Korrektur |
| `Strg+Umschalt+F` | im ganzen Projekt suchen |
| `Strg+G` | Schreibziel |
| `F11` | nur noch das Blatt |
| `Strg+L` | vorlesen |
| `Strg+E` | als Buch ausgeben |

## Mitentwickeln

```
dhrt test tests/pruef
```

Die meisten Prüfungen laufen ohne Fenster; `programm.dhtest` bedient danach das
ganze Programm von selbst. Was welche Sammlung prüft und wie der Installer
entsteht, steht im [Handbuch](docs/handbuch.md#prüfläufe).

## Lizenz

Wahlweise [MIT](LICENSE-MIT) oder [Apache 2.0](LICENSE-APACHE). Für das
Wörterbuch der Grammatik und die Kodierer für MP3 und Opus gelten
[eigene Lizenzen](docs/handbuch.md#lizenz).
