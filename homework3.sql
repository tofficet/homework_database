CREATE DATABASE bonuses_part_4;

-- Таблица информации о контестах
CREATE TABLE contest_info (
    id SERIAL PRIMARY KEY,
    nazvanie VARCHAR(255) NOT NULL,
    data_provedeniya DATE NOT NULL
);

-- Таблица участников
CREATE TABLE participant (
    id SERIAL PRIMARY KEY,
    familiya VARCHAR(100) NOT NULL,
    imya VARCHAR(100) NOT NULL,
    data_rojdeniya DATE NOT NULL,
    pol VARCHAR(10) CHECK (pol IN ('мужской', 'женский'))
);

-- Таблица задач
CREATE TABLE task (
    contest_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    nazvanie_zadachi VARCHAR(255) NOT NULL,
    opisanie_zadachi TEXT,
    PRIMARY KEY (contest_id, task_id),
    FOREIGN KEY (contest_id) REFERENCES contest_info(id) ON DELETE CASCADE
);

-- Таблица решений
CREATE TABLE solution (
    task_id INTEGER NOT NULL,
    contest_id INTEGER NOT NULL,
    participant_id INTEGER NOT NULL,
    tekst_resheniya TEXT NOT NULL,
    nazvanie_yazyka_programmirovaniya VARCHAR(50) NOT NULL,
    versiya_yazyka_programmirovaniya VARCHAR(50),
    ocenka INTEGER CHECK (ocenka >= 0 AND ocenka <= 100),
    kommentary_proveryayushego TEXT,
    PRIMARY KEY (task_id, contest_id, participant_id),
    FOREIGN KEY (task_id, contest_id) REFERENCES task(task_id, contest_id) ON DELETE CASCADE,
    FOREIGN KEY (participant_id) REFERENCES participant(id) ON DELETE CASCADE
);

-- Создание индексов для улучшения производительности
CREATE INDEX idx_contest_info_data ON contest_info(data_provedeniya);
CREATE INDEX idx_contest_info_nazvanie ON contest_info(nazvanie);
CREATE INDEX idx_participant_familiya ON participant(familiya);
CREATE INDEX idx_participant_pol ON participant(pol);
CREATE INDEX idx_task_opisanie ON task USING gin(to_tsvector('russian', opisanie_zadachi));
CREATE INDEX idx_solution_ocenka ON solution(ocenka);
CREATE INDEX idx_solution_yazyk ON solution(nazvanie_yazyka_programmirovaniya);
CREATE INDEX idx_solution_tekst ON solution USING gin(to_tsvector('russian', tekst_resheniya));
CREATE INDEX idx_solution_kommentary ON solution USING gin(to_tsvector('russian', kommentary_proveryayushego));

-- Вставка тестовых данных

-- Добавляем контесты
INSERT INTO contest_info (nazvanie, data_provedeniya) VALUES
('поставьте 3 плиз', '2025-11-03'),
('памагити((9(9', '2025-06-15'),
('no way back', '2025-11-03'),
('Летний контест', '2025-07-20'),
('Зимний контест', '2025-12-10');

-- Добавляем участников
INSERT INTO participant (familiya, imya, data_rojdeniya, pol) VALUES
('Иванов', 'Петр', '2000-05-15', 'мужской'),
('Петрова', 'Мария', '2001-08-22', 'женский'),
('Демченко', 'Алексей', '1999-03-10', 'мужской'),
('Сидорова', 'Анна', '2002-11-30', 'женский'),
('Козлов', 'Дмитрий', '1998-07-05', 'мужской');

-- Добавляем задачи
INSERT INTO task (contest_id, task_id, nazvanie_zadachi, opisanie_zadachi) VALUES
(1, 1, 'Задача 1', 'Работа с переменными и их значениями в программе'),
(1, 2, 'Задача 2', 'Алгоритмы сортировки данных'),
(2, 1, 'Строки', 'Обработка строковых переменных и их значений'),
(2, 2, 'Массивы', 'Работа с массивами данных'),
(3, 1, 'Графы', 'Поиск кратчайшего пути в графе'),
(3, 2, 'Динамика', 'Динамическое программирование');

-- Добавляем решения
INSERT INTO solution (task_id, contest_id, participant_id, tekst_resheniya, nazvanie_yazyka_programmirovaniya, versiya_yazyka_programmirovaniya, ocenka, kommentary_proveryayushego) VALUES
(1, 1, 1, '#include <string.h>\nint main() { return 0; }', 'C', 'C99', 85, 'Хорошее решение'),
(1, 1, 2, 'print("Hello")', 'Python', '3.9', 92, 'Отлично'),
(2, 1, 1, 'unsigned double x = 10;', 'C++', 'C++11', 0, 'где лабы? неправильный тип'),
(2, 1, 3, 'unsigned double var = 5.5;', 'C++', 'C++14', 0, 'где лабы? ошибка в синтаксисе'),
(1, 2, 1, 'def solve(): pass', 'Python', '3.8', 78, NULL),
(2, 2, 2, '// решение', 'Java', '11', 95, 'Хорошо');


