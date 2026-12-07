#/bin/bash

set -e
threshold=512

if [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
    echo "Usage: $0 [THRESHOLD]"
    echo "Print all files with size greater or equal to THRESHOLD"
    echo ""
    echo "THRESHOLD    The threshold in KiB. The default value is $threshold"
    exit 0
fi

[ ! -z "$1" ] && threshold="$1"

find . -type f -exec du -t $(($threshold * 1024)) {} +
