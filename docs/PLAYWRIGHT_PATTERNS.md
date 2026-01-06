# Playwright & Web Scraping Patterns

## 🎭 Why Playwright Over Selenium?

- **Faster**: Auto-waiting for elements
- **More reliable**: Better handling of dynamic content
- **Modern**: Built for modern web (SPA, WebSockets, etc.)
- **Multi-browser**: Chromium, Firefox, WebKit
- **Better DevEx**: Simpler API, built-in debugging

## 🚀 Quick Start

### Installation (.NET)
```bash
dotnet add package Microsoft.Playwright
dotnet build
pwsh bin/Debug/net9.0/playwright.ps1 install
```

### Installation (Python)
```bash
pip install playwright
playwright install
```

### Installation (Node.js/TypeScript)
```bash
npm install -D @playwright/test
npx playwright install
```

## 📝 Common Patterns

### Pattern 1: Basic Page Scraping
```typescript
import { chromium } from 'playwright';

async function scrapePage(url: string) {
  const browser = await chromium.launch({ headless: true });
  const context = await browser.newContext();
  const page = await context.newPage();

  try {
    await page.goto(url, { waitUntil: 'networkidle' });

    // Extract data
    const title = await page.title();
    const content = await page.textContent('body');

    return { title, content };
  } finally {
    await browser.close();
  }
}
```

### Pattern 2: Data Extraction with Selectors
```typescript
async function extractStructuredData(url: string) {
  const browser = await chromium.launch();
  const page = await browser.newPage();

  await page.goto(url);

  // Extract multiple elements
  const items = await page.$$eval('.item', elements =>
    elements.map(el => ({
      title: el.querySelector('.title')?.textContent,
      price: el.querySelector('.price')?.textContent,
      link: el.querySelector('a')?.href
    }))
  );

  await browser.close();
  return items;
}
```

### Pattern 3: Authenticated Scraping
```typescript
async function scrapeWithAuth(url: string, credentials: Credentials) {
  const browser = await chromium.launch();
  const context = await browser.newContext();
  const page = await context.newPage();

  // Login
  await page.goto('https://example.com/login');
  await page.fill('input[name="username"]', credentials.username);
  await page.fill('input[name="password"]', credentials.password);
  await page.click('button[type="submit"]');

  // Wait for redirect
  await page.waitForURL('**/dashboard');

  // Now scrape protected content
  await page.goto(url);
  const data = await page.textContent('.protected-content');

  await browser.close();
  return data;
}
```

### Pattern 4: Infinite Scroll Scraping
```typescript
async function scrapeInfiniteScroll(url: string) {
  const browser = await chromium.launch();
  const page = await browser.newPage();

  await page.goto(url);

  const items: any[] = [];
  let previousHeight = 0;

  while (true) {
    // Scroll to bottom
    await page.evaluate(() => window.scrollTo(0, document.body.scrollHeight));

    // Wait for new content
    await page.waitForTimeout(2000);

    // Extract items
    const newItems = await page.$$eval('.item', elements =>
      elements.map(el => el.textContent)
    );

    items.push(...newItems);

    // Check if we've reached the bottom
    const currentHeight = await page.evaluate(() => document.body.scrollHeight);
    if (currentHeight === previousHeight) break;
    previousHeight = currentHeight;
  }

  await browser.close();
  return items;
}
```

