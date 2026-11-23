SELECT
	week_id,
	ROUND(SUM(
		CASE
			WHEN wshop_cd = 'GB' THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2023_GB,
	ROUND(SUM(
		CASE
			WHEN wshop_cd = 'AT' THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2023_AT,
	ROUND(SUM(
		CASE
			WHEN wshop_cd = 'IT' THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2023_IT,
	ROUND(SUM(
		CASE
			WHEN wshop_cd = 'DK' THEN net_order_value_bfr
			ELSE 0
		END
	)) AS total_net_order_value_2023_DK
FROM
	probeaufgabe_datenanalyst_20261121182039
WHERE
	year_ = 2023
GROUP BY
	week_id
ORDER BY
	week_id