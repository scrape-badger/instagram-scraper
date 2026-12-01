#!/usr/bin/env bash
# Get related profiles with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/related.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/users/nasa/related" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
