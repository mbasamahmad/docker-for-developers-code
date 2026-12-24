#!/bin/sh
# Prints facts about the container it runs in, then the arguments it was given.
echo "user:        $(id -un) (uid $(id -u))"
echo "workdir:     $(pwd)"
echo "build ver:   ${PROBE_VERSION}"
echo "greeting:    ${GREETING}"
echo "arguments:   $*"
