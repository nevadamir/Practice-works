DROP DATABASE IF EXISTS mydb1;
SET sql_safe_updates = 0;

CREATE DATABASE IF NOT EXISTS mydb1;
USE mydb1;

CREATE TABLE raw_materials (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    quantity INT NOT NULL,
    date_of_admission DATETIME NOT NULL,
    marker_string VARCHAR(250),
    cell_number VARCHAR(250)
);

CREATE TABLE manufacturing_equipment (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    type1 VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    operating_mode VARCHAR(250)
);

CREATE TABLE production_plan (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    production_date DATETIME NOT NULL
);

CREATE TABLE processed_food (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    quantity INT NOT NULL,
    date_of_baking DATETIME NOT NULL,
    production_plan_id INT NOT NULL,
    CONSTRAINT fk_processed_food_production_plan FOREIGN KEY (production_plan_id) REFERENCES production_plan(id)
);

CREATE TABLE raw_materials_has_manufacturing_equipment (
    raw_materials_id INT NOT NULL,
    manufacturing_equipment_id INT NOT NULL,
    PRIMARY KEY (raw_materials_id, manufacturing_equipment_id),
    CONSTRAINT fk_rmhme_raw_materials FOREIGN KEY (raw_materials_id) REFERENCES raw_materials(id),
    CONSTRAINT fk_rmhme_equipment FOREIGN KEY (manufacturing_equipment_id) REFERENCES manufacturing_equipment(id)
);

CREATE TABLE raw_material_quality_control (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    description1 VARCHAR(250),
    date1 DATETIME NOT NULL
);


CREATE TABLE processed_food_has_manufacturing_equipment (
    processed_food_id INT NOT NULL,
    manufacturing_equipment_id INT NOT NULL,
    PRIMARY KEY (processed_food_id, manufacturing_equipment_id),
    CONSTRAINT fk_mhme_processed_food FOREIGN KEY (processed_food_id) REFERENCES processed_food(id),
    CONSTRAINT fk_mhme_equipment FOREIGN KEY (manufacturing_equipment_id) REFERENCES manufacturing_equipment(id)
);



CREATE TABLE processed_food_quality_control (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    date1 DATETIME NOT NULL,
    quantity_control TINYINT NOT NULL,
    quality_control TINYINT NOT NULL,
    description1 VARCHAR(250),
    processed_food_id INT NOT NULL,
    CONSTRAINT fk_processed_food_quality_control_mixture FOREIGN KEY (processed_food_id) REFERENCES processed_food(id)
);

CREATE TABLE documentation (
	id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	title VARCHAR(250) NOT NULL,
	number1 VARCHAR(250) NOT NULL,
	registration_date DATETIME NOT NULL,
    description1 VARCHAR(250),
	raw_materials_id INT NOT NULL,
	CONSTRAINT fk_documentation_raw_materials FOREIGN KEY (raw_materials_id) REFERENCES raw_materials(id)
);

