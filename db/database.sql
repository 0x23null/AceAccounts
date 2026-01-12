CREATE TABLE Categories (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    image VARCHAR(255)
);


CREATE TABLE Users (
    id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role INT DEFAULT 2,
    balance DECIMAL(18, 2) DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE()
);


CREATE TABLE GameAccounts (
    id INT PRIMARY KEY IDENTITY(1,1),
    account_user VARCHAR(100) NOT NULL,
    account_pass VARCHAR(100) NOT NULL,
    price DECIMAL(18, 2) NOT NULL,
    status TINYINT DEFAULT 0,
    rank NVARCHAR(50),
    description NVARCHAR(MAX),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(id)
);


CREATE TABLE Orders (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    account_id INT,
    total_price DECIMAL(18, 2),
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES Users(id),
    FOREIGN KEY (account_id) REFERENCES GameAccounts(id)
);