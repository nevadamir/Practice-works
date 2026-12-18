-- составить рейтинг сортов пельменей по кол-ву продукции и дополнительно вывести кол-во продукции следующей позиции в рейтинге.
select
	id,
    title,
    quantity,
    RANK() over(
		order by quantity desc
    ) as product_rank,
    LEAD(quantity, 1, 0) over(
		order by id
    ) as next_quantity
    from processed_food;