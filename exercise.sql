create database school_management;
use school_management;

create table classes (
    id int auto_increment primary key,
    name varchar(50),
    teacher_name varchar(100),
    room varchar(10)
    );
 
INSERT INTO classes (name, teacher_name, room) VALUES
('Mathematics 101', 'Mr. Smith', 'Room 101'),
('Computer Science', 'Ms. Johnson', 'Lab 2'),
('English Literature', 'Mrs. Davis', 'Room 205');

create table students (
    id int auto_increment primary key,
    name varchar(100),
    email varchar(100),
    phone varchar(15),
class_id int null,
    foreign key (class_id) references classes(id)
    on delete set null
    on update cascade
    );

INSERT INTO students (name, email, phone, class_id) VALUES
('Alex Cruz', 'alex.cruz@email.com', '0917000001', 1),
('Maria Santos', 'maria.santos@email.com', '0917000002', 1),
('John Reyes', 'john.reyes@email.com', '0917000003', 2),
('Angela Lim', 'angela.lim@email.com', '0917000004', 2),
('Kevin Tan', 'kevin.tan@email.com', '0917000005', 3),
('Sophia Lee', 'sophia.lee@email.com', '0917000006', 3),
('Daniel Wong', 'daniel.wong@email.com', '0917000007', 1),
('Ella Garcia', 'ella.garcia@email.com', '0917000008', 2),
('Mark Dela Cruz', 'mark.delacruz@email.com', '0917000009', 3),
('Jenny Flores', 'jenny.flores@email.com', '0917000010', NULL);

SELECT 
    students.id,
    students.name AS student_name,
    students.email,
    students.phone,
    classes.name AS class_name
FROM students
JOIN classes ON students.class_id = classes.id;

SELECT 
    classes.name AS class_name,
    COUNT(students.id) AS number_of_students
FROM classes
LEFT JOIN students ON classes.id = students.class_id
GROUP BY classes.id
ORDER BY classes.id;

create database blog_system;
use blog_system;

create table posts(
    id int auto_increment primary key,
    title varchar(200),
    content text,
    author varchar(100),
    created_at datetime default current_timestamp
);

create table comments(
    id int auto_increment primary key,
    post_id int,
    commenter_name varchar(100),
    content text,
    created_at datetime default current_timestamp,
    foreign key (post_id) references posts(id)
    on delete cascade
    on update cascade
);

INSERT INTO posts (title, content, author) VALUES
('First Post', 'This is the content of the first post.', 'Alice'),
('Second Post', 'This is the content of the second post.', 'Bob'),
('Third Post', 'This is the content of the third post.', 'Charlie');

INSERT INTO comments (content, commenter_name, post_id) VALUES
('Great post!', 'Charlie', 1),
('Thanks for sharing.', 'Dave', 1),
('Interesting read.', 'Eve', 2),
('I learned a lot from this post.', 'Frank', 2),
('Looking forward to more posts like this.', 'Grace', 1),
('Can you provide more details on this topic?', 'Heidi', 2),
('Well written!', 'Ivan', 3),
('I disagree with some points made here.', 'Judy', 3),
('I agree with this post.', 'Kevin', 1),
('This is a very important topic.', 'Linda', 3);

SELECT 
    posts.id,
    posts.title,
    posts.author,
    posts.created_at,
    COUNT(comments.id) AS comment_count
FROM posts
LEFT JOIN comments ON posts.id = comments.post_id
GROUP BY posts.id
ORDER BY posts.created_at DESC;

SELECT 
    comments.id,
    comments.content,
    comments.commenter_name,
    comments.created_at
FROM comments
WHERE comments.post_id = 1
ORDER BY comments.created_at;

SELECT 
    posts.id,
    posts.title,
    posts.author,
    COUNT(comments.id) AS total_comments
FROM posts
LEFT JOIN comments ON posts.id = comments.post_id
GROUP BY posts.id
ORDER BY total_comments DESC
LIMIT 1;

CREATE DATABASE store_chain;
USE store_chain;

CREATE TABLE stores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(200),
    city VARCHAR(50),
    phone VARCHAR(20)
);

CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    position VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE,
    store_id INT,
    FOREIGN KEY (store_id) REFERENCES stores(id)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);

INSERT INTO stores (name, address, city, phone) VALUES
('Main Street Store', '123 Main St', 'New York', '555-0101'),
('Downtown Plaza', '456 Downtown Ave', 'Los Angeles', '555-0102'),
('Riverside Mall', '789 River Rd', 'Chicago', '555-0103');

INSERT INTO employees (name, position, salary, hire_date, store_id) VALUES

('John Smith', 'Manager', 75000.00, '2022-01-15', 1),
('Sarah Johnson', 'Cashier', 35000.00, '2022-03-10', 1),
('Mike Brown', 'Stock Clerk', 32000.00, '2022-05-20', 1),
('Emily Davis', 'Assistant Manager', 55000.00, '2023-02-01', 1),

('David Wilson', 'Manager', 78000.00, '2021-11-05', 2),
('Lisa Anderson', 'Cashier', 36000.00, '2022-04-15', 2),
('Robert Lee', 'Stock Clerk', 33000.00, '2022-08-12', 2),
('Jennifer Taylor', 'Assistant Manager', 58000.00, '2023-01-10', 2),
('Thomas Clark', 'Security Guard', 40000.00, '2022-07-22', 2),

('Karen White', 'Manager', 76000.00, '2022-02-28', 3),
('James Martinez', 'Cashier', 34000.00, '2022-06-18', 3),
('Patricia Garcia', 'Stock Clerk', 31000.00, '2022-09-30', 3),

('Daniel Harris', 'IT Specialist', 65000.00, '2023-03-15', 1);

SELECT 
    stores.name AS store_name,
    stores.city,
    COUNT(employees.id) AS employee_count,
    FORMAT(SUM(employees.salary), 2) AS total_salary
FROM stores
LEFT JOIN employees ON stores.id = employees.store_id
GROUP BY stores.id
ORDER BY total_salary DESC;

SELECT 
    stores.name AS store_name,
    stores.city,
    COUNT(employees.id) AS employee_count
FROM stores
LEFT JOIN employees ON stores.id = employees.store_id
GROUP BY stores.id
ORDER BY employee_count DESC
LIMIT 1;

SELECT 
    s.name AS store_name,
    e.name AS employee_name,
    e.position,
    e.salary
FROM employees e
JOIN stores s ON e.store_id = s.id
WHERE (e.store_id, e.salary) IN (
    SELECT store_id, MAX(salary)
    FROM employees
    GROUP BY store_id
)
ORDER BY s.name;

SELECT 
    position,
    COUNT(*) AS number_of_employees,
    FORMAT(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY position
ORDER BY average_salary DESC;

SELECT 
    stores.name AS store_name,
    stores.city,
    FORMAT(SUM(employees.salary), 2) AS total_salary_cost
FROM stores
JOIN employees ON stores.id = employees.store_id
GROUP BY stores.id
ORDER BY total_salary_cost DESC
LIMIT 1;