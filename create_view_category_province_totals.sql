CREATE VIEW vw_category_province_financials2 AS
SELECT 
  n.category_combined,
  n.category,
	n.subcategory,
	n.province,
	COUNT(DISTINCT n.npid) AS charities, --number of charities in province/category

	SUM(f.revenue) AS total_revenue,
	SUM(f.assets) AS total_assets,
	SUM(f.gifts) AS total_gifts,
	SUM(f.expenses) AS total_expenses,
	SUM(f.outdonations) AS total_outdonations

  

FROM nonprofits n
JOIN financials f
	ON n.npid = f.npid

GROUP BY
	n.category_combined,
  n.category,
	n.subcategory,
	n.province;