# -*- coding: utf-8 -*-
"""
CatTalk - Le Chat Philosophe Pessimiste
Usage: python lanceur.py
"""
import subprocess
import webbrowser
import os
import sys
import threading
import time

PORT = 8050
DIRECTORY = os.path.dirname(os.path.abspath(__file__))


def main():
    print("=" * 50)
    print("  CATTALK - Le Chat Philosophe Pessimiste")
    print("=" * 50)

    for name in ["index.html", os.path.join("textures", "background.mp4"),
                  os.path.join("textures", "oiiaioooooiai_cat.glb")]:
        path = os.path.join(DIRECTORY, name)
        ok = os.path.exists(path)
        print(f"  {'[OK]' if ok else '[MANQUANT]'} {name}")
        if not ok:
            print("  ERREUR: fichier manquant!")
            input("  Entree pour quitter...")
            sys.exit(1)

    port = PORT
    url = f"http://localhost:{port}"
    print(f"\n  Serveur: {url}")
    print("  [Espace] = Boost | Fleches = Ajuster animation")
    print("  Ctrl+C pour arreter\n")
    print("=" * 50)

    # Open browser after a short delay
    def open_browser():
        time.sleep(2)
        webbrowser.open(url)

    t = threading.Thread(target=open_browser, daemon=True)
    t.start()

    # Use python -m http.server which is known to work reliably
    try:
        subprocess.run(
            [sys.executable, "-m", "http.server", str(port)],
            cwd=DIRECTORY
        )
    except KeyboardInterrupt:
        print("\n  Arret...")


if __name__ == "__main__":
    main()
