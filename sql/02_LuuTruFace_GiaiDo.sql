-- init_db.sql
DROP DATABASE IF EXISTS FACE_RECOGNITION1;
CREATE DATABASE FACE_RECOGNITION1;
USE FACE_RECOGNITION1;

CREATE TABLE Operator (
    op_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birth_date DATE,
    hometown VARCHAR(150),
    job VARCHAR(100),
    address VARCHAR(200),
    score INT DEFAULT 0,
    plays INT DEFAULT 0
);

CREATE TABLE OperatorImages (
    img_id INT AUTO_INCREMENT PRIMARY KEY,
    op_id INT,
    image_path VARCHAR(255),
    FOREIGN KEY (op_id) REFERENCES Operator(op_id) ON DELETE CASCADE
);

CREATE TABLE FaceLog (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    op_id INT,
    detected_time DATETIME NOT NULL,
    confidence FLOAT,
    FOREIGN KEY (op_id) REFERENCES Operator(op_id) ON DELETE SET NULL ON UPDATE CASCADE
);

-- Thêm mẫu (CHỈ LÀ MẪU — sửa image_path cho đúng hệ thống của bạn)
INSERT INTO Operator (name, birth_date, hometown, job, address)
VALUES
('Nguyen Van A', '2000-01-01', 'Hà Nội', 'Kỹ sư AI', 'Quận 1, TP.HCM'),
('Tran Thi B', '2000-02-02', 'Đà Nẵng', 'Kỹ sư AI', 'Quận 3, TP.HCM'),
('Le Van C', '2000-03-03', 'Cần Thơ', 'Kỹ sư AI', 'Quận 5, TP.HCM'),
('Pham Thi D', '2000-04-04', 'Huế', 'Kỹ sư AI', 'Quận 7, TP.HCM'),
('Hoang Van E', '2000-05-05', 'Hải Phòng', 'Kỹ sư AI', 'Quận 10, TP.HCM');

-- Sửa đường dẫn dưới đây chính xác cho máy bạn. Dùng / thay vì \ để tránh escape problems.
INSERT INTO OperatorImages (op_id, image_path) VALUES
(1, 'faces/person1.jpg'),
(2, 'faces/person2.jpg'),
(3, 'faces/person3.jpg'),
(4, 'faces/person4.jpg'),
(5, 'faces/person5.jpg');
