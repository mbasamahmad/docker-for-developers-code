#!/bin/sh
# Starts the Docker daemon if it is not running yet, then waits until it answers.
# Safe to call many times: it does nothing when Docker is already up.

if docker info >/dev/null 2>&1; then
  exit 0
fi

if ! pgrep -x dockerd >/dev/null 2>&1; then
  if [ "$(id -u)" -eq 0 ]; then
    nohup dockerd >/var/log/dockerd.log 2>&1 &
  else
    sudo -n sh -c 'nohup dockerd >/var/log/dockerd.log 2>&1 &' 2>/dev/null || {
      echo "start-docker: cannot start dockerd without root" >&2
      exit 0
    }
  fi
fi

# Wait up to 30 seconds for the daemon.
i=0
while [ "$i" -lt 30 ]; do
  if docker info >/dev/null 2>&1; then
    exit 0
  fi
  i=$((i + 1))
  sleep 1
done

echo "start-docker: Docker did not start in 30 seconds. See /var/log/dockerd.log" >&2
exit 0
