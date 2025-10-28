
CREATE TABLE public.group (
    id SERIAL PRIMARY KEY,
    cipher VARCHAR(20) NOT NULL UNIQUE,
    course INTEGER NOT NULL CHECK (course BETWEEN 1 AND 6)
);

CREATE TABLE public.student (
    id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    gender VARCHAR(10) CHECK (gender IN ('male', 'female')),
    birth_date DATE NOT NULL,
    group_id INTEGER REFERENCES public."group"(id)
);

CREATE TABLE public.subject (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    report_type VARCHAR(20) CHECK (report_type IN ('rating', 'exam', 'paper'))
);

CREATE TABLE public.marks (
    stud_id INTEGER REFERENCES public.student(id),
    subj_id INTEGER REFERENCES public.subject(id),
    semester INTEGER NOT NULL CHECK (semester BETWEEN 1 AND 8),
    grade INTEGER NOT NULL CHECK (grade BETWEEN 2 AND 5),
    PRIMARY KEY (stud_id, subj_id, semester)
);


INSERT INTO public.group (cipher, course) VALUES
('ИВТ-101', 1),
('ИВТ-102', 1),
('ПИ-201', 2),
('ПИ-202', 2),
('ИС-301', 3),
('ИС-302', 3),
('КБ-401', 4),
('КБ-402', 4),
('РПО-501', 5),
('РПО-502', 5),
('ИТПМ-124', 3); 

INSERT INTO public.student (last_name, first_name, middle_name, gender, birth_date, group_id) VALUES
('Иванов', 'Иван', 'Иванович', 'male', '2004-05-15', 1),
('Петрова', 'Мария', 'Сергеевна', 'female', '2004-08-22', 1),
('Сидоров', 'Алексей', 'Петрович', 'male', '2003-12-10', 2),
('Кузнецова', 'Екатерина', 'Андреевна', 'female', '2004-03-18', 2),
('Волков', 'Александр', 'Михайлович', 'male', '2004-02-14', 2),
('Соколова', 'Ирина', 'Витальевна', 'female', '2004-07-03', 2),
('Мельников', 'Кирилл', 'Анатольевич', 'male', '2003-11-25', 2),
('Павлова', 'Светлана', 'Юрьевна', 'female', '2004-01-19', 2),
('Гусев', 'Никита', 'Станиславович', 'male', '2004-09-08', 2),
('Карпова', 'Татьяна', 'Олеговна', 'female', '2004-04-12', 2),
('Тарасов', 'Егор', 'Валерьевич', 'male', '2003-10-30', 2),
('Максимова', 'Юлия', 'Денисовна', 'female', '2004-06-21', 2),
('Фролов', 'Станислав', 'Геннадьевич', 'male', '2004-03-07', 2),
('Денисова', 'Марина', 'Аркадьевна', 'female', '2004-12-15', 2),
('Смирнов', 'Дмитрий', 'Владимирович', 'male', '2003-07-05', 3),
('Попов', 'Артем', 'Олегович', 'male', '2003-11-30', 3),
('Васильева', 'Ольга', 'Дмитриевна', 'female', '2002-09-14', 4),
('Морозов', 'Сергей', 'Игоревич', 'male', '2002-04-25', 4),
('Новикова', 'Анна', 'Викторовна', 'female', '2001-06-08', 5),
('Федоров', 'Михаил', 'Александрович', 'male', '2001-02-17', 5),
('Лебедева', 'София', 'Романовна', 'female', '2000-10-03', 6),
('Козлов', 'Андрей', 'Николаевич', 'male', '2000-07-19', 6),
('Зайцева', 'Виктория', 'Артемовна', 'female', '1999-12-11', 7),
('Орлов', 'Павел', 'Сергеевич', 'male', '1999-03-28', 7),
('Белова', 'Дарья', 'Владимировна', 'female', '1998-08-07', 8),
('Григорьев', 'Роман', 'Олегович', 'male', '1998-05-21', 8),
('Тихонова', 'Елена', 'Алексеевна', 'female', '1997-11-12', 9),
('Комаров', 'Владислав', 'Денисович', 'male', '1997-01-29', 9),
('Семенова', 'Наталья', 'Игоревна', 'female', '1996-09-05', 10),
('Егоров', 'Константин', 'Викторович', 'male', '1996-04-16', 10),
('Петров', 'Давид', 'Сергеевич', 'male', '2003-01-15', 11),  
('Сидорова', 'Анна', 'Степановна', 'female', '2003-03-20', 11), 
('Козлов', 'Степан', 'Игоревич', 'male', '2003-07-10', 11),
('Васильев', 'Степан', 'Петрович', 'male', '2002-09-15', 4), 
('Николаева', 'Степанида', 'Ивановна', 'female', '2002-12-20', 5);  

