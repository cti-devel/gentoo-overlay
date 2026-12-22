# CTI Gentoo Overlay

Gentoo overlay for CTI's open source Linux development tools.

<p align="center"><a href="https://www.polinggroup.com/"><img src="pg-cti.webp" alt="Poling Group - CTI Division Logo"></a></p>

## Installation

### Using eselect repository (recommended)
```bash
emerge --ask app-eselect/eselect-repository
eselect repository add cti git https://github.com/cti-devel/gentoo-overlay.git
emerge --sync cti
```

### Manual installation
```bash
mkdir -p /etc/portage/repos.conf
cat > /etc/portage/repos.conf/cti.conf << 'EOF'
[cti]
location = /var/db/repos/cti
sync-type = git
sync-uri = https://github.com/cti-devel/gentoo-overlay.git
auto-sync = yes
EOF

emerge --sync cti
```

## Packages

- **cti-apps/fastboot** - Fast BIOS/UEFI bootloader
- **net-analyzer/nrpe** - Temporary nrpe version upgrade
