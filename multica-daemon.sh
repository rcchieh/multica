#!/bin/bash
# Usage: ./multica-daemon.sh [start|stop|restart|status|logs]

CMD=${1:-status}

case "$CMD" in
  start)
    echo "Starting Multica daemon..."
    multica daemon start && echo "Daemon started." || echo "Already running — use 'restart' to restart."
    ;;
  stop)
    echo "Stopping Multica daemon..."
    multica daemon stop && echo "Daemon stopped."
    ;;
  restart)
    echo "Restarting Multica daemon..."
    multica daemon restart && echo "Daemon restarted."
    ;;
  status)
    multica daemon status
    ;;
  logs)
    multica daemon logs
    ;;
  *)
    echo "Usage: $0 [start|stop|restart|status|logs]"
    exit 1
    ;;
esac
