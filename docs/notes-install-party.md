# Notes Install Party Linux

## Objectif du projet

Ce document sert de base terrain pour organiser une install party Linux, préparer une clé USB bootable avec Ventoy / MediCat, choisir une distribution adaptée au matériel, accompagner un utilisateur débutant et documenter les pièges fréquents.

L’objectif n’est pas de “faire du Linux pour faire du Linux”, mais de :

- redonner vie à des ordinateurs encore utilisables ;
- réduire les déchets électroniques ;
- proposer une alternative stable à Windows sur des machines vieillissantes ;
- rassurer des personnes débutantes ou âgées ;
- fournir des fiches simples pour l’utilisation quotidienne.

---

# 1. Principe général

## Public visé

- personnes débutantes ;
- étudiants ;
- personnes âgées ;
- utilisateurs Windows curieux ;
- propriétaires de vieux PC ralentis ;
- personnes souhaitant éviter de jeter un ordinateur encore fonctionnel.

## Priorité de l’install party

1. stabilité ;
2. simplicité ;
3. compatibilité matérielle ;
4. fluidité ;
5. pédagogie ;
6. esthétique.

---

# 2. Distributions retenues

## Linux Mint Cinnamon

### Profil visé

Recommandé pour :

- débutants venant de Windows ;
- usage familial ;
- bureautique ;
- navigation Internet ;
- emails ;
- documents ;
- personnes âgées ayant besoin d’un environnement rassurant.

### Pourquoi le proposer

- interface proche de Windows ;
- menu clair ;
- barre des tâches classique ;
- bonne logithèque ;
- bonne compatibilité Ubuntu ;
- très bon choix pour rassurer.

### Configuration conseillée

- CPU : Core 2 Duo ou supérieur ;
- RAM : 8 Go recommandé ;
- Disque : SSD conseillé ;
- Usage : familial, bureautique, Internet.

### Attention

Sur HDD mécanique lent, Mint Cinnamon peut être un peu lourd. Dans ce cas, préférer Xubuntu ou MX Linux XFCE.

---

## MX Linux XFCE

### Profil visé

Recommandé pour :

- vieux PC ;
- HDD mécaniques ;
- machines avec 2 à 4 Go RAM ;
- ordinateurs lents ;
- PC qui seraient normalement destinés au rebut.

### Pourquoi le proposer

- léger ;
- stable ;
- basé Debian ;
- très bon comportement sur HDD ;
- bon choix pour réemploi matériel ;
- outils MX pratiques.

### Configuration conseillée

- CPU : ancien dual-core ou Pentium compatible ;
- RAM : 2 à 4 Go minimum ;
- Disque : HDD possible ;
- Usage : bureautique légère, web raisonnable, emails.

### Attention

Sur un très vieux CPU, la vidéo web moderne peut rester limitée. Linux ne peut pas transformer un vieux processeur en machine récente.

---

## Xubuntu

### Profil visé

Recommandé pour :

- PC intermédiaires ;
- utilisateurs débutants ;
- machines avec 4 à 8 Go RAM ;
- HDD ou SSD ;
- besoin d’un bon équilibre simplicité / performance.

### Pourquoi le proposer

- environnement XFCE classique ;
- interface simple ;
- plus léger qu’Ubuntu GNOME ;
- bonne base Ubuntu ;
- bon compromis pour install party.

---

## Lubuntu

### Profil visé

Recommandé pour :

- PC très modestes ;
- machines anciennes ;
- usage basique ;
- RAM faible ;
- HDD.

### Pourquoi le proposer

- très léger ;
- environnement LXQt ;
- bon choix pour vieux PC ;
- démarrage rapide ;
- faible consommation.

### Attention

L’interface est plus minimaliste. Pour des personnes âgées ou très débutantes, Xubuntu ou Mint peuvent être plus rassurants.

---

## Kubuntu

### Profil visé

Recommandé pour :

- PC modernes ;
- machines avec SSD ;
- utilisateurs aimant personnaliser ;
- démonstration visuelle “Linux moderne”.

### Pourquoi le proposer

- KDE Plasma très esthétique ;
- nombreuses options ;
- très bon impact visuel ;
- excellent pour montrer que Linux peut être moderne.

### Attention

KDE propose beaucoup d’options. Pour un public très néophyte, ne pas noyer l’utilisateur.

---

## Ubuntu GNOME

### Profil visé

Recommandé uniquement pour :

- PC récents ;
- SSD ;
- 8 Go RAM minimum ;
- démonstration du Linux “officiel” grand public.

### Attention

