# Rauchzeichen – das Handbuch

*[Zurück zur Übersicht](../README.md)*

Ein **Schreibprogramm in Drachenhauch** mit GTK 3: für Briefe, Notizen und
Artikel und auf Dauer für ganze Bücher. Der Name kommt vom Drachen, der kein
Feuer spucken konnte und stattdessen Zeichen in den Himmel hauchte.

Geschrieben in [Drachenhauch](https://github.com/HasoSchno70/Drachenhauch),
einem modernen BASIC; die Oberfläche kommt aus dem Modul `gtk`, die
Grammatik aus dem Modul `grammar`.

![Rauchzeichen bei Tag](bilder/handbuch/fenster.png)

## Inhalt

- [Die Oberfläche](#die-oberfläche)
- [Schreiben](#schreiben)
- [Ein Buch planen](#ein-buch-planen)
- [Prüfen](#prüfen)
- [Fassungen und Sicherungen](#fassungen-und-sicherungen)
- [Schreibstatistik](#schreibstatistik)
- [Ausgeben und Austauschen](#ausgeben-und-austauschen)
- [Vorlesen und Hörbuch](#vorlesen-und-hörbuch)
- [Starten](#starten)
- [Der Installer für Windows](#der-installer-für-windows)
- [Prüfläufe](#prüfläufe)
- [Was das Modul gtk dafür gelernt hat](#was-das-modul-gtk-dafür-gelernt-hat)
- [Wie es entstand](#wie-es-entstand)
- [Lizenz](#lizenz)

## Die Oberfläche

**Ein Arbeitsplatz mit eigenen Farben.** Ganz links steht die Leiste mit den
Bereichen, jeder in seiner Farbe: *Schreiben*, *Übersicht*, *Pinnwand*,
*Zeitstrahl*, *Beziehungen*, *Szene*, *Karten*, *Recherche*, *Notizen*, *Korrektur*, *Stil*, *Finden* und *Buch*; dieselbe Farbe trägt rechts der Kopf
des Feldes, das der Knopf öffnet. Ein zweiter Klick oder das Kreuz im Kopf
schließt es. Was ein Projekt braucht, ist blass, solange keines offen ist.

**Jedes Kapitel hat seine Farbe**, links in der Gliederung und in der
Übersicht; Figuren, Orte und Dinge leuchten im Text und in den Karten in
ihren Farben, ebenso der Stand jeder Szene.

**Die rechte Maustaste** öffnet in der Gliederung, in der Liste der Karten und
in der Recherche ein Menü für die Zeile darunter: in der Gliederung Neues
dahinter, Umbenennen, Verschieben und Entfernen; in den Karten Bild und
Papierkorb; in der Recherche Öffnen, ins Blatt setzen und Papierkorb. Karte
und Eintrag gehen dabei erst auf, damit man sieht, wem es gilt.

**Das Fenster** geht beim ersten Mal so groß auf, wie es der Bildschirm
hergibt, und merkt sich danach, wie man es hinstellt – auch, ob es maximiert
war und auf welchem Bildschirm es stand; eine Größe, die nicht mehr auf den
Bildschirm passt, oder eine Lage auf einem, den es nicht mehr gibt, gilt nicht. Wird es eng, gibt die
Formatleiste über dem Blatt zuerst Knöpfe her, nicht der Text. Wird es
niedrig, zeigt die Leiste links nur noch die Sinnbilder und rückt sie dann
zusammen: Auch im kleinsten Fenster sind alle Bereiche da, ohne zu rollen.

## Schreiben

### Öffnen, Speichern und Schriften

- **Öffnen, Speichern, Speichern unter** (`.md`, `.txt`). Ein unbenannter
  Text schlägt seine erste Zeile als Dateinamen vor. Gespeichert wird sicher:
  erst daneben, dann umbenannt – ein Abbruch lässt die alte Fassung ganz.
  Windows-Zeilenenden bleiben, wie sie sind.
- **Texte aus alten Programmen** gehen auch auf: die alte Windows-Kodierung und
  „Unicode“ aus dem alten Editor. Unten steht dann, dass beim Speichern UTF-8
  daraus wird. Das gilt auch für Szenen, Karten und Recherche eines Buchs; eine
  Datei, die gar kein Text ist, wird genannt und bleibt, wie sie ist.
- **Automatisch sichern:** zwei Sekunden nach dem letzten Tippen landet der
  Text in seiner Datei (abschaltbar im Menü). Ein unbenannter Text wird als
  **Entwurf** im Datenordner gesichert und ist beim nächsten Start wieder da.
- **Buchschrift**, **Schrift ohne Serifen**, **Schreibmaschine** oder eine andere
  Schrift des Rechners (`Strg+D`), Größe
  mit `Strg+Plus`/`Strg+Minus`; die Seite in der Mitte ist abschaltbar.
- Ohne Datei startet es mit dem Entwurf oder der zuletzt offenen Datei, davor
  liegt die Startseite.

### Die Seite auf dem Schreibtisch

**Aussehen.** Der Text steht auf einer hellen Seite mit leichtem Schatten,
in der Mitte des Schreibtischs, gleich wie breit das Fenster ist. Oben eine
Kopfleiste mit dem Namen der Datei und darunter dem Kapitel, in dem man
gerade schreibt; links die Gliederung; unten Wörter, Zeichen und Lesezeit – und solange etwas
markiert ist, wie viele Wörter das sind („Markiert: 12 von 212 Wörtern“).
**Papier** und **Nacht** (`Strg+Umschalt+N` oder der Mond) wechseln sofort,
samt Menüs und Dialogen. Wem die Farben nicht gefallen, der [macht sich eigene](#eigene-farben).

![Rauchzeichen bei Nacht](bilder/handbuch/nacht.png)

**Markdown, schön gezeigt.** Gespeichert wird reines Markdown – das Blatt
zeigt es ausgezeichnet: `#`-Überschriften groß, `**fett**` fett, `_kursiv_`
kursiv, `> Zitate` eingerückt, `>> Briefe` auf eigenem Papier, `* * *` als Szenenwechsel in der Mitte,
`<!-- Notizen -->` hinterlegt (sie gehören nicht zum Text). Die Zeichen
selbst bleiben sichtbar, aber blass.

**Formatleiste.** Absatzformat (Fließtext, Überschrift 1–3, Zitat, Liste, Brief;
`Strg+0` bis `Strg+6`), **F**ett und *K*ursiv (`Strg+B`, `Strg+I`, auch zum
Zurücknehmen; ohne Auswahl gilt es dem Wort an der Marke, am Ende von Fettem oder
Kursivem hört es dort auf, und man schreibt gewöhnlich weiter; über mehrere Absätze
jedem für sich, und beides verträgt sich in jeder Reihenfolge), Zitat, Liste,
Szenenwechsel (`Strg+Eingabe`), Notiz (`Strg+Umschalt+M`) und die
Schriftgröße.

**Gliederung.** Jede Überschrift ist ein Kapitel; ein Klick springt hin, die
Liste zeigt, wo die Schreibmarke steht (`F9` blendet sie aus).

**Suchen und Ersetzen** (`Strg+F`, `Strg+H`, `F3`, `Umschalt+F3`): alle
Treffer leuchten, „3 von 12“, Ersetzen einzeln oder alle auf einmal. Getippt
wird, wie es auf der Tastatur steht: `soll's` findet auch „soll’s“, `er - sie`
auch „er – sie“, `an...` auch „an…“, gerade Anführungszeichen finden die
gesetzten und ein Leerzeichen auch das feste in „12. Januar“. Wer nur das
Zeichen allein sucht, etwa `-`, findet genau dieses. Ist ein Wort markiert, sucht
`Strg+F` danach, und genau diese Stelle ist der erste Treffer: Der gezeigte Treffer
bleibt hervorgehoben, auch während im Feld daneben getippt wird, und „Ersetzen“
nimmt ihn.

**Rückgängig und Wiederholen** (`Strg+Z`, `Strg+Y`): getippte Wörter sind je
ein Schritt, eine Formatierung oder „Alle ersetzen“ ebenfalls.

**Fokus** (`F11`, `Esc` zurück): nur noch die Seite im Vollbild, alles außer
der Zeile, in der man schreibt, verblasst -- auch der farbige Grund von Notizen,
Tabellen und Briefen --, und die Zeile bleibt in der Mitte wie in einer
Schreibmaschine.

### Eigene Farben

*Menü → Ansicht → Farben des Programms …* stellt ein, wie Rauchzeichen selbst
aussieht, für den Tag und für die Nacht getrennt:

- **Blatt** – worauf man schreibt
- **Schrift** – der Text darauf
- **Schreibtisch** – die Fläche rund um das Blatt
- **Rahmen** – die Leisten oben, links und unten
- **Akzent** – Schreibmarke, Knöpfe und was gewählt ist

![Farben des Programms](bilder/handbuch/eigene-farben.png)

Ein Klick auf ein Feld öffnet die Farbwahl, und das Fenster dahinter zeigt
die neue Farbe sofort. Wer eine Farbe der Nacht ändert, sieht solange die Nacht.
**Alles Übrige richtet sich danach:** die Farben der Figuren, der Stränge, der
Fehlerstriche und Knöpfe werden so weit heller oder dunkler, dass man sie auf dem
eigenen Blatt lesen kann. Nur ob sich Schrift und Akzent vom Blatt abheben,
entscheidet man selbst; ist es zu wenig, steht es unten im Dialog.

**Speichern.** Die mitgebrachten Farben heißen „Rauchzeichen“ und bleiben immer
erhalten. Wer daran etwas ändert, bekommt einen neuen Satz „Meine Farben“, den
*Umbenennen …* anders nennt. Es dürfen beliebig viele sein; die Liste oben
wechselt zwischen ihnen, und *Rauchzeichen* darin führt jederzeit zurück.
*Abbrechen* macht alles rückgängig, auch ein *Löschen*.

Die Farben gelten für das Programm, nicht für das Buch: Gedruckt und ausgegeben
wird wie immer. Einzelne Wörter färbt [Schrift und Farbe](#schrift-und-farbe).

### Ausrichten

**Links, mittig oder rechts.** Drei Knöpfe in der Formatleiste, *Absatz ›
Linksbündig*, *Mittig* und *Rechtsbündig* oder `Strg+Umschalt+L`, `E` und `R`
rücken den Absatz an der Marke oder alle markierten zurecht: eine Widmung, ein
Gedicht, Ort und Datum über einem Brief.

- **Weiter geht es von selbst:** Die Eingabetaste nimmt die Ausrichtung mit in die
  nächste Zeile; in einer leeren Zeile beendet sie sie.
- **Überall gleich:** in der Seitenansicht und im Druck, in PDF, EPUB, HTML und
  Word. Aus Word-Dateien kommt sie ebenso zurück. Überschriften, Listen und
  Bilder behalten ihren Platz.
- **Im Text** steht vorn in der Zeile `:-:` für mittig und `-:` für rechts, blass
  wie die anderen Zeichen. *Blocksatz* ist keine Sache des einzelnen Absatzes,
  sondern des ganzen Buchs und steht unter *Buch* und *Drucken*.

### Tabellen

**Eine Tabelle im Text** – die Ahnenreihe, der Fahrplan, wer wann wo war:
*Bearbeiten → Tabelle* oder `Strg+Umschalt+T` setzt eine an die Schreibmarke. Im
Markdown ist es eine gewöhnliche Tabelle mit Strichen, auf dem Blatt steht sie in
fester Schriftbreite auf hellem Grund, der Kopf fett, die Striche blass.

```
| Figur | Alter | Farbe |
| ----- | ----: | :---: |
| Rauk  |   312 |  rot  |
```

- **Die Spalten bleiben untereinander:** Wer in einer Zelle tippt, löscht,
  etwas einfügt oder eine Auswahl überschreibt, dem rückt die Tabelle sofort nach; `Strg+Z` nimmt den Anschlag samt dem
  Ausrichten in einem Schritt zurück – ein getipptes Wort ganz, wie im
  Fließtext –, und die Schreibmarke steht wieder dort, wo man getippt hat. Ebenso nach dem Ersetzen – einzeln, alle
  im Text oder im ganzen Projekt – und nach einer Korrektur oder einem anderen
  Wort aus dem Kontextmenü. Mehrere Reihen auf einmal eingefügt stehen
  ebenfalls gleich untereinander; das erste `Strg+Z` nimmt dort nur das
  Ausrichten zurück. Was sonst von außen kommt, richtet
  *Tabelle bearbeiten → Spalten ausrichten*.
- **Tab** springt in die nächste Zelle und markiert ihren Text, hinter der
  letzten kommt eine neue Reihe; **Umschalt+Tab** geht zurück. Die
  **Eingabetaste** macht eine leere Reihe darunter; in einer leeren letzten Reihe
  noch einmal gedrückt, endet die Tabelle, und es geht darunter weiter.
- **Reihen und Spalten** kommen dazu oder gehen weg über *Bearbeiten → Tabelle
  bearbeiten* oder den Rechtsklick in der Tabelle. Der Kopf und die letzte
  Spalte bleiben.
- **Links, mittig, rechts:** Die drei Knöpfe der Formatleiste richten in einer
  Tabelle die Spalte aus, in der die Schreibmarke steht – im Markdown `:-:` und
  `--:` in der Zeile unter dem Kopf.
- **In jeder Ausgabe:** PDF und Druck setzen sie mit feinen Linien, ein wenig
  kleiner als den Text; geht sie über eine Seite hinaus, steht der Kopf oben auf
  der nächsten noch einmal. HTML und EPUB bekommen eine `<table>`, Word eine
  echte Tabelle, deren Kopf sich auf jeder Seite wiederholt. Eine Tabelle aus
  einer Word-Datei wird beim Öffnen wieder eine Tabelle.
- **Vorlesen** liest Reihe für Reihe, ohne Striche. Rechtschreibung prüft die
  Zellen, Grammatik und Stilregeln lassen Tabellen aus.

### Bilder und Fußnoten

![Ein Bild im Text mit seiner Leiste, dazu zwei Fußnoten](bilder/handbuch/bilder.png)

**Fußnoten** (`Strg+Alt+F` oder `a¹` über dem Blatt) schreibt man dort, wo im
Buch ihre Zahl steht: `Rauk^[Ein Drache aus dem Nordtal.] flog`. Auf dem Blatt
ist die Note farbig hinterlegt; gezählt wird erst beim Ausgeben, umstellen kostet
also nichts.

- **Im gesetzten Buch, auf Normseiten und im Druck** steht sie unten auf ihrer
  Seite, und eine lange geht auf der nächsten weiter. **In Word** ist sie eine
  richtige Fußnote, in **EPUB und HTML** ein Verweis mit Weg zurück.
- **Überschriften** haben keine: sie käme auch ins Inhaltsverzeichnis.

**Bilder** (`Strg+Umschalt+B`, aus der Zwischenablage, aus der Recherche oder
aus dem Dateimanager aufs Blatt gezogen – sie kommen unter den Absatz, auf
dem man sie loslässt) haben ihre eigene Zeile. Steht die Schreibmarke darin,
zeigt eine Leiste unter dem Blatt das Bild, seine Unterschrift und wie breit
es wird.

- **Es ist eine Kopie** im Ordner `bilder` neben dem Text; zieht der Text um,
  zieht sie mit. Ein Text, der noch keine Datei ist, wird darum erst gespeichert.
  Sehr große Bilder werden dabei auf 2400 Punkte verkleinert, und wo ein Foto
  aufgenommen wurde, steht in der Kopie nicht mehr.
- **Breite von selbst**: ein kleines Bild wird nicht aufgeblasen, und fehlt unten
  auf der Seite nur wenig Platz, wird es etwas kleiner, statt sie halb leer zu
  lassen. Eine feste Breite gilt immer.
- **Fehlt die Datei**, steht an ihrer Stelle ihr Name, und *Buch* und *Drucken*
  sagen es vorher.

Beides ist gewöhnliches Markdown, wie auch Pandoc es liest:
`![Das Tal](bilder/tal.jpg){width=50%}`.

### Bilder auf dem Blatt

![Ein Bild steht im Text, dort, wo es im Buch erscheint](bilder/handbuch/blattbilder.png)

Ein Bild steht **im Text selbst**, über seiner Unterschrift, und nicht
mehr nur in der Leiste und der Seitenansicht.

- **So breit wie angegeben:** halbe Breite in der Leiste unter dem Blatt ist auch
  hier die halbe Zeile. Ein hohes Bild wird etwas kleiner gezeigt, damit daneben
  noch Text zu sehen bleibt; gedruckt wird es davon nicht kleiner.
- **Am Text ändert es nichts:** Die Zeile mit Unterschrift und Dateiname bleibt,
  wie sie ist. Rückgängig, Suchen und Sichern merken von den Bildern nichts.
- **Überall, wo Text steht:** auch im zweiten Text daneben, im Kapitel am Stück
  und im Vergleich. Dort bleibt eine Bildzeile jetzt ganz: Man sieht das alte und
  das neue Bild untereinander.
- Wer lieber nur Text sieht, schaltet sie mit *Ansicht › Bilder im Text zeigen*
  aus; im Fokus sind sie ohnehin weg. Fehlt die Datei, steht nur die Zeile da.

Dabei behoben: Das **Menü** oben rechts klappte nur als leerer Streifen auf.

### Schrift und Farbe

![Die Leiste Schrift und Farbe über dem Blatt, darunter gefärbte Wörter](bilder/handbuch/farben.png)

**Eigene Schriften und Farben für einzelne Stellen.** Der Knopf **A** über dem Blatt oder
`Strg+D` öffnet eine zweite Leiste: links die Schrift, daneben die Farben. `Strg+D`
oder `Esc` schließt sie wieder.

- **Schriftfarbe und Hintergrundfarbe:** markieren und anklicken; ohne Markierung gilt
  es für das Wort an der Schreibmarke. Beides geht zusammen, und das erste Feld jeder
  Reihe nimmt die Farbe wieder weg. Es gibt acht Schriftfarben und acht für den
  Hintergrund, bei Nacht in anderen Tönen, damit alles lesbar bleibt.
- **Im Text** steht die Farbe klein dahinter, wie bei Pandoc: `[Wort]{.rot}`,
  `[Wort]{.auf-gelb}`. Gezählt, geprüft, gesucht und vorgelesen wird nur das Wort.
- **Im Buch** kommen die Farben mit, in PDF, Word, EPUB, Webseite und Druck. *Farben
  mitnehmen* im Feld *Buch* und *Farben drucken* schalten sie ab – beim gedruckten
  Buch kosten farbige Seiten extra. Normseiten bleiben schwarz, und Überschriften
  behalten ihre Gestalt. Aus Word-Dateien liest Rauchzeichen Farben auch wieder ein,
  jeweils als die nächste, die es hat.
- **Die Schrift des Blatts** ist eine der Schriften dieses Rechners. Sie gilt für den
  ganzen Text, nicht für einzelne Wörter, und nur auf dem Bildschirm.
- **Die Schrift des Buchs** steht im Feld *Buch* (`Strg+E`) unter *Schrift*, für PDF und
  Word. Zur Wahl stehen nur Schriften, die normal, fett, kursiv und fett-kursiv da
  sind und sich einbetten lassen; sonst fehlte im Buch etwas. Ob eine Schrift in einem
  verkauften Buch stehen darf, sagt ihre Lizenz. Zum Drucken (`Strg+P`) gibt es
  weiter die kurze Auswahl.

### Briefe im Text

**Ein Brief mitten im Roman** steht abgesetzt vom übrigen Text: eingerückt, gerade
statt kursiv, auf dem Blatt auf eigenem, etwas dunklerem Papier. Absatzformat
*Brief* in der Formatleiste oder `Strg+6`; im Markdown steht `>> ` vor jeder Zeile.

- **Weiterschreiben:** Die Eingabetaste beginnt die nächste Zeile wieder als Brief;
  eine leere Briefzeile und noch einmal Eingabe beendet ihn. Eine Liste geht
  ebenso weiter, eine nummerierte mit der nächsten Zahl (`3.` → `4.`). `Strg+Z`
  nimmt die neue Zeile samt Zeichen in einem Schritt zurück. Kommt mitten in einer
  Liste ein Punkt dazu, zählen die dahinter weiter (`3.` wird `4.`); fällt einer
  weg, zählen sie zurück – beim
  Verfolgen von Änderungen nicht, sonst wäre jede Zahl eine. Gedruckt und
  ausgegeben wird die Liste in jedem Fall durchgezählt.
- **Löschen:** Die Rücktaste gleich hinter dem Zeichen (`- `, `2. `, `## `) nimmt es
  ganz, der Text bleibt stehen. Werden aus zwei Punkten einer, geht das Zeichen des
  zweiten mit. Auch das holt `Strg+Z` zurück.
- **Ein Datum ist keine Liste:** „24. Dez. 1924“, „9. 1. 1924“, „3. Advent“ oder
  „2. Weihnachtstag“ am Zeilenanfang bleibt gewöhnlicher Text. „3. Klasse“ wird
  ein Listenpunkt – außer in einer geöffneten Word-Datei, wo es keiner war.
- **Hängend eingerückt:** Bricht eine Brief-, Zitat- oder Listenzeile um, steht die
  Fortsetzung unter dem Text, nicht unter `>> ` oder dem Spiegelstrich.
- **Ort, Datum, Gruß:** Briefzeilen lassen sich wie jeder Absatz mittig oder rechts
  setzen – `>> -: Deine Mira` steht rechts.
- **In jeder Ausgabe:** HTML und EPUB setzen ihn in einen eigenen Block, PDF und
  Druck rücken ihn ein, Word bekommt eine eigene Formatvorlage *Brief*. Beim Öffnen
  einer Word-Datei wird eine Vorlage *Brief* oder *Letter* wieder zum Brief.

### Andere Wörter

![Andere Wörter für „ging“, schon in der richtigen Form](bilder/handbuch/synonyme.png)

**Rechtsklick auf ein Wort**, und das Menü nennt andere dafür. Ein Klick setzt
eins ein, und zwar so, dass der Satz stimmt: für „ging“ steht dort „lief“ und
„brach … auf“, für „das alte Haus“ „die alte Hütte“, für „zu gehen“
„aufzubrechen“. Der Artikel bleibt dabei im selben Fall: aus „und der Zug fuhr“
wird „und die Bahn fuhr“, aus „im Zug“ „in der Bahn“. `Strg+Z` nimmt es zurück.

- **Alle** (`Umschalt+F6` oder *Alle zeigen …*) stehen rechts, geordnet nach dem,
  was gemeint sein kann, das Naheliegende oben. Das Feld folgt der Schreibmarke;
  oben lässt sich auch ein anderes Wort nachschlagen. Was schräg und blass
  steht, passt so nicht in den Satz, ein Klick schlägt es nach.
- **In der Stilprüfung** (`F6`) stehen unter der Liste gleich Vorschläge für die
  gewählte Wiederholung. Wörter vom selben Stamm sind nicht darunter.
- **Was das Wort zuerst heißt, steht vorn:** Wo das Wörterbuch es als Hauptform
  führt, kommt diese Bedeutung zuerst, samt ihrer Oberbegriffe – für „das alte Haus“
  „Heim“, „Gebäude“ und „Bau“, erst danach „Familie“. Auch wenn es dazuschreibt,
  welche Bedeutung gemeint ist: „billig (preiswert)“ bringt für „Das war früher
  billiger“ „günstiger“ und „erschwinglicher“, „neu (unbenutzt)“ „ungebraucht“.
  Ebenso, wovon die anderen Bedeutungen Arten sind: zu „sagte“ zuerst „sprach,
  redete“, danach „dozierte, plapperte“.
- **Ein anderes Wort bleibt draußen:** „Tag (engl.)“ ist nicht der Tag – „Etikett“
  steht nur in der Liste. Ebenso Namen: Hat ein Wort sehr viele Arten wie „Stadt“,
  kommen „Istanbul“ und „Victoria“ nicht ins Menü, „Metropole“ schon.
- **Nur was das Wort selbst heißt:** Wendungen, in denen es vorkommt, zählen nicht –
  für „hinter“ steht nicht „begehren“, nur weil es „hinter etwas her sein“ gibt.
- **Zwei Beugungen, zwei Bedeutungen:** „wog“ ist das Gewicht und nie das Schaukeln,
  „hing“ nicht das Aufhängen, „erschrak“ nicht das Ängstigen. Was die Form nicht heißen
  kann, steht nur noch hinten in der Liste. Bei „wiegt“ geht beides.
- **„hin und her“ gehört dazu:** Bei „Die Laterne ging mit jedem Schritt hin und her“
  stehen „baumelte, pendelte, schwang“ vorn, danach die Wörter für Gehen. Das gilt
  nur für Verben der Bewegung; wer „hin und her überlegt“, bekommt sie nicht.
- **Das Wörterbuch** ist das von LibreOffice (für Deutsch
  [OpenThesaurus](https://www.openthesaurus.de)); ist es installiert, findet
  Rauchzeichen es von selbst. Unter Debian und Ubuntu genügt das Paket
  `mythes-de`. Ohne eins sagt das Feld, was fehlt, und man kann eine Datei
  wählen; *Rechtschreibung → Synonymwörterbuch-Datei …* nimmt eine auch statt
  der gefundenen. Es gilt die Sprache der Rechtschreibung; englische Wörter werden
  eingesetzt, wie sie im Wörterbuch stehen.
- **Ein größeres Wörterbuch** aus OpenThesaurus und Wiktionary, mit gut doppelt
  so vielen Vorschlägen, liegt unter
  [Releases](https://github.com/HasoSchno70/Rauchzeichen/releases/tag/thesaurus-1)
  (CC BY-SA 4.0): auspacken und über den Menüpunkt wählen. Seine Zeilen aus
  Wiktionary tragen vorn eine Erklärung („- funktionsfähig sein|gehen|funktionieren|laufen“);
  deren Wörter stehen hinter denen von OpenThesaurus und ordnen die Liste nicht um.

Nachgeschlagen wird auf diesem Rechner. Ob ein Wort auch dem Sinn nach passt,
weiß das Programm nicht: „Haus“ kann auch eine Familie sein.

### Das ganze Kapitel am Stück

![Ein Kapitel mit zwei Szenen auf einem Blatt](bilder/handbuch/kapitel.png)

**Ein Klick links auf ein Kapitel** legt alle seine Szenen hintereinander auf
das Blatt, ein Klick auf einen Teil alle Kapitel darin. So liest man über die
Szenen hinweg und ändert gleich, was auffällt. Ein Klick auf eine Szene zeigt
wieder nur sie; `Umschalt+F9` oder der Knopf neben dem **+** schaltet zwischen
der Szene und ihrem Kapitel um.

- **Jede Änderung landet in ihrer Szene**, also in ihrer eigenen Datei.
  Über jeder Szene steht ihr Titel; er gehört nicht zum Text
  und lässt sich nicht überschreiben.
- **Offen ist die Szene, in der die Schreibmarke steht:** ihr gelten der Titel
  oben, die Angaben rechts, die Fassungen und der Stand.
- **Suche, Korrektur und Stil** sehen alles, was auf dem Blatt steht,
  Rückgängig auch. Fett, Absatzformat und Notizen gehen innerhalb einer Szene.
- **Umbauen** geht weiter: neue, verschobene, umbenannte und entfernte Szenen
  stehen gleich richtig auf dem Blatt.

### Zwei Texte nebeneinander

![Links die nächste Szene zum Nachlesen, rechts das Blatt](bilder/handbuch/neben.png)

`Strg+F9`, der Knopf oben rechts oder *Ansicht › Zweiter Text daneben* stellt
links neben das Blatt einen zweiten Text **zum Lesen**. Geschrieben wird weiter
rechts; wer links tippt oder `Strg+Z` drückt, bekommt unten den Hinweis, und
das Blatt bleibt, wie es ist.

- **Was dort steht**, wählt man in der Liste im Kopf: eine Szene, ein ganzes
  Kapitel oder einen Teil. Beim ersten Mal ist es die Szene davor, an die man
  anschließt. Die Pfeile blättern weiter, der Ordner holt einen Text oder eine
  Word-Datei von der Platte.
- **Er sieht aus wie das Blatt:** Fett und kursiv, Briefe und Listen eingerückt,
  die Namen der Karten in ihren Farben.
- **Er liest mit:** Steht auf dem Blatt etwas, das auch links zu sehen ist, geht
  es beim Tippen dort mit. So lässt sich ein langer Text an zwei Stellen zugleich
  ansehen, auch ohne Projekt.
- **Tauschen** legt den linken Text aufs Blatt und das Blatt nach links, jeden an
  der Stelle, an der man war.
- **Die Breite** zieht man am Strich dazwischen. Ist das Fenster für zwei Blätter
  und ein Feld rechts zu schmal, geht das Feld zu; öffnet man es wieder, gibt der
  linke Text nach. Beim nächsten Mal steht beides wieder so da, und jeder Text
  ist dort aufgeschlagen, wo man in dieser Sitzung zuletzt las.
- In der Übersicht, beim Vergleichen, beim Drucken und im Fokus ist er so lange weg.

### Änderungen verfolgen

**Überarbeiten, ohne das Alte zu verlieren** – für die zweite Fassung, für die
Lektorin, für alles, was man erst einmal nur vorschlagen will:
*Bearbeiten → Änderungen → Änderungen verfolgen* oder `Strg+Umschalt+C` (wie in
LibreOffice). Was danach dazukommt, steht unterstrichen in Grün, was wegkommt,
bleibt durchgestrichen in Rot stehen. Im Markdown sind es die Zeichen von
CriticMarkup, die auch andere Programme kennen:

```
Er {--ging--}{++kam++} heim. Das {++alte ++}Haus stand.
```

- **Verfolgt wird, was von Hand kommt:** Tippen, Rücktaste, Entf und Einfügen,
  dazu ein anderes Wort aus dem Thesaurus, ein Vorschlag der Rechtschreibung und
  Ersetzen, auch im ganzen Projekt. Wer in Neuem tippt oder löscht, ändert nur
  das Neue; wer in Gelöschtem löscht, trifft das Zeichen daneben (ist das Gelöschte
  markiert, bleibt alles, wie es ist). `Strg+Z` nimmt
  einen Anschlag samt seinen Zeichen in einem Schritt zurück.
- **Mit der Maus gezogen:** Ein ganzes Wort nimmt sein Leerzeichen mit, auch ohne
  Verfolgen: an der alten Stelle bleibt keins zu viel, an der neuen fehlt keins
  (solange *Beim Tippen berichtigen* an ist). Markierten Text an eine andere Stelle zu ziehen, ist
  auch eine Änderung: an der alten Stelle steht er gelöscht, an der neuen
  eingefügt. Was selbst erst eingefügt war, zieht einfach um. Nimmt man nur eine
  der beiden an, steht er danach zweimal da oder gar nicht; also beide annehmen
  oder beide ablehnen.
- **Von einer zur nächsten:** `Alt+Bild↓` und `Alt+Bild↑` springen zur nächsten
  und vorigen Änderung und markieren sie. *Annehmen* und *Ablehnen* gelten der
  Änderung an der Schreibmarke (oder allen in der Auswahl), danach steht die
  nächste markiert – im Menü; im Rechtsklick gelten sie der angeklickten
  Änderung. *Alle annehmen* und *Alle ablehnen* räumen den ganzen Text auf.
  Für ein gestrichenes Wort bietet der Rechtsklick keine anderen Wörter an,
  für ein eingefügtes schon.
- **Die Zeile unten** zählt mit: „verfolgt: 3 Änderungen“.
- **Ins Buch kommt der angenommene Text**; sind noch Änderungen offen, sagt
  Rauchzeichen es nach dem Ausgeben. Nach Word gehen sie als Überarbeitung mit
  (siehe [Änderungen nach Word](#änderungen-nach-word)). Wörter zählen,
  Suchen, Vorlesen, Rechtschreibung, Grammatik und Stilprüfung sehen ihn
  ebenso – Gelöschtes wird weder gefunden noch vorgelesen.
- **Aus Word:** Eine überarbeitete Word-Datei bringt ihre Änderungen mit,
  auch eingefügte und gelöschte Absätze; Rauchzeichen sagt nach dem Öffnen,
  wie viele es sind.
- In Tabellen wird nicht verfolgt: die Spalten blieben sonst nicht untereinander.

### Startseite

![Die Startseite](bilder/handbuch/start.png)

**Startseite** (beim Start, mit `Alt+Pos1` oder dem Haus oben links). Sie
liegt über dem, was zuletzt offen war – auch über einem Entwurf, der noch
keinen Namen hat.

- **Weiterschreiben:** `Enter`, `Esc` oder ein Klick auf die große Karte. Die
  Schreibmarke steht dort, wo sie zuletzt stand, und die letzten Worte davor
  sind schon auf der Karte zu lesen.
- **Im Regal** stehen die anderen Bücher und Texte, das jüngste vorn: ein Buch
  mit farbigem Einband oder mit seinem Titelbild, ein Text als Blatt. Jedes
  Buch öffnet sich bei der Szene, an der man aufgehört hat. Das Kreuz nimmt
  etwas aus dem Regal, die Datei bleibt. Was nicht mehr an seinem Platz liegt,
  ist blass.
- **Neues Buch, Neuer Text, Öffnen** stehen rechts.
- Wer lieber gleich auf dem Blatt anfängt, nimmt unten den Haken bei *Beim
  Start zeigen* weg. Wer eine Datei oder ein Buch direkt öffnet, sieht sie
  ohnehin nicht.

### Drucken und Vorlagen

![Ein Brief, wie er aus dem Drucker kommt](bilder/handbuch/drucken.png)

**Drucken** (`Strg+P` oder der Drucker oben) zeigt in der Mitte die Seiten, wie
sie aus dem Drucker kommen, eine oder zwei nebeneinander, und rechts, was und
wie. `Esc` geht zurück zum Text.

- **Was:** der ganze Text oder das, was gerade markiert ist; in einem Projekt die
  Szene, ihr Kapitel, ihr Teil oder das ganze Buch. Hat die Suche oder eine Prüfung
  die Stelle markiert, ist sie nicht vorgewählt.
- **Wie:** als *Brief*, als *Artikel* fortlaufend, als *Normseiten* oder gesetzt
  wie ein *Buch*, jeweils auf A4.
- **Nur einzelne Seiten:** `1-3, 5` oder `4-` bis zum Schluss. Was nicht gedruckt
  wird, steht blass da.
- **Als PDF …** speichert genau diese Seiten, auch ohne Drucker.
- **Die Schrift:** Unter Windows stehen vorerst nur Times New Roman und Arial zur
  Wahl, denn Drachenhauch 2026.62 druckt dort jede andere falsch. Unter macOS und
  Linux gibt es alle, die auch *Als Buch ausgeben* kennt.

**Neu aus Vorlage** (im Menü und auf der Startseite): *Brief*, *Artikel*,
*Manuskript*. Was auszufüllen ist, steht in eckigen Klammern; `Strg+J` geht zur
nächsten Lücke, und was man tippt, ersetzt sie. Vor dem Drucken steht rechts, was
noch offen ist.

- **Ein Brief** hat oben einen Kopf aus gewöhnlichen Zeilen: `Von:`, `An:`,
  `Datum:`, `Betreff:`, `Anlagen:`. Gedruckt steht die Anschrift dort, wo das
  Fenster im Umschlag sitzt (DIN 5008, Form B), mit Falzmarken am Rand.
  Auch als Word-Datei, PDF oder Webseite (`Strg+E`) geht er als Brief hinaus:
  ohne Titelseite und ohne die Wörter davor, jede Zeile für sich.
- **Der Absender** eines gedruckten Briefs steht im nächsten schon da, das Datum
  ist das von heute.
- **Eigene Vorlagen:** *Diesen Text als Vorlage ablegen* im selben Menü; der
  Titel des Textes ist nur ein Vorschlag für ihren Namen. Es sind
  `.md`-Dateien im Ordner `vorlagen` neben den Einstellungen; für `{Datum}` und
  `{Name}` setzt das Programm ein, was es weiß.

## Ein Buch planen

### Projekte: ein Buch als Ordner

**Projekte** (*Menü → Projekt*). Ein Buch ist ein Ordner, jede Szene eine
eigene Datei. Links stehen Teile, Kapitel und Szenen mit ihren Wortzahlen;
ein Klick öffnet eine Szene (oder ein ganzes Kapitel), die vorige ist dann schon gesichert. Ein
Projekt geht beim nächsten Start mit derselben Szene wieder auf.

- **Anlegen:** leer (`Strg+Umschalt+P`) oder aus dem Text auf dem Blatt –
  `#` und `##` werden Teile und Kapitel, `* * *` trennt die Szenen.
- **Umbauen:** neue Szene (`Strg+Umschalt+Eingabe`), Kapitel oder Teil über
  das **+** unter der Liste; umbenennen mit `F2` (die Datei heißt danach auch
  so); `Alt+Auf`/`Alt+Ab` verschiebt, `Strg+Z` stellt es zurück, solange
  seither nicht getippt wurde – auch einen alten Namen samt Datei. Ein Kapitel nimmt seine Szenen mit, ein
  Teil seine Kapitel. Hat ein neues Kapitel noch keine Szene, geht nach dem
  Benennen die Tastatur aufs **+**, nicht ins Blatt – dort steht noch die
  vorige Szene; wer gleich weiterschreibt, bekommt die erste Szene und schreibt in ihr, `Eingabe`
  öffnet das Menü mit *Neue Szene*.
- **Blättern:** `Strg+Bild auf`/`Strg+Bild ab` zur vorigen und nächsten Szene,
  auch im Fokus.
- **Entfernen** heißt: in den Ordner `papierkorb` des Projekts. Fällt ein
  Kapitel weg, bleiben seine Szenen stehen. `Strg+Z` holt es zurück, eine
  Szene samt Angaben und Fassungen, solange seither nicht getippt wurde.
- **Ganzes Manuskript speichern:** alles in Lesereihenfolge als eine
  Markdown-Datei.

```
Das Rauchzeichen/
  projekt.rauch       Titel, Autor, Sprache, Widmung und Impressum, dann die Gliederung samt
                      Stand, Zeit, Strängen, Zusammenfassung und Notiz
  Exposé.md           das Exposé für den Verlag, wenn es eines gibt
  szenen/*.md         je Szene eine Datei
  fassungen/…/*.md    je Szene ein Ordner, je Fassung eine Datei
  karten/*.md         je Figur, Ort und Ding eine Datei
  bilder/             die Bilder im Text
  recherche/*.md      je Eintrag der Recherche eine Datei
  recherche/dateien/  die Bilder und Dokumente dazu
  titelbild.jpg       das Titelbild für das EPUB (oder .png)
  papierkorb/*        was entfernt wurde
  woerterbuch.txt     eigene Wörter dieses Buchs
```

Alles ist schlichter Text: es lässt sich mit jedem Editor lesen, sichern und
in Git verfolgen. Eine Datei, die in `szenen/` liegt und in der Gliederung
fehlt, erscheint beim Öffnen am Ende der Liste.

### Figuren, Szenen und Ziele

**Zur Szene** (`F7`, nur in einem Projekt). Rechts stehen Stand,
Zusammenfassung und Notiz der offenen Szene und wer darin vorkommt. Der Stand
zeigt sich links in der Liste als Kreis, der sich füllt: ○ Idee, ◔ Entwurf,
◑ Überarbeiten, ● Fertig. Alles steht lesbar in `projekt.rauch` und sichert
sich von selbst; mit dem ganzen Manuskript wird es nicht ausgegeben. Wird
eine Szene entfernt, kommen ihre Angaben als Kommentar mit in den Papierkorb.

**Schreibziel** (*Menü → Schreibziel*, `Strg+G` oder ein Klick auf das
Ziel unten). So viele Wörter am Tag sollen es sein; ein schmaler Balken in der
Statusleiste zeigt, wie weit man ist. Gezählt wird, was beim Schreiben
dazukommt, über alle Texte und Neustarts hinweg. Streichen nimmt zurück, aber
nie unter null; Eingefügtes zählt mit. Ein Projekt kann außerdem ein Ziel für
das ganze Buch haben („796 von 2.000 Wörtern“).

**Karten** (`F8` oder der Knopf mit den Figuren, nur in einem Projekt).
Rechts stehen dann Figuren, Orte und Dinge; die Zahl sagt, wie oft die offene
Szene sie nennt. Darunter die gewählte Karte: Name, Zweitnamen, in welchen
Szenen sie vorkommt und ein freier Text.

- **Anlegen:** einen Namen im Text markieren und `Strg+K` – oder das **+**
  unter der Liste. Eine neue Karte bringt ein paar Fragen mit (Ziel,
  Aussehen …), die sich alle löschen lassen. Ist ein Artikel oder ein Komma
  mitmarkiert („der Hanne,“), heißt die Karte trotzdem „Hanne“ – und gibt
  es „Hanne“ schon, zeigt `Strg+K` diese Karte.
- **Im Text** sind die Namen farbig, auch mit Genitiv („Rauks“). Wer in einen
  Namen klickt, sieht rechts seine Karte. Weitere Formen („Hohen Felsen“,
  „Asche“) kommen mit Komma getrennt ins Feld unter dem Namen. Groß und klein
  zählt, und Notizen zählen nicht mit.
- **Gesichert** wird von selbst. Ein neuer Name benennt die Karte um, nicht
  den Text – dafür gibt es Ersetzen (`Strg+H`).
- Im Fokus sind Karten und Farben weg.

### Übersicht

![Die Übersicht](bilder/handbuch/uebersicht.png)

**Übersicht** (`F5` oder der Knopf mit der Liste, nur in einem Projekt). Das
ganze Buch als Tabelle, dort, wo sonst das Blatt liegt: jede Szene mit
Zusammenfassung, wer und was darin vorkommt, Stand und Wortzahl; Teile und
Kapitel mit ihren Summen. Was nicht in eine Spalte passt, zeigt ein Hinweis
unter der Maus, und wird es eng, weichen Zusammenfassung und Karten.

- **Wählen:** ein Klick oder die Pfeiltasten. Die Szene ist dann schon offen;
  mit `F7` stehen Stand, Zusammenfassung und Notiz daneben und lassen sich
  gleich für eine Szene nach der anderen ausfüllen.
- **Zum Text:** Doppelklick, `Eingabe` oder ein Klick links in der Gliederung;
  `Esc` und `F5` gehen ebenfalls zurück.
- **Filtern** nach Stand („was ist noch Entwurf?“) und nach einer Karte („wo
  kommt Mira vor?“). Oben rechts steht, wie viele Szenen und Wörter das sind.
- **Umbauen** geht auch hier: `F2`, `Alt+Auf`/`Alt+Ab` und die Knöpfe unter
  der Gliederung gelten der gewählten Zeile.

### Pinnwand

![Die Pinnwand](bilder/handbuch/pinnwand.png)

**Pinnwand** (`Umschalt+F5` oder der Knopf mit den vier Feldern, nur in einem
Projekt). Jede Szene ist eine Karte unter ihrem Kapitel und in seiner Farbe:
Titel, Zusammenfassung, wer vorkommt, Stand und Wörter. Fehlt die
Zusammenfassung, stehen dort die ersten Worte der Szene.

- **Ordnen durch Ziehen:** eine Karte zwischen zwei andere, auf ein Kapitel
  an dessen Anfang, auf das gestrichelte Feld an dessen Ende. Ein Kapitel oder
  ein Teil, auf ein anderes gezogen, nimmt dessen Platz ein, mit allem, was
  darin ist. Ein Strich zeigt vorher, wohin es kommt; am Rand rollt die Wand
  mit. Gesichert ist es sofort.
- **Zurücknehmen:** `Strg+Z` stellt zurück, was zuletzt umgestellt wurde –
  hier, in der Übersicht, im Zeitstrahl oder links in der Gliederung –, `Strg+Y`
  bringt es wieder. Kommt seither eine Szene dazu oder fällt eine weg, geht das
  nicht mehr; Rauchzeichen sagt es dann.
- **Mit der Tastatur:** die Pfeiltasten gehen von Karte zu Karte, dieselben
  Befehle wie links verschieben sie.
- **Ein Klick** wählt die Szene (rechts stehen ihre Angaben), ein Doppelklick
  oder Enter geht zu ihrem Text. **+ Szene** legt am Ende des Kapitels eine neue an.
- Filter nach Stand und Karte und die Summe oben sind die der Übersicht.

### Handlungsstränge und Zeitstrahl

![Der Zeitstrahl](bilder/handbuch/zeitstrahl.png)

**Zeitstrahl** (`Strg+F5` oder der Knopf mit der Uhr, nur in einem Projekt).
Jeder Handlungsstrang ist eine farbige Linie, an der seine Szenen hängen. Wo
lange nichts an ihr hängt, ruht er – das sieht man hier auf einen Blick.

- **Zwei Sichten:** *Kapitel* zeigt, wie erzählt wird, *Zeit*, wie es
  geschieht: je Tag eine Reihe, mit Wochentag und dem Abstand zur vorigen. Was
  keine Zeit hat, steht ganz unten. Ein **↶** heißt: die Szene geschieht vor
  dem, was schon erzählt ist.
- **Stränge:** **+ Strang** legt einen an, sein Name lässt sich gleich im Kopf
  tippen; das Menü daneben versetzt oder entfernt ihn (die Szenen bleiben).
  Eine Szene kann zu mehreren gehören.
- **Ziehen:** in eine andere Spalte heißt in einen anderen Strang, in eine
  andere Reihe in ein anderes Kapitel oder auf einen anderen Tag – „abends“
  bleibt dabei stehen. Nach Kapiteln geht es auch genau vor oder hinter eine
  andere Karte. `Strg+Z` nimmt es zurück, samt Tag und Strang.
- **In den Angaben zur Szene** (`F7`) stehen dazu das Feld *Wann?* und ein
  Knopf je Strang. Verstanden wird, was man so hinschreibt: „3. Mai 1890,
  abends“, „3.5.1890 14:30“, „Mai 1890“, „Ende Mai“, „Sommer 1890“, „1890“ –
  oder ohne Kalender „Tag 4, mittags“ und „Jahr 3, Tag 12“. Feste Feiertage
  sind ein Tag: „Heiligabend 1923“, „2. Weihnachtstag“, „Silvesternacht“,
  „Neujahr 1924“, auch „am Abend des zweiten Weihnachtstags“, ebenso Dreikönig,
  Allerheiligen, Martini, Nikolaus und andere. Ostern, Pfingsten, Fronleichnam, Fastnacht,
  Totensonntag und die Advente rechnet es aus dem Jahr: „Ostern 1924“ ist der 20. April.
  Als Tageszeit gilt von „frühmorgens“, „im Morgengrauen“ und „früh“ bis „spät“
  und „Mitternacht“, was man so sagt; „Weihnachten“ ist keine Nacht und „später“
  keine Uhrzeit.
  Zusammen gilt beides: „9 Uhr abends“ ist 21 Uhr, „2 Uhr nachts“ bleibt 2 Uhr.
  Die Uhr darf auch in Worten stehen: „halb neun“, „Viertel nach neun“, „viertel
  neun“ (8:15) und „dreiviertel neun“, „fünf vor halb neun“, „kurz nach acht“,
  „gegen elf“, „vier Uhr nachmittags“, „zehn Uhr dreißig“, „halb eins nachts“ (0:30) und
  „zwei Stunden nach Mitternacht“. „Zwischen acht und neun Uhr“ zählt ab acht.
  „Am letzten Januartag 1924“ ist der 31., „in der ersten Januarwoche 1924“ Anfang Januar.
  Ein Tag davor oder danach rückt: „zwei Tage nach Weihnachten 1923“ ist der 27.,
  „am Abend vor Silvester“ der 30. abends, „eine Woche vor dem 3. Mai“ der 26. April.
  Ebenso „am dritten Tag nach Neujahr“, „am Sonntag vor Weihnachten 1923“, „am Samstagabend
  nach Neujahr 1924“, „am Vorabend
  von Allerheiligen“, „einen Monat nach“ und „ein Jahr nach“ – und „am Abend nach der
  Schlacht, 3. Mai“ bleibt der 3. Mai. „Kurz vor“ und „ein paar Tage nach“ sagen nicht,
  wie weit: da gilt der Tag selbst.
  Darunter steht, wie es gelesen wurde.
- Klick, Doppelklick, Pfeiltasten, Filter und Summe sind wie an der Pinnwand.

### Beziehungsbrett

![Das Brett mit vier Karten, farbigen Linien dazwischen und der gewählten Beziehung rechts](bilder/handbuch/beziehungen.png)

**Wer steht zu wem, und wie?** *Beziehungen* in der Leiste links oder
`Strg+Umschalt+F5` zeigt die Figuren als Karten auf einer freien Fläche. Es sind
dieselben Karten wie unter *Karten*; die Figuren liegen von selbst da, Orte und Dinge
holt *Dazuholen …*. Eine neue Figur kommt rechts neben das, was schon liegt, mit so
viel Abstand, dass das Schild einer Beziehung dazwischen passt. Ein langer Name steht
etwas kleiner, damit er ganz auf die Karte passt.

- **Schieben und verbinden:** Karten lassen sich mit der Maus verschieben. Zeigt man
  auf eine, erscheint an ihrem Rand ein Kreis; von dort zieht man eine Linie zu einer
  anderen. Das Mausrad zoomt, der leere Grund schiebt das ganze Brett.
- **Zwei Sichten:** Rechts steht, welcher Art die Beziehung ist – Familie, Liebe,
  Freundschaft, Feindschaft, Geheimnis oder eine eigene, jede mit ihrer Farbe – und
  was jeder der beiden über den anderen denkt. Das muss nicht dasselbe sein.
- **Im Lauf des Buchs:** *Später wird es anders* legt einen neuen Stand an, der ab
  einem Kapitel gilt. Der Regler unter dem Brett geht durch die Kapitel und zeigt, wie
  es dann steht; wer noch nicht aufgetreten ist, bleibt blass, samt seinen Linien.
- **Mit dem Text verbunden:** Unter jeder Beziehung stehen die Szenen, in denen beide
  vorkommen, und ein Klick öffnet sie. Gepunktete Linien zeigen Figuren, die sich oft
  begegnen und noch keine Beziehung haben; *Hinweise* schaltet sie ab.
- **Beim Schreiben** steht in der Karte einer Figur, wie sie zu den anderen steht, und
  zwar in dem Kapitel, das gerade auf dem Blatt liegt.
- **Als Bild …** speichert das ganze Brett als PNG, PDF oder SVG.

Mit der Tastatur: Pfeile rücken die gewählte Karte, `+`, `-` und `0` zoomen, `Entf`
nimmt die Karte vom Brett oder entfernt die Beziehung. Alles steht lesbar in
`beziehungen.md` neben `projekt.rauch` und ist in den Sicherungen dabei. Heißt eine
Karte oder ein Kapitel anders, zieht die Datei mit.

### Bilder auf den Karten

**Wie sieht sie aus?** Jede Karte – Figur, Ort oder Ding – kann ein Bild bekommen.
Oben links auf der Karte sitzt ein Feld; ein Klick darauf öffnet die Bildwahl, oder
man zieht ein Bild aus dem Dateimanager darauf. Das
Bild landet bei den anderen des Projekts in `bilder/`, die Karte merkt es sich mit
einer Zeile `Bild: bilder/…` und es ist in den Sicherungen dabei.

- **Auf dem Brett** stehen die Bilder vorn auf den Karten: Figuren rund, Orte und
  Dinge mit runden Ecken. Wer im gewählten Kapitel noch nicht aufgetreten ist, bleibt
  auch im Bild blass. *Als Bild …* nimmt sie mit, in PDF und SVG fein genug für den
  Druck.
- **Ohne Bild** zeigt das Feld die Anfangsbuchstaben auf der Farbe der Art, das Brett
  bleibt wie bisher. Haben zwei Figuren dieselben, kommt dazu, was sie
  unterscheidet: Hans Schmidt ist „HaS“, Heike Selke „HeS“.
- **Wieder weg:** Mit der Maus über dem Bild erscheint oben rechts ein Kreuz; mit der
  Tastatur nimmt `Entf` es weg, `Eingabe` wählt ein anderes. Die Datei bleibt liegen –
  der Text kann sie noch nennen.

Fotos vom Telefon stehen richtig herum, auch wenn die Kamera sie nur mit einem
Vermerk gedreht hat.

### Recherche

![Die Recherche neben dem Text](bilder/handbuch/recherche.png)

**Recherche** (`F12` oder der Knopf links, nur in einem Projekt). Alles, was
man für das Buch sammelt, steht neben dem Text: Notizen, Zitate mit ihrer
Quelle, Links, Bilder und Dokumente.

- **Sammeln:** das **+** unter der Liste, *Menü → Projekt → In die Recherche*
  oder am schnellsten `Strg+Umschalt+V`: eine Adresse aus der Zwischenablage
  wird ein Link, Text ein Zitat, ein Bildschirmfoto ein Bild, kopierte Dateien
  kommen als Dateien herein; Dateien lassen sich auch aus dem Dateimanager
  auf die Liste ziehen. Dateien werden ins Projekt **kopiert**, das
  Original bleibt, wo es ist.
- **Verknüpfen:** jeder Eintrag kann zu Szenen und Karten gehören. Ein Klick
  auf die Verknüpfung geht dorthin, und bei der Szene (`F7`) steht, wie viel
  zu ihr und ihren Figuren, Orten und Dingen gesammelt ist. Wird eine Szene
  oder Karte umbenannt, zieht die Verknüpfung mit.
- **Finden:** suchen in Titel, Quelle und Text, dazu nach Art oder nur, was
  zur offenen Szene gehört.
- **Ins Blatt** setzt ein Zitat hinter den Absatz, in dem man schreibt, die
  Quelle als Notiz darunter; sie steht später nicht im Buch.
- **Öffnen** zeigt die Webseite im Browser und die Datei in ihrem Programm.
  Auch ein PDF geht dort auf: Rauchzeichen selbst zeigt nur Bilder. Programme
  und Skripte nimmt es nicht auf und öffnet es nicht.

Links werden nur gemerkt, nicht abgerufen. Entferntes liegt im Papierkorb des
Projekts.

### Alle Notizen

![Rechts alle Notizen des Buchs mit Haken, links im Text die Stelle dazu](bilder/handbuch/notizen.png)

**Was noch zu tun ist, auf einen Blick.** `Strg+M` oder *Notizen* in der Leiste
links sammelt, was im Text als Notiz steht (`Strg+Umschalt+M`) und was zu den
Szenen notiert ist (`F7`), Szene für Szene durch das ganze Buch.

- **Ein Klick zeigt die Stelle,** auch wenn die Szene gerade nicht offen ist.
- **Der Haken davor erledigt sie.** Auf dem Blatt ist sie dann durchgestrichen und
  aus der Liste verschwindet sie beim nächsten Öffnen, nicht schon unter der Maus.
  Ein zweiter Klick macht sie wieder offen; im offenen Text geht auch Rückgängig.
- **Offen, erledigt oder alles** wählt man oben. *Alle* zeigt auch die Quellen, die
  die Recherche in den Text setzt; abzuhaken gibt es dort nichts.
- **Im Text** steht der Haken vorn in der Notiz: `<!-- ✓ Karte prüfen -->`. Wer
  `[x]` schreibt, meint dasselbe.

Eine Notiz darf über mehrere Absätze gehen. Bisher kam dann alles nach ihrem
ersten Absatz mit ins Buch; jetzt bleibt sie ganz draußen. Auch als Wörter zählen
Notizen nicht mehr, die Zahlen können darum etwas kleiner sein als vorher.

### Exposé

![Das Exposé auf dem Blatt, unten die Leiste mit Auffrischen, Ausgeben und Zum Buch](bilder/handbuch/expose.png)

**Das Buch auf ein, zwei Seiten, für Verlag und Agentur.** *Exposé entwerfen* im Feld
*Buch* (`Strg+E`, ganz unten) oder *Projekt → Exposé für den Verlag* schreibt einen
Entwurf aus dem, was im Projekt schon steht. Danach ist er ein Text wie jeder andere.

- **Was es weiß, trägt es ein:** Titel und Autor, den Umfang in Normseiten, den Stand
  der Arbeit, die wichtigsten Figuren aus den Karten und die Handlung aus den
  Zusammenfassungen der Szenen (`F7`), je Kapitel ein Absatz. Die Anschrift kommt aus
  dem Impressum, sonst aus dem Absender der Briefe; was dort noch in eckigen Klammern
  steht („[Postleitzahl und Ort]“), bleibt eine Lücke.
- **Was es nicht weiß, steht in eckigen Klammern:** Genre, für wen, worum es geht, wer
  du bist. `Strg+J` springt von Lücke zu Lücke, und fehlt einem Kapitel jede
  Zusammenfassung, steht auch dort eine.
- **Auffrischen …** holt Umfang, Stand, Figuren und Handlung neu, wenn am Buch
  weitergeschrieben wurde, und die Anschrift, solange dort noch die Lücke steht. Alles andere bleibt, und `Strg+Z` nimmt es zurück. Was dabei
  aus dem Buch kommt, zählt nicht für das Schreibziel des Tages.
- **Anführungen und Gedankenstriche** aus Zusammenfassungen und Karten stehen im
  Entwurf so, wie sie beim Tippen auf dem Blatt würden; in den Feldern bleibt, was
  dort steht. (*Beim Tippen berichtigen* ausgeschaltet: auch hier bleibt alles.)
- **Ausgeben …** stellt auf Word, ohne Titelseite und Inhalt; PDF und Drucken gehen
  genauso. Die Einstellungen für das Buch bleiben, wie sie waren.
- **Zum Buch** führt zurück ins Projekt.
- **Prüfen:** Rechtschreibung und Stil kennen die Namen des Buchs – Figuren,
  Titel und Autor sind weder Tippfehler noch Wiederholungen.

Viele Verlage möchten ein bis drei Seiten in der Gegenwart, und sie möchten wissen, wie
es ausgeht. Je genauer die Zusammenfassungen, desto weniger bleibt zu tun; erfinden
oder kürzen tut das Programm nichts. Das Exposé liegt als `Exposé.md` neben
`projekt.rauch`, kommt nicht ins Buch und ist in den Sicherungen dabei.

### Was sonst noch hilft

Ein Brief und ein Buchkapitel, von der ersten Zeile bis zum fertigen PDF mit
diesem Programm geschrieben. Was dabei gestört hat, ist behoben:

- **Kein Text geht mit einem Programmfehler verloren.** Geht im Programm etwas
  schief, bleibt das Fenster offen, und was auf dem Blatt steht, liegt
  zusätzlich in `gerettet.md` neben den Einstellungen; was geschah, steht in
  `fehler.txt`. Die Einstellungen kommen jede Minute auf die Platte.
- **Umbenannt wird in der Zeile**, in der der Titel steht, nicht mehr ganz unten.
- **Die Korrektur lässt sich durchklicken:** Der erste Vorschlag steht immer an
  derselben Stelle, und vorn steht, was gleich klingt – für „könen“ also
  „können“, für „loslies“ „losließ“.
- **„DAs“ wird beim Tippen zu „Das“**, auch wenn das Wörterbuch von Windows es
  durchgehen lässt.
- **Briefe unterschreiben sich selbst:** Ist nur noch der Name offen, setzt
  `Strg+J` den des Absenders ein.
- Der Vergleich mit einer Sicherung steht in der Mitte, und die Druckansicht
  schließt sich, wenn ein anderes Buch aufgeht.
- **Öffnen und Speichern fangen dort an, wo man zuletzt war**, für Texte, Bücher
  zum Ausgeben, Bilder und Recherche getrennt – beim ersten Mal in „Dokumente“
  oder „Bilder“, nicht mehr im Ordner des Programms.

## Prüfen

### Rechtschreibung

![Die Rechtschreibung](bilder/handbuch/recht.png)

**Rechtschreibung** (`F4` schaltet sie, in jedem Text). Was das Wörterbuch
nicht kennt, ist rot unterschlängelt; das Wort, an dem man gerade tippt, erst,
wenn die Schreibmarke weiterzieht. Notizen liest sie nicht, und im Fokus ist
Ruhe.

- **Rechtsklick** auf so ein Wort: Vorschläge zum Einsetzen (ein Schritt für
  Rückgängig; was die Korrektur einsetzte, holt `Strg+Z` auch zurück, wenn sie
  schon in der nächsten Szene ist) oder das Wort ins Wörterbuch nehmen. `Umschalt+F4` springt zum
  nächsten.
- **Eigene Wörter** für ein Buch stehen in seinem Ordner in `woerterbuch.txt`,
  die für alle Texte im Datenordner, ein Wort je Zeile. Sie gelten auch am
  Satzanfang und mit Genitiv; ein Rechtsklick auf ein solches Wort nimmt es
  wieder heraus.
- **Namen mit einer Karte** gelten von selbst, auch „Rauks“.
- **Das Wörterbuch** bringt Rauchzeichen nicht mit, es nimmt, was da ist:
  unter Windows die Rechtschreibprüfung des Systems, sonst die
  Hunspell-Wörterbücher des Systems (unter Debian und Ubuntu das Paket
  `hunspell-de-de`) oder die von LibreOffice. Unter *Menü → Rechtschreibung*
  steht die Auswahl, auch Englisch, und jede andere `.dic`-Datei.

Geprüft wird Wort für Wort auf diesem Rechner; der Text verlässt ihn nicht.
Ein falsches Wort, das es auch gibt, kennt jedes Wörterbuch: dafür sind die
Regeln der Korrektur da.

### Korrektur

![Die Korrektur](bilder/handbuch/korrektur.png)

**Korrektur** (`Strg+F4` oder der Knopf links, in jedem Text). Ein Wörterbuch
sieht nur Wörter, die es nicht gibt. Dazu kommen Regeln für das, was
trotzdem falsch ist, auf dem Blatt blau unterschlängelt:

- **Verwechselt und doppelt:** „seid gestern“, „im laufe“, „wieder Willen“,
  „Er nahm dass Buch“, „größer wie“, „garnicht“, „in in“, ein kleiner Satzanfang –
  nicht nach einer Abkürzung („24. Dez. kam er“, „Gartenstr. links“) und nicht nach
  „Nein! rief er“.
- **Die Anrede im förmlichen Brief:** nach „Sehr geehrte …,“ bis zum Gruß – auch
  in einem Brief mitten im Roman – „wie sie wissen“, „ich danke ihnen“, „Können
  sie …“, „für ihr Schreiben“. Nur wo „sie“ sicher die Angeredeten meint; „Die
  Unterlagen? Sie liegen bei“ und „ob sie mitkommen“ bleiben stehen.
- **Kommas und Zeichen:** das Komma vor „dass“ und „weil“, das nach der
  wörtlichen Rede, offene Anführungen, fehlende und doppelte Leerzeichen.

Rechts stehen alle Stellen des ganzen Buchs, Szene für Szene, oder nur die der
offenen. Unten steht die eine, um die es geht, mit Grund und Vorschlägen: ein
Klick setzt ein und geht zur nächsten, auch in die nächste Szene.
*Übergehen* heißt, die Stelle ist richtig so und wird nicht wieder gemeldet
(`uebergangen.txt` im Ordner des Buchs; zurück über das Menü). Geändert wird
auf dem Blatt, `Strg+Z` nimmt es zurück. Grund und Vorschlag zeigt auch ein
Rechtsklick.

**Beim Tippen** wird aus `"so"` gleich „so“, aus ` - ` ein Gedankenstrich, aus
drei Punkten „…“, aus „nciht“ „nicht“ und aus „DAs“ „Das“. Wo etwas ausgelassen ist,
steht ein Apostroph („Sommer ’19“, „so ’ne Sache“, „Hans’ Hund“), und von Jahr zu Jahr der
lange Strich („1914–1918“, „9–17 Uhr“, „–10 Grad“); eine Nummer wie „12-14“
bleibt, wie sie ist. Bricht die Rede ab, geht die Anführung hinter dem Strich zu
(„Ich wollte –“). Aus `'Halt'` wird ‚Halt‘, in der Rede und außerhalb; beim
Glätten bleiben die Zeichen eines Absatzes gerade, wenn eine Anführung darin nicht
wieder zugeht. `Strg+Z` nimmt die
Berichtigung zurück, und dabei bleibt es. Im Menü lässt sie sich abschalten und
die Form der Anführungen wählen: „so“, »so« oder “so”. **Eingefügtes**
(`Strg+V`, Rechtsklick) wird genauso geglättet – nur das Eingefügte, was davor
und dahinter steht, bleibt; `Strg+Z` holt es so zurück, wie es kam. *Zeichen im
Text glätten* macht dasselbe mit einem Text, der schon da ist. Zwischen Tag und
Monat („12. Januar“) setzt es ein geschütztes Leerzeichen: das Datum bricht weder
auf dem Blatt noch im Druck auseinander, auch nicht das, das eine Briefvorlage
selbst einträgt.

Die Regeln sagen lieber nichts als etwas Falsches. Grammatik, die man nur
versteht, wenn man den Satz versteht („Das kleinen Mädchen“), prüfen sie
nicht (dafür ist die Grammatik da); die meisten davon gibt es nur für Deutsch. Der Text verlässt den
Rechner auch hier nicht.

### Grammatik

![Die Grammatik in der Korrektur](bilder/handbuch/grammatik.png)

**Grammatik** prüft Rauchzeichen selbst: „Das kleinen Mädchen“, „ohne
ihrem Mantel“, „Wir hat“, „Nachdem er gegessen hatte, geht er“, „weil er war
unsicher“, „stolz über seinen Ring“, „Er ging lief nach Hause“. Auf dem Blatt
ist es grün unterschlängelt, sobald der Satz zu Ende ist; in der Liste der
Korrektur steht es mit Grund und Vorschlägen wie alles andere.

- **Es ist nichts einzurichten**, und der Text bleibt auf diesem Rechner.
  Dahinter steckt das Modul `grammar` von Drachenhauch mit einem Wörterbuch
  von 550.000 Wortformen. Ein ganzer Roman ist in einer Sekunde geprüft.
- **Es sagt lieber nichts als etwas Falsches.** Namen mit einer Karte, eigene
  Wörter und Notizen lässt es in Ruhe.
- **Alles findet es nicht.** Von 150 falschen Sätzen, die es nicht kannte,
  fand es beim ersten Mal 68, LanguageTool 34. In 9.300 Wörtern richtigem
  Text strich es dabei dreimal zu Unrecht an; das ist seither behoben. Ein
  Lektorat ersetzt es nicht.
- Es kann nur **Deutsch**. Abschalten lässt es sich mit dem vierten Haken im
  Feld der Korrektur.

**LanguageTool dazunehmen** (*Menü → Rechtschreibung → Grammatik auch mit
LanguageTool*): [LanguageTool](https://languagetool.org), ein freies Programm
(LGPL), findet anderes und kann auch Englisch. Rauchzeichen bringt es nicht
mit. Man braucht:

1. **LanguageTool**, rund 250 MB, zum Entpacken
   ([LanguageTool-6.6.zip](https://languagetool.org/download/LanguageTool-6.6.zip)).
2. **Java 17** oder neuer, zum Beispiel von [Adoptium](https://adoptium.net).
   Liegt eine Entwicklungsumgebung von JetBrains oder Android Studio auf dem
   Rechner, nimmt Rauchzeichen deren Java.

Liegt der Ordner `LanguageTool-6.6` im eigenen Benutzerordner, unter Downloads
oder Programme, findet Rauchzeichen ihn selbst; sonst fragt es einmal nach der
Datei `languagetool-server.jar` darin. Es startet LanguageTool auf diesem
Rechner, spricht nur mit ihm und beendet es beim Schließen; solange es läuft,
braucht es rund 850 MB Arbeitsspeicher.

**Gründlich lesen mit Gemma** (der Knopf unten in der Korrektur, auch im Menü
unter *Rechtschreibung*):

![Gemmas Vorschläge, violett auf dem Blatt und in der Liste](bilder/handbuch/gemma.png)

[Gemma](https://ollama.com/library/gemma4) ist ein Sprachmodell von Google. Es
liest die Szene oder das ganze Buch Absatz für Absatz, auf diesem Rechner; der
Text geht nicht ins Netz. Was es anders schriebe, ist violett unterschlängelt
und steht als *Gründlich gelesen* in der Liste.

- **Es findet mehr.** Von denselben 150 falschen Sätzen meldete es 144, 139
  davon mit genau der richtigen Verbesserung; zusammen mit der eigenen
  Grammatik sind es 147.
- **Es irrt sich öfter.** In rund 9.500 Wörtern richtigem Text strich es 18
  Stellen an, die eigene Grammatik keine. Darum setzt es nie selbst etwas ein,
  und wo es einen Satz umschreiben will statt ihn zu berichtigen, schweigt
  Rauchzeichen.
- **Es läuft nur auf Wunsch.** Man schreibt dabei weiter; *Anhalten* geht
  jederzeit. Was es gelesen hat, bleibt gemerkt (`gemma.txt` bei den
  Einstellungen, ohne den Text selbst), beim nächsten Mal liest es nur, was neu ist.
- **Es braucht eine Grafikkarte** mit 12 GB Speicher. Dann liest es gut 2.000
  Wörter in der Minute, einen Roman von 80.000 Wörtern in rund 40 Minuten.
  Läuft daneben ein Spiel, dauert es ein Vielfaches.
- Es kann hier nur **Deutsch**.

Rauchzeichen bringt es nicht mit. Man braucht [Ollama](https://ollama.com/download)
und einmal das Modell, rund 7 GB, in einem Eingabefenster:

```
ollama pull gemma4:12b-it-qat
```

Ein üblich eingerichtetes Ollama findet Rauchzeichen selbst; sonst fragt es
einmal nach `ollama.exe` (*Menü → Rechtschreibung → Gemma einrichten*). Liegt
ein Ordner `modelle` daneben oder eins darüber, nimmt es die Modelle von dort.
Ollama startet mit dem Lesen und endet mit ihm; danach ist die Grafikkarte
wieder frei.

Dazu kommt das Komma vor einer Frage im Nebensatz, „Er
fragte ob sie mitkommt“.

### Namen und Begriffe einheitlich

**Ein Wort, eine Schreibweise:** Über ein langes Buch schleicht sich ein,
dass dasselbe Wort mal so, mal so dasteht – *E-Mail* und *Email*,
*Anna-Lena* und *Annalena*, *Café* und *Cafe*, *Müller* und *Mueller*.
*Rechtschreibung* → *Schreibweisen vereinheitlichen* (Strg+Umschalt+F4)
öffnet rechts ein Feld, das das ganze Buch durchsieht.

![Schreibweisen vereinheitlichen](bilder/handbuch/schreibweisen.png)

- **Was als dieselbe Schreibweise gilt:** mit und ohne Bindestrich,
  Apostroph oder Leerzeichen (*Anna Lena*, wenn es *Annalena* auch gibt),
  ä/ae, ö/oe, ü/ue, ß/ss, ph/f und Akzente (*Café*, *Señor*). Groß und klein
  allein zählt nicht – *Das* am Satzanfang ist kein anderes Wort.
- **Namen der Karten:** Steht ein Name einer Figur, eines Orts oder einer
  Sache mit einem Buchstaben anders im Text (*Elenda* statt *Elanda*,
  vertauscht, einer zu viel oder zu wenig), steht er in der Liste, mit
  *Karte* daneben. Gebeugte Formen (*Elandas*, nur mit angehängtem s) und
  Wörter, die das Wörterbuch kennt, bleiben draußen.
- **Die Liste:** je Wort eine Zeile mit allen Formen und wie oft sie stehen,
  oben, was am häufigsten anders steht. Darunter die Formen des gewählten
  Worts, jeweils mit „12-mal in 5 Szenen“. Vorgeschlagen ist der Name der
  Karte, sonst die häufigste Form, bei Gleichstand die, die das Wörterbuch
  kennt, dann die mit Umlaut, ß oder Akzent (*Müller* vor *Mueller*); ein
  Klick auf eine andere Form macht sie zur geltenden.
- **Nächste Stelle** springt zur nächsten anderen Schreibung, auch in die
  nächsten Szenen und am Ende wieder vorn – im Kapitel am Stück bleibt das
  Kapitel auf dem Blatt.
- **Alle angleichen** setzt nach einer Rückfrage die geltende Form an jede
  Stelle, in allen Szenen und in den Titeln der Teile, Kapitel und Szenen;
  wo ein Wort groß anfängt, fängt auch die neue Form groß an. Die Titel
  zählen in der Liste mit („3-mal in 2 Szenen und in einem Titel“). Mit *Änderungen verfolgen* bleibt das Alte als gelöscht
  stehen. *Letztes Angleichen zurücknehmen* holt es zurück, außer in Szenen,
  die man seither geändert hat.
- **ß und ss:** Kennt das Wörterbuch beide Formen (*Masse*, *Maße*), sind es
  zwei Wörter und keine Schreibweisen. Ein zusammengesetztes Wort zählt dabei
  nur, wenn das Wörterbuch auch seinen hinteren Teil allein kennt – Windows
  nimmt *Hafenstrasse*, aber nicht *Strasse*.
- **Noch nicht:** Wörter aus zwei Teilen erkennt Rauchzeichen nur, wenn
  beide groß anfangen; der Titel des Buchs bleibt, wie er ist. Was man
  nach dem Öffnen schreibt, zählt erst nach *Neu prüfen*.

### Stil

![Die Stilprüfung](bilder/handbuch/stil.png)

**Stilprüfung** (`F6`, in jedem Text). Solange das Feld rechts offen ist,
sind die Stellen auf dem Blatt hinterlegt; ein Klick in die Liste springt hin.
Jede Art lässt sich abwählen, und ist das Feld zu, liest niemand mit.

- **Wiederholungen:** dasselbe Wort noch einmal innerhalb von 30 Wörtern.
  Gebeugt zählt es auch („Drache“, „Drachen“), kleine Wörter wie „ich“, „aber“ und
  „haben“ nur, wenn sie doppelt hintereinander stehen. Kurze zählen mit: dreimal
  „sah“ fällt auf, dreimal „und“ nicht. Namen mit einer Karte
  dürfen sich wiederholen, feste Wendungen wie „Schritt für Schritt“ oder
  „Seite an Seite“ ebenso.
- **Füllwörter:** gut hundert von „allerdings“ bis „ziemlich“.
- **Lange Sätze** ab 30 Wörtern.
- **Schwere Absätze** und die **Lesbarkeit** des ganzen Textes, nach dem
  Lesbarkeitsindex LIX: Wörter je Satz und der Anteil langer Wörter. Unter 40
  liest sich ein Text leicht, ab 50 schwer.

Ein Absatz ist eine Zeile, wie auf dem Blatt: Ein Satz läuft nicht über einen
Listenpunkt, die Anrede eines Briefs oder eine Zeile mit Doppelpunkt hinweg.

Geprüft wird die offene Szene, nach festen Regeln und nur auf Deutsch. Nicht jeder Treffer ist ein Fehler.

### Im ganzen Projekt suchen

![Die Suche im ganzen Projekt](bilder/handbuch/suche.png)

**Im ganzen Projekt suchen** (`Strg+Umschalt+F`, *Menü → Bearbeiten* oder der
Knopf in der Suchleiste). Rechts stehen die Treffer aller Szenen mit etwas
Text davor und danach; ein Klick springt hin, `F3` und `Umschalt+F3` gehen
von Treffer zu Treffer, auch in die nächste Szene. Auf Wunsch zählen Groß-
und Kleinschreibung oder nur ganze Wörter. Beim Schreiben bleibt die Liste
auf dem Stand des Textes.

**Ersetzen** geht einzeln oder in allen Szenen auf einmal, etwa wenn eine
Figur einen neuen Namen bekommt. „Alle ersetzen“ fragt vorher, an wie vielen
Stellen, und lässt sich **zurücknehmen**, bis das Projekt zugeht; eine Szene,
die seither jemand geändert hat, bleibt dabei, wie sie ist. Lässt sich eine
Szene nicht schreiben, bleibt das ganze Buch beim Alten.

Die **Titel** von Szenen, Kapiteln und Teilen gehören dazu: Unter der Liste
steht, in welchen Titeln das Gesuchte vorkommt, und „Alle ersetzen“ benennt
sie mit um – so heißt „Der Weg zum Pfarrhaus“ danach „Der Weg zum Pfarrhof“.
Zurücknehmen gibt auch den Titeln ihren alten Namen.

Durchsucht werden nicht die Zusammenfassungen und Notizen rechts und nicht
die Karten: dort ändert man einen Namen von Hand.
Die Liste zeigt höchstens 300 Treffer, ersetzt werden alle.

## Fassungen und Sicherungen

### Fassungen einer Szene

![Eine Fassung im Vergleich](bilder/handbuch/fassungen.png)

**Fassungen** (`Umschalt+F7` oder der Knopf in den Angaben zur Szene, nur in
einem Projekt). Vor dem Umschreiben hält man fest, wie die Szene jetzt ist,
und schreibt dann frei drauflos: zurück geht es immer.

- **Festhalten:** `Strg+F7` oder der Knopf rechts, mit einem Namen („Erster
  Entwurf“) oder ohne, dann heißt die Fassung nach ihrem Zeitpunkt. Derselbe
  Stand liegt nie zweimal da.
- **Vergleichen:** ein Klick auf eine Fassung legt sie über den Text. Rot
  durchgestrichen ist, was seither weg ist, grün, was neu ist, Wort für Wort,
  auch mitten im Absatz. `F3` und `Umschalt+F3` gehen von Stelle zu Stelle.
  *Fassung* zeigt nur den Text von damals.
- **Zurückholen:** eine einzelne Stelle oder alles. Vor dem Ganzen wird
  festgehalten, was gerade auf dem Blatt steht, und beides lässt sich mit
  `Strg+Z` zurücknehmen. Für das Schreibziel zählt es nicht noch einmal.
- `Esc` oder *Auf dem Blatt* führt zurück zum Schreiben. Wird die Szene
  umbenannt, ziehen ihre Fassungen mit; was man entfernt, liegt im Papierkorb
  des Projekts.

Festgehalten wird der Text, nicht Stand, Zusammenfassung und Notiz.

### Sicherungen

![Ein Stand von gestern im Vergleich](bilder/handbuch/sicherungen.png)

**Sicherungen entstehen von selbst**, zu jedem Buch, jedem Text und auch zum
Entwurf ohne Datei: beim Öffnen, beim Schreiben alle zehn Minuten, vor dem
Ersetzen im ganzen Projekt und beim Schließen – immer nur, wenn sich etwas
geändert hat. Von heute und gestern bleibt jeder Stand, aus den letzten
dreißig Tagen der letzte je Tag, davor der letzte je Monat.

- **Ansehen und zurückholen** (*Menü → Sicherungen*, `Strg+Umschalt+F7`): ein
  Klick auf einen Zeitpunkt zeigt, was seither anders ist, wie bei den
  Fassungen; von dort kommt eine einzelne Stelle oder alles zurück.
- **Ganzes Buch von damals …** legt das Buch, wie es da war, in einen neuen
  Ordner und öffnet es. Das von heute bleibt unberührt.
- **Ist der Ordner eines Buchs verschwunden**, bietet die Startseite an, es aus
  der letzten Sicherung wiederherzustellen.
- **Wo sie liegen:** je Buch ein Ordner mit gewöhnlichen ZIP-Dateien im
  Datenordner, nicht beim Buch; die Bilder daneben unter `bilder`. Einen anderen Platz, zum Beispiel auf einer
  zweiten Platte, nennt in der `einstellungen.ini` die Zeile
  `sicherungen=E:/Sicherungen` unter `[datei]`.
- **Was nicht darin ist:** die Fassungen, die Dokumente der Recherche (PDF und
  andere) und der Papierkorb. Und solange sie auf derselben Platte liegen,
  helfen sie nicht, wenn die Platte kaputtgeht.

**Ändert ein anderes Programm die Datei** – OneDrive, ein anderer Editor, ein
zweites Rauchzeichen –, überschreibt Rauchzeichen das nicht mehr still. Steht
auf dem Blatt nichts Neues, lädt es den anderen Stand (mit `Strg+Z` zurück).
Sonst fragt unten eine Leiste: *Vergleichen*, *Anderen laden* oder *Meinen
behalten*; bis zur Antwort bleibt die Datei, wie sie ist. Der Stand, der
weicht, liegt danach in den Sicherungen. Für die Gliederung eines Buchs
(`projekt.rauch`) fragt es nicht: dort gilt die offene, die andere liegt
ebenfalls in den Sicherungen.

### Bilder in den Sicherungen

![Die Bildleiste mit der Uhr, rechts die Sicherungen](bilder/handbuch/bildsicherung.png)

**Die Sicherungen nehmen auch die Bilder mit**: die im Text, das
Titelbild und die der Recherche. Ein gelöschtes oder überschriebenes Bild ist
damit nicht mehr verloren.

- **Ein Bild von früher:** Steht die Schreibmarke in einem Bild, erscheint in
  seiner Leiste eine Uhr, sobald davon ein früheres Aussehen gesichert ist. Sie
  nennt Zeitpunkt und Größe; ein Klick holt das Bild zurück. Das von eben kommt
  vorher selbst in die Sicherungen, und geht das nicht, bleibt alles, wie es ist.
- **Text und Bild zusammen:** Holt man eine Stelle oder einen ganzen Stand
  zurück, kommen fehlende Bilder mit, so wie sie damals waren. Ein Bild, das noch
  da ist, wird dabei nie überschrieben.
- **Es braucht wenig Platz:** Jedes Bild liegt nur einmal da, egal wie viele
  Stände es nennen, und geht mit dem letzten davon.
- **Ließ sich ein Bild nicht sichern**, ist der Text trotzdem gesichert, und das
  Feld *Sicherungen* nennt das Bild.

Titelbild und Bilder der Recherche kommen mit *Ganzes Buch von damals …* zurück.

## Schreibstatistik

### Tage, Wochen und Monate

![Ein Lied steht mittig, seine Unterschrift rechts; daneben die Schreibstatistik](bilder/handbuch/statistik.png)

**Die Schreibstatistik** öffnet der Kalender unten rechts, `Strg+Umschalt+G`
oder das Menü. Sie zeigt, wie viel an welchem Tag dazukam.

- **Tage, Wochen oder Monate** als Balken; die Maus darüber nennt Tag und Zahl,
  die Linie ist das Tagesziel.
- **In Zahlen:** diese Woche, dieser Monat, alles zusammen, wie viel ein Schreibtag
  im Schnitt bringt, der beste Tag und wie viele es in Folge sind.
- **Wann das Buch fertig ist,** wenn es so weitergeht wie in den letzten dreißig
  Tagen, freie Tage eingerechnet. Dazu braucht das Buch ein Ziel (`Strg+G`).
- **Nur dieses Buch** lässt alles andere weg, was man sonst noch schreibt.
- **Als Tabelle** speichert sie alle Tage für Excel oder LibreOffice.

Gezählt wird, was dazukommt, abzüglich dessen, was am selben Tag im selben Text
wieder verschwindet. Was man streicht, ohne an dem Tag geschrieben zu haben, zählt
nicht gegen einen. Die Zahlen stehen in `schreibtage.txt` im Datenordner und gehen
nirgendwohin. Sie fangen mit dieser Fassung an; wie viel früher an einem Tag
entstand, weiß Rauchzeichen nicht.

### Schreibsprints und Tagesverlauf

**Eine feste Zeit lang nur schreiben:** Unten in der Schreibstatistik
(`Strg+Umschalt+G`) steht der *Schreibsprint*. Man wählt, wie lange er
läuft, und auf Wunsch, wie viele Wörter es werden sollen; `Strg+Umschalt+K`
oder *Los* fängt an.

![Ein Sprint läuft, darüber die Stunden, zu denen geschrieben wurde](bilder/handbuch/sprint.png)

- **Während des Sprints** zählt die Uhr groß rückwärts, darunter steht, wie
  viel schon dazukam und wie weit es noch bis zum Ziel ist. Unten in der
  Statusleiste steht beides auch, wenn die Statistik zu ist oder man im
  Fokus schreibt.
- **Gezählt wird, was der Sprint bringt:** was dazukommt, abzüglich dessen,
  was man in der Zeit streicht – in jedem Text, an dem man schreibt.
- **Ist die Zeit um,** sagt es die Statusleiste: „412 Wörter in 25 Minuten,
  16,5 je Minute – Ziel erreicht“. *Beenden* oder noch einmal
  `Strg+Umschalt+K` hört vorher auf; das steht dann mit dabei. Wer gleich
  wieder aufhört, ohne etwas zu schreiben, hat keinen Sprint gemacht.
- **Die letzten drei** stehen unter der Uhr, dazu, wie viel alle Sprints im
  Schnitt je Minute bringen und was der beste brachte. Sie stehen in
  `sprints.txt` im Datenordner.

**Zu welcher Stunde geschrieben wird:** *Über den Tag (30 Tage)* zeigt in der
Statistik 24 Balken, einen je Stunde, mit allem, was in den letzten dreißig
Tagen zu dieser Stunde entstand; die Maus darüber nennt die Zahl. Bei den
Zahlen steht dazu die *beste Stunde*. Was man streicht, nimmt erst der Stunde
etwas, in der es geschieht, dann denen davor am selben Tag.

- **Die Stunden zählen alles zusammen,** was man schreibt; *Nur dieses Buch*
  gibt es dafür nicht. Sie stehen in `schreibstunden.txt` und fangen mit
  dieser Fassung an.

## Ausgeben und Austauschen

### Als Buch ausgeben

![Das Ausgeben als Buch](bilder/handbuch/ausgabe.png)

**Als Buch ausgeben** (`Strg+E` oder *Menü → Als Buch ausgeben*, in jedem
Text). Rechts stehen Format, Titel, Autor und Umfang; **Vorschau** öffnet das
Ergebnis im Programm, das der Rechner dafür vorsieht, **Speichern** legt es ab.

- **PDF, gesetzt wie ein Buch:** Titelseite, Inhalt mit Seitenzahlen, jedes
  Kapitel auf einer neuen Seite, Blocksatz mit Silbentrennung, und kein Absatz
  lässt eine einzelne Zeile zurück. Dazu Schrift, Größe und das Format: A4,
  A5, A6, gängige Buchformate von 12 × 19 bis 17 × 24 cm, zwei amerikanische
  oder ein **eigenes Maß** in Millimetern.
- **PDF als Normseite** für Verlage: 30 Zeilen zu höchstens 60 Zeichen in
  Schreibmaschinenschrift.
- **EPUB** für Lesegeräte, mit Titelbild (JPG oder PNG), Autor und einem
  Inhalt zum Antippen.
- **HTML** als eine einzige Datei.
- **Umfang:** in einem Projekt das ganze Buch, ein Teil, ein Kapitel oder nur
  die Szenen mit dem Stand „Fertig“.

Notizen, Karten und Zusammenfassungen kommen nie hinein. Die Trennmuster
bringt Rauchzeichen nicht mit, es nimmt die von LibreOffice oder vom System
(unter Debian und Ubuntu das Paket `hyphen-de`); ohne sie bleiben die Wörter
ganz. Auch die Buchschriften sind die des Rechners, eine ist immer dabei.
Andere Formate als A4, A5 und A6 braucht ein Drachenhauch, das neuer ist als
die Fassung 2026.62; mit dieser bietet Rauchzeichen nur die drei an.

### Widmung und Impressum

![Titelseite, Impressum, Widmung und Inhalt, wie sie im PDF aufeinander folgen](bilder/handbuch/titelei.png)

**So fängt ein Buch an.** Im Feld *Buch* (`Strg+E`) stehen unter *Titelseite und
Inhalt* zwei neue Felder. Was darin steht, bekommt vorn eine eigene Seite; ein
leeres Feld lässt die Seite weg.

![Rechts die Felder für Widmung und Impressum](bilder/handbuch/widmung.png)

- **Die Widmung** steht rechts auf einer Seite für sich, in der Mitte. `Strg+I`
  macht sie kursiv, `:-:` und `-:` am Zeilenanfang richten aus wie auf dem Blatt.
- **Das Impressum** steht klein unten auf der Rückseite der Titelseite. *Vorschlag
  einsetzen* schreibt einen Anfang mit Jahr und Autor; was das Programm nicht weiß,
  steht in eckigen Klammern. *Nächste Lücke ausfüllen* oder `Strg+J` führt hin, und
  ist beim Ausgeben noch eine offen, sagt es das Feld unten. Welche Angaben ein
  Impressum braucht, hängt vom Land und vom Verlag oder Anbieter ab; das prüft das
  Programm nicht.
- **In jedem Format:** PDF, EPUB und Word bekommen eigene Seiten, auf der Webseite
  steht das Impressum ganz unten. Nicht dabei sind beide in Normseiten und wenn nur
  ein Teil oder Kapitel ausgegeben wird. Aus einer Word-Datei, die Rauchzeichen
  geschrieben hat, kommen sie wieder zurück.
- **Ein Nachwort** braucht kein eigenes Feld: Es ist einfach das letzte Kapitel. In
  einem Buch mit Teilen legt man es als eigenen Teil an, sonst steht es im Inhalt
  unter dem letzten.

Beides gehört zum Projekt und steht in `projekt.rauch`, also auch in den Sicherungen.

Wer in einem Feld am Rand schrieb und `Strg+I` drückte, änderte bisher unbemerkt den
Text auf dem Blatt. Das ist vorbei: Fett und kursiv gelten in Widmung und Impressum
dort, wo die Schreibmarke steht, und in den anderen Feldern sagt das Programm, dass
es nur auf dem Blatt geht.

### Druckfertig für den Selbstverlag

**Ein Buch zum Drucken lassen:** Wer bei KDP, BoD, epubli oder tredition
selbst verlegt, braucht zwei PDFs: den Innenteil und den Umschlag. Unter
*Als Buch ausgeben* (Strg+E) → *PDF – gesetztes Buch* gibt es dafür den
Abschnitt *Drucken lassen*.

- **Druckvorlage für den Selbstverlag:** Die Seiten bekommen gespiegelte
  Ränder – innen am Bund mehr, außen weniger, auf linken Seiten wie auf
  rechten. Wie viel innen nötig ist, hängt an der Dicke des Buchs (die Tafel
  von KDP: 9,6 mm bis 150 Seiten, 12,7 mm bis 300 und so weiter); wird das
  Buch dicker, setzt Rauchzeichen es mit mehr Rand noch einmal. Teile und
  Kapitel beginnen auf einer rechten Seite, davor bleibt, wo nötig, eine
  Seite ohne Zahl leer, und die Zahl der Seiten ist gerade.
- **Geprüft vor dem Hochladen:** Unter dem Ergebnis steht, was auffallen
  sollte – zu wenige oder zu viele Seiten, die Ränder gegen das, was KDP
  verlangt, wie viele Seiten leer bleiben, Seiten mit Farbe (die kosten den
  Farbdruck), Bilder mit weniger als 300 dpi samt Seite und Zeichen, die keine
  Schrift hat.
- **Umschlag dazu:** Ein zweites PDF neben dem Innenteil
  (*Name – Umschlag.pdf*): Rückseite, Rücken und Vorderseite in einem Stück,
  ringsum der Beschnitt. Vorn steht das Titelbild bis an den Rand, aus der
  Mitte so beschnitten, dass es passt; ohne Bild stehen dort Titel und Autor.
  Rücken und Rückseite bekommen die Farbe des Bilds im Mittel, die Schrift
  darauf ist hell oder dunkel, wie es sich abhebt.
- **Der Rücken:** Seine Breite rechnet Rauchzeichen aus der Zahl der Seiten
  und dem Papier (KDP weiß oder cremefarben). BoD und epubli nennen sie nur
  in ihrem Coverrechner: von dort trägt man sie ein, den Beschnitt schlägt
  Rauchzeichen vor (BoD 5 mm, epubli 3 mm). Für einen anderen Dienst trägt
  man beides so ein, wie er es nennt. Ab 79 Seiten stehen
  Autor und Titel darauf, wenn er breit genug ist – deutsch von unten nach oben, englisch von oben
  nach unten.
- **Hinten der Klappentext:** ein eigenes Feld, bei einem Projekt in seiner
  Gliederung gesichert; was nicht mehr darauf passt, wird gemeldet.
- **Der Strichcode:** Steht im Impressum eine ISBN (`ISBN 978-3-…`, auch
  eine alte zehnstellige), setzt Rauchzeichen ihren Strichcode (EAN-13) unten
  rechts auf die Rückseite – in voller Größe, schwarz auf einem weißen Feld,
  darüber die ISBN, darunter die Ziffern. Eine Nummer, deren Prüfziffer nicht
  stimmt, wird gemeldet; ohne ISBN bleibt der Platz frei für den Strichcode,
  den der Druckdienst eindruckt. BoD verlangt ihn auf der Rückseite; epubli
  druckt ihn selbst, dazu unten links einen Code für die Druckerei – für
  epubli setzt Rauchzeichen darum keinen, und die Prüfung meldet, wenn auf
  der letzten Seite etwas steht (dort druckt epubli unten rechts noch einen).
- **Noch nicht:** PDF/X, CMYK (die Farben bleiben RGB, die Dienste rechnen
  um), Schnittmarken, Klappen und feste Einbände. Die Rückenbreite rechnet
  Rauchzeichen nur für KDP selbst aus.

### Word-Dateien

![Ein Buch als Word-Datei ausgeben](bilder/handbuch/word.png)

**Eine `.docx` öffnen** geht wie bei jedem anderen Text (`Strg+O`, oder als
Datei beim Start). Das Original bleibt, wie es ist: sein Inhalt kommt als neuer
Text auf das Blatt. Hat es Kapitel, fragt Rauchzeichen, ob daraus ein **Buch**
werden soll, mit Teilen, Kapiteln, Szenen, Titel und Autor.

- **Es bleiben** Überschriften, fett und kursiv, Zitate, Listen und
  Szenenwechsel, dazu **Fußnoten und Bilder** mit Unterschrift und Breite.
  Endnoten werden Fußnoten, **Kommentare** stehen danach als Notiz im Text, mit
  dem Namen davor. Mit Bildern fragt Rauchzeichen gleich, wohin der Text soll.
- **Überarbeitete Texte** kommen mit ihren Änderungen: Eingefügtes steht
  unterstrichen, Gelöschtes durchgestrichen, zum Annehmen oder Ablehnen
  (*Bearbeiten → Änderungen*).
- **Ohne Formatvorlagen** geschrieben? Dann gilt als Kapitel, was so aussieht:
  „Kapitel 3“, „Prolog“, oder eine fette oder mittige Zeile auf einer neuen
  Seite. Seltene Leerzeilen zwischen zwei Absätzen werden Szenenwechsel.
- **Es fehlen** Zeichnungen ohne Text und das Aussehen bis auf die Farben;
  Tabellen bleiben Tabellen, verbundene Zellen aber nicht: was darin steht,
  kommt in eine einzelne Zelle.
  Was anders ist als in der Datei, sagt Rauchzeichen nach dem Öffnen.
- **Alte `.doc` und Dateien mit Kennwort** liest es nicht. Word und
  LibreOffice speichern sie als `.docx` ohne Kennwort.

**Als Word-Datei speichern** steht unter *Buch* (`Strg+E`) neben PDF, EPUB und
HTML, für ganze Bücher, einzelne Kapitel und einzelne Texte. Alles liegt in den
Formatvorlagen, die Word selbst kennt: die Kapitel stehen im
Navigationsbereich, und wer den Stil eines Verlags braucht, ändert eine Vorlage.

- **Als Normseite einrichten**: 30 Zeilen zu 60 Zeichen in
  Schreibmaschinenschrift, Name, Titel und Seitenzahl oben.
- **Notizen als Kommentare**: die Notizen aus dem Text stehen am Rand. Ohne
  diesen Haken gehen sie nicht mit.
- **Änderungen als Überarbeitung**: was noch nicht angenommen ist, steht in Word
  als Überarbeitung, zum Annehmen oder Ablehnen.
- Das **Inhaltsverzeichnis** ist ein Feld. Word trägt die Seitenzahlen beim
  Öffnen ein; LibreOffice erst nach *Extras → Verzeichnisse aktualisieren*.

### Änderungen nach Word

**Für das Lektorat in Word:** Was im Text noch nicht angenommen ist, geht beim
Speichern als Word-Datei als echte **Überarbeitung** mit – Eingefügtes
unterstrichen, Gelöschtes durchgestrichen, mit Name und Datum, auch eingefügte
und gelöschte Absätze. In Word (und LibreOffice) lässt sich jede einzeln annehmen
oder ablehnen, und was zurückkommt, liest Rauchzeichen wieder als Änderungen ein.

- Das Häkchen **Änderungen als Überarbeitung** steht unter *Buch → Ausgeben* im
  Teil *Word* und ist vorgegeben. Ohne Haken ist in der Word-Datei alles
  angenommen.
- Nach dem Speichern sagt die Zeile unten, wie viele Änderungen darin stehen.
- PDF, EPUB, Webseite und Druck bekommen weiter den angenommenen Text, ebenso
  der Titel des Buchs und der vorgeschlagene Dateiname.

### OpenDocument (ODT)

**Das offene Format von LibreOffice:** Rauchzeichen öffnet und speichert
auch OpenDocument-Texte (`.odt`, dazu die Vorlage `.ott` und die flache
`.fodt`), mit allem, was es für Word schon kann.

- **Speichern:** Unter *Buch → Ausgeben* steht *ODT – für LibreOffice* neben
  Word. Dieselben Schalter gelten: als Normseite, Notizen als Kommentare,
  Änderungen als Überarbeitung (LibreOffice zeigt sie unter *Bearbeiten →
  Änderungen verfolgen*). Die Datei hat echte Formatvorlagen (*Heading 1*,
  *Title*, *Quotations*, *Brief*, *Widmung* …), ein Inhaltsverzeichnis, das
  LibreOffice auffrischt, Fußnoten, Listen, Tabellen, Bilder, Farben, Kopf- und
  Fußzeilen.
- **Öffnen:** wie eine Word-Datei, über *Öffnen* oder als Text daneben. Titel und
  Autor, Kapitel, Fett und Kursiv, Farben, Listen samt Startwert, Fußnoten (eine
  Endnote wird eine), Kommentare (als Notiz mit Namen), Änderungen, Tabellen,
  Bilder auch in Rahmen mit Unterschrift und in der flachen Datei, Widmung und
  Impressum kommen mit; Verborgenes und Inhaltsverzeichnisse bleiben draußen,
  und Rauchzeichen sagt, was fehlt.
- Eine Tabelle oder Präsentation aus LibreOffice öffnet es nicht, und sagt das.

### RTF

**Das Format, das jedes Schreibprogramm kennt:** Rauchzeichen öffnet und
speichert auch RTF (`.rtf`) – für WordPad, TextEdit, Papyrus, Scrivener
und alles, was älter ist als Word mit `.docx`.

- **Speichern:** Unter *Buch → Ausgeben* steht *RTF – für jedes
  Schreibprogramm* neben Word und ODT, mit denselben Schaltern (Normseite,
  Notizen als Kommentare, Änderungen als Überarbeitung). Die Datei hat dieselben
  Formatvorlagen und Maße wie die Word-Datei, und weil nicht jedes Programm
  Vorlagen kennt, steht das Aussehen an jedem Absatz noch einmal. Dazu
  Inhaltsverzeichnis, Fußnoten, Listen, Tabellen, Bilder, Farben, Kopf- und
  Fußzeilen; Umlaute und Zeichen wie 😀 stehen so darin, dass auch ein altes
  Programm sie lesen kann.
- **Öffnen:** wie Word und ODT, über *Öffnen* oder als Text daneben. Was Word,
  LibreOffice und Rauchzeichen schreiben, kommt mit: Titel und Autor, Kapitel,
  Fett, Kursiv und Farben, Listen mit Stufen und Startwert, Fußnoten und
  Endnoten, Kommentare, Änderungen, Tabellen und Bilder (PNG und JPEG);
  Verborgenes, Felder, Kopf- und Fußzeilen und Inhaltsverzeichnisse bleiben
  draußen, Zeichnungen ohne Text und andere Bildformate meldet Rauchzeichen als
  fehlend.
- Was keine RTF-Datei ist, öffnet es nicht, und sagt das.

### Textfelder und Zeichnungen

**Was neben dem Text steht, kommt mit:** Beim Öffnen einer Word-, ODT- oder
RTF-Datei gehen Textfelder, Diagramme und SmartArt nicht mehr verloren.

- **Textfelder** und Formen mit Text werden Absätze, vor oder hinter dem Absatz,
  in dem sie verankert sind – auch in Gruppen, im alten Word-Format (VML) und als
  WordArt. Eine Überschrift darin wird kein Kapitel.
- **Diagramme** werden Tabellen mit den Zahlen, die zuletzt in der Datei standen:
  je Rubrik eine Reihe, je Datenreihe eine Spalte, der Titel fett darüber, die
  Zahlen rechtsbündig und so geschrieben, wie man es hier tut (4,3 und 25 %).
  Das gilt für Word wie für LibreOffice; ein RTF kennt nur das Bild des
  Diagramms und bringt das mit.
- **SmartArt** wird eine Liste mit ihren Stufen.
- **Eine Linie** für sich zwischen zwei Absätzen – die waagrechte Linie aus Word,
  ein gezogener Strich – wird ein Szenenwechsel.
- **Bilder in Gruppen und Formen** kommen mit; nur was bloß gezeichnet ist
  (Kreise, Pfeile), fehlt weiter. Nach dem Öffnen sagt Rauchzeichen, was
  zum Textfeld, zur Tabelle oder zur Liste geworden ist und was fehlt.

### Scrivener

**Ein Buch aus Scrivener übernehmen:** Rauchzeichen öffnet auch Projekte
von Scrivener 3 und 2 – den Ordner `.scriv` (als Start-Argument) oder die
`.scrivx` darin (*Öffnen*, Strg+O). Daraus wird ein neues Projekt in einem
Ordner, den man wählt; das Projekt in Scrivener bleibt, wie es ist.

- **Die Gliederung:** Der Entwurf (*Draft*) wird das Buch. Ein Ordner mit
  Unterordnern wird ein Teil, ein Ordner mit Texten ein Kapitel, jeder Text eine
  Szene; ein Text mit Texten darunter bringt erst seinen eigenen, dann die
  darunter. Ein einzelner Text oben wird ein Kapitel mit einer Szene.
- **Was an der Szene hängt:** Die Synopse wird die Kurzbeschreibung, die
  Notizen werden Notizen, der Status wird der Stand (*First Draft* → Entwurf,
  *Revised* → Überarbeiten, *Final*/*Done* → Fertig, *To Do* → Idee), ein
  Label wird ihr Handlungsstrang. Was in Scrivener nicht mitkompiliert werden
  sollte, sagt eine Notiz. Synopse und Notizen eines Ordners stehen bei seiner
  ersten Szene.
- **Im Text:** Fett, Kursiv, Bilder und alles, was der RTF-Leser kann, dazu
  die Fußnoten und Kommentare von Scrivener – verknüpfte (aus
  `content.comments`) wie die im Text (`{\Scrv_fn=…}`, `{\Scrv_annot …}`).
  Die Marken der Formatvorlagen fallen weg.
- **Schnappschüsse** werden Fassungen der Szene, mit ihrem Namen und ihrer Zeit.
- **Außerhalb des Entwurfs:** Ordner wie *Figuren*/*Characters*, *Orte*/
  *Places* und *Dinge*/*Items* werden Karten, die Recherche bleibt Recherche –
  Texte als Notizen, Bilder und PDFs als Dateien. Webseiten, der Papierkorb
  und Dateien, die die Recherche nicht nimmt, bleiben draußen.
- **Danach** sagt Rauchzeichen, was übernommen wurde und was fehlt.
- **Noch nicht:** Papyrus (sein Format ist nicht offen; über RTF geht es),
  Stichwörter, Sammlungen, eigene Metadaten und die Einstellungen zum
  Kompilieren. Titel, Autor und Ziel liest Rauchzeichen nur, wo das Projekt sie
  nennt.

## Vorlesen und Hörbuch

### Vorlesen

![Der Satz, der gerade zu hören ist, steht hinterlegt auf dem Blatt](bilder/handbuch/vorlesen.png)

**`Strg+L` oder der Lautsprecher über dem Blatt** liest vor, ab der
Schreibmarke oder nur das Markierte; derselbe Griff hält an. Beim Zuhören
fällt auf, worüber das Auge hinwegliest: ein doppeltes Wort, ein Satz ohne
Luft, ein Gespräch, das keiner so führt.

- **Der Satz, der gerade zu hören ist, steht hinterlegt** auf dem Blatt, und
  das Blatt rollt mit. Mit einem ganzen Kapitel auf dem Blatt geht es über die
  Szenen hinweg.
- **Beim Anhalten steht die Schreibmarke vor diesem Satz.** Wer einfach
  weitertippt, hält auch an; seine Schreibmarke bleibt dann, wo sie ist.
- **Die Leiste unter dem Blatt** geht einen Satz zurück oder vor und wählt
  Stimme und Tempo. `Esc` schließt sie.
- **Nicht gelesen werden** Notizen, die Zeichen der Auszeichnung und die Titel
  über den Szenen.
- **Die Stimmen sind die des Systems**, unter Windows die installierten
  (weitere: *Einstellungen → Zeit und Sprache → Spracherkennung*). Gesprochen
  wird auf dem eigenen Rechner, der Text geht nicht ins Netz.

### Vorlesen als Hörbuch-Datei

**Das Buch zum Mitnehmen:** *Ansicht* → *Als Hörbuch speichern …* oder der
Knopf in der Leiste des Vorlesens (`Strg+L`) spricht das ganze Buch mit
derselben Stimme und demselben Tempo und legt es in einen neuen Ordner:
je Kapitel eine Datei, durchnummeriert, dazu eine Wiedergabeliste
(`Wiedergabeliste.m3u`), die jeder Abspieler kennt.

![Das Hörbuch entsteht, unten steht, wie weit es ist](bilder/handbuch/hoerbuch.png)

- **Was in welche Datei kommt:** vorn eine Datei mit Titel, „Von …“ und der
  Widmung, dann je Kapitel eine; Teile und Kapitel werden angesagt. Szenen
  ohne Kapitel bekommen je eine eigene Datei. Ein einzelner Text wird an
  seinen Überschriften geteilt. Was nur aus Notizen besteht, bleibt still,
  ebenso die Notizen im Text.
- **Mit den Pausen des Vorlesens:** kurz zwischen Sätzen, länger nach einem
  Absatz und am Ende einer Szene. Die Szene auf dem Blatt kommt so hinein,
  wie sie gerade dasteht, auch ungesichert.
- **Es entsteht nebenher:** Die Stimme spricht schneller, als man zuhört –
  auf dem Rechner, an dem es gebaut wurde, etwa dreihundertmal so schnell,
  eine Stunde Hörbuch in rund zwölf Sekunden. Unten in der Statusleiste steht, wie weit es ist, und
  man kann dabei weiterschreiben. Derselbe Menüpunkt (*Hörbuch abbrechen*)
  hört auf; was fertig ist, bleibt liegen.
- **Gibt es den Ordner schon,** kommt ein neuer mit Nummer daneben; nichts
  wird überschrieben.
- **In der Güte der Stimme:** bei den Stimmen von Windows 16 kHz, mono.

### Das Hörbuch als MP3 und Opus

**Klein genug fürs Telefon:** Neben dem Knopf für das Hörbuch in der Leiste
des Vorlesens (`Strg+L`) steht, in welchem Format es entsteht:

- **MP3** (die Vorgabe) spielt jedes Gerät ab, auch alte Autoradios; eine
  Stunde sind etwa 28 MB.
- **Opus** klingt bei derselben Größe besser und ist nur halb so groß, rund
  14 MB je Stunde; Telefone, Browser und VLC spielen es ab.
- **WAV** wie bisher, ungepackt, etwa 115 MB je Stunde.

Jede Datei trägt den Titel des Kapitels, das Buch als Album, den Autor
und die Nummer („3/12“), so dass ein Abspieler sie richtig ordnet. Die
Sätze gehen gleich beim Sprechen in die Datei; ein abgebrochenes, halbes
Kapitel bleibt nicht liegen. Dahinter steckt das Modul `audioenc` von
Drachenhauch (LAME für MP3, libopus für Opus).

### Hörbuch mit Qwen

**Ein Hörbuch, das fast nach einem Menschen klingt:** In der Leiste des
Vorlesens wählt man, wer das Hörbuch spricht – die *Vorlesestimme* wie bisher,
die *Erzählerin* oder den *Erzähler*. Die beiden spricht
[Qwen3-TTS](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-1.7B-Base), ein
Sprachmodell zum Vorlesen. Es läuft auf diesem Rechner; der Text geht nicht
ins Netz.

![Die Erzählerin spricht das Hörbuch, unten die Leiste mit der Stimmwahl](bilder/handbuch/hoerstimme.png)

- **Eine Stimme für das ganze Buch:** Das Modell ahmt eine kurze Aufnahme nach
  (`assets/stimmen`), darum klingt das letzte Kapitel wie das erste.
- **Kurze Sätze eines Absatzes** spricht es am Stück, das klingt weniger
  abgehackt. Die Pausen nach Absätzen und Szenen bleiben, alle Stücke sind
  gleich laut. Ein Stück, das auffällig zu kurz oder zu lang gerät, spricht es
  noch einmal.
- **Es lädt sich selbst.** Beim ersten Mal fragt Rauchzeichen, ob es die Stimme
  holen darf: 2,4 GB, einmal. Man schreibt dabei weiter. Bricht es ab, geht es
  beim nächsten Mal dort weiter.
- **Es dauert.** Auf einer RTX 5070 spricht es etwa zwanzigmal so schnell, wie
  man zuhört; ein Roman von 80.000 Wörtern ist nach einer halben Stunde fertig.
  Man schreibt dabei weiter und kann sich nebenher vorlesen lassen; unten steht,
  wie lange es noch braucht. Wer Rauchzeichen mittendrin beendet, wird gefragt.
- **Es braucht eine Grafikkarte** mit etwa 6 GB freiem Speicher; mit 9 GB ist es
  am schnellsten. Ausprobiert ist es mit NVIDIA; mit Karten von AMD und Intel
  sollte es auch gehen. Ohne Karte
  rechnet der Prozessor, dann dauert ein Buch viele Stunden. Ein Spiel nebenher
  nimmt der Stimme den Platz weg. Gemma und Qwen passen nicht zusammen auf die
  Karte, sie gehen nur nacheinander.
- **Bleibt der Grafiktreiber hängen,** fängt die Stimme von selbst neu an;
  Rauchzeichen und der Text merken davon nichts. Schafft sie eine Stelle gar
  nicht, bleibt dort eine Pause, und am Ende steht, wo.
- Das **Tempo** der Leiste gilt nur für die Vorlesestimme.

Dahinter steckt das Modul `narrator` von Drachenhauch. Das Modell liegt im
Datenordner unter `stimme` (`%APPDATA%\Rauchzeichen\stimme`); wer Platz
braucht, löscht den Ordner. Bis Dezember 2026 brauchte es dafür Python: Der
Ordner `qwen` daneben, rund 10 GB, kann weg.

## Starten

```
dhrt paket hole                 # einmal: die Module gtk, grammar und audioenc nach pakete/
dhrt run main.dh                # die Startseite: Entwurf, letzte Datei oder leeres Blatt
dhrt run main.dh -- text.md     # eine Datei öffnen (gibt es sie nicht: neu anlegen)
dhrt run main.dh -- Mein-Buch   # ein Projekt: sein Ordner oder projekt.rauch darin
```

Voraussetzungen:

- **Drachenhauch 2026.62** oder neuer (`dhrt`). Mit 2026.62 gehen nur
  Wörterbücher in UTF-8 und die von Windows; die deutschen von LibreOffice und
  Debian liest erst die Fassung danach.
- Das **Modul `gtk`** ab `modul-gtk-7`; `dhrt paket hole` holt es für Windows,
  Linux und macOS. Wer schon ein älteres in `pakete/` hat: `dhrt paket hole --erneuern`.
- Die **Module `grammar` und `audioenc`**, geholt auf demselben Weg.
- **GTK 3**: unter Linux fast immer da (`libgtk-3-0`), unter macOS
  `brew install gtk+3`. Unter Windows findet Rauchzeichen GTK neben dem
  Modul, in `DHRT_GTK_PATH` oder in einem Programm, das es mitbringt
  (**Inkscape**, GIMP, MSYS2).

Einstellungen (`einstellungen.ini`), eigene Farben (`farben.txt`), Entwurf (`entwurf.md`), die Schreibtage
(`schreibtage.txt`) und Sicherungen liegen im
Datenordner des Benutzers (Windows `%APPDATA%\Rauchzeichen`); *Menü → Über
Rauchzeichen* nennt ihn.

## Der Installer für Windows

```
dhrt run installer/bauen.dh
```

baut ein Windows-Programm, für das niemand Drachenhauch oder GTK braucht, und
daraus `installer/output/Rauchzeichen-Setup-<Fassung>.exe`. Er installiert für
den angemeldeten Benutzer oder für alle, legt Einträge im Startmenü und
auf dem Desktop an (der zweite ist abwählbar)
und öffnet auf Wunsch Projekte (`.rauch`) per Doppelklick; bei `.md` und
`.txt` steht Rauchzeichen unter „Öffnen mit“. Beim Entfernen bleiben Texte
und Einstellungen liegen.

Gebraucht werden Inno Setup 6, das Modul `gtk` ab `modul-gtk-7` und GTK 3 von MSYS2
(`mingw-w64-ucrt-x86_64-gtk3` und `mingw-w64-ucrt-x86_64-librsvg`; ein anderer
Ort mit `--gtk`). Mit `--zum-probieren` geht auch das GTK von Inkscape. So ein
Installer ist nur für den eigenen Rechner: Inkscape liefert die Lizenztexte
nicht mit, die zum Weitergeben dazugehören.

Auf GitHub macht das der Workflow *Installer*, von Hand oder für ein Tag
`v<Fassung>` samt Release-Entwurf. Wird das Tag vor dem Veröffentlichen neu
gesetzt, bekommt der vorhandene Entwurf nur den neuen Installer, sein Text
bleibt (`installer/entwurf.sh`). Den Text eines neuen Entwurfs nimmt es aus
`installer/notizen/v<Fassung>.md`. `installer/probe.ps1` installiert das
Ergebnis, startet es ohne fremdes GTK im Suchweg und entfernt es wieder. Das
Symbol zeichnet `installer/symbol.dh` aus `installer/symbol.svg`.

## Prüfläufe

```
dhrt test tests/pruef
```

`kern.dhtest` prüft Zählen, Namen, sicheres Schreiben und Einstellungen,
`markdown.dhtest` Auszeichnung, Gliederung, Formatieren und Suche,
`projekt.dhtest` Anlegen, Umbauen und Zusammensetzen der Projekte,
`kapitel.dhtest` das Zusammenfügen der Szenen auf einem Blatt und das Zerlegen,
`daneben.dhtest` was neben dem Blatt stehen kann und wie es wiedergefunden wird,
`karten.dhtest` die Karten und ihre Namen im Text, `szene.dhtest` die Angaben
je Szene und das Schreibziel, `stil.dhtest` die Stilprüfung,
`uebersicht.dhtest` Zeilen, Summen und Filter der Tabelle,
`pinnwand.dhtest` wohin eine Karte kommt, die man auf etwas anderes zieht,
`zeitangabe.dhtest` welche Zeitangaben verstanden werden und wie sie sich
ordnen, `zeitstrahl.dhtest` Handlungsstränge, Reihen, Linien und das Ziehen,
`fassungen.dhtest` das Festhalten, Benennen und Entfernen von Fassungen,
`word.dhtest` was in einer Word-Datei steht und was aus fremden wird, auch
Änderungen als Überarbeitung hin und zurück, `odt.dhtest` dasselbe für
OpenDocument, mit Dateien, wie LibreOffice sie schreibt, `rtf.dhtest` dasselbe
für RTF, mit Dateien wie aus Word und LibreOffice und allen Sonderzeichen,
`scrivener.dhtest` Projekte aus Scrivener 3 und 2 mit Gliederung, Synopsen,
Status, Labels, Fußnoten, Kommentaren, Schnappschüssen, Karten und Recherche,
`druck.dhtest` die Druckvorlage mit Bund, rechten Kapiteln und Prüfung, den
Umschlag mit Rücken, Bild und Klappentext, am gezeichneten Bild gemessen,
`schreibweisen.dhtest` welche Schreibweisen als dasselbe Wort gelten, die
Namen der Karten, welche Form vorn steht, das Angleichen auch der Titel und die nächste Stelle,
`sicherung.dhtest` wann eine Sicherung entsteht, welche bleiben und was beim
Zurückholen geschieht, `vergleich.dhtest` was zwischen zwei Texten weg und was neu ist,
`zuletzt.dhtest` die Liste hinter der Startseite und die Einbände,
`rechtschreibung.dhtest` Wörterbücher und eigene Wörter, `regeln.dhtest` was
die Regeln anstreichen und was nicht, das Glätten und das Tippen,
`korrektur.dhtest` den Weg durch alle Szenen und das Übergehen, `ausgabe.dhtest`
HTML, EPUB, Silbentrennung, den Satz der Seiten, Widmung und Impressum, `projektsuche.dhtest`
Suchen, Ersetzen und Zurücknehmen über alle Szenen, `buchformate.dhtest`
Maße und Ränder der Seiten, `installer.dhtest` was der Installer von GTK
mitnimmt, `farben.dhtest` ob jede Schrift auf ihrem Grund zu lesen ist (bei
Tag und bei Nacht), die Farben der Kapitel und die Größe des Fensters,
`recherche.dhtest` die Einträge der Recherche, ihre Verknüpfungen und was
sich öffnen lässt, `vorlesen.dhtest` welche Sätze die Stimme bekommt und wo
sie im Text stehen, `hoerbuch.dhtest` was in welche Datei des Hörbuchs kommt, wie
die Dateien heißen, WAV lesen, schreiben und zusammensetzen und die Wiedergabeliste, `drucken.dhtest` Vorlagen, Lücken, den Briefkopf, den Satz
von Brief und Artikel und welche Seiten gemeint sind, `bilder.dhtest` Bilder und
Fußnoten vom Text bis in jede Ausgabe und zurück aus Word, `synonyme.dhtest` andere
Wörter: das Nachschlagen, die Reihenfolge und das Beugen, `ausrichtung.dhtest`
mittige und rechtsbündige Absätze vom Blatt bis in jede Ausgabe, `brief.dhtest`
Briefe im Text, vom Zeichen und der Eingabetaste bis in jede Ausgabe und zurück aus Word, `tabelle.dhtest`
Tabellen: Erkennen, Ausrichten, Tab, Eingabe, Reihen und Spalten, jede Ausgabe und das Vorlesen, `aenderungen.dhtest`
verfolgte Änderungen: die Zeichen lesen, Tippen, Löschen und Ersetzen, Annehmen und Ablehnen, und dass Buch, Vorlesen,
Suche, Zählen und Regeln nur den angenommenen Text sehen, `statistik.dhtest`
das Mitzählen, Wochen, Monate, die Vorhersage, die Stunden und die Sprints, `notizen.dhtest` das Finden
und Abhaken der Notizen und dass sie nicht ins Buch kommen, `expose.dhtest` den Entwurf des Exposés und was
das Auffrischen ersetzt und was es stehen lässt, `farbe.dhtest` das Färben und wo die
Farben ankommen, `schriften.dhtest` welche Schriften eines Rechners taugen,
`beziehungen.dhtest` was in welchem Kapitel gilt, wer sich trifft und wohin Karten
und Schilder auf dem Brett kommen – alle siebenunddreißig
ohne Oberfläche. `grammatik.dhtest`
prüft, was vom Modul `grammar` auf das Blatt kommt, was LanguageTool gefragt
wird und was von seiner Antwort gilt; es braucht kein LanguageTool, ein kleiner Ersatz (`_sprachdienst.dh`) antwortet an
seiner Stelle. `hoerstimme.dhtest` prüft, wie das Buch für Qwen zerfällt, und
lässt ein Hörbuch mit der Prüfstimme des Moduls `narrator` sprechen; das Laden geht
gegen einen Ersatz (`_stimmquelle.dh`).
`gemma.dhtest` prüft ebenso, was von Gemmas Antworten gilt und was
gemerkt bleibt (Ersatz: `_gemmadienst.dh`). `programm.dhtest` prüft das ganze Programm mit GTK:
`--probe` bedient es selbst (tippen, sichern, formatieren, rückgängig,
Absatzformat, Gliederung, suchen und ersetzen, Fokus, Ansicht) und schreibt
mit, was Titel, Statuszeile, Menü und Blatt zeigen; `--probe-projekt` tut
dasselbe mit einem Projekt, `--probe-karten` mit den Karten, `--probe-szene` mit Szeneninfo und Ziel, `--probe-stil` mit der Stilprüfung,
`--probe-uebersicht` mit der Tabelle, `--probe-tabelle` mit Tabellen im Text, `--probe-aenderungen` mit verfolgten Änderungen, `--probe-pinnwand` mit der Pinnwand, `--probe-zeitstrahl` mit dem Zeitstrahl, `--probe-fassungen` mit den Fassungen, `--probe-daneben` mit dem zweiten Text neben dem Blatt, `--probe-blattbilder` mit den Bildern im Text, `--probe-lage` mit der Ausrichtung, `--probe-statistik` mit der Schreibstatistik, `--probe-notizen` mit der Liste aller Notizen, `--probe-titelei` mit Widmung und Impressum, `--probe-expose` mit dem Exposé, `--probe-farben` mit Schrift und Farbe, `--probe-brett` mit dem Beziehungsbrett, `--probe-sicherungen` mit den Sicherungen und Änderungen von außen, `--probe-start` mit der Startseite, `--probe-recht` mit der Rechtschreibung, `--probe-korrektur` mit der Korrektur, `--probe-grammatik` mit der Grammatik, `--probe-gemma` mit dem gründlichen Lesen, `--probe-ausgabe` mit dem Ausgeben, `--probe-word` mit Word-, ODT- und RTF-Dateien und einem Projekt aus Scrivener, `--probe-bilder` mit Bildern und Fußnoten, `--probe-synonyme` mit den anderen Wörtern, `--probe-kapitel` mit dem ganzen Kapitel auf dem Blatt, `--probe-vorlesen` mit dem Vorlesen, `--probe-hoerbuch` mit dem Hörbuch, `--probe-hoerstimme` mit den Stimmen von Qwen, `--probe-drucken` mit Vorlagen und Drucken, `--probe-rand` mit der Lage des Texts, wenn rechts ein Feld aufgeht, `--probe-suche` mit der Suche im
ganzen Projekt, `--probe-bereiche` mit der Leiste links, `--probe-recherche` mit der
Recherche (geöffnet wird dabei nichts); `--probe-neustart`
zeigt, womit es wieder anfängt. `RAUCHZEICHEN_DATEN` lenkt Einstellungen und
Entwurf in einen anderen Ordner, `RAUCHZEICHEN_RUHE_MS` verkürzt die
Wartezeit vor dem automatischen Sichern, `RAUCHZEICHEN_SICHERN_MS` die
zwischen zwei Sicherungen, `RAUCHZEICHEN_MELDUNG_MS` die, die eine Meldung unten
stehen bleibt, ehe „Automatisch gesichert“ sie ablöst, und mit `RAUCHZEICHEN_STUMM` tut die Stimme nur so
und braucht je Satz so viele Millisekunden. `RAUCHZEICHEN_DRUCKEN_NACH` schreibt,
was zum Drucker ginge, in diese PDF-Datei; ohne sie druckt eine Probe gar nicht.
`RAUCHZEICHEN_SYNONYME` nennt ein Synonymwörterbuch, das statt des gefundenen gilt. Die Proben nehmen dem, der gerade
etwas anderes tippt, nicht die Tastatur weg; `RAUCHZEICHEN_HINTEN=1` tut das
auch für einen gewöhnlichen Start.

`dhrt run main.dh -- --readme ORDNER "Kopie/Nebel über Kalmar"` macht die Bilder
für das README. Es braucht `RAUCHZEICHEN_DATEN` mit einem eigenen Ordner und eine
Kopie des Beispielbuchs, denn gesichert wird von selbst.

`dhrt test tests/neu` prüft die Buchformate im ganzen Programm
(`--probe-format`); das geht nur mit einem Drachenhauch, das freie
Seitenmaße kann, und läuft darum für sich.

## Was das Modul gtk dafür gelernt hat

Die ersten Lücken sind ins Modul gewandert, nicht ins Programm:
`changed` am Textbereich, Schreibmarke und Auswahl
(`GTK_TEXT_GET_CURSOR`, `GTK_TEXT_SELECT`, `GTK_TEXT_INSERT`,
`GTK_TEXT_REPLACE`), Auszeichnungen (`GTK_TEXT_TAG_SET`/`_APPLY`),
Rückgängig (`GTK_TEXT_UNDO`), Kopfleiste, Menüknopf, Häkchen-Menüpunkte,
Umschaltknöpfe mit Sinnbild, Liste, Vollbild, das dunkle Thema zur Laufzeit
(`GTK_SET_SETTING`) und eine CSS mit Namen, die ihre Vorgängerin ersetzt
(die Seite folgt so der Fensterbreite). Für die Rechtschreibung kamen das
Zeichen unter der Maus (`GTK_TEXT_POS_AT`), das Menü der rechten Maustaste
(`GTK_TEXT_GET_MENU`) und Farben als Eigenschaft dazu, für die Pinnwand
das Ziehen und Ablegen (`GTK_DRAG_SOURCE`, `GTK_DROP_TARGET`) und
`GTK_SCROLL_TO`. Für die Bilder im Text zeichnet `GTK_TEXT_IMAGE_SET` über eine
Zeile, ohne den Text anzufassen; was zu sehen ist, prüfen die Proben mit
`GTK_SNAPSHOT`. Das Beziehungsbrett bekam eine Fläche zum Zeichnen (`GTK_CANVAS`, `GTK_DRAW_LINE`,
`GTK_DRAW_TEXT` …), dazu Maus und Tasten (`GTK_EVENT_GET_X`, `GTK_EVENT_GET_KEY$`)
und `GTK_CANVAS_SAVE` für das Bild in einer Datei. Die Bilder auf den Karten zeichnet
`GTK_DRAW_IMAGE`. Für die Menüs der rechten Maustaste wählt
`GTK_CONTEXT_MENU` auch in einer Liste die Zeile unter dem Klick, und
`GTK_DROP_FILES` lässt dem Blatt beim Ablegen von Dateien seine eigene
Ablage für gezogenen Text.

## Wie es entstand

1. Schlichter Editor
2. Modul `gtk` erweitern; Seite, Gliederung, Markdown, Suchen, Fokus
3. Projektmodus: Gliederung (Teile → Kapitel → Szenen), eine Datei je Szene
4. Karten für Figuren, Orte und Dinge; Stand, Zusammenfassung und Notiz je
   Szene; Schreibziel
5. Stilprüfung: Wiederholungen, Füllwörter, lange Sätze, Lesbarkeit
6. Das ganze Buch als Tabelle
7. Rechtschreibung mit eigenen Wörtern
8. Als Buch ausgeben: PDF, Normseite, EPUB, HTML
9. Suchen und Ersetzen im ganzen Projekt
10. Installer für Windows
11. Eigene Farbwelt, Bereichsleiste, großes Fenster
12. Recherche: Notizen, Zitate, Links, Bilder und Dokumente
13. Pinnwand: die Szenen als Karten zum Schieben
14. Handlungsstränge und Zeitstrahl
15. Fassungen einer Szene
16. Startseite
17. Korrektur über das ganze Buch, Berichtigen beim Tippen
18. Grammatik, auf Wunsch auch mit LanguageTool
19. Sicherungen; Änderungen von außen
20. Word-Dateien öffnen und speichern
21. Das ganze Kapitel am Stück
22. Vorlesen
23. Drucken mit Seitenansicht; Vorlagen für Brief, Artikel, Manuskript
24. Bilder und Fußnoten
25. Andere Wörter, in der richtigen Form eingesetzt
26. Bilder in den Sicherungen
27. Zwei Texte nebeneinander
28. Bilder auf dem Blatt
29. Absätze links, mittig und rechts; Schreibstatistik
30. Alle Notizen des Buchs, zum Anklicken und Abhaken
31. Widmung und Impressum auf eigenen Seiten
32. Exposé für Verlag und Agentur
33. Schriften des Rechners, Schriftfarben und Hintergrundfarben
34. Beziehungsbrett: wer zu wem wie steht, Kapitel für Kapitel
35. Bilder auf den Karten und auf dem Brett
36. Briefe im Text
37. Tabellen
38. Änderungen verfolgen
39. Änderungen als echte Überarbeitung nach Word mitnehmen
40. OpenDocument (ODT) öffnen und speichern
41. RTF öffnen und speichern
42. Aus Word auch Textfelder und Zeichnungen übernehmen
43. Scrivener-Projekte übernehmen
44. Druckfertiges PDF fürs Selbstverlegen
45. Namen und Begriffe einheitlich
46. Schreibsprints und wann am Tag geschrieben wird
47. Vorlesen als Hörbuch-Datei
48. Das Hörbuch als MP3 und Opus

## Lizenz

Wahlweise [MIT](../LICENSE-MIT) oder [Apache 2.0](../LICENSE-APACHE), wie Drachenhauch selbst.
Das Wörterbuch der Grammatik stammt aus dem
[german-pos-dict](https://github.com/languagetool-org/german-pos-dict) (Morphy
von Wolfgang Lezius, erweitert um Formen von korrekturen.de, gepflegt von
Daniel Naber) und steht unter CC BY-SA 4.0.
Das Modul `audioenc` enthält [LAME](https://lame.sourceforge.io) für MP3
unter der LGPL, dazu libopus und libogg unter BSD-Lizenzen.
