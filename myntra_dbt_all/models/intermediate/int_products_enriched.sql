with products as (
    select * from {{ ref('stg_myntra_products') }}
),

enriched as (
    select
        product_id,
        product_name,
        price,
        product_color,
        product_brand,
        link,
        rating,
        avg_rating,
        product_description,
        caracter,
         case
    when price < 1500 then 'popular'
    when price between 1500 and 4000 then 'mid-range'
    else 'premium'
 end as price_tier
    from products
)

select * from enriched
