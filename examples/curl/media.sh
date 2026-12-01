#!/usr/bin/env bash
# Get a post or reel with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/media.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/get-media

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/media/Dbqyg11kVWo" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