CREATE TABLE invoice (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_invoice_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE product_check_report (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_product_check_report_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE acceptance_act (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_acceptance_act_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE return_act (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    reason_for_refusal VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_return_act_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE return_notification (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    description1 VARCHAR(250),
    date1 DATETIME NOT NULL,
    return_act_id INT NOT NULL,
    CONSTRAINT fk_return_notification_return_act FOREIGN KEY (return_act_id) REFERENCES return_act(id)
);

INSERT INTO production_plan (title, description1, production_date) VALUES
('План на Сентябрь', 'Производство партии А', '2026-09-01 10:00:00'),
('План на Октябрь', 'Производство партии Б', '2026-10-01 10:00:00'),
('План на Ноябрь', 'Производство партии В', '2026-11-01 10:00:00'),
('План на Декабрь', 'Производство партии Г', '2026-12-01 10:00:00'),
('План на Январь', 'Производство партии Д', '2027-01-09 10:00:00');

INSERT INTO raw_materials (title, description1, quantity, date_of_admission, marker_string, cell_number) VALUES
('Мука пшеничная высшего сорта', 'Мешки (50 кг)', 1000, '2026-01-06 11:00:00', 'M-01', 'A1'),
('Говядина охлажденная', 'Мясное сырье для фарша', 600, '2026-02-06 11:00:00', 'G-02', 'A2'),
('Куриное филе', 'Охлажденное мясо в контейнерах', 100, '2026-03-06 11:00:00', 'K-03', 'B1'),
('Яйца куриные и специи', 'Ингредиенты для приготовления теста и фарша', 300, '2026-04-06 11:00:00', 'S-04', 'B2'),
('Упаковочная пленка', 'Рулоны для фасовки пельменей', 50, '2026-05-06 11:00:00', 'P-05', 'C1');

INSERT INTO manufacturing_equipment (title, type1, description1, operating_mode) VALUES
('Тестомесильная машина №1', 'Тестомес', 'Приготовление теста для пельменей', 'Автоматический'),
('Фаршемешалка', 'Смеситель', 'Приготовление мясного фарша', 'Полуавтоматический'),
('Пельменный аппарат', 'Формовочный аппарат', 'Формирование полуфабриката', 'Непрерывный'),
('Конвейерная лента', 'Транспортер', 'Линия выдачи', 'Постоянный'),
('Упаковочный аппарат', 'Упаковщик', 'Фасовка и упаковка ', 'Автоматический');

INSERT INTO documentation (title, number1, registration_date, description1, raw_materials_id) VALUES
('Накладная на пшеничную муку', 'DOC-001', '2026-07-01 10:00:00', 'Документ о поступлении муки', 1),
('Накладная на говядину', 'DOC-002', '2026-07-01 10:00:00', 'Документ о поступлении мясного сырья', 2),
('Накладная на куриное филе', 'DOC-003', '2026-09-02 10:00:00', 'Документ о поступлении куриного мяса', 3),
('Накладная на добавки', 'DOC-004', '2026-09-02 10:00:00', 'Документ о поступлении дополнительных ингредиентов', 4),
('Документ на упаковочные материалы', 'DOC-005', '2026-08-06 10:00:00', 'Документ о поступлении упаковочной пленки', 5);

INSERT INTO invoice (provider, documentation_id) VALUES
('ООО "МукаСнаб"', 1),
('ООО "МясоПром"', 2),
('ООО "КурицаТорг"', 3),
('ИП Иванов', 4),
('ООО "УпакТорг"', 5);

INSERT INTO acceptance_act (provider, documentation_id) VALUES
('ООО "МукаСнаб"', 1),
('ООО "МясоПром"', 2),
('ООО "КурицаТорг"', 3),
('ИП Иванов', 4),
('ООО "УпакТорг"', 5);

INSERT INTO product_check_report (provider, documentation_id) VALUES
('ООО "МукаСнаб"', 1),
('ООО "МясоПром"', 2),
('ООО "КурицаТорг"', 3),
('ИП Иванов', 4),
('ООО "УпакТорг"', 5);

INSERT INTO return_act (provider, reason_for_refusal, documentation_id) VALUES
('ООО "МукаСнаб"', 'Качество муки соответствует требованиям', 1),
('ООО "МясоПром"', 'Нарушений при приемке мяса не выявлено', 2),
('ООО "КурицаТорг"', 'Несоответствие температуры хранения', 3),
('ИП Иванов', 'Срок годности ингредиентов соответствует нормам', 4),
('ООО "Пакетик Эко"', 'Упаковочные материалы приняты без замечаний', 5);

INSERT INTO return_notification (description1, date1, return_act_id) VALUES
('Составлен акт о приеме партии без замечаний', '2026-01-07 09:00:00', 1),
('Регистрация возврата продукта', '2026-02-07 09:00:00', 2),
('Оформлен возврат денежных средств', '2026-03-07 09:00:00', 3),
('Уведомление поставщику о необходимости возврата', '2026-04-07 09:00:00', 4),
('Уведомление о рассмотрении заявки на возврат', '2026-05-07 09:00:00', 5);


INSERT INTO raw_material_quality_control (description1, date1) VALUES
('Проверка партии пшеничной муки', '2026-01-05 10:00:00'),
('Проверка партии мясного сырья', '2026-02-05 10:00:00'),
('Проверка партии куриного мяса', '2026-03-05 10:00:00'),
('Проверка партии яиц и специй', '2026-04-05 10:00:00'),
('Проверка упаковочных материалов', '2026-05-05 10:00:00');

INSERT INTO processed_food (title, description1, quantity, date_of_baking, production_plan_id) VALUES
('Полуфабрикат классический', 'Стандартный', 5000, '2026-01-11 09:00:00', 1),
('Полуфабрикат Крупнокусковый', 'Крупная форма', 300, '2026-02-11 09:00:00', 2),
('Полуфабрикат Домашний', 'Легкая форма', 300, '2026-03-11 09:00:00', 3),
('Полуфабрикат Специальный', 'По предзаказу', 200, '2026-04-11 09:00:00', 4),
('Полуфабрикат Премиум', 'Элитный состав', 150, '2026-05-11 09:00:00', 5);

INSERT INTO processed_food_quality_control (date1, quantity_control, quality_control, description1, processed_food_id) VALUES
('2026-11-11 14:00:00', 1, 1, 'Прошло проверку', 1),
('2026-11-10 14:00:00', 1, 1, 'Соответствует нормам', 2),
('2026-11-11 14:00:00', 1, 0, 'Выявлен брак', 3),
('2026-11-11 14:00:00', 1, 1, 'Отправлено на упаковку', 4),
('2026-11-11 14:00:00', 1, 1, 'Без замечаний', 5);

INSERT INTO processed_food_has_manufacturing_equipment (processed_food_id, manufacturing_equipment_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 1), (2, 2), (2, 3), (2, 4), (2, 5),
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5),
(4, 1),
(5, 1), (5, 2), (5, 3), (5, 4), (5, 5);

select * from documentation;



