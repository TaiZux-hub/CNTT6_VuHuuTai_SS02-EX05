-- Số dư âm
-- Nạp/rút sai logic → Balance < 0
-- Một khách có nhiều ví
-- Tạo nhiều bản ghi ví cho cùng CustomerID
-- Giao dịch số tiền âm / = 0
-- Amount <= 0 → sai nghiệp vụ
-- Giao dịch không rõ loại
-- Nhập sai Type (ví dụ: “abc”)
-- Giao dịch không có trạng thái
-- Không biết thành công hay thất bại

CREATE DATABASE wallet_system;
USE wallet_system;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE WALLETS (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL UNIQUE,
    Balance DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (Balance >= 0),

    FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID)
);

CREATE TABLE TRANSACTIONS (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    WalletID INT NOT NULL,
    Type VARCHAR(20) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) DEFAULT 'PENDING',

    FOREIGN KEY (WalletID) REFERENCES WALLETS(WalletID),

    CHECK (Type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    CHECK (Status IN ('PENDING', 'SUCCESS', 'FAILED'))
);