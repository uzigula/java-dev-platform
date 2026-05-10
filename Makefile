.PHONY: all mac windows clean-mac clean-win

all:
	@echo "Usage: make [mac|windows|clean-mac|clean-win]"

mac:
	@chmod +x scripts/setup_mac.sh
	./scripts/setup_mac.sh

windows:
	@chmod +x scripts/setup_win.sh
	./scripts/setup_win.sh

clean-mac:
	@chmod +x scripts/uninstall_mac.sh
	./scripts/uninstall_mac.sh

clean-win:
	@chmod +x scripts/uninstall_win.sh
	./scripts/uninstall_win.sh

dev-setup:
	@chmod +x scripts/setup_mac_podman.sh
	./scripts/setup_mac_podman.sh

dev-clean:
	@echo "⚠️  Removing Dev Container volumes (Caches)..."
	podman volume prune -f || docker volume prune -f
	@echo "✅ Persistent caches cleared."
	@chmod +x scripts/uninstall_dev_mac_podman.sh
	./scripts/uninstall_dev_mac_podman.sh