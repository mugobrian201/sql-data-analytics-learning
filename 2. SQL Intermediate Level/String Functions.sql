   -- CONCAT ()
   -- Show a list of customers' first names together with their LastName in one column
   select FirstName, LastName,
   CONCAT (FirstName, ' ', LastName) as CustomerName
   from Sales.Customers;


   -- LOWER() and UPPER()
   -- Convert the first name to lowercase
    select FirstName, LastName,
   lower (FirstName) as lowercase
   from Sales.Customers;
   -- Convert the first name to uppercase
   select FirstName, LastName,
   upper (FirstName) as uppercase
   from Sales.Customers;


   -- TRIM ()
   -- Find customers whose first name contains leading or trailing spaces
   -- Easier and faster compared to the one below this
   select FirstName
   from Sales.Customers
   where FirstName != TRIM(FirstName); -- If FirstName is not equal to itself after trimming
   -- How to know there are trims? Check the length
   select 
   FirstName,
   LEN (FirstName)  len_name,
   LEN (TRIM(FirstName)) len_trim_name
   from Sales.Customers;  -- No white spaces (No need to trim)

   -- REPLACE ()
   -- Example
   SELECT
   '22-07-2003' as BirthDate,
   REPLACE ('22-07-2003', '-', '/') as NewBirthDate;
   -- You can also leave it blank to remove the character, ie ' '

   -- Can also use REPLACE() to change file extence from txt to csv
   select 
   'report.txt' OldFilename,
   replace ('report.txt', '.txt', '.csv') as NewFilename;


   -- LEN() - applied on any datatype
   select 
   FirstName,
   len (FirstName) as NameLength
   from Sales.Customers;

   -- LEFT () and RIGHT ()
   select
   FirstName,
   Left (FirstName, 2) as FirstTwoCharacters,
   Right (FirstName, 2) as LastTwoCharacters
   from Sales.Customers;

   -- Substring()
   -- Substring (value, start, length)
   -- Instead of specifying the length, use len()
   -- Retrieve a list of customers' first names after removing the first character
   select 
   FirstName,
   SUBSTRING (FirstName, 2, len(FirstName)) as NameExtraction
   from Sales.Customers;