GNOME est plus lourd et moins proche de Windows. Pour une install party orientée réemploi, il ne doit pas être la priorité.

---

# 3. Choix recommandé selon le matériel

## Très vieux PC

Exemples :

- Pentium 4 ;
- vieux Core 2 Duo ;
- HDD mécanique ;
- 2 à 4 Go RAM.

Distribution recommandée :

1. MX Linux XFCE ;
2. Lubuntu ;
3. Xubuntu.

Éviter :

- Ubuntu GNOME ;
- bureaux trop animés ;
- effets graphiques inutiles.

## PC intermédiaire

Exemples :

- i3 / i5 ancien ;
- 4 à 8 Go RAM ;
- HDD ou SSD.

Distribution recommandée :

1. Xubuntu ;
2. Linux Mint Cinnamon si SSD ;
3. Kubuntu si SSD et RAM suffisante.

## PC moderne

Exemples :

- i5 récent ;
- 8 à 16 Go RAM ;
- SSD.

Distribution recommandée :

1. Linux Mint Cinnamon ;
2. Kubuntu ;
3. Ubuntu GNOME.

## Débutant venant de Windows

Distribution recommandée :

1. Linux Mint Cinnamon ;
2. Xubuntu ;
3. Kubuntu si machine moderne.

## Personne âgée ou très néophyte

Distribution recommandée :

1. Linux Mint Cinnamon ;
2. Xubuntu ;
3. MX Linux XFCE si vieux PC.

À préparer :

- icônes visibles ;
- police un peu agrandie ;
- Firefox sur le bureau ;
- dossier Documents visible ;
- raccourcis LibreOffice ;
- fiche utilisateur imprimée.

---

# 4. Ordre de démonstration recommandé

1. Linux Mint Cinnamon  
   Effet : “c’est rassurant, ça ressemble à Windows”.

2. Kubuntu  
   Effet : “Linux peut être moderne et joli”.

3. Xubuntu  
   Effet : “c’est simple et fluide”.

4. MX Linux XFCE  
   Effet : “ce vieux PC peut encore servir”.

5. Lubuntu  
   Effet : “solution ultra légère”.

6. Ubuntu GNOME  
   Effet : “version officielle moderne”, mais uniquement sur PC adapté.

---

# 5. Préparation de la clé USB avec Ventoy

## Principe de Ventoy

Ventoy permet de créer une clé USB multiboot. Une fois Ventoy installé sur la clé, il suffit de copier les fichiers ISO sur la partition principale. Au démarrage, Ventoy affiche un menu permettant de choisir l’ISO à lancer.

Ventoy prend en charge des fichiers ISO, WIM, IMG, VHD(x) et EFI. Il fonctionne en BIOS Legacy et UEFI sur de nombreuses architectures.

## Matériel conseillé

Pour une install party Linux simple :

- clé USB 32 Go minimum ;
- 64 Go conseillé ;
- USB 3.0 conseillé ;
- marque fiable.

Pour MediCat + Linux + outils :

- clé USB 128 Go minimum ;
- 256 Go confortable ;
- SSD externe USB encore mieux.

## Attention

Installer Ventoy efface le contenu de la clé. Sauvegarder les données avant.

---

# 6. Création d’une clé Ventoy sous Windows

## Étape 1 — Télécharger Ventoy

Télécharger Ventoy depuis :

- https://www.ventoy.net/en/download.html
- https://github.com/ventoy/Ventoy/releases

## Étape 2 — Extraire l’archive

Exemple :

```text
ventoy-x.x.xx-windows.zip
```

Extraire le dossier ZIP.

## Étape 3 — Lancer Ventoy

Lancer :

```text
Ventoy2Disk.exe
```

Faire clic droit :

```text
Exécuter en tant qu’administrateur
```

## Étape 4 — Choisir la bonne clé

Dans Ventoy2Disk :

1. sélectionner la clé USB ;
2. vérifier deux fois la lettre du lecteur ;
3. cliquer sur `Install`.

Attention : cela efface la clé.

## Étape 5 — Vérifier les partitions

Après installation, Windows affiche généralement :

- une grande partition de données ;
- une petite partition `VTOYEFI`.

Exemple :

```text
D: MediCat / Ventoy / stockage ISO
E: VTOYEFI
```

Dans ce cas :

- les ISO vont sur `D:` ;
- ne pas toucher à `E:`.

---

# 7. Installation de MediCat sur une clé Ventoy

## Principe

MediCat est une boîte à outils de diagnostic, dépannage et récupération. Elle est utile pour :