INSERT INTO public.subject (name, report_type) VALUES
('Математика', 'exam'),
('Физика', 'exam'),
('Программирование', 'rating'),
('Базы данных', 'exam'),
('Алгоритмы и структуры данных', 'exam'),
('Операционные системы', 'rating'),
('Сети и телекоммуникации', 'paper'),
('Веб-технологии', 'rating'),
('Искусственный интеллект', 'exam'),
('Кибербезопасность', 'paper'),
('Экономика', 'rating'),
('Иностранный язык', 'rating'),
('Философия', 'paper'),
('Правоведение', 'rating'),
('Физкультура', 'rating'),
('Дифференциальные уравнения', 'exam'),  
('Защита информации', 'paper');

INSERT INTO public.marks (stud_id, subj_id, semester, grade) VALUES
(1, 1, 1, 4), (1, 2, 1, 5), (1, 11, 1, 4), (1, 12, 1, 5),
(2, 1, 1, 5), (2, 2, 1, 4), (2, 11, 1, 5), (2, 12, 1, 4),
(3, 1, 1, 3), (3, 2, 1, 4), (3, 11, 1, 4), (3, 12, 1, 3),
(1, 3, 2, 5), (1, 4, 2, 4), (1, 13, 2, 4), (1, 15, 2, 5),
(2, 3, 2, 4), (2, 4, 2, 5), (2, 13, 2, 5), (2, 15, 2, 4),
(4, 1, 2, 5), (4, 2, 2, 4), (4, 11, 2, 4), (4, 12, 2, 5),
(5, 5, 3, 4), (5, 6, 3, 5), (5, 7, 3, 4), (5, 14, 3, 4),
(6, 5, 3, 3), (6, 6, 3, 4), (6, 7, 3, 5), (6, 14, 3, 3),
(7, 3, 3, 5), (7, 4, 3, 4), (7, 13, 3, 4), (7, 15, 3, 5),
(8, 8, 4, 4), (8, 9, 4, 5), (8, 10, 4, 4), (8, 11, 4, 4),
(9, 8, 4, 5), (9, 9, 4, 4), (9, 10, 4, 5), (9, 11, 4, 5),
(10, 5, 4, 4), (10, 6, 4, 3), (10, 7, 4, 4), (10, 14, 4, 4),
(11, 1, 5, 5), (11, 3, 5, 4), (11, 5, 5, 5), (11, 9, 5, 4),
(12, 2, 5, 4), (12, 4, 5, 5), (12, 6, 5, 4), (12, 10, 5, 5),
(13, 7, 5, 4), (13, 8, 5, 5), (13, 11, 5, 4), (13, 12, 5, 4),
(14, 9, 6, 5), (14, 10, 6, 4), (14, 13, 6, 5), (14, 14, 6, 4),
(15, 1, 6, 4), (15, 5, 6, 5), (15, 8, 6, 4), (15, 15, 6, 5),
(16, 2, 6, 5), (16, 6, 6, 4), (16, 9, 6, 5), (16, 12, 6, 4),
(17, 3, 7, 4), (17, 7, 7, 5), (17, 10, 7, 4), (17, 13, 7, 5),
(18, 4, 7, 5), (18, 8, 7, 4), (18, 11, 7, 5), (18, 14, 7, 4),
(19, 5, 7, 4), (19, 9, 7, 5), (19, 12, 7, 4), (19, 15, 7, 5),
(20, 1, 8, 5), (20, 6, 8, 4), (20, 10, 8, 5), (20, 14, 8, 4),
(17, 2, 8, 4), (17, 7, 8, 5), (17, 11, 8, 4), (17, 15, 8, 5),
(18, 3, 8, 5), (18, 8, 8, 4), (18, 12, 8, 5), (18, 13, 8, 4),
(5, 1, 1, 4), (5, 2, 1, 5), (5, 11, 1, 4), (5, 12, 1, 5),
(6, 1, 1, 5), (6, 2, 1, 4), (6, 11, 1, 5), (6, 12, 1, 4),
(7, 1, 1, 3), (7, 2, 1, 4), (7, 11, 1, 4), (7, 12, 1, 3),
(8, 1, 1, 5), (8, 2, 1, 5), (8, 11, 1, 4), (8, 12, 1, 5),
(9, 1, 1, 4), (9, 2, 1, 4), (9, 11, 1, 5), (9, 12, 1, 4),
(10, 1, 1, 5), (10, 2, 1, 4), (10, 11, 1, 5), (10, 12, 1, 5),
(11, 1, 1, 3), (11, 2, 1, 3), (11, 11, 1, 4), (11, 12, 1, 4),
(12, 1, 1, 5), (12, 2, 1, 5), (12, 11, 1, 5), (12, 12, 1, 4),
(13, 1, 1, 4), (13, 2, 1, 4), (13, 11, 1, 4), (13, 12, 1, 4),
(14, 1, 1, 5), (14, 2, 1, 5), (14, 11, 1, 5), (14, 12, 1, 5),
(5, 3, 2, 5), (5, 4, 2, 4), (5, 13, 2, 4), (5, 15, 2, 5),
(6, 3, 2, 4), (6, 4, 2, 5), (6, 13, 2, 5), (6, 15, 2, 4),
(7, 3, 2, 3), (7, 4, 2, 4), (7, 13, 2, 4), (7, 15, 2, 3),
(8, 3, 2, 5), (8, 4, 2, 5), (8, 13, 2, 4), (8, 15, 2, 5),
(9, 3, 2, 4), (9, 4, 2, 4), (9, 13, 2, 5), (9, 15, 2, 4),
(10, 3, 2, 5), (10, 4, 2, 4), (10, 13, 2, 5), (10, 15, 2, 5),
(11, 3, 2, 3), (11, 4, 2, 3), (11, 13, 2, 4), (11, 15, 2, 4),
(12, 3, 2, 5), (12, 4, 2, 5), (12, 13, 2, 5), (12, 15, 2, 4),
(13, 3, 2, 4), (13, 4, 2, 4), (13, 13, 2, 4), (13, 15, 2, 4),
(14, 3, 2, 5), (14, 4, 2, 5), (14, 13, 2, 5), (14, 15, 2, 5),
(31, 1, 3, 5), (31, 2, 3, 5), (31, 3, 3, 5), (31, 4, 3, 5),
(32, 1, 3, 4), (32, 2, 3, 4), (32, 3, 3, 5), (32, 4, 3, 4),
(33, 1, 3, 5), (33, 2, 3, 5), (33, 3, 3, 5), (33, 4, 3, 5),
(34, 1, 3, 4), (34, 2, 3, 5), (34, 3, 3, 4), (34, 4, 3, 5),
(35, 1, 3, 5), (35, 2, 3, 5), (35, 3, 3, 5), (35, 4, 3, 5),
(31, 16, 5, 5), (31, 16, 6, 4),
(31, 17, 4, 5), (32, 17, 4, 4), (33, 17, 4, 5), (34, 17, 4, 3), (35, 17, 4, 5),
(1, 1, 1, 2),  
(2, 3, 2, 2),  
(3, 7, 3, 2), 
(4, 9, 4, 2),  
(5, 11, 5, 2), 
(6, 13, 6, 2),
(33, 1, 1, 5), (33, 2, 1, 5), (33, 3, 1, 5),
(34, 1, 1, 4), (34, 2, 1, 4), (34, 3, 1, 4),
(35, 1, 1, 5), (35, 2, 1, 5), (35, 3, 1, 5);

