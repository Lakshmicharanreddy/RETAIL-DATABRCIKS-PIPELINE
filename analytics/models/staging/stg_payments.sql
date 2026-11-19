
--PAYMENTS STAGING MODEL

SELECT
    payment_id,
    order_id,
    payment_date,
    TRIM(payment_method) AS payment_method,
    TRIM(payment_status) AS payment_status,
    amount_paid,
    transaction_fee,
    refund_amount

FROM {{ source('retailflow_raw', 'payments') }}
