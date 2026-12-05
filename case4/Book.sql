-- 1. Проверяем, существует ли база данных.
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'LibraryDB')
BEGIN
    CREATE DATABASE LibraryDB;
END
GO


USE LibraryDB;
GO

-- 2. Проверяем, существует ли таблица Books. 
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'dbo.Books') AND type in (N'U'))
BEGIN
    CREATE TABLE Books
    (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Title NVARCHAR(200) NOT NULL,
        Author NVARCHAR(100) NOT NULL,
        YearPublish INT NOT NULL
    );
END
GO

-- 3. Добавляем данные, только если таблица пуста (дабы не было дублей)
USE LibraryDB;
GO


IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Война и мир')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Война и мир', 'Л.Н. Толстой', 1869);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Преступление и наказание')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Преступление и наказание', 'Ф.М. Достоевский', 1866);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Мастер и Маргарита')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Мастер и Маргарита', 'М.А. Булгаков', 1967);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Анна Каренина')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Анна Каренина', 'Л.Н. Толстой', 1877);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Тихий Дон')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Тихий Дон', 'М.А. Шолохов', 1940);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Собачье сердце')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Собачье сердце', 'М.А. Булгаков', 1925);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Евгений Онегин')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Евгений Онегин', 'А.С. Пушкин', 1833);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Мёртвые души')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Мёртвые души', 'Н.В. Гоголь', 1842);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Отцы и дети')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Отцы и дети', 'И.С. Тургенев', 1862);

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title = 'Герой нашего времени')
    INSERT INTO Books (Title, Author, YearPublish) VALUES ('Герой нашего времени', 'М.Ю. Лермонтов', 1840);
GO