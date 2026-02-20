{{config(materialized='table')}}

with orders as (

    select * from {{ ref('stg_orders') }}
),

order_details as (

    select * from {{ ref('stg_order_details') }}
),

joined as (

    select 
         o.order_id,
         o.customer_id,
         o.order_date,
         d.sales,
         d.profit,
         d.quantity,
    from orders o
    join order_details d 
        on o.order_id = d.order_id
),

aggregated as (

    select 
          order_id,
          customer_id,
          order_date,
          sum(sales) as total_sales,
          sum(profit) as total_profit,
          sum(quantity) as total_quantity
    from joined
    group by order_id,customer_id,order_date
)

select * from aggregated