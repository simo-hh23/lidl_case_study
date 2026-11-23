WITH base AS (
	SELECT
		SUM(CASE 
				WHEN week_id IN (10,11) THEN net_order_value_bfr
				ELSE 0
			END) AS net_order_value_kw_10_11,
		SUM(CASE 
				WHEN week_id IN (8,9) THEN net_order_value_bfr
				ELSE 0
			END) AS net_order_value_kw_8_9,
		SUM(CASE 
				WHEN week_id IN (12,13) THEN net_order_value_bfr
				ELSE 0
			END) AS net_order_value_kw_12_13
	FROM
		probeaufgabe_datenanalyst_20261121182039
	WHERE
		wshop_cd = 'DK'
		AND year_ = 2023
)
SELECT
	(net_order_value_kw_10_11/net_order_value_kw_8_9)-1 AS net_order_value_kw_10_11_V_8_9,
	(net_order_value_kw_10_11/net_order_value_kw_12_13)-1 AS net_order_value_kw_10_11_V_12_13
FROM
	base