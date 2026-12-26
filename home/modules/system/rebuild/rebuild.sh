set -o pipefail

LOG_DIR="$HOME/.local/state"
LOG_FILE="$LOG_DIR/nixos-rebuild.log"

mkdir -p "$LOG_DIR"

FORCE=false
for arg in "$@"; do
	case "$arg" in
	-f | --force | force)
		FORCE=true
		;;
	esac
done

if pgrep -x nh >/dev/null; then
	if [ "$FORCE" = true ]; then
		echo "Killing existing rebuild process(es)..." | tee -a "$LOG_FILE"
		pkill -9 -x nh 2>/dev/null || true
		sleep 1
	else
		echo "=== Rebuild aborted: another nh rebuild process is already running at $(date) ===" | tee -a "$LOG_FILE"
		notify-send -u critical "NixOS Rebuild" "Rebuild already in progress!" -i software-update-urgent
		exit 1
	fi
fi

notify-send -u normal "NixOS Rebuild" "Rebuild started..." -i system-software-update

echo "=== Rebuild started at $(date) ===" | tee -a "$LOG_FILE"

if nh os switch @FLAKE_PATH@ -H @FLAKE_NAME@ 2>&1 | tee -a "$LOG_FILE"; then
	echo "=== Rebuild completed successfully at $(date) ===" | tee -a "$LOG_FILE"
	notify-send -u normal "NixOS Rebuild" "Rebuild completed successfully!" -i software-update-available
else
	echo "=== Rebuild failed at $(date) ===" | tee -a "$LOG_FILE"
	notify-send -u critical "NixOS Rebuild" "Rebuild failed! See $LOG_FILE" -i software-update-urgent
	exit 1
fi
