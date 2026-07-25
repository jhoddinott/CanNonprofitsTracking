INSERT INTO nonprofits (
	npID,
	category,
	subcategory,
	designation,
	legalname,
	accountname,
	city,
	province,
	country,
	postalcode
)
SELECT
	"BN",
	"Category",
	"Sub Category",
	"Designation",
	"Legal Name",
	"Account Name",
	"City",
	"Province",
	"Country",
	"Postal Code"
FROM staging_nonprofits;
--Financials:
INSERT INTO financials (
	npid,
	datefpe,
	sectionused,
	fininfo,
	assets,
	revenue,
	gifts,
	expenses,
	outdonations
)
SELECT
	"BN",
	"FPE"::DATE, --This is entered as a date() in target. Need to update from text.
	"Section Used",
	"4020",
	CAST("4200" AS BIGINT),
	CAST("4700" AS BIGINT),
	CAST("4500" AS BIGINT),
	CAST("5100" AS BIGINT),
	CAST("5050" AS BIGINT)
FROM staging_financials;
