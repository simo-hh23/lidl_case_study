SELECT
	week_id,
	SUM(CASE WHEN coupon_dummy IS TRUE THEN net_order_value_bfr ELSE 0 END)/SUM(net_order_value_bfr) AS share_of_coupon_net_order_value
FROM
	probeaufgabe_datenanalyst_20261121182039
WHERE
	wshop_cd = 'IT'
	AND year_ = 2023
GROUP BY
	week_id
ORDER BY
	week_id