{{config(materialized='table')}}
select 
   o.order_key,
   count(1) as order_unique_items,
   {{calculate_sum('line_quantity')}} as order_total_quantity

from {{ref('stg_orders')}} as o
      inner join {{ ref('stg_lineitem')}} as l
	  on l.order_key = o.order_key
group by o.order_key


{%macro calculate_sum(column)%}
sum({{column}})
{%endmacro%}



{%snapshot snap_ordersdetails%}
{{
config(
strategy='check'
unique_key='order_key'

check_cols=['ORDER_STATUS','ORDER_TOTAL','ORDER_DATE','ORDER_MONTH','ORDER_UNIQUE_ITEMS',
'ORDER_TOTAL_QUANTITY','CUSTOMER_KEY','CUSTOMER_NAME','CUST_OMER_NATION'],
)
}}

SELECT * FROM {{ref('dim_orders')}}
{%endsnapshot%}