-- Запрос 1
SELECT s.* 
FROM student s
JOIN "group" g ON s.group_id = g.id
WHERE g.course = 3;

-- Запрос 2
SELECT g.*, COUNT(s.id) as student_count
FROM "group" g
JOIN student s ON g.id = s.group_id
GROUP BY g.id
HAVING COUNT(s.id) >= 10;

-- Запрос 3
SELECT s.name AS subject_name, AVG(m.grade) AS average_grade
FROM subject s
JOIN marks m ON s.id = m.subj_id
WHERE m.semester = 4 
  AND s.report_type = 'exam'
GROUP BY s.id, s.name
HAVING AVG(m.grade) > 3.5;

-- Запрос 4
WHERE NOT EXISTS (
    SELECT 1
    FROM subject subj
    JOIN marks m ON subj.id = m.subj_id 
    WHERE m.stud_id = s.id 
    AND m.semester = 3
    AND subj.report_type = 'exam'
    AND m.grade < 5
)
AND EXISTS (
    SELECT 1
    FROM marks m
    JOIN subject subj ON m.subj_id = subj.id
    WHERE m.stud_id = s.id 
    AND m.semester = 3
    AND subj.report_type = 'exam'
)
LIMIT 10;

-- Запрос 5
SELECT DISTINCT s.name
FROM subject s
JOIN marks m ON s.id = m.subj_id
JOIN student st ON m.stud_id = st.id
JOIN "group" g ON st.group_id = g.id
WHERE g.course IN (3, 4)
AND s.report_type = 'paper';

-- Запрос 6
JOIN student s ON m.stud_id = s.id
JOIN "group" g ON s.group_id = g.id
JOIN subject subj ON m.subj_id = subj.id
WHERE g.cipher = 'ИТПМ-124'
AND subj.report_type = 'exam'
GROUP BY m.semester, s.id
HAVING AVG(m.grade) > 4.5
GROUP BY m.semester
HAVING COUNT(DISTINCT s.id) >= 3;

