# 🚀 ARCHITECT SCRIPT

[🇫🇷 Passer à la version française](#script-architect-fr)  
[📚 Architect Wiki](https://github.com/Cardiacman13/Architect/wiki)

A post-install script designed to set up a complete and ready-to-use **Arch Linux system** right after using `archinstall`. Optimized for **gamers**, this script provides modular configuration options, minimal bloat, and performance in mind.

> 🔄 **Maintained Fork:** This repository is a maintained fork of [Cardiacman13/Architect](https://github.com/Cardiacman13/Architect), updated to keep compatibility with current Arch Linux packages and kernel versions while preserving the original script structure.

---

> ⚠️ **DISCLAIMER**  
> This script is derived from [personal post-install notes](https://github.com/Cardiacman13/Architect/wiki) and fully suits my hardware and needs. It has been thoroughly tested on my system but **comes with no warranty** for compatibility on your machine.
>
> This is not a distribution. It's a helper to **speed up post-installation**, and its maintenance is your responsibility.
>
> Arch Linux is a **DIY (Do It Yourself)** distribution. It assumes you have technical knowledge or are willing to read the documentation. If you're not self-sufficient, Arch is not for you.
>
> > 📌 From the [Arch Wiki](https://wiki.archlinux.org/title/Arch_Linux):  
> > _"While many GNU/Linux distributions attempt to be more user-friendly, Arch Linux has always been and will remain a user-centric distribution. It is designed for competent GNU/Linux users who are willing to read documentation and solve their own problems."_  
> >
> > Running Arch without reading documentation defeats its purpose.
> > 
> 🧠 **Note:** If you are using an **NVIDIA GPU**, it must be from the **16xx (Turing) series or newer** to use the **`nvidia-open-dkms`** driver (open kernel modules).  
>  
> If you own a **Pascal GTX 10xx** or an **older GPU** (e.g., **Maxwell**, **Kepler**, or earlier such as **GTX 9xx / 8xx / 7xx**), you need the **nvidia-580xx-dkms** from the AUR. [NVIDIA 590 driver drops Pascal and lower support](https://archlinux.org/news/nvidia-590-driver-drops-pascal-support-main-packages-switch-to-open-kernel-modules/)
>
> 💻 **Virtualization Note:**
> - **VirtualBox:** On Linux 6.12+, KVM locks hardware virtualization extensions at boot. This script automatically adds `/etc/modprobe.d/kvm.conf` (`options kvm enable_virt_at_load=0`) so VirtualBox and KVM can coexist after a reboot.
> - **Virt-Manager (QEMU/KVM):** Configured with modular `libvirt` sockets (`virtqemud`, `virtnetworkd`, etc.), `nftables`, and the `default` NAT network enabled automatically.
---

## ⚙️ Installation Command

```bash
sudo pacman -S --needed git base-devel \
  && git clone https://github.com/opentux/Architect.git ~/Architect \
  && cd ~/Architect \
  && chmod +x ./architect.sh \
  && ./architect.sh
```

At the end of the script, you can delete the ~/Architect folder.

[🧠 Configure Arch the easy way - Architect Script by Cardiac](https://youtu.be/0MV3MxmO7ns?si=eOMc-e4wdSwv1Fbb)

[![Configure Arch the easy way](https://img.youtube.com/vi/0MV3MxmO7ns/0.jpg)](https://youtu.be/0MV3MxmO7ns?si=eOMc-e4wdSwv1Fbb)

---

## 🧩 Features Overview

1. **Pacman Setup** — Optimized package manager (parallel downloads, color, etc.)
2. **Shell Helpers (`/usr/bin`)** — Fast commands like:
   - `update-arch` — Full system & AUR upgrade
   - `clean-arch` — Cleans interrupted `download-*` files, prunes pacman cache (`paccache -r` / `-ruk0`), cleans AUR cache (`yay -Sca` / `paru` clone cache), removes orphans, and vacuums old systemd journal logs
   - `fix-key` — Resets and repopulates Arch Linux pacman keyrings
   - `update-mirrors` — Optimizes mirrorlist via `rate-mirrors`
3. **Scheduler Optimization** — Low Latency Scheduler for Gaming and Desktop.
4. **Zram Install and Configuration** — Better settings for Zram
5. **GPU Configuration** — NVIDIA/AMD/Intel setup.
6. **AUR Support** — Install `yay` (`yay-bin`) or `paru` (`paru-bin`), depending on your preference.
7. **Dependencies & Multimedia Codecs** — Installation of essential environment tools (fonts, codecs, FUSE 2/3 for AppImages, system utilities).
8. **Shell Configuration** — Optional setup and customization of Fish, or Zsh.
9. **Optional Components** — Printers, Firewall, Bluetooth, Sound, etc.
10. **Extra Software** — Browsers, games (`prismlauncher` with Java 8 & 21, Steam, Lutris, Heroic...), virtualization (VirtualBox / Virt-Manager), media tools (`vlc` with `vlc-plugins-all`), and more.

---

## 🔧 Fork Updates & Fixes

Changes applied since taking over this fork to keep full compatibility with current Arch Linux releases:

- **KDE Plasma Login Manager:** Replaced legacy SDDM with the official `plasma-login-manager` (`plasmalogin.service`), with NumLock enabled via `/var/lib/plasmalogin/.config/kdedefaults/kcminputrc`.
- **Virtualization:**
  - **Virt-Manager / KVM:** Explicitly installs `libvirt` and `nftables`, removes dropped `bridge-utils`, disables legacy `libvirtd` to avoid conflicts with modular sockets, and enables/starts the `default` NAT network automatically.
  - **VirtualBox:** Adds `/etc/modprobe.d/kvm.conf` (`options kvm enable_virt_at_load=0`) for Linux 6.12+ KVM compatibility and removes unnecessary `vboxweb.service`.
  - **VM Guest (`vm_drivers`):** Removes broken `sudo VBoxClient-all` call and enables `qemu-guest-agent.service` on QEMU guests.
- **Enhanced `clean-arch` Helper:** Safely removes interrupted `download-*` directories, manages pacman rollback cache via `paccache -r` + `paccache -ruk0`, cleans AUR cache separately (`yay -Sca` / `paru` clone cache), removes orphans, and vacuums systemd journals (`2weeks`).
- **Updated Packages & Drivers:**
  - Removed deprecated/merged packages (`libva-mesa-driver`, `lib32-libva-mesa-driver`, `bluez-plugins`, `nautilus-sendto`, `kazam`, `bridge-utils`).
  - Updated `fuse` → `fuse2` + `fuse3` (AppImage + modern FUSE), `prismlauncher-qt5` → `prismlauncher` (`jdk8-openjdk` + `jdk21-openjdk`), `vlc` → `vlc` + `vlc-plugins-all`, and `paru` → `paru-bin`.
  - Fixed OpenRazer user group (`plugdev` → `openrazer`).
- **System & Reliability Hardening:**
  - Fixed `sysctl` tweaks (removed unsupported `kernel.unprivileged_userns_clone`, made `-kernel.split_lock_mitigate = 0` safe on all CPUs, removed duplicate call that overwrote ZRAM swappiness).
  - Switched `grub-btrfsd` configuration to a proper systemd drop-in (`/etc/systemd/system/grub-btrfsd.service.d/override.conf`).
  - Added `/efi/loader/entries` detection for `systemd-boot`, native `yay -Y --sudoloop --save`, `firewall-cmd --reload` / `ufw --force enable`, safer `fix-key` (`rm -f`) & `oh-my-zsh` checks, NVIDIA DMI guard, `ln -sf` for `61-gdm.rules`, and an explicit User-Agent for `0x0.st` log uploads.

---

## 🔗 Resources

- 📖 [ArchWiki](https://wiki.archlinux.org/)
- [📚 Architect Wiki](https://github.com/Cardiacman13/Architect/wiki)
---

<a name="script-architect-fr"></a>

# 🚀 SCRIPT ARCHITECT

Un script post-installation pour **Arch Linux**, destiné à configurer rapidement un système propre après `archinstall`. Pensé pour les joueurs recherchant **performance, minimalisme et flexibilité**.

> 🔄 **Fork maintenu :** Ce dépôt est un fork maintenu de [Cardiacman13/Architect](https://github.com/Cardiacman13/Architect), mis à jour pour assurer la compatibilité avec les versions actuelles d'Arch Linux tout en conservant la structure d'origine.

---

> ⚠️ **AVERTISSEMENT**  
> Ce script est tiré de [notes personnelles](https://github.com/Cardiacman13/Architect/wiki). Il fonctionne parfaitement sur ma machine, mais **n'est garanti sur aucun autre système**.
>
> Ce n'est **pas une distribution**, mais un script pour **gagner du temps après l'installation**. Vous restez responsable de la maintenance de votre système.
>
> Arch Linux est une **distribution DIY**. Il est indispensable de savoir lire la documentation, comprendre ce que vous faites et être autonome en cas de souci.
>
> > 📌 Extrait du [Wiki officiel Arch Linux](https://wiki.archlinux.org/title/Arch_Linux_(Fran%C3%A7ais)) :  
> > _"Tandis que de nombreuses distributions GNU/Linux tentent d’être plus conviviales, Arch Linux a toujours été et restera centrée sur l’utilisateur. Elle est destinée aux utilisateurs compétents ou ayant une mentalité de bricoleur prêt à lire la documentation et à résoudre ses propres problèmes."
> >
> > Être sous Arch sans lire la doc, c’est aller à l’encontre de son principe.
> > 
> 🧠 **Remarque :** Si vous utilisez un **GPU NVIDIA**, il doit appartenir à la série **16xx (Turing) ou plus récente** pour pouvoir utiliser le pilote **`nvidia-open-dkms`** (modules open source du noyau).  
>
> Si vous possédez une carte graphique **Pascal GTX 10xx** ou plus ancienne (par exemple **Maxwell**, **Kepler**, etc. comme les **GTX 9xx / 8xx / 7xx**), vous devez utiliser le **pilote nvidia-580xx-dkms** à la place disponible dans le AUR. [Le driver NVIDIA 590 abandonne le support de Pascal et des versions antérieures](https://archlinux.fr/accueil/le-driver-nvidia-590-abandonne-le-support-de-pascal-et-des-versions-anterieures-les-paquets-principaux-passent-aux-modules-open)
>
> 💻 **Note Virtualisation :**
> - **VirtualBox :** Depuis Linux 6.12+, KVM réserve les extensions de virtualisation dès le démarrage. Le script ajoute automatiquement `/etc/modprobe.d/kvm.conf` (`options kvm enable_virt_at_load=0`) afin que VirtualBox et KVM puissent cohabiter après redémarrage.
> - **Virt-Manager (QEMU/KVM) :** Configuré avec les sockets modulaires `libvirt` (`virtqemud`, `virtnetworkd`, etc.), `nftables` et l'activation automatique du réseau NAT `default`.

---

## Le grand minimum à savoir pour utiliser Arch Linux : 

[Arch Linux - les bonnes pratiques avec Antiz !](https://youtu.be/4CiGmS3UM3Y?si=FARbltfaw2oXVBpO)

[![Arch Linux - les bonnes pratiques avec Antiz !](https://img.youtube.com/vi/4CiGmS3UM3Y/0.jpg)](https://youtu.be/4CiGmS3UM3Y?si=FARbltfaw2oXVBpO)

---

## 🧠 Lancer le Script

```bash
sudo pacman -S --needed git base-devel \
  && git clone https://github.com/opentux/Architect.git ~/Architect \
  && cd ~/Architect \
  && chmod +x ./architect.sh \
  && ./architect.sh
```

À la fin du script, vous pouvez supprimer le dossier `~/Architect`.

---

## 🧩 Fonctions Principales

1. **Configurer Pacman** — Amélioration du gestionnaire de paquets.
2. **Commandes utilitaires (`/usr/bin`)** — Raccourcis rapides :
   - `update-arch` — Mise à jour complète système + AUR
   - `clean-arch` — Supprime les téléchargements `download-*` interrompus, nettoie le cache pacman (`paccache -r` / `-ruk0`), le cache AUR (`yay -Sca` / cache `paru`), les dépendances orphelines et les vieux journaux systemd
   - `fix-key` — Réinitialise et recharge les clés pacman
   - `update-mirrors` — Optimise la mirrorlist via `rate-mirrors`
3. **optimisation du scheduler** — Ordonnanceur Faible Latence Pour Jeux et Bureau.
4. **Zram installation et Configuration** — Amélioration de la configuration de Zram.
5. **Configuration GPU** — Support complet pour NVIDIA, AMD, Intel.
6. **Support AUR** — Installe `yay` (`yay-bin`) ou `paru` (`paru-bin`).
7. **Dépendances et Codecs multimédia** — Installation de l'environnement de base (polices, codecs, FUSE 2/3 pour les AppImages, outils systèmes).
8. **Configuration du Shell** — Installation et personnalisation optionnelle et au choix de Fish ou Zsh.
9. **Composants Optionnels** — Imprimantes, Firewall, Bluetooth, Audio, etc.
10. **Installation de Logiciels** — Navigateurs, multimédia (`vlc` + `vlc-plugins-all`), jeux (`prismlauncher` avec Java 8 & 21, Steam, Lutris, Heroic...), virtualisation (VirtualBox / Virt-Manager), développement, etc.

---

## 🔧 Nouveautés & correctifs du fork

Modifications apportées depuis la reprise du projet pour maintenir la compatibilité avec les versions actuelles d'Arch Linux :

- **KDE Plasma Login Manager :** Remplacement de SDDM par le paquet officiel `plasma-login-manager` (`plasmalogin.service`), avec activation du verrouillage numérique via `/var/lib/plasmalogin/.config/kdedefaults/kcminputrc`.
- **Virtualisation :**
  - **Virt-Manager / KVM :** Ajout explicite de `libvirt` et `nftables`, suppression de `bridge-utils` (retiré des dépôts), désactivation de `libvirtd` pour éviter tout conflit avec les sockets modulaires, et activation/démarrage automatique du réseau NAT `default`.
  - **VirtualBox :** Ajout de `/etc/modprobe.d/kvm.conf` (`options kvm enable_virt_at_load=0`) pour la compatibilité KVM sous Linux 6.12+ et suppression de `vboxweb.service`.
  - **Invité VM (`vm_drivers`) :** Suppression de l'appel cassé `sudo VBoxClient-all` et activation de `qemu-guest-agent.service` sous QEMU.
- **Commande `clean-arch` améliorée :** Suppression sûre des dossiers `download-*` interrompus, gestion du cache pacman via `paccache -r` (garde 3 versions pour rollback) + `paccache -ruk0`, nettoyage dédié du cache AUR (`yay -Sca` / clones `paru`), suppression des orphelins et nettoyage du journal systemd (`2weeks`).
- **Paquets & pilotes mis à jour :**
  - Retrait des paquets fusionnés/supprimés (`libva-mesa-driver`, `lib32-libva-mesa-driver`, `bluez-plugins`, `nautilus-sendto`, `kazam`, `bridge-utils`).
  - Passage de `fuse` → `fuse2` + `fuse3` (AppImage + FUSE moderne), `prismlauncher-qt5` → `prismlauncher` (`jdk8-openjdk` + `jdk21-openjdk`), `vlc` → `vlc` + `vlc-plugins-all`, et `paru` → `paru-bin`.
  - Correction du groupe utilisateur OpenRazer (`plugdev` → `openrazer`).
- **Fiabilité & système :**
  - Correction de `sysctl` (retrait de `kernel.unprivileged_userns_clone`, `-kernel.split_lock_mitigate = 0` compatible tous CPU, suppression du doublon qui écrasait le `swappiness` ZRAM).
  - Configuration `grub-btrfsd` via un drop-in systemd propre (`/etc/systemd/system/grub-btrfsd.service.d/override.conf`).
  - Détection `systemd-boot` étendue à `/efi/loader/entries`, `yay -Y --sudoloop --save`, `firewall-cmd --reload` / `ufw --force enable`, sécurisation de `fix-key` (`rm -f`) et du clone `oh-my-zsh`, garde DMI NVIDIA, `ln -sf` pour `61-gdm.rules`, et User-Agent explicite pour l'upload `0x0.st`.

---

## 🔗 Ressources

- 📖 [ArchWiki](https://wiki.archlinux.org/)
- [📚 Architect Wiki](https://github.com/Cardiacman13/Architect/wiki)

---

## 🙏 Remerciements

Merci à l'équipe d'Arch Linux, à la communauté Linux, aux mainteneurs AUR et à tous les contributeurs.
