"""Get comments on a post with the ScrapeBadger Instagram Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/comments.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/media-comments
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

code = "Dbqyg11kVWo"

response = requests.get(
    f"https://scrapebadger.com/v1/instagram/media/{code}/comments",
    headers={"X-API-Key": API_KEY},
    params={
        "amount": 5,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
