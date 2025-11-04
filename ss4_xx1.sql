CREATE TABLE ss4_xx1.students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    major VARCHAR(50)
);

CREATE TABLE ss4_xx1.books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(50),
    category VARCHAR(50)
);

CREATE TABLE ss4_xx1.borrows (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES ss4_xx1.students(id),
    book_id INT REFERENCES ss4_xx1.books(id),
    borrow_date DATE,
    return_date DATE
);

INSERT INTO ss4_xx1.students (name, major) VALUES
    ('An', 'CNTT'),
    ('Bình', 'Toán'),
    ('Cường', 'CNTT'),
    ('Dương', 'Vật Lý'),
    ('Em', 'CNTT');

INSERT INTO ss4_xx1.books (title, author, category) VALUES
    ('Cấu trúc dữ liệu', 'Nguyễn Văn A', 'CNTT'),
    ('Toán cao cấp','Trần Thị B', 'Toán'),
    ('Vật lý đại cương', 'Lê Văn C', 'Vật lý'),
    ('Lập trình Python', 'Nguyễn Văn D', 'CNTT'),
    ('CSDL', 'Trần Thị E', 'CNTT');

INSERT INTO ss4_xx1.borrows (student_id, book_id, borrow_date, return_date) VALUES
    (1, 1, '2025-10-01', '2025-10-10'),
    (2, 2, '2025-10-02', '2025-10-12'),
    (3,4, '2025-10-03', NULL),
    (1,5, '2025-10-04', NULL),
    (4,3, '2025-10-05', '2025-10-15');


--1
INSERT INTO ss4_xx1.borrows (student_id, book_id, borrow_date, return_date)
VALUES (
        (SELECT id FROM ss4_xx1.students WHERE name = 'Em'),
        (SELECT id FROM ss4_xx1.books WHERE title = 'CSDL'),
        '2025-10-20',
        NULL
);
--2
UPDATE ss4_xx1.borrows
SET return_date = '2025-10-15'
WHERE borrows.student_id = (
    SELECT id FROM ss4_xx1.students WHERE name = 'Cường'
    ) AND borrows.book_id = (
    SELECT  id FROM ss4_xx1.books WHERE title = 'Lập trình Python'
);
--3
DELETE FROM ss4_xx1.borrows
WHERE borrows.student_id = (
    SELECT id FROM ss4_xx1.students WHERE name = 'D%'
) AND borrows.return_date IS NOT NULL;
--4
SELECT
    s.name,
    b2.title,
    b.borrow_date,
    b.return_date
FROM ss4_xx1.students s
JOIN ss4_xx1.borrows b on s.id = b.student_id
JOIN ss4_xx1.books b2 on b2.id = b.book_id
WHERE b.return_date ISNULL
ORDER BY b.borrow_date ASC;
--5
SELECT
    s.name,
    COUNT(b.book_id) AS book_quantity
FROM ss4_xx1.students s
JOIN ss4_xx1.borrows b on s.id = b.student_id
GROUP BY s.name
HAVING COUNT(b.book_id) > 1;
--6
SELECT
    b.title,
    b.author,
    s.name,
    b2.borrow_date
FROM ss4_xx1.books b
JOIN ss4_xx1.borrows b2 on b.id = b2.book_id
JOIN ss4_xx1.students s on s.id = b2.student_id
WHERE b.category = 'CNTT' and b2.return_date IS NOT NULL;
--7
SELECT
    s.name,
    COUNT(b.book_id) AS book_quantity
FROM ss4_xx1.students s
JOIN ss4_xx1.borrows b on s.id = b.student_id
GROUP BY s.name
ORDER BY book_quantity DESC
LIMIT 3;