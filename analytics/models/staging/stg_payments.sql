
--PAYMENTS STAGING MODEL

SELECT
    payment_id,
    order_id,
    payment_date,
    TRIM(payment_method) AS payment_method,
    TRIM(payment_status) AS payment_status,
    amount_paid,
    transaction_fee,
    refund_amount,
    payment_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file



FROM {{ source('retailflow_raw', 'payments') }}


