// Get a user's reels with the ScrapeBadger Instagram Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/user-reels.mjs  (Node.js 18+)

const username = 'nasa';
const params = new URLSearchParams({
  amount: '6',
});

const response = await fetch(`https://scrapebadger.com/v1/instagram/users/${encodeURIComponent(username)}/reels?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
