CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    department VARCHAR(255),
    role VARCHAR(255)
);

CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    location VARCHAR(255)
);

CREATE TABLE roles (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    description VARCHAR(255)
);

CREATE TABLE security_policies (
    id INT PRIMARY KEY,
    employee_id INT,
    department_id INT,
    role_id INT,
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (department_id) REFERENCES departments(id),
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

INSERT INTO employees (id, name, department, role) VALUES
    (1, 'John Doe', 'Sales', 'Manager'),
    (2, 'Jane Doe', 'Marketing', 'Executive'),
    (3, 'Bob Smith', 'IT', 'Developer'),
    (4, 'Alice Johnson', 'HR', 'Recruiter'),
    (5, 'Mike Brown', 'Finance', 'Accountant');

INSERT INTO departments (id, name, location) VALUES
    (1, 'Sales', 'New York'),
    (2, 'Marketing', 'Los Angeles'),
    (3, 'IT', 'Chicago'),
    (4, 'HR', 'Houston'),
    (5, 'Finance', 'Seattle');

INSERT INTO roles (id, name, description) VALUES
    (1, 'Manager', 'Department manager'),
    (2, 'Executive', 'Company executive'),
    (3, 'Developer', 'Software developer'),
    (4, 'Recruiter', 'HR recruiter'),
    (5, 'Accountant', 'Financial accountant');

INSERT INTO security_policies (id, employee_id, department_id, role_id) VALUES
    (1, 1, 1, 1),
    (2, 2, 2, 2),
    (3, 3, 3, 3),
    (4, 4, 4, 4),
    (5, 5, 5, 5);

SELECT e.name, d.name AS department, r.name AS role
FROM employees e
JOIN security_policies sp ON e.id = sp.employee_id
JOIN departments d ON sp.department_id = d.id
JOIN roles r ON sp.role_id = r.id
WHERE e.role = 'Manager' AND d.location = 'New York'
UNION
SELECT e.name, d.name AS department, r.name AS role
FROM employees e
JOIN security_policies sp ON e.id = sp.employee_id
JOIN departments d ON sp.department_id = d.id
JOIN roles r ON sp.role_id = r.id
WHERE e.role = 'Executive' AND d.location = 'Los Angeles'
UNION
SELECT e.name, d.name AS department, r.name AS role
FROM employees e
JOIN security_policies sp ON e.id = sp.employee_id
JOIN departments d ON sp.department_id = d.id
JOIN roles r ON sp.role_id = r.id
WHERE e.role = 'Developer' AND d.location = 'Chicago'
UNION
SELECT e.name, d.name AS department, r.name AS role
FROM employees e
JOIN security_policies sp ON e.id = sp.employee_id
JOIN departments d ON sp.department_id = d.id
JOIN roles r ON sp.role_id = r.id
WHERE e.role = 'Recruiter' AND d.location = 'Houston'
UNION
SELECT e.name, d.name AS department, r.name AS role
FROM employees e
JOIN security_policies sp ON e.id = sp.employee_id
JOIN departments d ON sp.department_id = d.id
JOIN roles r ON sp.role_id = r.id
WHERE e.role = 'Accountant' AND d.location = 'Seattle';