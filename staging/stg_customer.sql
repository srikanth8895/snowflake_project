 {{config(materialized='table')}}
with tb1 as(
   select
   c custkey as customer_key,
   c_name as customer_name,
   c_nationkey as nation_key
   
   from {{source('snowflake_data','RAW_CUSTOMER')}})
select * from tb1