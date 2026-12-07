#!/bin/bash

set -e

zip_file=Mishkov.zip

[ -f "$zip_file" ] && rm "$zip_file"

find . ! -name "*.sh" ! -path "./media/raw*" ! -path "./media/galeria/raw*" -exec zip "$zip_file" {} +
