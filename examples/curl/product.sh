#!/usr/bin/env bash
# Indie Hackers Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/indiehackers/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=bannerbear
