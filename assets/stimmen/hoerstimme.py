# Rauchzeichen -- spricht fuer das Hoerbuch mit Qwen3-TTS (Modell "Base"): es
# ahmt eine kurze Aufnahme nach, so bleibt die Stimme vom ersten bis zum
# letzten Kapitel dieselbe. Gestartet und beendet von ansicht/hoerstimme.dh.
#
#   python hoerstimme.py <modell> <vorlage.wav> <was sie sagt> <zielordner>
#
# Sagt "bereit", sobald das Modell geladen ist. Danach je Zeile der Eingabe ein
# Stapel {"ab": 5, "texte": ["...", "..."]}; er schreibt 5.wav, 6.wav ... und
# sagt "da 5", "da 6" ... Endet die Eingabe, endet er auch.
import json
import os
import sys

os.environ["HF_HUB_OFFLINE"] = "1"          # nichts davon geht ins Netz
os.environ["TRANSFORMERS_OFFLINE"] = "1"

# die Bibliotheken schreiben gern nach stdout; dort darf nur die Antwort stehen
ANTWORT = os.fdopen(os.dup(1), "w", encoding="utf-8")
os.dup2(2, 1)

SILBEN = 12.5           # so viele Schritte rechnet das Modell je Sekunde Ton
VERSUCHE = 3
LAUT = 0.1              # so laut spricht die Vorlage, im Mittel


def sagen(t):
    ANTWORT.write(t + "\n")
    ANTWORT.flush()


def zu_lang(text):
    """Sekunden, nach denen ein Text dieser Laenge laengst gesprochen ist."""
    return len(text) / 8 + 3


def zu_kurz(text):
    """Schneller spricht niemand: da fehlt etwas."""
    return len(text) / 26


def beschnitten(ton, rate):
    """Ohne die Stille vorn und hinten (die Pausen setzt Rauchzeichen), gleich laut."""
    import numpy as np
    laut = np.flatnonzero(np.abs(ton) > 0.006)
    if len(laut) == 0:
        return ton[:0]
    rand = int(rate * 0.04)
    ton = ton[max(0, laut[0] - rand):laut[-1] + rand].copy()
    # ein Stueck geraet leiser als das naechste: groesstenteils angleichen, ein
    # leise gesprochener Satz bleibt etwas leiser
    sprache = ton[np.abs(ton) > 0.01]
    if len(sprache) > 0:
        mass = (LAUT / float(np.sqrt(np.mean(sprache ** 2)))) ** 0.8
        ton *= min(mass, 0.95 / float(np.abs(ton).max()))
    blende = min(len(ton) // 2, int(rate * 0.01))
    ton[:blende] *= np.linspace(0, 1, blende)
    ton[len(ton) - blende:] *= np.linspace(1, 0, blende)
    return ton


def main():
    modell_ort, vorlage, vorlage_text, ziel = sys.argv[1:5]
    import soundfile
    import torch
    from qwen_tts import Qwen3TTSModel

    if not torch.cuda.is_available():
        sagen("geht nicht: keine NVIDIA-Grafikkarte gefunden")
        return
    # Windows lagert aus, statt "voll" zu sagen, und dann kriecht alles:
    # lieber eine Grenze, an der ein Stapel scheitert und kleiner wird
    frei, ganz = torch.cuda.mem_get_info()
    torch.cuda.set_per_process_memory_fraction(max(0.1, min(1.0, (frei - 0.5e9) / ganz)))
    modell = Qwen3TTSModel.from_pretrained(modell_ort, device_map="cuda:0", dtype=torch.bfloat16, attn_implementation="sdpa")
    # aus den Schritten wird der Ton eines Textes nach dem anderen: alle auf
    # einmal brauchten dabei mehr Speicher als das Sprechen selbst
    alle = modell.model.speech_tokenizer.decode

    def einzeln(folgen):
        toene = []
        for folge in folgen:
            ton, rate = alle([folge])
            toene += ton
        return toene, rate

    modell.model.speech_tokenizer.decode = einzeln
    stimme = modell.create_voice_clone_prompt(ref_audio=vorlage, ref_text=vorlage_text)

    def sprechen(texte, anlauf):
        """Ein Ton je Text; passt der Stapel nicht in den Speicher, in Haelften."""
        torch.manual_seed(len(texte) + 1000 * anlauf)
        laengste = max(zu_lang(t) for t in texte)
        try:
            toene, rate = modell.generate_voice_clone(text=texte, language="German", voice_clone_prompt=stimme, max_new_tokens=int(laengste * SILBEN))
            return [beschnitten(t, rate) for t in toene], rate
        except torch.cuda.OutOfMemoryError:
            if len(texte) == 1:
                raise
        torch.cuda.empty_cache()
        print(f"zu viel auf einmal: {len(texte)}", file=sys.stderr, flush=True)
        mitte = len(texte) // 2
        vorn, rate = sprechen(texte[:mitte], anlauf)
        hinten, rate = sprechen(texte[mitte:], anlauf)
        return vorn + hinten, rate

    sagen("bereit")
    for zeile in sys.stdin:
        if not zeile.strip():
            continue
        stapel = json.loads(zeile)
        texte = stapel["texte"]
        fertig = [None] * len(texte)
        offen = list(range(len(texte)))
        for anlauf in range(VERSUCHE):
            toene, rate = sprechen([texte[i] for i in offen], anlauf)
            noch = []
            for i, ton in zip(offen, toene):
                dauer = len(ton) / rate
                # was zu lang oder zu kurz ist, hat sich verhaspelt: noch einmal
                if zu_kurz(texte[i]) <= dauer < zu_lang(texte[i]) - 0.5:
                    fertig[i] = ton
                else:
                    print(f"noch einmal ({dauer:.1f} s): {texte[i]}", file=sys.stderr, flush=True)
                    if fertig[i] is None or len(ton) and abs(dauer - len(texte[i]) / 14) < abs(len(fertig[i]) / rate - len(texte[i]) / 14):
                        fertig[i] = ton
                    noch.append(i)
            offen = noch
            if not offen:
                break
        for i, ton in enumerate(fertig):
            soundfile.write(os.path.join(ziel, f"{stapel['ab'] + i}.wav"), ton, rate, subtype="PCM_16")
            sagen(f"da {stapel['ab'] + i}")


try:
    main()
except Exception as fehler:
    sagen("geht nicht: " + " ".join(str(fehler).split())[:300])
    raise
