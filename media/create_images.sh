#!/bin/bash

set -e

for i in raw/*.jpg; do magick "$i" -quality 50 -resize x750 "$(basename "$i")"; done
for i in raw/*.jpg; do magick "$i" -quality 50 -resize x200 "$(basename "$i" .jpg)_small.jpg"; done