- antivirus ;
- sauvegarde ;
- récupération ;
- réparation boot ;
- outils disques ;
- diagnostic matériel ;
- outils Windows PE.

## Étape 1 — Préparer la clé

La documentation MediCat recommande :

- clé USB 32 Go minimum ;
- sauvegarder les données ;
- installer Ventoy ;
- vérifier la lettre de lecteur ;
- formater la partition principale en NTFS si nécessaire ;
- extraire MediCat à la racine de la clé.

## Étape 2 — Télécharger MediCat

Sources :

- https://medicatusb.com/
- https://medicatusb.com/docs/
- https://medicatusb.com/docs/medicat/installation/manual-install/

## Étape 3 — Extraire MediCat

Avec 7-Zip :

1. clic droit sur l’archive `.7z` ;
2. `7-Zip` ;
3. `Extraire ici` ;
4. copier le contenu extrait à la racine de la partition principale Ventoy.

Exemple :

```text
D:\
├── Antivirus
├── Backup
├── Boot_Repair
├── Diagnostic_Tools
├── Linux
├── Partition_Tools
├── PortableApps
├── Windows
├── ventoy
└── Start.exe
```

## Étape 4 — Ne pas toucher à VTOYEFI

Ne jamais copier les ISO ou les outils sur :

```text
E:\VTOYEFI
```

Cette partition contient les fichiers de démarrage Ventoy.

---

# 8. Arborescence recommandée pour l’install party

Sur la partition principale de la clé, par exemple `D:` :

```text
D:\
└── 00_INSTALL_PARTY\
    ├── 01_DEBUTANT_WINDOWS\
    │   └── linuxmint-22.3-cinnamon-64bit.iso
    │
    ├── 02_PC_ANCIENS\
    │   ├── MX-25.1_Xfce_x64.iso
    │   ├── lubuntu-26.04-desktop-amd64.iso
    │   └── xubuntu-26.04-desktop-amd64.iso
    │
    ├── 03_PC_MODERNES\
    │   ├── kubuntu-26.04-desktop-amd64.iso
    │   └── ubuntu-26.04-desktop-amd64.iso
    │
    ├── 04_RESCUE\
    │   ├── gparted-live.iso
    │   ├── clonezilla.iso
    │   └── supergrub2.iso
    │
    ├── 05_DRIVERS_WIFI\
    ├── 06_DOCUMENTATION\
    │   └── selecteur_linux_install_party.html
    │
    ├── 07_BIOS_BOOT\
    ├── 08_POST_INSTALL\
    └── 09_CHECKSUMS\
```

Ventoy peut lire des ISO rangées dans des sous-dossiers. Selon la configuration d’affichage, le menu peut apparaître en liste ou en vue arborescente. Dans Ventoy, la touche `F3` permet généralement de basculer vers une vue en arbre.

---

# 9. Script PowerShell de téléchargement des ISO

Le dépôt contient :

```text
scripts/download_install_party_distros.ps1
```

Usage :

```powershell
Set-ExecutionPolicy Bypass -Scope Process
.\scripts\download_install_party_distros.ps1
```

Par défaut, le script cible :

```powershell
$USB = "D:"
```

À modifier si la partition principale de la clé a une autre lettre.

Attention :

```text
D: = partition principale contenant les ISO
E: = VTOYEFI à ne pas modifier
```

---

# 10. Vérification des ISO

## Pourquoi vérifier

Une ISO peut être :

- incomplète ;
- corrompue ;
- mal téléchargée ;
- altérée.

Il faut vérifier les hash SHA256 quand ils sont disponibles.

## Commande PowerShell

```powershell
Get-FileHash "D:\00_INSTALL_PARTY\02_PC_ANCIENS\MX-25.1_Xfce_x64.iso" -Algorithm SHA256
```

Comparer avec le hash officiel fourni par la distribution.

---

# 11. BIOS / Boot Menu

## Touches courantes

| Marque | Boot Menu | BIOS / Setup |
|---|---:|---:|
| HP / Compaq | Esc puis F9 | Esc puis F10 |
| Dell | F12 | F2 |
| Lenovo | F12 | F1 / F2 / Fn+F2 |
| Acer | F12 | F2 |
| ASUS | Esc | F2 / Del |
| Toshiba | F12 | F2 |
| MSI | F11 | Del |
| Gigabyte | F12 | Del |
| Samsung | Esc / F12 | F2 |
| Fujitsu | F12 | F2 |

## Méthode terrain

1. brancher la clé USB ;
2. éteindre complètement le PC ;
3. appuyer plusieurs fois sur la touche boot dès l’allumage ;
4. choisir la clé USB ;
5. sélectionner l’entrée Ventoy ;
6. choisir l’ISO Linux.

