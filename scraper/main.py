from dotenv import load_dotenv

from db import upsert_opportunities
from telegram_scraper import scrape_telegram
from web_scraper import scrape_web


def run() -> None:
    load_dotenv()

    rows = []
    rows.extend(scrape_web())
    rows.extend(scrape_telegram())

    print(f"Scraped {len(rows)} opportunities, upserting to Supabase...")
    upsert_opportunities(rows)
    print("Done.")


if __name__ == "__main__":
    run()
