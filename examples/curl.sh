#!/usr/bin/env bash
# NuGet Packages Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~nuget-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Every .NET MCP server (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageType": "McpServer",
    "maxResults": 200
  }'

# 2. Microsoft packages (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "owners": [
      "microsoft"
    ],
    "maxResults": 500
  }'

# 3. OpenAI libraries (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "openai"
    ],
    "maxResults": 50
  }'
