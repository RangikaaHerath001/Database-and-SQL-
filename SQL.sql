-- 1: Customer Name and Branch

SELECT
    Name,
    Branch
FROM
    Customers;

-- 2: Customers with Low Credit Balance
SELECT
    CustomerID
FROM
    Customers
WHERE
    CreditBalance < 60000;

-- 3: Total and Average Credit Balance by Branch
SELECT
    Branch,
    SUM(CreditBalance) AS TotalCreditBalance,
    AVG(CreditBalance) AS AverageCreditBalance
FROM
    Customers
GROUP BY
    Branch;

-- 4: Customer Details and Order Details
SELECT
    C.Name,
    O.OrderID,
    O.Category,
    O.Amount
FROM
    Customers AS C
JOIN
    Orders AS O ON C.CustomerID = O.CustomerID;

-- 5: Duplicate Customer Names
SELECT
    Name,
    COUNT(Name) AS DuplicateCount
FROM
    Customers
GROUP BY
    Name
HAVING
    COUNT(Name) > 1;

-- 6: Customers Above Branch Average Credit Balance
SELECT
    C.Name
FROM
    Customers AS C
JOIN
    (
        SELECT
            Branch,
            AVG(CreditBalance) AS AvgBranchCreditBalance
        FROM
            Customers
        GROUP BY
            Branch
    ) AS A ON C.Branch = A.Branch
WHERE
    C.CreditBalance > A.AvgBranchCreditBalance;