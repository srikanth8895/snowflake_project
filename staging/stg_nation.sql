{{config(materialized='table')}}

with tb1 as(
   select 
   n_nationkey as nation_key,
   n_name as customer_mation
   from {{source('snowflake_data','RAW_NATION')}})
select * from tb1   