## Réglages BIOS fréquents

À vérifier si la clé ne démarre pas :

- désactiver `Secure Boot` ;
- désactiver `Fast Boot` ;
- activer `USB Boot` ;
- activer `Legacy Support` si vieux PC ;
- vérifier l’ordre de démarrage ;
- tester un port USB 2.0 si USB 3.0 problématique.

---

# 12. Procédure d’installation Linux simplifiée

## Étape 1 — Démarrer en live USB

Dans Ventoy :

1. choisir l’ISO ;
2. démarrer en mode normal ;
3. choisir `Try` / `Essayer sans installer` si disponible.

## Étape 2 — Tester avant installation

Avant d’installer, vérifier :

- clavier ;
- souris ;
- pavé tactile ;
- écran ;
- Wi-Fi ;
- Ethernet ;
- son ;
- Firefox ;
- veille ;
- luminosité ;
- webcam si nécessaire.

## Étape 3 — Sauvegarder les données

Avant toute installation :

- copier les documents importants ;
- vérifier les photos ;
- vérifier les favoris navigateur ;
- vérifier les mots de passe ;
- sauvegarder les mails locaux si Thunderbird / Outlook.

## Étape 4 — Choisir le type d’installation

Cas simple :

```text
Effacer le disque et installer Linux
```

Cas sensible :

```text
Installer à côté de Windows
```

À éviter avec un débutant si on n’est pas sûr de la partition.

## Étape 5 — Créer l’utilisateur

Conseil :

- prénom simple ;
- mot de passe noté par l’utilisateur ;
- éviter les mots de passe trop complexes pour une personne âgée ;
- expliquer que ce mot de passe sert aux mises à jour et installations.

## Étape 6 — Redémarrer

Après installation :

1. redémarrer ;
2. retirer la clé USB ;
3. vérifier que Linux démarre directement ;
4. faire les mises à jour.

---

# 13. Post-installation

## Commande Ubuntu / Mint / Xubuntu / Lubuntu / Kubuntu

```bash
sudo apt update && sudo apt install -y libreoffice vlc firefox thunderbird gimp htop gparted
```

## Commande MX Linux

```bash
sudo apt update && sudo apt install -y libreoffice vlc firefox-esr thunderbird gimp htop gparted
```

## Applications utiles

| Usage | Application |
|---|---|
| Internet | Firefox |
| Emails | Gmail via Firefox ou Thunderbird |
| Courrier | LibreOffice Writer |
| Tableur | LibreOffice Calc |
| Présentation | LibreOffice Impress |
| Vidéo | VLC |
| Images simples | Visionneuse d’images |
| Retouche légère | GIMP |
| PDF | Visionneuse PDF intégrée |
| Fichiers | Gestionnaire de fichiers |

---

# 14. Optimisations vieux PC

## Activer zram

Sur PC avec peu de RAM :

```bash
sudo apt install -y zram-tools
```

## Réduire les effets graphiques

À faire sur :

- KDE ;
- Cinnamon ;
- XFCE si très vieux GPU.

## Vérifier l’état du disque

Installer :

```bash
sudo apt install -y smartmontools
```

Puis :

```bash
sudo smartctl -a /dev/sda
```

Attention si :

- secteurs réalloués ;
- erreurs SMART ;
- lenteurs extrêmes ;
- claquements disque.

---

# 15. Pièges matériels fréquents

## Wi-Fi Broadcom

Symptômes :

- pas de Wi-Fi en live USB ;
- carte non détectée.

Solutions :

- Ethernet temporaire ;
- partage USB smartphone ;
- pilote propriétaire si disponible.

## NVIDIA ancienne génération

Symptômes :

- écran noir ;
- gel au démarrage ;
- résolution mauvaise.

Solution de démarrage :

```text
nomodeset
```

## Très vieux BIOS

Symptômes :

- clé non détectée ;
- Ventoy ne démarre pas ;
- écran noir.

Solutions :

- tester port USB 2.0 ;
- désactiver Secure Boot ;
- activer Legacy ;
- tester une clé Ventoy plus simple ;
- utiliser une clé dédiée Linux plutôt que MediCat complète.

## HDD fatigué

Symptômes :

- installation très lente ;
- erreurs ;
- freeze ;
- démarrage interminable.

Solution :

- vérifier SMART ;
- remplacer par SSD si possible ;
- même un petit SSD transforme l’expérience.

---

# 16. Conseils pour personnes débutantes

## Ne pas commencer par la technique

Ne pas parler immédiatement de :

