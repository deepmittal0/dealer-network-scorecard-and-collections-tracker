CREATE TABLE observations (
    dealer TEXT NOT NULL,
    credit_sales INTEGER NOT NULL,
    due INTEGER NOT NULL,
    collected INTEGER NOT NULL,
    oldest_days INTEGER NOT NULL
) STRICT;
