--Add column with category 1-4 charities.
ALTER TABLE nonprofits ADD COLUMN category_combined VARCHAR(60);
UPDATE nonprofits
SET category_combined = case
  WHEN category::integer BETWEEN 0000 AND 0002 THEN 'Relief of Poverty'
  WHEN category::integer BETWEEN 0010 AND 0015 THEN 'Advancement of Education'
  WHEN category::integer BETWEEN 0030 AND 0099 THEN 'Advancement of Religion'
  WHEN category::integer BETWEEN 0100 AND 0215 THEN 'Other Purposes Beneficial to the Community'
  ELSE 'Unknown'
END;