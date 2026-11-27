# NuGet Packages Scraper: .NET Downloads, Owners and Releases

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/nuget-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export NuGet .NET packages by keyword, owner or type, with package ID, total downloads, version, owners, authors, verified flag, project and repo URL, license, last published date, target frameworks and deprecation.** Track .NET library adoption and find dev tool vendors. No API key.

In one test, the keyword `openai` matched 1,559 packages. The official OpenAI library led with 101.6 million downloads, released 3 weeks earlier.

**Try it now →** [apify.com/Turboextract/nuget-packages](https://apify.com/Turboextract/nuget-packages)

---

## Why this exists

- nuget.org shows packages one page at a time with no export.
- Release dates, licenses and repos sit in a separate registration API.
- Finding every package from one owner or every MCP server takes manual work.
- Dev tool and API teams need .NET adoption numbers in one sheet.

---

## Who this is for

- **Dev tool and API companies** tracking their .NET SDK against competitors
- **Sales teams** building lists of .NET vendors and library publishers
- **Security and platform teams** finding deprecated or stale dependencies
- **Analysts** sizing .NET ecosystems like AI, logging or testing
- **Developers** picking libraries by real usage

---

## What you get

```json
{
  "packageId": "OpenAI",
  "version": "2.15.0",
  "description": "The official .NET library for the OpenAI service API.",
  "url": "https://www.nuget.org/packages/OpenAI",
  "installCommand": "dotnet add package OpenAI",
  "totalDownloads": 101643731,
  "versionCount": 31,
  "verifiedOwner": true,
  "owners": ["OpenAIOfficial"],
  "authors": ["OpenAI"],
  "packageTypes": ["Dependency"],
  "tags": ["OpenAI", "openai-dotnet", "ChatGPT", "Dall-E"],
  "repositoryUrl": "https://github.com/openai/openai-dotnet/tree/OpenAI_2.15.0",
  "license": "MIT",
  "lastPublished": "2026-11-05",
  "targetFrameworks": ["net10.0", "net8.0", ".NETStandard2.0"],
  "deprecated": false,
  "hasVulnerabilities": false,
  "query": "openai"
}
```

The sample is shortened. Rows also include title, project URL, license URL, deprecation reasons and icon.

---

## How it works

```mermaid
flowchart LR
    A[Keywords] --> D[NuGet search API]
    B[Owners] --> D
    C[Package type] --> D
    D --> E[Filters: verified, downloads]
    E --> F[Registration: release details]
    F --> G[Package rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search keywords**, like `openai` or `logging`, or **Owners**, like `awsdotnet`.
3. Optional: pick a **Package type**, like MCP servers or .NET tools.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~nuget-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"packageType": "McpServer", "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/nuget-packages").call(run_input={"owners": ["microsoft"], "maxResults": 500})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["packageId"], row["totalDownloads"], row["lastPublished"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | – | Words to search packages |
| `owners` | – | nuget.org owner names |
| `packageType` | any | Libraries, .NET tools, templates, MCP servers |
| `onlyVerified` | false | Verified ID prefix only |
| `includePrerelease` | false | Count prerelease versions |
| `minDownloads` | 0 | Skip smaller packages |
| `includeDetails` | true | Release date, license, repo, frameworks |
| `maxResults` | 50 | Total cap per run |

Empty input lists the most downloaded packages.

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **NuGet Packages Scraper** | **$0.50** |
| Manual research on nuget.org | hours |
| Software composition tools | $100+ a month |

---

## Common use cases

- **Competitor tracking**: downloads of rival SDKs
- **MCP server directory**: every .NET MCP server with owners and repos
- **Vendor lists**: companies publishing .NET packages
- **Dependency hygiene**: deprecated packages and stale releases
- **Ecosystem reports**: top AI, logging or testing libraries

---

## Tips for best results

- Owner names are nuget.org profile names, like `microsoft`, `awsdotnet` or `jamesnk`.
- Each search returns up to 3,000 packages. Split broad topics into several keywords.
- Turn off **Include release details** for a faster run.

---

## Pairs well with

- [npm Packages Scraper](https://apify.com/Turboextract/npm-packages): JavaScript packages with downloads
- [JetBrains Plugins Scraper](https://apify.com/Turboextract/jetbrains-plugins): IDE plugins with vendors
- [Docker Hub Scraper](https://apify.com/Turboextract/docker-hub-images): container images with pull counts

---

## FAQ

**Do I need a key?** No. The actor uses NuGet's public search and registration APIs.

**What does verified mean?** The owner reserved the package ID prefix with nuget.org.

**Are download counts per week?** No. NuGet publishes total downloads across all versions.

**How fresh is the data?** Live. Every run reads NuGet at that moment.

**Is it legal?** Yes. It reads public package metadata from the official API.

---

## SEO keywords

NuGet scraper, NuGet API export, .NET package downloads, NuGet package list, C# library statistics, .NET MCP servers, NuGet owners, export NuGet packages to CSV

---

## Support

- Actor page: https://apify.com/Turboextract/nuget-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
