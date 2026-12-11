# Rauchzeichen

Ein **Schreibprogramm in Drachenhauch** mit GTK 3: für Briefe, Notizen und
Artikel und auf Dauer für ganze Bücher. Der Name kommt vom Drachen, der kein
Feuer spucken konnte und stattdessen Zeichen in den Himmel hauchte.

Geschrieben in [Drachenhauch](https://github.com/HasoSchno70/Drachenhauch),
einem modernen BASIC; die Oberfläche kommt aus dem Modul `gtk`.

![Rauchzeichen](screenshot.png)

## Stand: Stufe 1 – der schlichte Editor

- **Öffnen, Speichern, Speichern unter** (`.md`, `.txt`). Ein unbenannter
  Text schlägt seine erste Zeile als Dateinamen vor. Gespeichert wird sicher:
  erst daneben, dann umbenannt – ein Abbruch lässt die alte Fassung ganz.
- **Automatisch sichern:** zwei Sekunden nach dem letzten Tippen landet der
  Text in seiner Datei (abschaltbar im Menü *Datei*). Ein unbenannter Text
  wird als **Entwurf** im Datenordner gesichert und ist beim nächsten Start
  wieder da – Beenden fragt dafür nicht nach.
- **Statuszeile:** Wörter, Zeichen und Lesezeit; links, was zuletzt geschah.
  Der Fenstertitel zeigt mit `•`, dass etwas noch nicht gesichert ist.
- **Papier und Nacht** (`Strg+Umschalt+N`), **Buchschrift**, **Schrift ohne
  Serifen** oder **Schreibmaschine**, Größe mit `Strg+Plus`/`Strg+Minus`/`Strg+0`.
- **Schreibspalte:** der Text steht als Spalte von etwa 70 Zeichen in der
  Mitte, gleich wie breit das Fenster ist (abschaltbar).
- Ohne Datei startet es mit dem Entwurf oder der zuletzt offenen Datei.

## Starten

```
dhrt paket hole                 # einmal: das Modul gtk nach pakete/
dhrt run main.dh                # Entwurf, letzte Datei oder leeres Blatt
dhrt run main.dh -- text.md     # eine Datei öffnen (gibt es sie nicht: neu anlegen)
```

Voraussetzungen:

- **Drachenhauch 2026.62** oder neuer (`dhrt`).
- **GTK 3**: unter Linux fast immer da (`libgtk-3-0`), unter macOS
  `brew install gtk+3`. Unter Windows findet Rauchzeichen GTK neben dem
  Modul, in `DHRT_GTK_PATH` oder in einem Programm, das es mitbringt
  (**Inkscape**, GIMP, MSYS2).

Einstellungen (`einstellungen.ini`) und Entwurf (`entwurf.md`) liegen im
Datenordner des Benutzers (Windows `%APPDATA%\Rauchzeichen`); *Hilfe → Über*
nennt ihn.

## Prüfen

```
dhrt test tests/pruef
```

`kern.dhtest` prüft Zählen, Namen, sicheres Schreiben und Einstellungen ohne
Oberfläche, `programm.dhtest` das ganze Programm mit GTK: `--probe` bedient
es selbst und schreibt mit, was Titel, Statuszeile und Menü zeigen;
`--probe-neustart` zeigt, womit es wieder anfängt. `RAUCHZEICHEN_DATEN` lenkt
Einstellungen und Entwurf in einen anderen Ordner, `RAUCHZEICHEN_RUHE_MS`
verkürzt die Wartezeit vor dem automatischen Sichern.

## Was dem Modul gtk noch fehlt

Stufe 1 kommt mit dem aus, was das Modul heute kann. Diese Lücken sind beim
Bau aufgefallen und gehören ins Modul (`rust/module/gtk` in Drachenhauch),
nicht ins Programm:

| Lücke | Hier ersatzweise |
|---|---|
| Der Textbereich meldet `changed` nicht (das Signal hängt am Puffer) | der Takt vergleicht den Text alle 250 ms |
| Keine Schreibmarke und Auswahl (setzen, abfragen, an der Marke einfügen) | nach dem Öffnen steht die Marke am Ende |
| Keine Textauszeichnung (Tags), kein Suchen, kein Rückgängig | – (Stufe 2) |
| Kein Häkchen-Menüpunkt (`GtkCheckMenuItem`) | ein `✓` vor dem Text |
| Kein Vollbild (`gtk_window_fullscreen`) | – (Ablenkungsfreier Modus später) |
| Das dunkle Thema von GTK nur über `GTK_THEME` beim Start | Menüs und Dialoge wechseln erst beim nächsten Start |

## Wie es weitergeht

1. ~~Schlichter Editor~~ (dieser Stand)
2. Modul `gtk` erweitern: Textpuffer, Suchen, Rückgängig, die Lücken oben
3. Projektmodus: Gliederung (Teile → Kapitel → Szenen), eine Datei je Szene
4. Pinnwand, Notizbuch für Figuren und Orte, Schreibziele
5. Export: PDF, EPUB, HTML
6. Englische Oberfläche

## Lizenz

Wahlweise [MIT](LICENSE-MIT) oder [Apache 2.0](LICENSE-APACHE), wie Drachenhauch selbst.
