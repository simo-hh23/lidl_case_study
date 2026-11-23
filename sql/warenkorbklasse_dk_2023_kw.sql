SELECT
	week_id,
	net_bon_class
FROM
	probeaufgabe_datenanalyst_20261121182039
WHERE
	year_ = 2023
	AND wshop_cd = 'DK'
ORDER BY
	week_id