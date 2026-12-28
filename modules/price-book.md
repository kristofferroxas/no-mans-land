# Module: the price book

**Switch on when** trade, speculation or smuggling matters.

- Twelve market goods, a daily open, high, low and close, rolled by a script into `state/price-book.json` (the first campaign's `scripts/price_book.py` can be brought over and its twelve items changed).
- For each market day played, spawn the price-book agent: it rolls the day, adding shocks **only for causes already seen in the world**, and reports as the keeper of the book would.
- He hears it only as he would: a weekly reading, or the same day for a large move. A chart page can be published from the JSON.
