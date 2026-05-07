#!/bin/bash
# Helper: generate a minimal labeled SVG placeholder
# Usage: make-placeholder.sh "Label Text" output.svg
label="$1"; out="$2"
cat > "$out" << SVGEOF
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="600" viewBox="0 0 800 600">
  <rect width="800" height="600" fill="#d6c8b0" opacity="0.35"/>
  <line x1="0" y1="0" x2="800" y2="600" stroke="#b0a08a" stroke-width="1" opacity="0.4"/>
  <line x1="800" y1="0" x2="0" y2="600" stroke="#b0a08a" stroke-width="1" opacity="0.4"/>
  <text x="400" y="295" font-family="Georgia,serif" font-size="18" fill="#6a6050" text-anchor="middle" dominant-baseline="middle" opacity="0.7">$label</text>
</svg>
SVGEOF
echo "Created $out"
