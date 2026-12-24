#!/bin/sh
# Appends one line to /data/visits.log each time the container runs, then prints the log.
mkdir -p /data
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) visit from $(hostname)" >> /data/visits.log
echo "visits so far: $(wc -l < /data/visits.log)"
cat /data/visits.log
