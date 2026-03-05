-- —оздание базы данных
CREATE DATABASE AutoImport;
GO

USE AutoImport;
GO

-- 1. “аблица страны
CREATE TABLE страны (
    код_страны INT PRIMARY KEY,
    страна NVARCHAR(50) NOT NULL,
    код NVARCHAR(10)
);

-- 2. “аблица тип_кузова
CREATE TABLE тип_кузова (
    код_типа INT PRIMARY KEY,
    тип_кузова NVARCHAR(50) NOT NULL
);

-- 3. “аблица статус_заказа
CREATE TABLE статус_заказа (
    код_статуса INT PRIMARY KEY,
    статус NVARCHAR(50) NOT NULL
);

-- 4. “аблица города
CREATE TABLE города (
    код_города INT PRIMARY KEY,
    город NVARCHAR(50) NOT NULL,
    область NVARCHAR(50)
);

-- 5. “аблица производитель
CREATE TABLE производитель (
    код_производител€ INT PRIMARY KEY,
    производитель NVARCHAR(100) NOT NULL,
    код_страны INT FOREIGN KEY REFERENCES страны(код_страны)
);

-- 6. “аблица марки_авто
CREATE TABLE марки_авто (
    код_марки INT PRIMARY KEY,
    марка NVARCHAR(50) NOT NULL,
    код_страны INT FOREIGN KEY REFERENCES страны(код_страны)
);

-- 7. “аблица автосалон
CREATE TABLE автосалон (
    код_салона INT PRIMARY KEY,
    название NVARCHAR(100) NOT NULL,
    адрес NVARCHAR(200),
    телефон NVARCHAR(20),
    код_города INT FOREIGN KEY REFERENCES города(код_города)
);

-- 8. “аблица улица
CREATE TABLE улица (
    код_улицы INT PRIMARY KEY,
    улица NVARCHAR(100) NOT NULL,
    код_города INT FOREIGN KEY REFERENCES города(код_города)
);

-- 9. “аблица модели_авто
CREATE TABLE модели_авто (
    код_модели INT PRIMARY KEY,
    модель NVARCHAR(100) NOT NULL,
    код_марки INT FOREIGN KEY REFERENCES марки_авто(код_марки),
    код_типа INT FOREIGN KEY REFERENCES тип_кузова(код_типа)
);

-- 10. “аблица поставщик
CREATE TABLE поставщик (
    код_поставщика INT PRIMARY KEY,
    поставщик NVARCHAR(100) NOT NULL,
    код_производител€ INT FOREIGN KEY REFERENCES производитель(код_производител€),
    телефон NVARCHAR(20)
);

-- 11. “аблица клиенты
CREATE TABLE клиенты (
    код_клиента INT PRIMARY KEY,
    фамили€ NVARCHAR(50),
    им€ NVARCHAR(50),
    отчество NVARCHAR(50),
    телефон NVARCHAR(20),
    email NVARCHAR(100)
);

-- 12. “аблица заказы
CREATE TABLE заказы (
    код_заказа INT PRIMARY KEY,
    дата DATE,
    код_клиента INT FOREIGN KEY REFERENCES клиенты(код_клиента),
    код_салона INT FOREIGN KEY REFERENCES автосалон(код_салона),
    описание NVARCHAR(200),
    цена DECIMAL(10,2),
    код_статуса INT FOREIGN KEY REFERENCES статус_заказа(код_статуса)
);