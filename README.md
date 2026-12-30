<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=indiehackers-scraper"><img src="images/banner.png" alt="Indie Hackers Scraper API by Piloterr – scrape Indie Hackers data as JSON" width="100%"></a>
</p>

# Indie Hackers Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=indiehackers-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Indie Hackers Scraper API** lets you extract public data from Indie Hackers as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Indie Hackers Product API** — Get an Indie Hackers product from its slug or URL: tagline, website, revenue, founders, categories, tools and milestones for startup research.
- **Indie Hackers Search API** — Search Indie Hackers products by keyword, or list the public directory, with taglines, categories, revenue figures and logos for market research.

Use it for startup discovery, competitor watch, lead generation, investment sourcing or market research on new products and tools.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Indie Hackers Product API](#indie-hackers-product-api) | `/v2/indiehackers/product` | 100 | Get an Indie Hackers product from its slug or URL |
| [Indie Hackers Search API](#indie-hackers-search-api) | `/v2/indiehackers/search` | 100 | Search Indie Hackers products by keyword, or list the public directory, with taglines, categories, revenue figures and logos for market research. |

## Table of contents

- [How it works](#how-it-works)
- [Indie Hackers Product API](#indie-hackers-product-api)
- [Indie Hackers Search API](#indie-hackers-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=indiehackers-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Indie Hackers Product API

Get an Indie Hackers product from its slug or URL: tagline, website, revenue, founders, categories, tools and milestones for startup research.

`GET | POST https://api.piloterr.com/v2/indiehackers/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product slug or the URL of its page on indiehackers.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/indiehackers/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "bannerbear",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IndieHackersProduct = {
  id?: string;
  url?: string;
  logo?: string;
  name?: string;
  is_sold?: boolean;
  similar?: {
    id?: string;
    url?: string;
    logo?: string;
    name?: string;
    image?: string;
    tagline?: string;
    revenue_display?: string;
    revenue_verified?: boolean;
  }[];
  started?: string;
  tagline?: string;
  website?: string;
  audience?: string[];
  founders?: {
    bio?: string;
    name?: string;
    role?: string;
    since?: string;
    avatar?: string;
    twitter?: string;
    username?: string;
  }[];
  is_closed?: boolean;
  platforms?: string[];
  built_with?: {
    name?: string;
    group?: string;
  }[];
  categories?: {
    id?: string;
    name?: string;
  }[];
  milestones?: {
    id?: string;
    url?: string;
    date?: string;
    kind?: string;
    likes?: number;
    title?: string;
    comments?: number;
  }[];
  screenshots?: {
    url?: string;
    caption?: string;
    captured_on?: string;
  }[];
  product_type?: string;
  social_links?: {
    twitter?: string;
  };
  founder_count?: number;
  revenue_label?: string;
  business_model?: string;
  revenue_amount?: number;
  revenue_period?: string;
  revenue_display?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "bannerbear",
});

const response = await fetch(`https://api.piloterr.com/v2/indiehackers/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IndieHackersProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/indiehackers/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "bannerbear"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "bannerbear",
  "url": "https://www.indiehackers.com/product/bannerbear",
  "logo": "https://images.indiehackers.com/product-avatars/bannerbear/ibTLPyjwVebnZjMGKvz6ztarnuV2?w=80",
  "name": "Bannerbear",
  "is_sold": false,
  "similar": [
    {
      "id": "ghost",
      "url": "https://www.indiehackers.com/product/ghost",
      "logo": "https://images.indiehackers.com/product-avatars/ghost/TTNpIuNSsnNlltrLHqLaQMzeHxa2?w=80",
      "name": "Ghost",
      "image": "https://images.indiehackers.com/product-page-images/edited/ghost/3387483e71a4ae9be64d36b3c327c73a2ecfcd4a875fbc7ec1fcdee792e899af.jpg",
      "tagline": "Indie subscription platform for creators",
      "revenue_display": "$834k/mo",
      "revenue_verified": true
    }
  ],
  "started": "2019-09",
  "tagline": "Image and video generation API",
  "website": "https://www.bannerbear.com/",
  "audience": [
    "Businesses",
    "Developers & technical teams"
  ],
  "founders": [
    {
      "bio": "Rails dev and SaaS entrepreneur",
      "name": "Jon Yongfook",
      "role": "Founder",
      "since": "2018-08",
      "avatar": "example",
      "twitter": "https://x.com/yongfook",
      "username": "example"
    }
  ],
  "is_closed": false,
  "platforms": [
    "Web",
    "API"
  ],
  "built_with": [
    {
      "name": "Cloudflare",
      "group": "CDN"
    },
    {
      "name": "Netlify",
      "group": "Hosting"
    }
  ],
  "categories": [
    {
      "id": "media-ai-video",
      "name": "AI video generation & avatars"
    },
    {
      "id": "design-graphic",
      "name": "Graphic design"
    }
  ],
  "milestones": [
    {
      "id": "MSsrfMyg6a1n9V8N6JZ8",
      "url": "https://www.indiehackers.com/post/MSsrfMyg6a1n9V8N6JZ8",
      "date": "2019-10-25",
      "kind": "Revenue figure",
      "likes": 57,
      "title": "Hit $1000 ARR after 2 weeks!",
      "comments": 23
    },
    {
      "id": "BJOZKNGqQBulVBadQehp",
      "url": "https://www.indiehackers.com/post/BJOZKNGqQBulVBadQehp",
      "date": "2020-06-09",
      "kind": "Revenue figure",
      "likes": 60,
      "title": "Reached $1000 MRR",
      "comments": 38
    }
  ],
  "screenshots": [
    {
      "url": "https://images.indiehackers.com/product-page-images/edited/bannerbear/e40d2e178ab8d567efbdfb503a5904bc006f4d379cc191e0e1a7e9256bbe64cc.jpg",
      "caption": "Homepage",
      "captured_on": "2026-11-18"
    }
  ],
  "product_type": "Software",
  "social_links": {
    "twitter": "https://x.com/bannerbearHQ"
  },
  "founder_count": 1,
  "revenue_label": "September 2025",
  "business_model": "Subscription",
  "revenue_amount": 1000000,
  "revenue_period": "year",
  "revenue_display": "$1m ARR"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Slug of the product. |
| `url` | string | Indie Hackers page of the product. |
| `logo` | string | Logo URL. |
| `name` | string | Product name. |
| `is_sold` | boolean | Whether the product was sold. |
| `similar[]` | object[] | Similar products with tagline, url, images and revenue. |
| `similar[].id` | string |  |
| `similar[].url` | string |  |
| `similar[].logo` | string |  |
| `similar[].name` | string |  |
| `similar[].image` | string |  |
| `similar[].tagline` | string |  |
| `similar[].revenue_display` | string |  |
| `similar[].revenue_verified` | boolean |  |
| `started` | string | Year, or year and month, the product started. |
| `tagline` | string | One-line pitch. |
| `website` | string | Website of the product. |
| `audience` | string[] | Audiences the product targets. |
| `founders[]` | object[] | Founders as listed: username, name, role, bio, since, twitter, avatar. |
| `founders[].bio` | string |  |
| `founders[].name` | string |  |
| `founders[].role` | string |  |
| `founders[].since` | string |  |
| `founders[].avatar` | string |  |
| `founders[].twitter` | string |  |

## Indie Hackers Search API

Search Indie Hackers products by keyword, or list the public directory, with taglines, categories, revenue figures and logos for market research.

`GET | POST https://api.piloterr.com/v2/indiehackers/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword or product slug, a product page URL, or the public directory URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/indiehackers/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "bannerbear",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IndieHackersSearch = {
  results?: {
    id?: string;
    url?: string;
    logo?: string;
    name?: string;
    image?: string;
    tagline?: string;
    category?: string;
    revenue_amount?: number;
    revenue_period?: string;
    revenue_display?: string;
    revenue_verified?: boolean;
    revenue_change_percent?: unknown;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "bannerbear",
});

const response = await fetch(`https://api.piloterr.com/v2/indiehackers/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IndieHackersSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/indiehackers/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "bannerbear"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "bannerbear",
      "url": "https://www.indiehackers.com/product/bannerbear",
      "logo": "https://images.indiehackers.com/product-avatars/bannerbear/ibTLPyjwVebnZjMGKvz6ztarnuV2?w=80",
      "name": "Bannerbear",
      "image": "https://images.indiehackers.com/product-page-images/edited/bannerbear/e40d2e178ab8d567efbdfb503a5904bc006f4d379cc191e0e1a7e9256bbe64cc.jpg",
      "tagline": "Image and video generation API",
      "category": "AI video generation & avatars",
      "revenue_amount": 1000000,
      "revenue_period": "year",
      "revenue_display": "$1m ARR",
      "revenue_verified": false,
      "revenue_change_percent": null
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 1,
    "total_pages": 1,
    "total_results": 1
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products found: id, name, tagline, url, category, logo, image, revenue_display, revenue_amount, revenue_period, revenue_verified, revenue_change_percent. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].logo` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].tagline` | string |  |
| `results[].category` | string |  |
| `results[].revenue_amount` | integer |  |
| `results[].revenue_period` | string |  |
| `results[].revenue_display` | string |  |
| `results[].revenue_verified` | boolean |  |
| `results[].revenue_change_percent` | null |  |
| `pagination` | object | page, per_page, total_results, total_pages and next. There is a single page. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Startup discovery** — Spot new products and tools as soon as they launch.
- **Competitor watch** — Get alerted when products in your space launch or get featured.
- **Lead generation** — Build lists of new products with their websites and links.
- **Investment sourcing** — Screen early-stage products for deal flow.
- **Market research** — Map categories, pricing and trends among new launches.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Indie Hackers plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=indiehackers-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Indie Hackers?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/indiehackers/product` **100**, `/v2/indiehackers/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=indiehackers-scraper) for plans.

### What data does the Indie Hackers API return?

Each endpoint returns structured JSON: **Indie Hackers Product** — `id`, `url`, `logo`, `name`, `is_sold`, `similar[]`; **Indie Hackers Search** — `results[]`, `results[].id`, `results[].url`, `results[].logo`, `results[].name`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [BetaList Scraper API](https://github.com/piloterr/betalist-scraper)
- [DevHunt Scraper API](https://github.com/piloterr/devhunt-scraper)
- [Fazier Scraper API](https://github.com/piloterr/fazier-scraper)
- [Launching Next Scraper API](https://github.com/piloterr/launchingnext-scraper)
- [Microlaunch Scraper API](https://github.com/piloterr/microlaunch-scraper)
- [OpenHunts Scraper API](https://github.com/piloterr/openhunts-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=indiehackers-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=indiehackers-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=indiehackers-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=indiehackers-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Indie Hackers is a trademark of its respective owner. This repository is not affiliated with or endorsed by Indie Hackers. Examples are released under the MIT license.</sub>
