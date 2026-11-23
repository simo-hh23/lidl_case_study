SELECT
	wshop_cd,
	year_::text || '_' || week_id::text AS year_week,
	SUM(net_order_value_bfr) AS total_net_order_value_bfr
FROM
	probeaufgabe_datenanalyst_20261121182039
WHERE
	wshop_cd <> 'IT'
GROUP BY
	1,2
ORDER BY
	1,2