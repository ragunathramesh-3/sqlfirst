create database school_db;

use school_db;

CREATE TABLE grade (
    grade_id INT PRIMARY KEY,
    grade_name VARCHAR(20) NOT NULL
);

select * from grade;

INSERT INTO grade (grade_id, grade_name) VALUES
(1, 'Grade 1'),
(2, 'Grade 2'),
(3, 'Grade 3'),
(4, 'Grade 4'),
(5, 'Grade 5'),
(6, 'Grade 6');

CREATE TABLE class_subject_chapter (
    csc_id INT PRIMARY KEY,
    grade_id INT,
    subject_name VARCHAR(50),
    chapter_name VARCHAR(100),
    schedule VARCHAR(50),
    FOREIGN KEY (grade_id) REFERENCES grade(grade_id)
);

select * from class_subject_chapter;

INSERT INTO class_subject_chapter 
(csc_id, grade_id, subject_name, chapter_name, schedule) VALUES

-- Grade 1
(1, 1, 'Maths', 'Numbers and Counting', 'Mon-Wed-Fri'),
(2, 1, 'English', 'Alphabet and Phonics', 'Tue-Thu'),
(3, 1, 'EVS', 'My Family and Home', 'Wed'),
(4, 1, 'General Knowledge', 'Our Surroundings', 'Thu'),
(5, 1, 'Art', 'Drawing and Coloring', 'Fri'),

-- Grade 2
(6, 2, 'Maths', 'Addition and Subtraction', 'Mon-Wed-Fri'),
(7, 2, 'English', 'Sentence Formation', 'Tue-Thu'),
(8, 2, 'EVS', 'Plants and Animals', 'Wed'),
(9, 2, 'General Knowledge', 'Famous Places', 'Thu'),
(10, 2, 'Computer', 'Introduction to Computers', 'Fri'),

-- Grade 3
(11, 3, 'Maths', 'Multiplication and Division', 'Mon-Wed-Fri'),
(12, 3, 'English', 'Grammar Basics', 'Tue-Thu'),
(13, 3, 'Science', 'Living and Non-Living Things', 'Wed'),
(14, 3, 'Social Studies', 'Our Community', 'Thu'),
(15, 3, 'Computer', 'Basic Computer Skills', 'Fri'),

-- Grade 4
(16, 4, 'Maths', 'Fractions and Decimals', 'Mon-Wed-Fri'),
(17, 4, 'English', 'Reading Comprehension', 'Tue-Thu'),
(18, 4, 'Science', 'Human Body Systems', 'Wed'),
(19, 4, 'Social Studies', 'Indian History Basics', 'Thu'),
(20, 4, 'Computer', 'Internet Basics', 'Fri'),

-- Grade 5
(21, 5, 'Maths', 'Decimals and Percentages', 'Mon-Wed-Fri'),
(22, 5, 'English', 'Paragraph Writing', 'Tue-Thu'),
(23, 5, 'Science', 'States of Matter', 'Wed'),
(24, 5, 'Social Studies', 'Geography of India', 'Thu'),
(25, 5, 'Computer', 'MS Word Basics', 'Fri'),

-- Grade 6
(26, 6, 'Maths', 'Integers', 'Mon-Wed-Fri'),
(27, 6, 'English', 'Parts of Speech', 'Tue-Thu'),
(28, 6, 'Science', 'Nutrition in Plants', 'Wed'),
(29, 6, 'Social Studies', 'Ancient Civilizations', 'Thu'),
(30, 6, 'Computer', 'Introduction to Programming', 'Fri');

CREATE TABLE session_details (
    session_id INT PRIMARY KEY,
    csc_id INT,
    session_date DATE,
    session_topic VARCHAR(100),
    duration_minutes INT,
    teacher_name VARCHAR(50),
    FOREIGN KEY (csc_id) REFERENCES class_subject_chapter(csc_id)
);

ALTER TABLE session_details
ADD status VARCHAR(20);

select * from session_details;

