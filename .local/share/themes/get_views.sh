#!/bin/sh
# List theme preview images (view.*) for select-theme
find "$HOME/.local/share/themes/" -type f \( \
    -name "view.jpg" -o \
    -name "view.png" -o \
    -name "view.webp" -o \
    -name "view.gif" \
\)
