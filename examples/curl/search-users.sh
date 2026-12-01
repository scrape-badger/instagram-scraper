#!/usr/bin/env bash
# Search users with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-users.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/search/users" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=nasa'
