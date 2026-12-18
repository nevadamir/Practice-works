select
	rm.id as material_id,
    rm.title as material_name,
    rm.quantity,
    d.number1 as document_number,
    d.registration_date,
    i.provider as supplier
from raw_materials as rm
inner join documentation as d
	on rm.id = d.raw_materials_id
inner join invoice as i
	on d.id = i.documentation_id;


-- создает функцию. Рассчитывает общий вес произведенной партии пельменей в килограммах(например средний вес одного пельменя 20гр)
DROP FUNCTION IF EXISTS calc_batch_weight;
CREATE FUNCTION calc_batch_weight(quantity INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN (quantity * 20) / 1000;

SELECT
    title,
    quantity,
    calc_batch_weight(quantity) AS weight_kg
FROM processed_food;


-- создает представление, которое показывает информацию о произведённых полуфабрикатах и планах производства.
CREATE OR REPLACE VIEW production_view AS
SELECT
    processed_food.title,
    processed_food.quantity,
    production_plan.title AS plan_name,
    production_plan.production_date
FROM processed_food
JOIN production_plan
ON processed_food.production_plan_id = production_plan.id;

SELECT * FROM production_view;


-- процедура, которая выводит все произведенные полуфабрикаты.
CREATE PROCEDURE show_products()
SELECT * FROM processed_food;

CALL show_products();


-- триггер. автоматически формирует уведомление при регистрации нового акта возврата.
DROP TRIGGER IF EXISTS create_return_notification;
DELIMITER //

CREATE TRIGGER create_return_notification
AFTER INSERT ON return_act
FOR EACH ROW
BEGIN
    INSERT INTO return_notification
    (description1, date1, return_act_id)
    VALUES
    (
        CONCAT(
            'Оформлен возврат. Поставщик: ',
            NEW.provider,
            '. Причина: ',
            NEW.reason_for_refusal
        ),
        NOW(),
        NEW.id
    );
END //

DELIMITER ;

INSERT INTO return_act
(provider, reason_for_refusal, documentation_id)
VALUES
('ООО "ТестПоставщик"', 'Повреждение упаковки', 1);
SELECT * FROM return_notification;


-- процедура. просмотр информации по произведенной продукции вместе с результатми контроля качества.
DROP PROCEDURE IF EXISTS show_product_quality;
DELIMITER //

CREATE PROCEDURE show_product_quality()
BEGIN
    SELECT
        pf.id,
        pf.title,
        pf.quantity,
        pf.date_of_baking,
        pfqc.quality_control,
        pfqc.quantity_control,
        pfqc.description1 AS quality_description
    FROM processed_food AS pf
    LEFT JOIN processed_food_quality_control AS pfqc
        ON pf.id = pfqc.processed_food_id;
END //
DELIMITER ;
CALL show_product_quality();
-- сколько % еды не проходит контроль качества
select
    SUM(pf.quantity) * 100.0 /
    (select SUM(quantity) from processed_food) as percent_of_reject
from processed_food as pf
join processed_food_quality_control as pfqc
on pf.id = pfqc.processed_food_id
where pfqc.quality_control = 0;

select
    me.title,
    SUM(pf.quantity) as total_quantity
from manufacturing_equipment AS me
join processed_food_has_manufacturing_equipment as pfme
    on me.id = pfme.manufacturing_equipment_id
join processed_food as pf
    on pf.id = pfme.processed_food_id
group by me.id, me.title
order by total_quantity desc;
