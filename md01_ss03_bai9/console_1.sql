create database ss03_bai9;

CREATE TABLE Students (
                          student_id SERIAL PRIMARY KEY,
                          name VARCHAR(100) NOT NULL,
                          dob DATE NOT NULL
);

CREATE TABLE Courses (
                         course_id SERIAL PRIMARY KEY,
                         course_name VARCHAR(100) NOT NULL,
                         credits INT NOT NULL CHECK (credits > 0)
);
CREATE TABLE Enrollments (
                             enrollment_id SERIAL PRIMARY KEY,
                             student_id INT NOT NULL,
                             course_id INT NOT NULL,
                             grade CHAR(1),
                             CONSTRAINT fk_enrollments_students
                                 FOREIGN KEY (student_id)
                                     REFERENCES Students(student_id)
                                     ON DELETE CASCADE,
                             CONSTRAINT fk_enrollments_courses
                                 FOREIGN KEY (course_id)
                                     REFERENCES Courses(course_id)
                                     ON DELETE CASCADE,
                             CONSTRAINT chk_enrollments_grade
                                 CHECK (grade IN ('A', 'B', 'C', 'D', 'F')),
                             CONSTRAINT uq_student_course
                                 UNIQUE (student_id, course_id)
);


INSERT INTO Students (name, dob)
VALUES
    ('Nguyễn Văn An', '2003-05-15'),
    ('Trần Thị Bình', '2004-08-20'),
    ('Lê Văn Cường', '2003-12-10'),
    ('Phạm Thị Dung', '2004-03-25'),
    ('Võ Minh Hoàng', '2003-09-18');


INSERT INTO Courses (course_name, credits)
VALUES
    ('Cơ sở dữ liệu', 3),
    ('Lập trình Java', 4),
    ('Mạng máy tính', 3),
    ('Cấu trúc dữ liệu', 4),
    ('Tiếng Anh chuyên ngành', 2);

INSERT INTO Enrollments (student_id, course_id, grade)
VALUES
    (1, 1, 'A'),
    (1, 2, 'B'),
    (2, 1, 'C'),
    (2, 3, 'A'),
    (3, 2, 'B'),
    (3, 4, 'A'),
    (4, 3, 'D'),
    (4, 5, 'B'),
    (5, 1, 'F'),
    (5, 4, 'C');

SELECT *
FROM Students
ORDER BY student_id;

SELECT *
FROM Courses
ORDER BY course_id;
SELECT
    e.enrollment_id,
    s.student_id,
    s.name AS student_name,
    c.course_name,
    c.credits,
    e.grade
FROM Enrollments e
         INNER JOIN Students s
                    ON e.student_id = s.student_id
         INNER JOIN Courses c
                    ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_id;