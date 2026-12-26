# Démonstrateur d'encodage QR code sur ZedBoard (Zynq-7000)

Projet *Embedded Systems: Design, Test and Implementation* (PA-DI-SECTI), IMT Atlantique, TAF SEH, automne 2026.

Un message est encodé en **QR code version 2, niveau de correction L** par le processeur ARM, puis affiché en **VGA 640×480 à 60 Hz** par un coprocesseur écrit en VHDL. L'écran montre la construction du symbole étape par étape, et le masque se change en direct avec les interrupteurs de la carte.

![Résultat sur écran](docs/demo.jpg)

Le symbole complet (en bas à droite) se décode en `youtu.be/Sagg08DrO5U`.

### Changement de masque en direct

![Les masques sélectionnés par les interrupteurs](docs/masques.gif)

## Ce qui est affiché

Sous l'en-tête, six zones de 200×200 pixels (25×25 modules de 8×8 pixels) ajoutent chacune un élément :

| Zone | Contenu | Module VHDL |
|---|---|---|
| 0 | Motifs de recherche (*finder*) et séparateurs | `reg0_gen` |
| 1 | + motif d'alignement | `reg1_gen` |
| 2 | + motifs de synchronisation (*timing*) | `reg2_gen` |
| 3 | + information de format et module sombre | `reg3_gen` |
| 4 | + masque de données (0 à 7) | `reg4_gen` |
| 5 | + données et correction Reed-Solomon : symbole complet | `reg5_gen` |

## Architecture

```mermaid
flowchart LR
  subgraph PS["ARM (logiciel, C)"]
    SW[Encodage + Reed-Solomon<br/>+ placement zig-zag]
  end
  GPIO[AXI GPIO<br/>interrupteurs] -- interruption --> SW
  SW -- AXI4-Lite --> IP[data_processing<br/>matrice 25×25 + masque]
  subgraph PL["FPGA, horloge pixel 25 MHz"]
    T[vga_timing] --> F[frame_composition<br/>en-tête + fond]
    T --> O[optimus<br/>pixel vers module]
    F --> R[reg0_gen à reg5_gen]
    O --> R
    T --> P[prime<br/>retard des synchros]
    R --> P
  end
  IP -- données, masque --> R
  P --> VGA[VGA]
```

### Pipeline vidéo

- `vga_timing` génère les compteurs, `hsync`, `vsync` et le signal de zone visible.
- `frame_composition` lit l'en-tête (640×60) dans une ROM, avec une adresse anticipée d'un cycle pour compenser la latence mémoire.
- `optimus` traduit la position du pixel en numéro de zone et en coordonnées de module. Avec des modules de 8 pixels, la division se réduit à une sélection de bits.
- Les étages `reg0_gen` à `reg5_gen` sont chaînés. Chacun ajoute son élément et transmet le signal `reserved`, qui empêche le masque et les données d'écraser les motifs de fonction.
- `prime` retarde `hsync` et `vsync` pour les réaligner avec les couleurs (8 cycles de latence).

### Partage logiciel / matériel

| Étape | Réalisée par |
|---|---|
| Encodage des données, Reed-Solomon, placement zig-zag | ARM |
| Motifs de fonction, information de format, masquage | FPGA |

Nous utilisons la [bibliothèque QR Code generator de Project Nayuki](https://www.nayuki.io/page/qr-code-generator-library) (licence MIT), modifiée : la fonction ajoutée `qrcode_generate_data` produit les modules de données **sans masque ni information de format**, et sans relèvement automatique du niveau de correction. Le programme écarte ensuite les modules de fonction.

### Interface AXI4-Lite

| Décalage | Contenu |
|---|---|
| `0x00` | Une ligne de la matrice (bits 24 à 0, le bit 24 étant la colonne de gauche). 25 écritures successives ; le symbole n'est affiché qu'après la dernière. |
| `0x04` | Numéro du masque (bits 2 à 0) |

## Organisation du dépôt

| Chemin | Contenu |
|---|---|
| `part_1.xpr` | Projet Vivado complet (le nom date de la partie 1) |
| `part_1.srcs/sources_1/` | Sources VHDL et block design |
| `part_1.srcs/sim_1/` | Testbenches |
| `vitis/app_qr/src/` | Application ARM (`helloworld.c`) et bibliothèque QR |
| `tests/` | Modèle de référence Python, vecteurs de test et programmes C |
| `src/`, `sim/`, `create_project.tcl` | Squelette fourni au départ (partie 1) |

## Utilisation

**Matériel :** ZedBoard, écran VGA. **Outils :** Vivado et Vitis 2020.2.

1. Ouvrir `part_1.xpr` dans Vivado. `create_project.tcl` ne recrée que le squelette de départ.
2. Vérifier les chemins : l'IP `data_processing` (attendue dans `../ip_repo/`) et le fichier d'en-tête (`G_HEADER_FILE`).
3. Générer le bitstream, puis exporter le matériel (`.xsa`).
4. Dans Vitis, créer la plateforme à partir du `.xsa`, compiler `app_qr` et la lancer sur la carte.
5. Choisir le masque en binaire avec SW0 à SW2 (les autres interrupteurs à 0). Au démarrage, le masque 0 est actif jusqu'au premier changement.

Pour changer le message, modifier `text` dans `helloworld.c` (32 caractères au maximum en mode octet), puis reprogrammer et relancer.

## Vérification

- Testbenches pour le timing VGA, la transformation de coordonnées, les premiers générateurs, la chaîne `reg0` à `reg4` et la chaîne complète (qui produit une image PPM).
- Images de référence 200×200 par zone et par masque, générées par `tests/qr_code.py`.
- Validation sur carte : le symbole affiché est décodable.

## Résultats d'implémentation

| Ressource | Utilisation (XC7Z020) |
|---|---|
| LUT | 1 142 (2,15 %) |
| Bascules | 1 858 (1,75 %) |
| Block RAM | 24 (17 %) |
| DSP | 0 |
| MMCM | 1 |

Les contraintes de timing sont respectées (WNS = 1,691 ns).

## Limites connues et pistes

- Le message est fixé à la compilation et transféré une seule fois.
- Certains chemins des testbenches sont absolus.
- Extensions non réalisées : compression de la ROM d'en-tête, Reed-Solomon et zig-zag en matériel.

## Auteurs

- Thomas Bruyère
- Killian K.

Encadrement : Stefan Weithoffer (IMT Atlantique). Le squelette de la partie 1 et l'image d'en-tête ont été fournis dans le cadre du cours.
