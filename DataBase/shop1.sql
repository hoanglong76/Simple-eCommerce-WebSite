-- ===== Safe reset & UTF8MB4 =====
SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
SET SESSION time_zone = '+00:00';
SET NAMES utf8mb4;

-- Tạo DB nếu chưa có
CREATE DATABASE IF NOT EXISTS shop
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE shop;

-- Tắt FK để có thể drop/tạo lại thoải mái
SET FOREIGN_KEY_CHECKS = 0;

-- Xóa bảng cũ nếu còn
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

-- ===== Tables =====

-- 1) USERS
CREATE TABLE users (
  UserID       INT(11) NOT NULL AUTO_INCREMENT COMMENT 'To Identify User',
  Username     VARCHAR(255) NOT NULL COMMENT 'Username To Login',
  Password     VARCHAR(255) NOT NULL COMMENT 'Password To Login',
  Email        VARCHAR(255) NOT NULL,
  FullName     VARCHAR(255) NOT NULL,
  GroupID      INT(11) NOT NULL DEFAULT 0 COMMENT 'Identify User Group',
  TrustStatus  INT(11) NOT NULL DEFAULT 0 COMMENT 'Seller Rank',
  RegStatus    INT(11) NOT NULL DEFAULT 0 COMMENT 'User Approval',
  Date         DATE NOT NULL,
  avatar       VARCHAR(255) NOT NULL,
  PRIMARY KEY (UserID),
  UNIQUE KEY Username (Username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2) CATEGORIES
CREATE TABLE categories (
  ID             INT(11) NOT NULL AUTO_INCREMENT,
  Name           VARCHAR(255) NOT NULL,
  Description    TEXT NOT NULL,
  parent         INT(11) NOT NULL,
  Ordering       INT(11) DEFAULT NULL,
  Visibility     TINYINT(4) NOT NULL DEFAULT 0,
  Allow_Comment  TINYINT(4) NOT NULL DEFAULT 0,
  Allow_Ads      TINYINT(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (ID),
  UNIQUE KEY Name (Name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3) ITEMS (FK -> users, categories)
CREATE TABLE items (
  Item_ID      INT(11) NOT NULL AUTO_INCREMENT,
  Name         VARCHAR(255) NOT NULL,
  Description  TEXT NOT NULL,
  Price        VARCHAR(255) NOT NULL,
  Add_Date     DATE NOT NULL,
  Country_Made VARCHAR(255) NOT NULL,
  Status       VARCHAR(255) NOT NULL,
  Rating       SMALLINT(6) NOT NULL,
  Approve      TINYINT(4) NOT NULL DEFAULT 0,
  Cat_ID       INT(11) NOT NULL,
  Member_ID    INT(11) NOT NULL,
  picture      VARCHAR(255) NOT NULL,
  contact      VARCHAR(255) NOT NULL,
  PRIMARY KEY (Item_ID),
  KEY member_1 (Member_ID),
  KEY cat_1 (Cat_ID),
  CONSTRAINT cat_1    FOREIGN KEY (Cat_ID)    REFERENCES categories(ID)  ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT member_1 FOREIGN KEY (Member_ID) REFERENCES users(UserID)   ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4) COMMENTS (FK -> items, users)
CREATE TABLE comments (
  c_id         INT(11) NOT NULL AUTO_INCREMENT,
  comment      TEXT NOT NULL,
  status       TINYINT(4) NOT NULL,
  comment_date DATE NOT NULL,
  item_id      INT(11) NOT NULL,
  user_id      INT(11) NOT NULL,
  PRIMARY KEY (c_id),
  KEY items_comment (item_id),
  KEY comment_user (user_id),
  CONSTRAINT comment_user  FOREIGN KEY (user_id) REFERENCES users (UserID)  ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT items_comment FOREIGN KEY (item_id) REFERENCES items (Item_ID) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===== Seed data =====
INSERT INTO categories (ID, Name, Description, parent, Ordering, Visibility, Allow_Comment, Allow_Ads) VALUES
(1,'Accessoires','Mobile and PC Accessories',0,1,0,0,0),
(2,'PC Desktop','',0,1,0,0,0),
(3,'PC Portable','',0,1,0,0,0),
(4,'Smartphones','',0,1,0,0,0),
(5,'Others','',0,1,0,0,0);

INSERT INTO users (UserID, Username, Password, Email, FullName, GroupID, TrustStatus, RegStatus, Date, avatar) VALUES
(1,'Admin','7af2d10b73ab7cd8f603937f7697cb5fe432c7ff','Admin@gmail.com','Admin Admin',1,1,1,'2020-08-27','default.png'),
(2,'LMask','e9d155e1e377fed9a68863896a49308449f5b5f9','aymandebzi723@gmail.com','Aymane Debzi',0,0,1,'2020-08-27','7809775163_unnamed.jpg');

INSERT INTO items (Item_ID, Name, Description, Price, Add_Date, Country_Made, Status, Rating, Approve, Cat_ID, Member_ID, picture, contact) VALUES
(1,'Gaming Chair DXRacer','A new gaming chair from DXRacer company, high quality','350','2020-08-28','Maroc','1',0,1,1,2,'9043072703_619sWFsXJ+L._AC_SY879_.jpg',''),
(2,'Keyboard','Keyboard with blue switch RGB','30','2020-08-28','Maroc','1',0,1,1,2,'9132677317_pro-x-keyboard-gallery-1.png',''),
(3,'PC Portable','i7 9th gen, 12GB RAM, dual graphics card Predator, 17" screen','1900','2020-08-28','Maroc','2',0,1,3,2,'1183001430_raw.jpg','0612564852'),
(4,'PC Desktop','PC desktop for gamers','800','2020-08-28','Maroc','2',0,1,2,2,'2118289353_tgf-PC.jpg','0613357700'),
(5,'Houssam Mrabet','ssssssssssssssssssss','15','2020-08-28','Maroc','4',0,1,1,2,'1515871950_l20m01.jpg','0613357700'),
(15,'Midnight Sun','This is not a physical book, it''s an e-version','5','2020-08-28','France','2',0,1,5,2,'8719133711_midnight_sun.jpg','0613774702');

INSERT INTO comments (c_id, comment, status, comment_date, item_id, user_id) VALUES
(1,'I love this keyboard',1,'2020-08-28',2,2),
(9,'This is a good book, thank you',1,'2020-08-28',15,2);

-- Set AUTO_INCREMENT về đúng giá trị tiếp theo
ALTER TABLE categories AUTO_INCREMENT = 6;
ALTER TABLE users      AUTO_INCREMENT = 3;
ALTER TABLE items      AUTO_INCREMENT = 16;
ALTER TABLE comments   AUTO_INCREMENT = 10;

-- Bật lại FK
SET FOREIGN_KEY_CHECKS = 1;
