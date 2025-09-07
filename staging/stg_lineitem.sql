{{config(materialized='table')}}
with tb1 as(
   select 
   concat(|_orderkey,'---',|_linenumber) as line_key,
   |_orderkey as order_key,
   |_quantity as line_quantity
   from {{source('snowflake_data','RAW_LINEITEM')}})
   select * from tb1