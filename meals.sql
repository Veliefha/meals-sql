CREATE DATABASE restaurant
USE restaurant
CREATE TABLE categories(
ID INT IDENTITY(1,1) PRIMARY KEY,
[Name] VARCHAR(100)
);
CREATE TABLE meals(
ID INT IDENTITY(1,1) PRIMARY KEY,
[Name] VARCHAR(100) ,
CategoryID INT NULL FOREIGN KEY REFERENCES categories(ID)

);
INSERT INTO categories([Name]) Values
('Fast Food'),
('Dessert'),
('Salad'),
('Drinks'),
('Seafood');
INSERT INTO meals([Name], CategoryID) VALUES
('burger',1),
('pizza',1),
('nuggets',1),
('tiramisu',2),
('cheesecake',2),
('caesar salad',3),
('sushi',5),
('chefs menu',NULL);
SELECT  m.[Name] AS Meal, c.[Name] AS Category
FROM Meals m
INNER JOIN Categories c
    ON m.CategoryID = c.ID;

SELECT m.[Name] AS Meal, c.[Name] AS Category
FROM Meals m
LEFT JOIN Categories c
    ON m.CategoryID = c.ID;
    SELECT m.[Name] AS Meal, c.[NAME] AS Category
    FROM Meals m
    RIGHT JOIN Categories c
    ON m.CategoryID = c.id;
    SELECT *
FROM Meals
WHERE CategoryID IS NULL;
 SELECT  c.[NAME] AS Category
    FROM Categories c
    LEFT JOIN Meals m 
    ON m.CategoryID = c.id
    WHERE m.ID IS NULL;
    SELECT 
    m.ID AS MealID,
    m.Name AS Meal,
    c.ID AS CategoryID,
    c.Name AS Category
FROM Meals m
FULL OUTER JOIN Categories c
    ON m.CategoryID = c.ID;





