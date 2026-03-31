#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Demonstrates read, string composition, and file output.

echo "Answer three questions to generate your manifesto."
echo ""

read -r -p "1. Name one open-source tool you use every day: " TOOL
read -r -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -r -p "3. Name one thing you would build and share freely: " BUILD

DATE="$(date '+%d %B %Y')"
OUTPUT="manifesto_$(whoami)_$(date '+%Y%m%d_%H%M%S').txt"

# Alias concept (demonstrated as required in comments):
# Example alias you can define in shell profile: alias ll='ls -alF'

{
  echo "Open Source Manifesto - $DATE"
  echo ""
  echo "I use $TOOL every day because open tools make learning and building accessible."
  echo "To me, freedom means $FREEDOM."
  echo "If I could contribute one thing openly, I would build $BUILD and share it so others can improve it."
  echo "I believe software grows stronger when communities collaborate in the open."
} > "$OUTPUT"

echo ""
echo "Manifesto saved to $OUTPUT"
echo "-----------------------------------------------"
cat "$OUTPUT"

