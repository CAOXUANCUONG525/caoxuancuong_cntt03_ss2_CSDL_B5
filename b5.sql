
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE WALLETS (
    WalletID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL UNIQUE,
    Balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    CONSTRAINT CHK_Wallet_Balance CHECK (Balance >= 0),
    CONSTRAINT FK_Wallet_Customer FOREIGN KEY (CustomerID)
        REFERENCES CUSTOMERS(CustomerID)
);

CREATE TABLE TRANSACTIONS (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    WalletID INT NOT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(15,2) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT CHK_Transaction_Amount CHECK (Amount > 0),

    CONSTRAINT CHK_Transaction_Type CHECK (
        TransactionType IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')
    ),

    CONSTRAINT CHK_Transaction_Status CHECK (
        Status IN ('PENDING', 'SUCCESS', 'FAILED')
    ),

    CONSTRAINT FK_Transaction_Wallet FOREIGN KEY (WalletID)
        REFERENCES WALLETS(WalletID)
);

