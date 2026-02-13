-- 1. Create the table structure (if it doesn't exist)
IF OBJECT_ID('dbo.SalesData', 'U') IS NOT NULL
DROP TABLE dbo.SalesData;

CREATE TABLE dbo.SalesData (
    OrderDate DATE,
    Region NVARCHAR(50),
    Rep NVARCHAR(50),
    Item NVARCHAR(50),
    Units INT,
    UnitCost DECIMAL(18,2),
    Total DECIMAL(18,2)
)
WITH (
    DISTRIBUTION = ROUND_ROBIN,
    CLUSTERED COLUMNSTORE INDEX
);

-- 2. Load the data using COPY INTO
-- We will use a more robust ROWTERMINATOR and specify an ERROR_FILE for debugging
-- Note: Replace 'stsynapsegwcdev01' if your storage account name changed.
COPY INTO dbo.SalesData
FROM 'https://stsynapsegwcdev01.dfs.core.windows.net/synapsefs/data/sales_data.csv'
WITH (
    FILE_TYPE = 'CSV',
    FIRSTROW = 2,           -- Skip header
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0A', -- Explicit Hex for Line Feed (Unix/Linux standard)
    ENCODING = 'UTF8',
);

-- 3. Verify the load
PRINT 'Total Rows Loaded:';
SELECT COUNT(*) FROM dbo.SalesData;

PRINT 'Sample Data (Top 10):';
SELECT TOP 10 * FROM dbo.SalesData;
