# hacking-lab-setup
# 🧪 Hacking Lab Setup

Ez a repository tartalmaz egy teljes, virtualizált (vagy konténerizált) hacking labor környezetet etikus hackelés, CTF gyakorlás és red team szimuláció céljából.

---

## 📦 Tartalom

- Virtualizáció: VirtualBox / VMware / KVM támogatás
- OS-ek: Kali Linux, Parrot OS, Windows 10 (eval)
- Célgépek: Metasploitable2, OWASP Juice Shop, DVWA, HackTheBox-like VM-ek
- Automatizálás: Vagrant, Docker, Ansible
- VPN és Proxy: OpenVPN, Burp, mitmproxy
- Monitoring / ELK Stack (opcionális)
- Snapshot és reset funkciók

---

## 🛠️ Telepítés

### 1. Gépigény
- 16 GB RAM minimum
- 4 core CPU
- SSD ajánlott
- Virtualizáció engedélyezve BIOS-ban

### 2. Követelmények

```bash
sudo apt install virtualbox