INSERT INTO session_details
(session_id, csc_id, session_date, session_topic, duration_minutes, teacher_name, status) VALUES

-- Grade 1
(1, 1, '2026-01-03', 'Counting Numbers', 40, 'Ms. Anita', 'completed'),
(2, 2, '2026-01-04', 'Letter Sounds', 35, 'Mr. Ravi', 'completed'),
(3, 3, '2026-01-05', 'Family Members', 30, 'Ms. Lakshmi','in progress'),
(4, 4, '2026-01-06', 'Local Places', 35, 'Mr. Karthik', 'scheduled'),
(5, 5, '2026-01-07', 'Basic Coloring', 40, 'Ms. Priya', 'in progress'),

-- Grade 2
(6, 6, '2026-01-08', 'Simple Addition', 40, 'Mr. Kumar', 'completed'),
(7, 7, '2026-01-09', 'Sentence Making', 35, 'Ms. Anitha','in progress'),
(8, 8, '2026-01-10', 'Plants Around Us', 40, 'Mr. Suresh', 'completed'),
(9, 9, '2026-01-11', 'Indian Landmarks', 35, 'Ms. Deepa', 'scheduled'),
(10, 10, '2026-01-12', 'Computer Parts', 40, 'Mr. Vinod', 'completed'),

-- Grade 3
(11, 11, '2026-01-13', 'Multiplication Tables', 45, 'Ms. Kavitha', 'completed'),
(12, 12, '2026-01-14', 'Nouns and Verbs', 40, 'Mr. Arun','in progress'),
(13, 13, '2026-01-15', 'Living Things', 45, 'Ms. Priya', 'completed'),
(14, 14, '2026-01-16', 'Community Helpers', 40, 'Mr. Rajesh', 'scheduled'),
(15, 15, '2026-01-17', 'Keyboard Basics', 40, 'Ms. Meena', 'completed'),

-- Grade 4
(16, 16, '2026-01-18', 'Fraction Concepts', 45, 'Mr. Naveen', 'completed'),
(17, 17, '2026-01-19', 'Reading Skills', 40, 'Ms. Shalini', 'completed'),
(18, 18, '2026-01-20', 'Digestive System', 45, 'Mr. Ashok','in progress'),
(19, 19, '2026-01-21', 'Ancient India', 40, 'Ms. Revathi', 'scheduled'),
(20, 20, '2026-01-22', 'Using Internet', 45, 'Mr. Prakash', 'completed'),

-- Grade 5
(21, 21, '2026-01-23', 'Decimal Operations', 45, 'Ms. Anu', 'completed'),
(22, 22, '2026-01-24', 'Creative Writing', 40, 'Mr. Sanjay','in progress'),
(23, 23, '2026-01-25', 'Changes in Matter', 45, 'Ms. Kavitha', 'completed'),
(24, 24, '2026-01-26', 'Indian Geography', 40, 'Mr. Ravi', 'scheduled'),
(25, 25, '2026-01-27', 'Word Processing', 45, 'Ms. Deepa', 'completed'),

-- Grade 6
(26, 26, '2026-01-28', 'Positive and Negative Numbers', 45, 'Mr. Arun', 'completed'),
(27, 27, '2026-01-29', 'Types of Nouns', 40, 'Ms. Priya','in progress'),
(28, 28, '2026-01-30', 'Photosynthesis', 50, 'Mr. Suresh', 'completed'),
(29, 29, '2026-01-31', 'Early Civilizations', 45, 'Ms. Lakshmi', 'scheduled'),
(30, 30, '2026-02-01', 'Basic Programming Logic', 50, 'Mr. Karthik', 'completed');


SELECT 
    g.grade_name,
    c.subject_name,
    c.chapter_name,
    c.schedule,
    s.session_date,
    s.session_topic,
    s.teacher_name
FROM grade g
JOIN class_subject_chapter c
    ON g.grade_id = c.grade_id
JOIN session_details s
    ON c.csc_id = s.csc_id;

