// NuGet Packages Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Microsoft packages
const run = await client.actor('Turboextract/nuget-packages').call({
    "owners": [
        "microsoft"
    ],
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.packageId, item.totalDownloads, item.lastPublished);
}
