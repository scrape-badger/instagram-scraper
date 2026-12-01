#!/usr/bin/env bash
# Search hashtags with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-hashtags.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/search/hashtags" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=travel'