-- Query 1 : get details table through chapter --
SELECT 
    g.grade_name,
    c.subject_name,
    c.chapter_name,
    s.session_date,
    s.session_topic,
    s.duration_minutes,
    s.teacher_name
FROM class_subject_chapter c
JOIN session_details s
    ON c.csc_id = s.csc_id
JOIN grade g
    ON c.grade_id = g.grade_id
WHERE c.chapter_name = 'Alphabet and Phonics';

-- Query 2 : show chapters and their specific status count --
SELECT
    c.chapter_name,
    COUNT(s.session_id) AS session_count
FROM class_subject_chapter c
JOIN session_details s
    ON c.csc_id = s.csc_id
GROUP BY c.chapter_name;

-- Query 3 : Count of Chapters per Subject per Class --
SELECT
    g.grade_name,
    c.subject_name,
    COUNT(c.chapter_name) AS chapter_count
FROM class_subject_chapter c
JOIN grade g
    ON c.grade_id = g.grade_id
GROUP BY
    g.grade_name,
    c.subject_name
ORDER BY
    g.grade_name,
    c.subject_name;
    
-- Query 4 : count different statuses per class --
SELECT
    g.grade_name,
    s.status,
    COUNT(*) AS status_count
FROM grade g
JOIN class_subject_chapter c
    ON g.grade_id = c.grade_id
JOIN session_details s
    ON c.csc_id = s.csc_id
GROUP BY
    g.grade_name,
    s.status
ORDER BY
    g.grade_name,
    s.status;
    
-- Query 5 :show statuses within each class and filter classes with more than 5 records--    
SELECT
    g.grade_name,
    s.status,
    COUNT(*) AS status_count
FROM grade g
JOIN class_subject_chapter c
    ON g.grade_id = c.grade_id
JOIN session_details s
    ON c.csc_id = s.csc_id
GROUP BY
    g.grade_name,
    s.status
HAVING
    COUNT(*) > 2
ORDER BY
    g.grade_name,
    s.status;

-- Query 6 : Count only "Cancelled" and "Completed" statuses per chapter --
SELECT
    c.csc_id,
    c.subject_name,
    s.status,
    COUNT(*) AS status_count
FROM class_subject_chapter c
JOIN session_details s
    ON c.csc_id = s.csc_id
WHERE s.status IN ('Cancelled', 'Completed')
GROUP BY
    c.csc_id,
    c.subject_name,
    s.status
ORDER BY
    c.csc_id,
    s.status;

-- Query 7 :  Chapters That Appear in More Than One Class --
SELECT
    c.subject_name,
    COUNT(DISTINCT c.grade_id) AS class_count
FROM class_subject_chapter c
GROUP BY
    c.subject_name
HAVING
    COUNT(DISTINCT c.grade_id) > 1
ORDER BY
    class_count DESC;

-- Query 8 : Get The First Three Sessions for Each Class (Using ROW_NUMBER) --    
SELECT
    grade_name,
    csc_id,
    session_id,
    session_date,
    session_topic
FROM (
    SELECT
        g.grade_name,
        c.csc_id,
        s.session_id,
        s.session_date,
        s.session_topic,
        ROW_NUMBER() OVER (
            PARTITION BY g.grade_id
            ORDER BY s.session_date
        ) AS rn
    FROM grade g
    JOIN class_subject_chapter c
        ON g.grade_id = c.grade_id
    JOIN session_details s
        ON c.csc_id = s.csc_id
) ranked_sessions
WHERE rn <= 3
ORDER BY
    grade_name,
    session_date;

-- Query 9 : Total Duration Per Subject-Chapter --
SELECT
    c.csc_id,
    c.subject_name,
    SUM(s.duration_minutes) AS total_duration_minutes
FROM class_subject_chapter c
JOIN session_details s
    ON c.csc_id = s.csc_id
GROUP BY
    c.csc_id,
    c.subject_name
ORDER BY
    c.subject_name;
