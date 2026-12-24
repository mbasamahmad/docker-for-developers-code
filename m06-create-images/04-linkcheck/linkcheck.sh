#!/bin/sh
# Checks a URL a few times and prints the HTTP status and response time of each try.
TARGET_URL="${TARGET_URL:-https://example.com}"
CHECK_COUNT="${CHECK_COUNT:-3}"

echo "Checking ${TARGET_URL} ${CHECK_COUNT} times"
i=1
while [ "$i" -le "$CHECK_COUNT" ]; do
  curl --silent --output /dev/null --max-time 10 \
       --write-out "try $i: status %{http_code} in %{time_total}s\n" "$TARGET_URL"
  i=$((i + 1))
  sleep 1
done
