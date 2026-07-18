import os
from datetime import datetime, timedelta, timezone

from telethon.sync import TelegramClient

# Channels/groups to scrape. Use the public username (without @) or invite-link
# hash for private ones you've already joined.
CHANNELS = [
    "eurodesk",
    "erasmusplus",
]

LOOKBACK_DAYS = 7


def scrape_telegram() -> list[dict]:
    api_id = os.environ["TELEGRAM_API_ID"]
    api_hash = os.environ["TELEGRAM_API_HASH"]
    phone = os.environ["TELEGRAM_PHONE"]

    since = datetime.now(timezone.utc) - timedelta(days=LOOKBACK_DAYS)
    rows = []

    with TelegramClient("yavigator_session", api_id, api_hash) as client:
        client.start(phone=phone)

        for channel in CHANNELS:
            for message in client.iter_messages(channel, limit=200):
                if message.date < since:
                    break
                if not message.text:
                    continue

                rows.append(
                    {
                        "title": message.text.split("\n")[0][:200],
                        "description": message.text[:2000],
                        "url": f"https://t.me/{channel}/{message.id}",
                        "source": f"telegram:{channel}",
                        "raw_text": message.text,
                        "scraped_at": datetime.now(timezone.utc).isoformat(),
                    }
                )

    return rows


if __name__ == "__main__":
    from dotenv import load_dotenv

    load_dotenv()
    for row in scrape_telegram():
        print(row["title"], "-", row["url"])
