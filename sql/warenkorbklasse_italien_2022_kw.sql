SELECT
	week_id,
	net_bon_class
FROM
	probeaufgabe_datenanalyst_20261121182039
WHERE
	year_ = 2022
	AND wshop_cd = 'IT'
ORDER BY
	week_id