### Pattern 5: Caching Scraped Data
```typescript
import fs from 'fs/promises';
import crypto from 'crypto';

function getCacheKey(url: string): string {
  return crypto.createHash('md5').update(url).digest('hex');
}

async function scrapeWithCache(url: string, ttlHours: number = 24) {
  const cacheDir = './cache';
  const cacheKey = getCacheKey(url);
  const cachePath = `${cacheDir}/${cacheKey}.json`;

  // Check cache
  try {
    const cached = await fs.readFile(cachePath, 'utf-8');
    const { data, timestamp } = JSON.parse(cached);

    const age = Date.now() - timestamp;
    const maxAge = ttlHours * 60 * 60 * 1000;

    if (age < maxAge) {
      console.log('Cache hit:', url);
      return data;
    }
  } catch {
    // Cache miss or error
  }

  // Scrape fresh data
  console.log('Cache miss, scraping:', url);
  const browser = await chromium.launch();
  const page = await browser.newPage();
  await page.goto(url);
  const data = await page.content();
  await browser.close();

  // Save to cache
  await fs.mkdir(cacheDir, { recursive: true });
  await fs.writeFile(
    cachePath,
    JSON.stringify({ data, timestamp: Date.now() })
  );

  return data;
}
```

## 🔧 Integration with Exa/Firecrawl

### Exa AI Search
```typescript
import Exa from 'exa-js';

async function searchWithExa(query: string) {
  const exa = new Exa(process.env.EXA_API_KEY);

  const results = await exa.search(query, {
    numResults: 10,
    useAutoprompt: true,
    contents: {
      text: true
    }
  });

  return results.results;
}

// Combine with Playwright for deep scraping
async function deepScrapeFromSearch(query: string) {
  // 1. Use Exa to find relevant pages
  const searchResults = await searchWithExa(query);

  // 2. Use Playwright to scrape each result
  const browser = await chromium.launch();
  const scrapedData = [];

  for (const result of searchResults) {
    const page = await browser.newPage();
    await page.goto(result.url);

    const content = await page.evaluate(() => {
      // Extract main content
      return document.querySelector('main')?.textContent || '';
    });

    scrapedData.push({
      url: result.url,
      title: result.title,
      content: content
    });

    await page.close();
  }

  await browser.close();
  return scrapedData;
}
```

### Firecrawl Integration
```typescript
import FirecrawlApp from '@mendable/firecrawl-js';

async function scrapeWithFirecrawl(url: string) {
  const app = new FirecrawlApp({
    apiKey: process.env.FIRECRAWL_API_KEY
  });

  // Firecrawl handles the scraping and returns clean markdown
  const result = await app.scrapeUrl(url, {
    formats: ['markdown', 'html']
  });

  return result;
}

// Use Firecrawl for batch scraping
async function crawlSite(startUrl: string) {
  const app = new FirecrawlApp({
    apiKey: process.env.FIRECRAWL_API_KEY
  });

  const crawlResult = await app.crawlUrl(startUrl, {
    limit: 100,
    scrapeOptions: {
      formats: ['markdown']
    }
  });

  return crawlResult;
}
```

## 🎯 C# / .NET Examples

### Basic Playwright in C#
```csharp
using Microsoft.Playwright;

public class WebScraper
{
    public async Task<string> ScrapePageAsync(string url)
    {
        using var playwright = await Playwright.CreateAsync();
        await using var browser = await playwright.Chromium.LaunchAsync(
            new() { Headless = true }
        );

        var page = await browser.NewPageAsync();
        await page.GotoAsync(url, new() { WaitUntil = WaitUntilState.NetworkIdle });

        var content = await page.ContentAsync();
        return content;
    }
}
```

