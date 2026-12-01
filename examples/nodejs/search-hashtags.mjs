// Search hashtags with the ScrapeBadger Instagram Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-hashtags.mjs  (Node.js 18+)

const params = new URLSearchParams({
  query: 'travel',
});

const response = await fetch(`https://scrapebadger.com/v1/instagram/search/hashtags?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
