CREATE DATABASE bonuses_part_3;

CREATE TABLE IF NOT EXISTS public.service
(
    id SERIAL NOT NULL PRIMARY KEY,
    name VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS public.subscription
(
    id SERIAL NOT NULL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price MONEY NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS public.client
(
    id SERIAL NOT NULL PRIMARY KEY,
    surname VARCHAR(150) NOT NULL,
    name VARCHAR(150) NOT NULL,
    sex BOOL NOT NULL,
    birthday DATE NOT NULL,
    subscription_id INT NOT NULL,
    subscription_start DATE NOT NULL,
    subscription_end DATE NOT NULL,
    FOREIGN KEY(subscription_id) REFERENCES public.subscription(id)
);

CREATE TABLE IF NOT EXISTS public.sub_to_service
(
    sub_id INT NOT NULL,
    service_id INT NOT NULL,
    PRIMARY KEY (sub_id, service_id),
    FOREIGN KEY(sub_id) REFERENCES public.subscription(id),
    FOREIGN KEY(service_id) REFERENCES public.service(id)
);

--Выбрать фамилии и имена всех клиентов, у которых подписка на услугу “ПМИ”
--закончится 3 ноября 2025 года.
select c.name, c.surname
    from public.client c
    inner join public.subscription s
        on c.subscription_id = s.id
    where s.name = 'ПМИ'
        and c.subscription_end = '03.11.2025'::DATE;


--5. Выбрать фамилии и имена всех мужчин, у которых в подписке есть услуга с названием
--“отчислиться на АиСД”.
select c.name, c.surname
from public.client c
inner join subscription s on c.subscription_id = s.id
inner join sub_to_service sts on s.id = sts.sub_id
inner join service serv on sts.service_id = serv.id
where c.sex = true
    and  serv.name = 'отчислиться на АиСД';


-- 14.  Вычислить количество мужчин старше 35 лет, потенциально пользующихся услугой с
-- названием “Бонусы для 2 курса”.

SELECT COUNT(*)
  from public.client c
    inner join public.subscription su on c.subscription_id = su.id
    inner join public.sub_to_service sts on su.id = sts.sub_id
    inner join public.service se on sts.service_id = se.id
  where extract(year from (NOW() - c.birthday)) > 35
    and su.name = 'Бонусы для 2 курса'
    and c.sex = true;

-- 6. Построить полное соответствие услуг всем подпискам.
select sub.name as subscription_name, s.name as service_name
from subscription sub
inner join  sub_to_service sub_t on sub.id = sub_t.sub_id
inner join service s on s.id = sub_t.service_id

-- 9. Выбрать всех клиентов, подписка которых стоит дороже 52000 у. е..
select c.id, c.surname, c.name--[, ...
from client c
join subscription s on s.id = c.subscription_id
where s.price > 52000;

-- 1. Выбрать уникальные фамилии всех клиентов с подпиской с названием “demo sub”
SELECT DISTINCT c.surname
FROM public.client c
INNER JOIN public.subscription s ON c.subscription_id = s.id
WHERE s.name = 'demo sub';

-- 2. Выбрать всех клиентов, подписка которых заканчивается в текущем году
SELECT *
FROM public.client
WHERE EXTRACT(YEAR FROM subscription_end) = EXTRACT(YEAR FROM CURRENT_DATE);

-- 3. Выбрать все подписки, которыми пользуются хотя бы 10 клиентов
SELECT s.*, COUNT(c.id) as client_count
FROM public.subscription s
INNER JOIN public.client c ON s.id = c.subscription_id
GROUP BY s.id
HAVING COUNT(c.id) >= 10;

-- 4. Выбрать все подписки, содержащие больше 5 различных услуг
SELECT s.*, COUNT(sts.service_id) as service_count
FROM public.subscription s
INNER JOIN public.sub_to_service sts ON s.id = sts.sub_id
GROUP BY s.id
HAVING COUNT(sts.service_id) > 5;

-- 7. Выбрать всех клиентов, у которых на текущий момент времени просрочена подписка
SELECT *
FROM public.client
WHERE subscription_end < CURRENT_DATE;

-- 8. Выбрать фамилии и имена всех клиентов, у которых подписка на услугу “ПМИ” закончится 3 ноября 2025 года
SELECT c.surname, c.name
FROM public.client c
INNER JOIN public.subscription s ON c.subscription_id = s.id
WHERE s.name = 'ПМИ'
AND c.subscription_end = '2025-11-03';

-- 10. Выбрать всех женщин, подписка которых содержит услугу с id = 3
SELECT c.*
FROM public.client c
INNER JOIN public.subscription s ON c.subscription_id = s.id
INNER JOIN public.sub_to_service sts ON s.id = sts.sub_id
WHERE c.sex = false
AND sts.service_id = 3;

-- 11. Реализовать представление, возвращающее все активные сервисы
CREATE OR REPLACE VIEW public.active_services_view AS
SELECT DISTINCT s.*
FROM public.service s
INNER JOIN public.sub_to_service sts ON s.id = sts.service_id
INNER JOIN public.subscription sub ON sts.sub_id = sub.id
INNER JOIN public.client c ON sub.id = c.subscription_id
WHERE c.subscription_end >= CURRENT_DATE;

-- 12. Написать запрос, назначающий пользователю новую подписку по её id
UPDATE public.client 
SET subscription_id = [id_новой_подписки],
    subscription_start = CURRENT_DATE,
    subscription_end = CURRENT_DATE + INTERVAL '1 year'
WHERE id = [id_пользователя];

-- 13. Написать запрос, назначающий пользователю новую подписку по её названию
UPDATE public.client 
SET subscription_id = (SELECT id FROM public.subscription WHERE name = '[название_подписки]'),
    subscription_start = CURRENT_DATE,
    subscription_end = CURRENT_DATE + INTERVAL '1 year'
WHERE id = [id_пользователя];

-- 15. Найти все подписки, стоимость которых превышает 85000 у. е., содержащих не более 10 услуг и которыми пользуются хотя бы 10 мужчин и 10 женщин
SELECT s.*
FROM public.subscription s
INNER JOIN public.sub_to_service sts ON s.id = sts.sub_id
INNER JOIN public.client c ON s.id = c.subscription_id
WHERE s.price > 85000
AND c.subscription_end >= CURRENT_DATE
GROUP BY s.id
HAVING COUNT(DISTINCT sts.service_id) <= 10
AND COUNT(DISTINCT CASE WHEN c.sex = true THEN c.id END) >= 10
AND COUNT(DISTINCT CASE WHEN c.sex = false THEN c.id END) >= 10;