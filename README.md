# 🔍 Port Scanner Tool

[![Bash](https://img.shields.io/badge/Bash-5.0%2B-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://gnu.org/software/bash)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/M41NUL/port-scanner?style=for-the-badge&logo=github)](https://github.com/M41NUL/port-scanner/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/M41NUL/port-scanner?style=for-the-badge&logo=github)](https://github.com/M41NUL/port-scanner/network)
[![GitHub issues](https://img.shields.io/github/issues/M41NUL/port-scanner?style=for-the-badge&logo=github)](https://github.com/M41NUL/port-scanner/issues)
[![Platform](https://img.shields.io/badge/Platform-Linux%20|%20macOS%20|%20Termux-blue?style=for-the-badge&logo=linux)](https://termux.com)
[![Code Size](https://img.shields.io/github/languages/code-size/M41NUL/port-scanner?style=for-the-badge)](https://github.com/M41NUL/port-scanner)
[![Top Language](https://img.shields.io/github/languages/top/M41NUL/port-scanner?style=for-the-badge&logo=bash)](https://github.com/M41NUL/port-scanner)

🔍 **Fast TCP port scanner** - Scan any host for open ports, detect services, and analyze network security.

---

## ✨ Features

✅ Quick scan (top 20 ports)  
✅ Full port range scan  
✅ Service detection  
✅ Banner grabbing  
✅ Subnet scanning  
✅ Save results to file  
✅ Common ports database  

---

## 🚀 Quick Install

```bash
# Clone repository
git clone https://github.com/M41NUL/port-scanner
```

```bash
# Enter directory
cd port-scanner
```

```bash
# Make script executable
chmod +x port_scanner.sh
```

```bash
# Run the tool
./port_scanner.sh
```

---

## 📖 Usage Examples

### **Quick Scan (Top 20 Ports)**
```bash
./port_scanner.sh
# Select option 1
# Enter target: google.com
```

### **Full Port Range Scan**
```bash
./port_scanner.sh
# Select option 3
# Enter target: 192.168.1.1
# Enter port range: 1-1000
```

### **Single Port Scan with Service Detection**
```bash
./port_scanner.sh
# Select option 4
# Enter target: localhost
# Enter port: 80
```

### **Subnet Scan**
```bash
./port_scanner.sh
# Select option 5
# Enter subnet: 192.168.1
# Enter port: 22
```

---

## 📊 Sample Output

```bash
╔══════════════════════════════════════════════════════════╗
║                 PORT SCANNER TOOL                        ║
║                     by MAINUL - X                        ║
╚══════════════════════════════════════════════════════════╝

════════════════════════════════════════════════════════════
1. Quick Scan (Top 20 Ports)
2. Scan Common Ports
3. Scan Port Range
4. Scan Single Port
0. Exit
════════════════════════════════════════════════════════════

Enter option: 1
Enter target: google.com

Quick scanning google.com...
════════════════════════════════════════════════════════════
Testing port 80   - HTTP ............ OPEN
Testing port 443  - HTTPS ........... OPEN
Testing port 22   - SSH ............. CLOSED
════════════════════════════════════════════════════════════
```

---

## 📋 Common Ports

| Port | Service | Description |
|------|---------|-------------|
| 20/21 | FTP | File Transfer |
| 22 | SSH | Secure Shell |
| 23 | Telnet | Remote Login |
| 25 | SMTP | Email |
| 53 | DNS | Domain Name |
| 80 | HTTP | Web |
| 110 | POP3 | Email |
| 443 | HTTPS | Secure Web |
| 3306 | MySQL | Database |
| 3389 | RDP | Remote Desktop |
| 5432 | PostgreSQL | Database |
| 8080 | HTTP-Alt | Alternative Web |

---

## 📱 Termux (Android) Installation

```bash
pkg update && pkg upgrade
pkg install git
git clone https://github.com/M41NUL/port-scanner
cd port-scanner
chmod +x port_scanner.sh
./port_scanner.sh
```

---

## 👨‍💻 Developer

[![GitHub](https://img.shields.io/badge/GitHub-M41NUL-black?style=flat&logo=github)](https://github.com/M41NUL)
[![WhatsApp](https://img.shields.io/badge/WhatsApp-+8801308850528-green?style=flat&logo=whatsapp)](https://wa.me/8801308850528)
[![Email](https://img.shields.io/badge/Email-githubmainul%40gmail.com-red?style=flat&logo=gmail)](mailto:githubmainul@gmail.com)

**Md. Mainul Islam** (MAINUL - X)

---

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Commit changes
4. Push to branch
5. Open Pull Request

---

## 📄 License

[![License](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)  
MIT © 2026 MAINUL - X

---

## ⭐ Support

If you like this tool, please give it a star on GitHub!