- noyau ;
- terminal ;
- partitionnement ;
- paquets ;
- dépôts ;
- pilotes.

Commencer par :

- Internet ;
- fichiers ;
- documents ;
- emails ;
- impression ;
- sécurité.

## Préparer le bureau

À faire après installation :

- mettre Firefox visible ;
- mettre Fichiers visible ;
- mettre LibreOffice Writer visible ;
- agrandir légèrement la police ;
- mettre un thème clair ;
- vérifier l’imprimante si besoin ;
- créer un dossier `Documents importants`.

## Équivalences Windows / Linux

| Sur Windows | Sur Linux |
|---|---|
| Menu Démarrer | Menu des applications |
| Explorateur de fichiers | Fichiers / Gestionnaire de fichiers |
| Word | LibreOffice Writer |
| Excel | LibreOffice Calc |
| PowerPoint | LibreOffice Impress |
| Edge / Chrome | Firefox |
| Windows Update | Gestionnaire de mises à jour |
| Programmes | Logithèque / Gestionnaire de logiciels |

---

# 17. Fiche utilisateur recommandée

La fiche utilisateur doit rester simple.

Elle doit contenir :

1. comment allumer et éteindre ;
2. comment aller sur Internet ;
3. comment lire ses mails ;
4. comment envoyer un mail ;
5. comment ouvrir ses documents ;
6. comment écrire un courrier ;
7. comment imprimer ;
8. comment faire les mises à jour ;
9. les règles de sécurité essentielles.

## Bloc sécurité à mettre en haut de la fiche utilisateur

```text
🛡️ Sécurité et vigilance sur Internet

Ne cliquez jamais sur des messages alarmants disant que votre ordinateur est infecté.

✅ Utilisez Firefox pour naviguer
✅ Faites les mises à jour proposées
✅ Vérifiez les pièces jointes reçues par email
❌ N’installez pas de logiciels inconnus
❌ Ne donnez jamais vos mots de passe par téléphone ou email
```

---

# 18. Sécurité et cadre d’usage

## À faire

- utiliser des ISO officielles ;
- vérifier les SHA256 ;
- sauvegarder avant installation ;
- obtenir l’accord explicite du propriétaire du PC ;
- expliquer clairement ce qui sera effacé ;
- faire signer ou valider oralement avant suppression de Windows.

## À éviter

- installer sans sauvegarde ;
- effacer un disque sans confirmation ;
- promettre qu’un vieux PC lira parfaitement YouTube HD ;
- installer une distribution trop lourde ;
- manipuler les partitions sans comprendre la situation.

---

# 19. Organisation GitHub du projet

Structure recommandée :

```text
linux-install-party-toolkit/
├── README.md
├── selecteur_linux_install_party.html
├── scripts/
│   └── download_install_party_distros.ps1
└── docs/
    └── notes-install-party.md
```

## Description courte

```text
Sélecteur Linux interactif + scripts PowerShell pour préparer une clé Ventoy d’install party.
```

---

# 20. Sources utiles

## Ventoy

- Site officiel : https://www.ventoy.net/
- Téléchargement : https://www.ventoy.net/en/download.html
- Démarrage rapide : https://www.ventoy.net/en/doc_start.html
- GitHub : https://github.com/ventoy/Ventoy

## MediCat

- Site officiel : https://medicatusb.com/
- Documentation : https://medicatusb.com/docs/
- Installation manuelle : https://medicatusb.com/docs/medicat/installation/manual-install/
- Dépannage : https://medicatusb.com/docs/medicat/support/troubleshooting/

## Distributions Linux

- Linux Mint : https://linuxmint.com/download.php
- MX Linux : https://mxlinux.org/download-links/
- Xubuntu : https://xubuntu.org/download/
- Lubuntu : https://lubuntu.me/downloads/
- Kubuntu : https://kubuntu.org/download/
- Ubuntu : https://ubuntu.com/download/desktop

---

# 21. Conclusion

Le bon dispositif pour l’install party est :

- une clé Ventoy / MediCat pour la partie technique ;
- une arborescence claire `00_INSTALL_PARTY` ;
- des ISO stables et vérifiées ;
- un sélecteur HTML pour recommander la bonne distribution ;
- une fiche technique pour l’installateur ;
- une fiche utilisateur séparée pour la personne débutante ;
- une approche rassurante et non technique.

Le meilleur résultat terrain vient souvent de ce trio :

```text
Linux Mint Cinnamon → débutants Windows
Xubuntu → équilibre simple et léger
MX Linux XFCE → vieux PC / réemploi
```