### With Caching in C#
```csharp
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;

public class CachedScraper
{
    private readonly string _cacheDir = "./cache";

    public async Task<string> ScrapeWithCacheAsync(string url, int ttlHours = 24)
    {
        var cacheKey = GetCacheKey(url);
        var cachePath = Path.Combine(_cacheDir, $"{cacheKey}.json");

        // Check cache
        if (File.Exists(cachePath))
        {
            var cached = await File.ReadAllTextAsync(cachePath);
            var cacheData = JsonSerializer.Deserialize<CacheData>(cached);

            var age = DateTime.UtcNow - cacheData.Timestamp;
            if (age.TotalHours < ttlHours)
            {
                Console.WriteLine($"Cache hit: {url}");
                return cacheData.Data;
            }
        }

        // Scrape fresh
        Console.WriteLine($"Cache miss, scraping: {url}");
        using var playwright = await Playwright.CreateAsync();
        await using var browser = await playwright.Chromium.LaunchAsync();
        var page = await browser.NewPageAsync();
        await page.GotoAsync(url);
        var content = await page.ContentAsync();

        // Save to cache
        Directory.CreateDirectory(_cacheDir);
        var cacheData = new CacheData
        {
            Data = content,
            Timestamp = DateTime.UtcNow
        };
        await File.WriteAllTextAsync(cachePath, JsonSerializer.Serialize(cacheData));

        return content;
    }

    private string GetCacheKey(string url)
    {
        using var md5 = MD5.Create();
        var hash = md5.ComputeHash(Encoding.UTF8.GetBytes(url));
        return Convert.ToHexString(hash).ToLower();
    }

    private class CacheData
    {
        public string Data { get; set; }
        public DateTime Timestamp { get; set; }
    }
}
```

## 🐍 Python Examples

### Basic Playwright in Python
```python
from playwright.async_api import async_playwright

async def scrape_page(url: str) -> str:
    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True)
        page = await browser.new_page()

        await page.goto(url, wait_until='networkidle')
        content = await page.content()

        await browser.close()
        return content
```

### With Caching in Python
```python
import hashlib
import json
from pathlib import Path
from datetime import datetime, timedelta

async def scrape_with_cache(url: str, ttl_hours: int = 24) -> str:
    cache_dir = Path('./cache')
    cache_key = hashlib.md5(url.encode()).hexdigest()
    cache_path = cache_dir / f"{cache_key}.json"

    # Check cache
    if cache_path.exists():
        with open(cache_path) as f:
            cached = json.load(f)
            timestamp = datetime.fromisoformat(cached['timestamp'])
            age = datetime.now() - timestamp

            if age < timedelta(hours=ttl_hours):
                print(f"Cache hit: {url}")
                return cached['data']

    # Scrape fresh
    print(f"Cache miss, scraping: {url}")
    async with async_playwright() as p:
        browser = await p.chromium.launch()
        page = await browser.new_page()
        await page.goto(url)
        content = await page.content()
        await browser.close()

    # Save to cache
    cache_dir.mkdir(exist_ok=True)
    with open(cache_path, 'w') as f:
        json.dump({
            'data': content,
            'timestamp': datetime.now().isoformat()
        }, f)

    return content
```

## 🎓 Best Practices

1. **Always use headless mode in production**
   ```typescript
   await chromium.launch({ headless: true })
   ```

2. **Implement caching to reduce scraping**
   - Cache based on URL hash
   - Set appropriate TTL
   - Invalidate on errors

3. **Handle errors gracefully**
   ```typescript
   try {
     await page.goto(url, { timeout: 30000 });
   } catch (error) {
     console.error(`Failed to load ${url}:`, error);
     return null;
   }
   ```

4. **Respect robots.txt and rate limits**
   ```typescript
   await page.waitForTimeout(1000); // 1 second delay between requests
   ```

5. **Use browser contexts for isolation**
   ```typescript
   const context = await browser.newContext({
     userAgent: 'MyBot/1.0',
     viewport: { width: 1920, height: 1080 }
   });
   ```

6. **Clean up resources**
   ```typescript
   try {
     // scraping logic
   } finally {
     await browser.close();
   }
   ```

## 🔗 Integration with Claude Optimized Mode

When scraping in optimized mode:
1. **Cache aggressively** - Avoid re-scraping same URLs
2. **Extract structured data** - Make it easy for Claude to reference
3. **Save as markdown** - Better for KV-cache than HTML
4. **Reference by path** - `See cache/abc123.md` instead of pasting content

## 📚 Related Documentation
- [Optimized Mode Overview](OPTIMIZED_MODE.md)
- [KV-Cache Optimization](KV_CACHE.md)
- [Task Tool Best Practices](TASK_TOOL.md)
