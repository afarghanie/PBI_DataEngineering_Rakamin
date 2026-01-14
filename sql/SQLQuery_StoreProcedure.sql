-- Store Procedure For Daily_Transaction
GO
CREATE PROCEDURE Daily_Transaction
    @StartDate Date,
    @EndDate Date
AS
BEGIN
    SELECT 
        TransactionDate as [Date],
        COUNT(TransactionID) AS TotalTransaction,
        SUM(Amount) AS TotalAmount
    FROM FactTransaction
    WHERE TransactionDate BETWEEN @StartDate AND @EndDate
    GROUP BY TransactionDate
    ORDER BY TransactionDate
END;

EXEC Daily_Transaction '2022-01-01' , '2022-12-12';

DROP PROCEDURE IF EXISTS BalancePerCustomer;
GO

-- Store Procedure For BalancePerCustomer
GO
CREATE PROCEDURE BalancePerCustomer
    @name VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        c.CustomerName,
        a.AccountType,
        a.Balance,
        a.Balance
        + ISNULL(
            SUM(
                CASE
                    WHEN t.TransactionType = 'Deposit' THEN t.Amount
                    ELSE -t.Amount
                END
            ), 0
        ) AS CurrentBalance
    FROM DimCustomer c
    JOIN DimAccount a
        ON c.CustomerID = a.CustomerID
    LEFT JOIN FactTransaction t
        ON a.AccountID = t.AccountID
    WHERE c.CustomerName = @name
    GROUP BY
        c.CustomerName,
        a.AccountType,
        a.Balance;
END
GO

EXEC BalancePerCustomer 'Bobi Rinaldo';