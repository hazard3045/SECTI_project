# SECTI Project — Générateur de QR Code Embarqué sur ZedBoard (FPGA / SoC)

Projet réalisé dans le cadre du module **PA-DI-SECTI** (*Embedded Systems Project: Design, Test and Implementation*) à **IMT Atlantique** (Automne 2026/2027), encadré par Stefan Weithoffer.

L'objectif est de concevoir, tester et implémenter une plateforme de démonstration d'encodage de QR Code **Version 2-L** ($25 \times 25$ modules, correction d'erreur niveau L) sur une carte **ZedBoard** (Xilinx Zynq-7000 `XC7Z020-1CLG484C`), combinant un processeur embarqué **ARM Cortex-A9 (PS)**, un coprocesseur matériel en **VHDL (PL)** et un affichage **VGA 640×480 @ 60 Hz**.

---

## Aperçu de la démonstration

![Démo QR Code sur ZedBoard](demo.jpg)

> 🎥 **Vidéo de démonstration en direct** : [Regarder `demo.mp4`](demo.mp4)

L'écran VGA affiche un bandeau d'en-tête (`640 × 60` pixels, *TAF SEH QR-Code Demo — IMT Atlantique*) et **6 régions de `200 × 200` pixels** illustrant étape par étape la construction du symbole QR Code[cite: 1, 10, 11] :

| Région | Contenu affiché |
| :--- | :--- |
| **Region 0** | *Finder Patterns* (motifs de recherche aux 3 coins) |
| **Region 1** | *Finder Patterns* + *Alignment Pattern* (centré en `(18, 18)`) |
| **Region 2** | *Finder Patterns* + *Alignment Pattern* + *Timing Patterns* (ligne 6 / colonne 6) |
| **Region 3** | *Function Patterns* complets + *Format Information* (15 bits, code BCH `(15, 5)` masqué) + *Dark Module* |
| **Region 4** | *Function Patterns* + *Format Information* + **Masque** de données sélectionné |
| **Region 5** | **QR Code complet et scannable** (données + Reed-Solomon + masquage)[cite: 11, 13, 14, 15] |

La vidéo `demo.mp4` valide le changement dynamique entre les **8 motifs de masquage (`000` à `111`)** : à chaque sélection, le masque appliqué à la région 4, l'information de format (régions 3, 4 et 5) et le symbole final scannable (région 5) sont mis à jour en temps réel[cite: 15].
---

## Architecture Matérielle / Logicielle

Le projet repose sur le partitionnement suivant entre le **Processing System (PS)** et la **Programmable Logic (PL)** :

### 1. Timing VGA & Composition d'image (Partie 1)
- **Horloge pixel** : 25 MHz (générée à partir de l'horloge carte de 100 MHz via *Clocking Wizard*).
- **Résolution** : `640 × 480 @ 60 Hz` (`800` cycles par ligne, `525` lignes par trame).
- **Header ROM** : Mémoire ROM synchrone initialisée avec `SEH_QR_Code_Demo.txt` (latence d'un cycle d'horloge compensée pour éviter tout décalage à l'écran).

### 2. Génération des motifs et du masque en matériel (Partie 2)
- Génération combinatoire / synchrone des motifs fixes (*Finder*, *Separators*, *Timing*, *Alignment*, *Dark Module*).
- Calcul et placement redondant des **15 bits de Format Information** (5 bits de données : niveau d'erreur `L = 01` + référence masque 3 bits, complétés par 10 bits BCH `(15, 5)` et XORés avec `101010000010010`).
- Application du **masque configurable** uniquement sur les modules de données (en excluant les *function patterns*).

### 3. Encodage sur ARM et Communication AXI4-Lite (Partie 3)
- **Logiciel bare-metal (C, Vitis)** sur le cœur ARM Cortex-A9 utilisant la bibliothèque QR Code de *Project Nayuki* (v1.8.0) en mode Version 2-L (34 octets de données + 10 octets de correction **Reed-Solomon** dans $GF(2^8)$).
- **Périphérique AXI4-Lite personnalisé** transférant la matrice de modules du PS vers la PL.
- **Interaction utilisateur** : sélection dynamique du masque via les **boutons / interrupteurs** de la ZedBoard gérés par **interruptions**.

---

## Outils & Environnement

- **Carte cible** : Avnet ZedBoard (`XC7Z020-1CLG484C`)
- **IDE FPGA** : Xilinx Vivado **2020.2**
- **IDE Logiciel** : Xilinx Vitis **2020.2** (application C bare-metal, sortie console UART à `115200` baud)
- **Langages** : VHDL, C, Tcl, Python (modèle de référence / vecteurs de test)
