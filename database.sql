-- Таблица "Отделы"
CREATE TABLE Departments (
    id_department INT IDENTITY(1,1) PRIMARY KEY,
    department_name NVARCHAR(100) NOT NULL,
    manager NVARCHAR(100),
    phone NVARCHAR(20)
);

-- Таблица "Должности"
CREATE TABLE Positions (
    id_position INT IDENTITY(1,1) PRIMARY KEY,
    position_name NVARCHAR(100) NOT NULL,
    salary DECIMAL(10,2)
);

-- Таблица "Сотрудники"
CREATE TABLE Employees (
    id_employee INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    position NVARCHAR(100) NOT NULL,
    department NVARCHAR(100) NOT NULL,
    phone NVARCHAR(20),
    email NVARCHAR(100),
    hire_date DATE DEFAULT GETDATE()
);

-- Даннные
INSERT INTO Departments (department_name, manager, phone) VALUES 
('IT-отдел', 'Иванов И.И.', '+79001234567'),
('Бухгалтерия', 'Петрова А.С.', '+79007654321'),
('Отдел продаж', 'Сидоров П.В.', '+79111112233');

INSERT INTO Positions (position_name, salary) VALUES 
('Программист', 80000),
('Бухгалтер', 60000),
('Менеджер по продажам', 50000),
('Директор', 150000);

INSERT INTO Employees (full_name, position, department, phone, email) VALUES 
('Иванов Иван Иванович', 'Программист', 'IT-отдел', '+79001112233', 'ivanov@company.ru'),
('Петрова Анна Сергеевна', 'Бухгалтер', 'Бухгалтерия', '+79004445566', 'petrova@company.ru'),
('Сидоров Пётр Васильевич', 'Менеджер', 'Отдел продаж', '+79007778899', 'sidorov@company.ru');

-- Проверка
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT * FROM Positions;