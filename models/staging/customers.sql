{{ config(
    materialized='incremental',
    incremental_strategy = 'append'


) }}

WITH tb1 as(
    select
    id ,
    first_name,
    last_name
    from {{source('datafeed_shared_schema','raw_orders')}}) limit 10
