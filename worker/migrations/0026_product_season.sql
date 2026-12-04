-- Optional season (theme id, e.g. diwali). Empty means the product is sold all year; otherwise it only shows while that theme is live.
ALTER TABLE products ADD COLUMN season TEXT NOT NULL DEFAULT '';
