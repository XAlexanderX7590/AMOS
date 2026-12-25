# AMOS 1.0 — build kit
**Created by Alexandru Micleusescu**

AMOS is a Windows-style, open-source desktop operating system for everyday use and gaming.
It's built on Debian 13 "trixie" with a customized KDE Plasma 6 desktop.
This folder has everything needed to build the installable `AMOS-1.0-amd64.iso`.

---

## 1. Get the ISO (pick one)

### Option A — GitHub builds it for you (easiest from Windows, nothing to install)
1. Create a new **private** repository on github.com and upload the contents of this folder.
   Upload the files themselves, including the hidden `.github` folder. Don't upload the zip.
2. Open the **Actions** tab, then **Build AMOS ISO**, then **Run workflow**.
3. Wait about 40–90 minutes. Open the finished run and download **AMOS-1.0-amd64** under *Artifacts*.
   It's a zip that contains the ISO.
4. If the run fails, download **build-log** from the same page. The error is near the end.

### Option B — Docker Desktop on Windows (WSL2 backend)
In a WSL2 terminal, inside this folder:
```bash
bash ./build-with-docker.sh
```
You need about 25 GB of free disk space and an internet connection. The ISO appears in this folder.

### Option C — a Debian 13 machine or VM
```bash
sudo bash ./build.sh
```

---

## 2. Test it in a VM

| Setting | Recommended |
|---|---|
| Firmware | **UEFI** |
| CPU / RAM / disk | 4 cores · 8 GB · 40 GB |
| Graphics | 3D acceleration **on** (VirtualBox: VMSVGA · VMware: "Accelerate 3D graphics") |
| Hyper-V | Generation 2, Secure Boot template **"Microsoft UEFI Certificate Authority"** |

1. Boot the ISO and choose **AMOS Live**. You land on the desktop without changing anything.
2. Double-click **Install AMOS** to install it to the VM's disk.
3. If the desktop is slow or glitchy in a VM, enable 3D acceleration. You can also pick
   the *Plasma (X11)* session on the login screen, if it's offered.

> Games and Gaming Mode are best judged on real hardware. A VM's virtual GPU is much slower.

---

## 3. What's inside

| Area | What you get |
|---|---|
| **Boot** | AMOS boot screen (logo, wordmark, credit line) → animated AMOS login splash → **startup chime** |
| **Desktop** | Centred Windows 11-style taskbar, AMOS Start button, pinned apps, Win key opens Start, min/max/close on the right, double-click to open |
| **Appearance** | AMOS Dark and AMOS Light themes plus a High Contrast theme. The wallpaper switches with the theme |
| **Animations** | Scale-in/out when windows open and close, "magic lamp" minimize, blur behind panels and menus, sliding desktops, springy button presses, dimmed background behind admin prompts |
| **Control Center** (taskbar, **Win+A**) | Wi-Fi, Bluetooth, Do Not Disturb, Light/Dark, **Gaming Mode**, brightness, volume, accessibility switches, startup-sound switch |
| **Gaming Mode** (**Win+G**) | Performance power profile, GameMode (CPU governor and priority), Do Not Disturb, animations off, file indexing paused. Everything is restored when you switch back |
| **Gaming** | Steam (+ Proton), MangoHud, GameMode, Vulkan, Wine. Heroic, Lutris, ProtonUp-Qt and Bottles install in one click from AMOS Welcome |
| **Microsoft 365** | Word, Excel, PowerPoint, Outlook, OneNote, OneDrive and Microsoft 365 home, each opening in its own window from the Start menu. You sign in once for all of them |
| **Accessibility** | Screen reader (Orca, Win+Alt+S), Zoom, Larger Text, High Contrast, Reduce Motion, Large Cursor. All of them are in Control Center. Every theme meets WCAG AA contrast |
| **First run** | AMOS Welcome offers NVIDIA drivers (when detected), appearance, game launchers, Microsoft 365 sign-in and accessibility |
| **Sounds** | Original AMOS sound set: startup chime, logout, notification, Gaming Mode on/off |
| **Credits** | "Created by Alexandru Micleusescu" appears on the boot screen, in *Settings → About this System*, in AMOS Welcome and in the OS identity (`VENDOR_NAME`) |

### Keyboard shortcuts
| Keys | Action |
|---|---|
| Win | Start menu |
| Win+A | Control Center |
| Win+G | Toggle Gaming Mode (if it doesn't respond, set it under *Settings → Shortcuts*) |
| Win+E | File manager |
| Win+= / Win+- | Zoom in / out |
| Win+Alt+S | Screen reader on/off |
| Win+W | Overview of all windows |

---

## 4. Customize

| To change… | Edit |
|---|---|
| Apps included | `config/package-lists/*.list.chroot` (one Debian package per line) |
| Taskbar layout and pinned apps | `config/includes.chroot/usr/share/plasma/look-and-feel/org.amos.desktop/contents/layouts/` |
| Colours | `config/includes.chroot/usr/share/color-schemes/AMOS*.colors` |
| Wallpapers | `config/includes.chroot/usr/share/wallpapers/AMOS/` (`images` = light, `images_dark` = dark) |
| Boot screen | `config/includes.chroot/usr/share/plymouth/themes/amos/` |
| Sounds | `config/includes.chroot/usr/share/sounds/amos/stereo/` |
| Control Center | `…/plasmoids/org.amos.controlcenter/contents/ui/main.qml` and `usr/bin/amos-cc` |
| Gaming Mode behaviour | `config/includes.chroot/usr/bin/amos-mode` |

Command line: `amos-mode gaming|everyday|status` and `amos-cc status`.

---

## 5. Known limits

- **First build:** this kit was written and checked file by file, but hasn't been through a full ISO build yet.
  If a package name has changed in Debian, the build log will show *"Unable to locate package …"*.
  Remove or rename that line in `config/package-lists/` and build again.
- **Microsoft 365** runs as the web apps, so it needs an internet connection and has fewer features than the desktop apps.
- **Games with kernel-level anti-cheat** may not run on Linux. Check a game on protondb.com first.
- **Very new NVIDIA cards** may need a newer driver than Debian 13 ships.
- **Secure Boot with NVIDIA:** you'll be asked once to enroll a key (MOK) after installing the driver.
- The boot screen is always dark. The light/dark choice applies from the login screen onwards.
