earshot (sound effects from plain words, CPU only) in Docker: files land in the current folder.

# earshot

[earshot](https://github.com/Leonxlnx/earshot) (MIT) rend des effets sonores décrits en mots,
à partir de 922 modèles (beaucoup appris d'enregistrements du domaine public). Les sons produits
sont libres d'usage.

```bash
grab exec earshot make "three variations of a footstep on gravel" -o step.ogg
grab exec earshot sounds --search glass
grab exec earshot --rebuild          # nouvelle version d'earshot (EARSHOT_REF=<commit> pour figer)
```

- Image `grab-earshot` construite au premier appel (~1 Go avec ffmpeg) ; base d'earshot
  seulement, sans les modèles d'écoute (`listen`, ~2 Go de plus).
- Volume `grab-earshot-cache` : cache de numba (le premier son est lent, les suivants non).
- Le dossier courant est monté sur `/work` : `-o` relatif écrit à côté de toi.
