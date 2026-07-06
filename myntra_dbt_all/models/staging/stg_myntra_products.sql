with source as (
    select * from {{ source('sandbox_mbaesso', 'fashion_dataset') }}
),

renamed as (
    select
        ID as product_ID,
        NAME as product_name,
        PRICE as price,
        COLOR as product_color,
        BRAND as product_brand,
        IMG as link,
        COUNT_RATING as rating,
        AVG_RATING as avg_rating,
        DESCRIPTION as product_description,
        ATTRIBUTES as caracter
    from source

        where ID is not null
            and NAME is not null
            and PRICE is not null
    qualify row_number() over (partition by ID order by ID) = 1
)

select * from renamed
