WITH base_promo_tab AS (
	SELECT
		week_id,
		net_bon_class,
		coupon_dummy,
		nb_orders,
		net_order_value_bfr/NULLIF(nb_orders,0) AS avg_order_value 
	FROM
		probeaufgabe_datenanalyst_20261121182039
	WHERE
		year_ = 2023
		AND wshop_cd <> 'IT'
)
SELECT
	week_id,
	SUM(
		CASE
			WHEN coupon_dummy = TRUE THEN nb_orders
			ELSE 0
			END
		) AS total_orders_with_coupon,
	SUM(
		CASE
			WHEN coupon_dummy = FALSE THEN nb_orders
			ELSE 0
			END
		) AS total_orders_without_coupon,
	AVG(
		CASE
			WHEN coupon_dummy = TRUE THEN avg_order_value
			ELSE 0
			END
		) AS avg_order_value_with_coupon,
	AVG(
		CASE
			WHEN coupon_dummy = FALSE THEN avg_order_value
			ELSE 0
			END
		) AS avg_order_value_without_coupon
FROM
	base_promo_tab
GROUP BY
	week_id
ORDER BY
	week_id