-- Запрос 7
SELECT s.*
FROM student s
JOIN "group" g ON s.group_id = g.id
WHERE s.gender = 'male'
AND g.course IN (2, 4)
ORDER BY s.birth_date ASC
LIMIT 5;

-- Запрос 8
SELECT subj.name, AVG(m.grade) as avg_grade
FROM subject subj
JOIN marks m ON subj.id = m.subj_id
JOIN student s ON m.stud_id = s.id
JOIN "group" g ON s.group_id = g.id
WHERE g.cipher = 'ИТПМ-124'
GROUP BY subj.id, subj.name
HAVING AVG(m.grade) BETWEEN 3.0 AND 4.0;

-- Запрос 9
WHERE NOT EXISTS (
    SELECT 1
    FROM marks m
    JOIN subject subj ON m.subj_id = subj.id
    WHERE m.stud_id = s.id
    AND subj.name = 'Базы данных'
    AND m.semester = 3
    AND m.grade >= 3
);

-- Запрос 10
WHERE subj.name = 'Защита информации'
AND subj.report_type = 'paper'
AND m.semester = 4
AND m.grade >= 3;

-- Запрос 11
SELECT DISTINCT s.*
FROM student s
JOIN marks m ON s.id = m.stud_id
JOIN subject subj ON m.subj_id = subj.id
WHERE subj.report_type = 'exam'
AND m.grade < 3;

-- Запрос 12
FROM "group" g
JOIN student s ON g.id = s.group_id
JOIN marks m ON s.id = m.stud_id
JOIN subject subj ON m.subj_id = subj.id
WHERE subj.report_type = 'paper'
AND m.grade < 3;

-- Запрос 13
SELECT DISTINCT subj1.name
FROM subject subj1
WHERE EXISTS (
    SELECT 1
    FROM marks m1
    WHERE m1.subj_id = subj1.id
    AND m1.grade < 3
    AND EXISTS (
        SELECT 1
        FROM marks m2
        JOIN subject subj2 ON m2.subj_id = subj2.id
        WHERE m2.stud_id = m1.stud_id
        AND m2.subj_id != m1.subj_id
        AND m2.grade < 3
    )
);

-- Запрос 14
SELECT s.last_name, s.first_name, AVG(m.grade) as avg_grade
FROM student s
JOIN marks m ON s.id = m.stud_id
JOIN "group" g ON s.group_id = g.id
WHERE g.cipher = 'ИТПМ-124'
AND m.semester = 3
GROUP BY s.id, s.last_name, s.first_name
ORDER BY avg_grade DESC;

-- Запрос 15
SELECT AVG(m.grade) as avg_grade
FROM marks m
JOIN subject subj ON m.subj_id = subj.id
JOIN student s ON m.stud_id = s.id
WHERE subj.name = 'Дифференциальные уравнения'
AND s.first_name = 'Давид';

-- Запрос 16
SELECT s.last_name, s.first_name, m.semester, AVG(m.grade) as avg_grade
FROM student s
JOIN marks m ON s.id = m.stud_id
WHERE s.first_name LIKE '%Степан%'
GROUP BY s.id, s.last_name, s.first_name, m.semester
ORDER BY s.last_name, m.semester;

-- Запрос 17
SELECT subj.name, g.cipher
FROM subject subj
CROSS JOIN "group" g
WHERE (
    SELECT COUNT(*)
    FROM student s
    JOIN marks m ON s.id = m.stud_id
    WHERE s.group_id = g.id
    AND m.subj_id = subj.id
    AND m.grade < 3
) >= (
    SELECT COUNT(*) / 2.0
    FROM student s
    WHERE s.group_id = g.id
);

-- Запрос 18
SELECT subj.name
FROM subject subj
JOIN marks m ON subj.id = m.subj_id
WHERE subj.report_type = 'rating'
AND m.grade < 3
GROUP BY subj.id, subj.name
HAVING COUNT(DISTINCT m.stud_id) >= 5;

-- Запрос 19
SELECT s.last_name, s.first_name, subj.name, AVG(m.grade) as avg_grade
FROM student s
JOIN marks m ON s.id = m.stud_id
JOIN subject subj ON m.subj_id = subj.id
WHERE s.id IN (
    SELECT stud_id
    FROM marks
    GROUP BY stud_id
    HAVING COUNT(DISTINCT semester) = 8
)
GROUP BY s.id, s.last_name, s.first_name, subj.id, subj.name;

-- Запрос 20
SELECT s.*
FROM student s
WHERE NOT EXISTS (
    SELECT 1
    FROM marks m
    WHERE m.stud_id = s.id
    AND m.semester = 3
    AND m.grade < 3
)
AND EXISTS (
    SELECT 1
    FROM marks m
    WHERE m.stud_id = s.id
    AND m.semester IN (1, 2)
    AND m.grade < 3
);