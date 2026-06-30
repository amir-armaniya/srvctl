# SrvCtl

**Lightweight, auto-discovery service manager for Docker containers, systemd services, and CLI tools.**

No configuration needed. Just install and run.

## ✨ Features

- **Auto-Discovery** — Automatically finds Docker containers, systemd services, and CLI tools
- **Beautiful CLI** — Colorful, organized status display
- **One Command** — Start, stop, update, backup, and monitor all services
- **Zero Config** — Works out of the box, no YAML editing required
- **Safe Updates** — Automatic database backups before updates
- **Cross-Platform** — Works on Ubuntu, Debian, Fedora, macOS, and more

## 📋 Requirements

- **Bash** 4.0+
- **Docker** (with docker compose)
- **curl** (for registry checks)
- **python3** (for JSON parsing in update checks)

## 📦 Installation

```bash
# One-line install
curl -fsSL https://raw.githubusercontent.com/amir-armaniya/srvctl/main/install.sh | bash

# Or manual install
git clone https://github.com/amir-armaniya/srvctl.git
cd srvctl
chmod +x srvctl
cp srvctl ~/.local/bin/srvctl
```

## 🎯 Usage

```bash
srvctl status              # Show all discovered services
srvctl up [service]        # Start services
srvctl down [service]      # Stop services
srvctl update [service]    # Pull + backup + recreate
srvctl check [service]     # Check for updates (no download)
srvctl logs [service]      # Show service logs
srvctl restart [service]   # Quick restart
srvctl backup              # Full system backup
srvctl history             # Show backup history
srvctl rollback [service]  # Rollback to backup
srvctl services            # Show service URLs
srvctl gui                 # Show web GUIs
srvctl tool [name]         # Show native CLI tool info
srvctl test [service]      # Test service connectivity
srvctl install [service]   # Pull and deploy a service
srvctl watch [seconds]     # Auto-check updates (default 300s)
```

## 🔍 Auto-Discovery

The tool automatically discovers:

| Source | How | Info Extracted |
|--------|-----|----------------|
| Docker containers | `docker ps` + labels | Name, image, port, version, URL |
| Systemd services | `systemctl` | Name, status, version |
| Native CLI tools | `which` + `--version` | Name, version, install type |

## 📋 Example Output

```
Service Status

Docker Services
ST  Service            Version        Status    URL
──────────────────────────────────────────────────────────────
●   Portainer          ced9e68        running   localhost:9443
●   9router            --             running   localhost:20128

System Services
●   Ollama             v0.24.0        running   localhost:11434

Native CLI Tools
●   Kitty              0.46.2         Terminal emulator
●   uv                 0.5.9          Python package manager
●   OpenCode           1.15.12        AI coding assistant
```

## 🛡️ Safety

- **Backup before update** — Automatic database backups
- **Stop without remove** — `srvctl down` stops containers, doesn't remove them
- **Rollback support** — Restore to previous version anytime
- **No config files** — Nothing to break

## 📁 Structure

```
~/.local/bin/srvctl           # Main script
~/.local/bin/srvctl-*         # Symlinks (auto-created)
~/.local/share/srvctl/        # Discovery cache
~/docker/backups/             # Backup storage
```

## ⚠️ Limitations

- Docker must be running for Docker service discovery
- Systemd services require appropriate permissions
- Some CLI tools may not be in PATH
- Update checks require internet connection

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

MIT License - see [LICENSE](LICENSE) for details.
