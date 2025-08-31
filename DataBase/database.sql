-- Xoá database cũ (nếu có)
DROP DATABASE IF EXISTS shop;
CREATE DATABASE shop
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE shop;

-- Bảng Users
CREATE TABLE users (
  UserID INT AUTO_INCREMENT PRIMARY KEY,
  Username VARCHAR(50) NOT NULL UNIQUE,
  Password VARCHAR(255) NOT NULL,
  Email VARCHAR(100),
  RegStatus TINYINT(1) DEFAULT 0,
  Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Thêm user mẫu
INSERT INTO users (Username, Password, Email, RegStatus) VALUES
('Admin', SHA1('123'), 'admin@example.com', 1),
('Seller', SHA1('123'), 'seller@example.com', 1);

-- Bảng Categories
CREATE TABLE categories (
  ID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Description TEXT,
  Ordering INT,
  Visibility TINYINT(1) DEFAULT 0,
  Allow_Comment TINYINT(1) DEFAULT 0,
  Allow_Ads TINYINT(1) DEFAULT 0
) ENGINE=InnoDB;

-- Dữ liệu mẫu cho categories
INSERT INTO categories (Name, Description) VALUES
('Điện thoại', 'Các dòng điện thoại'),
('Laptop', 'Máy tính xách tay'),
('Phụ kiện', 'Phụ kiện điện tử');

-- Bảng Items (sản phẩm)
CREATE TABLE items (
  Item_ID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(200) NOT NULL,
  Description TEXT,
  Price DECIMAL(10,2) NOT NULL,
  Add_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  Cat_ID INT NOT NULL,
  Member_ID INT NOT NULL,
  FOREIGN KEY (Cat_ID) REFERENCES categories(ID) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (Member_ID) REFERENCES users(UserID) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Sản phẩm mẫu
INSERT INTO items (Name, Description, Price, Cat_ID, Member_ID) VALUES
('iPhone 14 Pro', 'Điện thoại Apple mới nhất', 29990000, 1, 2),
('MacBook Air M2', 'Laptop Apple chip M2', 32990000, 2, 2),
('Tai nghe Bluetooth', 'Phụ kiện âm thanh không dây', 990000, 3, 2);

-- Bảng Comments
CREATE TABLE comments (
  C_ID INT AUTO_INCREMENT PRIMARY KEY,
  Comment TEXT NOT NULL,
  Status TINYINT(1) DEFAULT 0,
  Comment_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  Item_ID INT NOT NULL,
  User_ID INT NOT NULL,
  FOREIGN KEY (Item_ID) REFERENCES items(Item_ID) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (User_ID) REFERENCES users(UserID) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Bình luận mẫu
INSERT INTO comments (Comment, Status, Item_ID, User_ID) VALUES
('Sản phẩm rất tốt!', 1, 1, 1),
('Giá hơi cao nhưng đáng tiền.', 1, 2, 1);