--Найти всех участников контестов от 03.11.2025 мужского пола, которым уже исполнилось 18 лет.

SELECT DISTINCT p.id, p.familiya, p.imya, p.data_provedeniya, p.pol
FROM participant p
JOIN solution s ON p.id = s.participant_id
JOIN task t ON s.task_id = t.task_id AND s.contest_id = t.contest_id
JOIN contest_info ci ON t.contest_id = ci.id
WHERE ci.data_provedeniya = '2025-11-03'
    AND p.pol = 'мужской'
    AND EXTRACT(YEAR FROM AGE('2025-11-03', p.data_provedeniya))>=18;


--Найти все задачи, в описании которых присутствуют подстроки “переменная” и “значение”

SELECT contest_id, task_id, nazvanie_zadachi, opisanie_zadachi
FROM task
WHERE opisanie_zadachi ILIKE '%переменная%' 
  AND opisanie_zadachi ILIKE '%значение%';


--Найти фамилии, имена и возраст (кол-во полных лет) всех участников, участвовавших хотя бы в трёх контестах.

SELECT DISTINCT p.id, p.familiya, EXTRACT(YEAR FROM AGE(CURRENT_DATE, p.data_rojdeniya)) as vozrast
FROM participant p
WHERE  (
    SELECT COUNT(DISTINCT t.contest_id)
    FROM solution s
    JOIN task t ON s.task_id = t.task_id AND s.contest_id = t.contest_id
    where s.participant_id - p.id
) >=3;


--Найти все задачи, которые были хотя бы раз решены на высший балл (100)

SELECT DISTINCT t.contest_id, t.task_id, t.nazvanie_zadachi
FROM task t
JOIN solution s ON t.task_id = s.task_id AND t.contest_id = s.contest_id
WHERE s.ocenka = 100;

--Найти все задачи, которые ни разу не были решены хотя бы на 52 балла на языке программирования “Py***n”

SELECT DISTINCT t.contest_id, t.task_id, t.nazvanie_zadachi
FROM task t
WHERE NOT EXISTS (
    SELECT 1 
    FROM solution s 
    WHERE s.task_id = t.task_id 
      AND s.contest_id = t.contest_id 
      AND s.ocenka >= 52
      AND s.nazvanie_yazyka_programmirovaniya LIKE 'Python'
);


--Найти все названия контестов, которые проводились летом.

SELECT id, nazvanie, data_provedeniya
FROM contest_info
WHERE EXTRACT(MONTH FROM data_provedeniya) IN (6, 7, 8);

--Найти все пары, состоящие из языка программирования и его версии, на которых были решены хотя бы две задачи на 85 баллов и выше.

SELECT 
    nazvanie_yazyka_programmirovaniya,
    versiya_yazyka_programmirovaniya,
    COUNT(*) as kolichestvo_resheniy
FROM solution
WHERE ocenka >= 85
GROUP BY nazvanie_yazyka_programmirovaniya, versiya_yazyka_programmirovaniya
HAVING COUNT(*) >= 2;

--Найти все задачи, в решении которых на языке программирования “C” версии “C99” используется инструкция “#include <string.h>”

SELECT DISTINCT t.contest_id, t.task_id, t.nazvanie_zadachi
FROM task t
JOIN solution s ON t.task_id = s.task_id AND t.contest_id = s.contest_id
WHERE s.nazvanie_yazyka_programmirovaniya = 'C'
  AND s.versiya_yazyka_programmirovaniya = 'C99'
  AND s.tekst_resheniya LIKE '%#include <string.h>%';


--Найти контесты, в которых хотя бы три участника решили все задачи на одном и том же языке программирования одной и той же версии, средний балл за которые превышает 75 и ни одна задача не решена менее чем на 50 баллов 

SELECT ci.id, ci.nazvanie
FROM contest_info ci
WHERE EXISTS (
    WITH participant_scores AS (
        SELECT 
            s.participant_id,
            s.nazvanie_yazyka_programmirovaniya,
            s.versiya_yazyka_programmirovaniya,
            COUNT(*) as task_count,
            AVG(s.ocenka) as avg_score,
            MIN(s.ocenka) as min_score
        FROM solution s
        JOIN task t ON s.task_id = t.task_id AND s.contest_id = t.contest_id
        WHERE t.contest_id = ci.id
        GROUP BY s.participant_id, s.nazvanie_yazyka_programmirovaniya, s.versiya_yazyka_programmirovaniya
        HAVING COUNT(*) = (SELECT COUNT(*) FROM task WHERE contest_id = ci.id)
    )
    SELECT 1
    FROM participant_scores ps
    WHERE ps.avg_score > 75 
      AND ps.min_score >= 50
    GROUP BY ps.nazvanie_yazyka_programmirovaniya, ps.versiya_yazyka_programmirovaniya
    HAVING COUNT(*) >= 3
);

-- Найти все языки программирования, которые использовались в контесте с названием "поставьте 3 плиз"

