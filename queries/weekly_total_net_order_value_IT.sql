SELECT
	week_id,
	ROUND(SUM(
		CASE
			WHEN year_ = 2021 THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2021,
	ROUND(SUM(
		CASE
			WHEN year_ = 2022 THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2022,
	ROUND(SUM(
		CASE
			WHEN year_ = 2023 THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2023	
FROM
	probeaufgabe_datenanalyst_20261121182039
WHERE
	wshop_cd = 'IT'
GROUP BY
	week_id
ORDER BY
	week_id