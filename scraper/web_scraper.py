from datetime import datetime, timezone

import requests
from bs4 import BeautifulSoup

# Each entry: how to pull opportunity links off a listing page. Selectors
# are placeholders - inspect each real site and adjust.
SITES = [
    {
        "name": "eurodesk",
        "url": "https://eurodesk.eu/opportunities/",
        "item_selector": "article.opportunity",
        "title_selector": "h2",
        "link_selector": "a",
    },
]

HEADERS = {"User-Agent": "Mozilla/5.0 (compatible; YavigatorBot/0.1)"}


def scrape_site(site: dict) -> list[dict]:
    resp = requests.get(site["url"], headers=HEADERS, timeout=15)
    resp.raise_for_status()
    soup = BeautifulSoup(resp.text, "html.parser")

    rows = []
    for item in soup.select(site["item_selector"]):
        title_el = item.select_one(site["title_selector"])
        link_el = item.select_one(site["link_selector"])
        if not title_el or not link_el or not link_el.get("href"):
            continue

        href = link_el["href"]
        if href.startswith("/"):
            href = site["url"].rstrip("/") + href

        rows.append(
            {
                "title": title_el.get_text(strip=True)[:200],
                "description": item.get_text(" ", strip=True)[:2000],
                "url": href,
                "source": f"web:{site['name']}",
                "raw_text": item.get_text(" ", strip=True),
                "scraped_at": datetime.now(timezone.utc).isoformat(),
            }
        )

    return rows


def scrape_web() -> list[dict]:
    rows = []
    for site in SITES:
        try:
            rows.extend(scrape_site(site))
        except Exception as e:
            print(f"[web_scraper] failed on {site['name']}: {e}")
    return rows


if __name__ == "__main__":
    for row in scrape_web():
        print(row["title"], "-", row["url"])