SELECT DISTINCT s.nazvanie_yazyka_programmirovaniya
FROM solution s
JOIN task t ON s.task_id = t.task_id AND s.contest_id = t.contest_id
JOIN contest_info ci ON t.contest_id = ci.id
WHERE ci.nazvanie = 'поставьте 3 плиз';


-- Найти всех участников контеста с названием "памагити((9(9", которые решили все задачи контеста  минимум на 45 баллов, и все задачи решены на разных языках программирования, либо на разных версиях одного и того же языка программирования
SELECT p.id, p.familiya, p.imya
FROM participant p
WHERE EXISTS (
    WITH contest_id AS (
        SELECT id 
        FROM contest_info 
        WHERE nazvanie = 'памагити((9(9'
    ),
    contest_tasks AS (
        SELECT task_id, contest_id 
        FROM task t 
        JOIN contest_id ci ON t.contest_id = ci.id
    ),
    participant_solutions AS (
        SELECT 
            s.nazvanie_yazyka_programmirovaniya,
            s.versiya_yazyka_programmirovaniya,
            COUNT(DISTINCT s.nazvanie_yazyka_programmirovaniya || '|' || COALESCE(s.versiya_yazyka_programmirovaniya, '')) as unique_languages
        FROM solution s
        JOIN contest_tasks ct ON s.task_id = ct.task_id AND s.contest_id = ct.contest_id
        WHERE s.participant_id = p.id
          AND s.ocenka >= 45
    )
    SELECT 1
    FROM contest_tasks ct
    WHERE NOT EXISTS (
        SELECT 1 
        FROM contest_tasks ct2 
        WHERE NOT EXISTS (
            SELECT 1 
            FROM solution s 
            WHERE s.task_id = ct2.task_id 
              AND s.contest_id = ct2.contest_id 
              AND s.participant_id = p.id 
              AND s.ocenka >= 45
        )
    )
    AND (
        SELECT unique_languages 
        FROM participant_solutions 
        LIMIT 1
    ) = (SELECT COUNT(*) FROM contest_tasks)
);

-- Найти всех девушек, решивших хотя бы 3 задачи любого одного контеста на 52 балла и выше
SELECT DISTINCT p.id, p.familiya, p.imya
FROM participant p
WHERE p.pol = 'женский' 
  AND EXISTS (
    SELECT 1
    FROM solution s
    JOIN task t ON s.task_id = t.task_id AND s.contest_id = t.contest_id
    WHERE s.participant_id = p.id
      AND s.ocenka >= 52
    GROUP BY t.contest_id
    HAVING COUNT(*) >= 3
  );


--Найти всех участников с фамилией “Демченко”, решивших все задачи контеста “no way back” от 03.11.2025 на 0 баллов, причём все задачи этого контеста были написаны им на языке программирования с названием “C++” и хотя бы в одном тексте решения присутствует подстрока “unsigned double”

SELECT p.id, p.familiya, p.imya
FROM participant p
WHERE p.familiya = 'Демченко'
  AND EXISTS (
    WITH contest_tasks AS (
        SELECT task_id, contest_id 
        FROM task t 
        JOIN contest_info ci ON t.contest_id = ci.id 
        WHERE ci.nazvanie = 'no way back' 
          AND ci.data_provedeniya = '2025-11-03'
    )
    SELECT 1
    FROM contest_tasks ct
    WHERE NOT EXISTS (
        SELECT 1 
        FROM contest_tasks ct2 
        WHERE NOT EXISTS (
            SELECT 1 
            FROM solution s 
            WHERE s.task_id = ct2.task_id 
              AND s.contest_id = ct2.contest_id 
              AND s.participant_id = p.id 
              AND s.ocenka = 0
              AND s.nazvanie_yazyka_programmirovaniya = 'C++'
        )
    )
    AND EXISTS (
        SELECT 1 
        FROM solution s 
        JOIN contest_tasks ct3 ON s.task_id = ct3.task_id AND s.contest_id = ct3.contest_id
        WHERE s.participant_id = p.id
          AND s.tekst_resheniya LIKE '%unsigned double%'
    )
  );

-- Найти все задания со средней оценкой от 80 до 85 баллов среди всех его решений хотя бы на 70 баллов
SELECT 
    t.contest_id,
    t.task_id,
    t.nazvanie_zadachi,
    AVG(s.ocenka) as srednyaya_ocenka,
    COUNT(*) as kolichestvo_resheniy
FROM task t
JOIN solution s ON t.task_id = s.task_id AND t.contest_id = s.contest_id
WHERE s.ocenka >= 70
GROUP BY t.contest_id, t.task_id, t.nazvanie_zadachi
HAVING AVG(s.ocenka) BETWEEN 80 AND 85;

--Найти все задания, любой комментарий проверяющего которое содержит подстроку “где лабы?”

SELECT DISTINCT t.contest_id, t.task_id, t.nazvanie_zadachi
FROM task t
JOIN solution s ON t.task_id = s.task_id AND t.contest_id = t.contest_id
WHERE s.kommentary_proveryayushego ILIKE '%где лабы?%';