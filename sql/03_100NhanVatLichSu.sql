-- init_db.sql
DROP DATABASE IF EXISTS FACE_RECOGNITION1;
CREATE DATABASE FACE_RECOGNITION1;
USE FACE_RECOGNITION1;

-- =========================
-- Bảng Operator
-- =========================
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

-- =========================
-- Bảng HistoricalFigures (100 nhân vật lịch sử)
-- =========================
CREATE TABLE HistoricalFigures (
    hf_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    image_path VARCHAR(255) NOT NULL
);

-- =========================
-- Thêm mẫu Operator
-- =========================
INSERT INTO Operator (name, birth_date, hometown, job, address)
VALUES
('Nguyen Van A', '2000-01-01', 'Hà Nội', 'Kỹ sư AI', 'Quận 1, TP.HCM'),
('Tran Thi B', '2000-02-02', 'Đà Nẵng', 'Kỹ sư AI', 'Quận 3, TP.HCM'),
('Le Van C', '2000-03-03', 'Cần Thơ', 'Kỹ sư AI', 'Quận 5, TP.HCM'),
('Pham Thi D', '2000-04-04', 'Huế', 'Kỹ sư AI', 'Quận 7, TP.HCM'),
('Hoang Van E', '2000-05-05', 'Hải Phòng', 'Kỹ sư AI', 'Quận 10, TP.HCM');

INSERT INTO OperatorImages (op_id, image_path) VALUES
(1, 'faces/person1.jpg'),
(2, 'faces/person2.jpg'),
(3, 'faces/person3.jpg'),
(4, 'faces/person4.jpg'),
(5, 'faces/person5.jpg');

-- =========================
-- Thêm 100 nhân vật lịch sử
-- =========================
INSERT INTO HistoricalFigures (name, image_path) VALUES
('Napoleon Bonaparte', 'https://upload.wikimedia.org/wikipedia/commons/5/50/Napoleon_Bonaparte.png'),
('Albert Einstein', 'https://upload.wikimedia.org/wikipedia/commons/d/d3/Albert_Einstein_Head.jpg'),
('Mahatma Gandhi', 'https://upload.wikimedia.org/wikipedia/commons/5/56/Mahatma_Gandhi%2C_portrait%2C_circa_1931.jpg'),
('Martin Luther King Jr.', 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Martin_Luther_King_Jr._1964.jpg'),
('Abraham Lincoln', 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Abraham_Lincoln_November_1863.jpg'),
('William Shakespeare', 'https://upload.wikimedia.org/wikipedia/commons/a/a0/Shakespeare.jpg'),
('Leonardo da Vinci', 'https://upload.wikimedia.org/wikipedia/commons/6/6a/Leonardo_self.jpg'),
('Isaac Newton', 'https://upload.wikimedia.org/wikipedia/commons/a/a0/Sir_Isaac_Newton_by_Sir_Godfrey_Kneller%2C_Bt.jpg'),
('Charles Darwin', 'https://upload.wikimedia.org/wikipedia/commons/8/8b/Charles_Darwin_by_Julia_Margaret_Cameron_2.jpg'),
('Nikola Tesla', 'https://upload.wikimedia.org/wikipedia/commons/e/e3/N.Tesla.JPG'),
('Marie Curie', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Marie_Curie_c1920.jpg'),
('Johannes Gutenberg', 'https://upload.wikimedia.org/wikipedia/commons/4/4f/Gutenberg.jpg'),
('Alexander the Great', 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Alexander_the_Great.jpg'),
('Cleopatra VII', 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Cleopatra_VII.jpg'),
('Julius Caesar', 'https://upload.wikimedia.org/wikipedia/commons/1/1e/Julius_Caesar_Bust.jpg'),
('Queen Victoria', 'https://upload.wikimedia.org/wikipedia/commons/3/3f/Queen_Victoria_by_Bassano.jpg'),
('Winston Churchill', 'https://upload.wikimedia.org/wikipedia/commons/a/a0/Sir_Winston_Churchill.jpg'),
('George Washington', 'https://upload.wikimedia.org/wikipedia/commons/5/5e/George_Washington.jpg'),
('Thomas Edison', 'https://upload.wikimedia.org/wikipedia/commons/a/a2/Thomas_Edison2.jpg'),
('Henry Ford', 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Henry_Ford_1919.jpg'),
('Sigmund Freud', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Sigmund_Freud%2C_by_Max_Wiener%2C_1921.jpg'),
('Pablo Picasso', 'https://upload.wikimedia.org/wikipedia/commons/9/96/Pablo_Picasso_1937.jpg'),
('Vincent van Gogh', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Vincent_van_Gogh_-_Self-Portrait_-_Google_Art_Project.jpg'),
('Ludwig van Beethoven', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Ludwig_van_Beethoven_by_Joseph_Karl_Stieler%2C_1820.jpg'),
('Wolfgang Amadeus Mozart', 'https://upload.wikimedia.org/wikipedia/commons/6/6f/Wolfgang_Amadeus_Mozart.jpg'),
('Johann Sebastian Bach', 'https://upload.wikimedia.org/wikipedia/commons/6/6f/Johann_Sebastian_Bach.jpg'),
('Frida Kahlo', 'https://upload.wikimedia.org/wikipedia/commons/7/7a/Frida_Kahlo%2C_by_Guillermo_Kahlo.jpg'),
('Salvador Dalí', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Salvador_Dal%C3%AD_1939.jpg'),
('Andy Warhol', 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Andy_Warhol_1968.jpg'),
('Claude Monet', 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Claude_Monet_1899.jpg'),
('Edgar Allan Poe', 'https://upload.wikimedia.org/wikipedia/commons/5/5e/Edgar_Allan_Poe_by_Sarah_Anne_Lloyd.jpg'),
('Mark Twain', 'https://upload.wikimedia.org/wikipedia/commons/5/5f/Mark_Twain_by_Alfred_Thompson_Bricher.jpg'),
('Homer', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Homer_Louvre_Ma399_n4.jpg'),
('Aristotle', 'https://upload.wikimedia.org/wikipedia/commons/9/9f/Aristotle_Marble_Altemps_Inv8575.jpg'),
('Plato', 'https://upload.wikimedia.org/wikipedia/commons/6/6f/Plato_Silanion_Inv8574.jpg'),
('Socrates', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Socrates_Louvre.jpg'),
('Confucius', 'https://upload.wikimedia.org/wikipedia/commons/3/3b/Confucius.jpg'),
('Laozi', 'https://upload.wikimedia.org/wikipedia/commons/5/5e/Laozi.jpg'),
('Sun Tzu', 'https://upload.wikimedia.org/wikipedia/commons/0/0e/Sun_Tzu.jpg'),
('Genghis Khan', 'https://upload.wikimedia.org/wikipedia/commons/0/0e/Genghis_Khan.jpg'),
('Kublai Khan', 'https://upload.wikimedia.org/wikipedia/commons/5/5f/Kublai_Khan.jpg'),
('Marco Polo', 'https://upload.wikimedia.org/wikipedia/commons/6/6f/Marco_Polo.jpg'),
('Christopher Columbus', 'https://upload.wikimedia.org/wikipedia/commons/2/2e/Christopher_Columbus.jpg'),
('Ferdinand Magellan', 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Ferdinand_Magellan.jpg'),
('Vasco da Gama', 'https://upload.wikimedia.org/wikipedia/commons/4/4b/Vasco_da_Gama.jpg'),
('Hernán Cortés', 'https://upload.wikimedia.org/wikipedia/commons/0/0e/Hern%C3%A1n_Cort%C3%A9s.jpg'),
('Francisco Pizarro', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Francisco_Pizarro.jpg'),
('Queen Elizabeth I', 'https://upload.wikimedia.org/wikipedia/commons/4/47/Elizabeth_I_Rainbow_Portrait.jpg'),
('Queen Elizabeth II', 'https://upload.wikimedia.org/wikipedia/commons/4/4f/Queen_Elizabeth_II_1953.jpg'),
('King Henry VIII', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Henry_VIII_of_England.jpg'),
('King Louis XIV', 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Louis_XIV_of_France.jpg'),
('King George III', 'https://upload.wikimedia.org/wikipedia/commons/3/3d/King_George_III.jpg'),
('King Richard III', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Richard_III_of_England.jpg'),
('King Charles I', 'https://upload.wikimedia.org/wikipedia/commons/7/7e/Charles_I_of_England.jpg'),
('King Charles II', 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Charles_II_of_England.jpg'),
('King James VI and I', 'https://upload.wikimedia.org/wikipedia/commons/4/4d/James_VI_and_I.jpg'),
('King Edward VIII', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Edward_VIII_of_the_United_Kingdom.jpg'),
('King George VI', 'https://upload.wikimedia.org/wikipedia/commons/3/3d/George_VI_of_the_United_Kingdom.jpg'),
('Queen Mary I', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Mary_I_of_England.jpg'),
('Queen Mary II', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Mary_II_of_England.jpg'),
('Queen Anne', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Anne_of_Great_Britain.jpg'),
('King William III', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/William_III_of_England.jpg'),
('King William IV', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/William_IV_of_the_United_Kingdom.jpg'),
('King George I', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/George_I_of_Great_Britain.jpg'),
('King George II', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/George_II_of_Great_Britain.jpg'),
('King George III', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/George_III_of_the_United_Kingdom.jpg'),
('King George IV', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/George_IV_of_the_United_Kingdom.jpg'),
('King George V', 'https://upload.wikimedia.org/wikipedia/commons/4/4e/George_V_of_the_United_Kingdom.jpg'),
('Abu Bakr', 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Abu_Bakr_Siddiq.jpg'),
('Saladin', 'https://upload.wikimedia.org/wikipedia/commons/8/8b/Saladin.jpg'),
('Ataturk', 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Mustafa_Kemal_Atatürk_1930.jpg'),
('Simon Bolivar', 'https://upload.wikimedia.org/wikipedia/commons/d/d1/Simon_Bolivar_1812.jpg'),
('Che Guevara', 'https://upload.wikimedia.org/wikipedia/commons/0/0b/CheHigh.jpg'),
('Ho Chi Minh', 'https://upload.wikimedia.org/wikipedia/commons/0/0b/Ho_Chi_Minh_1946.jpg'),
('Vladimir Lenin', 'https://upload.wikimedia.org/wikipedia/commons/3/36/Vladimir_Lenin_-_1918.jpg'),
('Joseph Stalin', 'https://upload.wikimedia.org/wikipedia/commons/7/7e/Joseph_Stalin_portrait.jpg'),
('Mao Zedong', 'https://upload.wikimedia.org/wikipedia/commons/0/0d/Mao_Zedong_portrait.jpg'),
('Sun Yat-sen', 'https://upload.wikimedia.org/wikipedia/commons/8/85/Sun_Yat-sen_portrait.jpg'),
('Fidel Castro', 'https://upload.wikimedia.org/wikipedia/commons/1/19/Fidel_Castro.jpg'),
('Cheops', 'https://upload.wikimedia.org/wikipedia/commons/9/9c/Khufu_Cheops.jpg'),
('Tutankhamun', 'https://upload.wikimedia.org/wikipedia/commons/2/2f/Tutankhamun.jpg'),
('Ramses II', 'https://upload.wikimedia.org/wikipedia/commons/7/7f/Ramses_II.jpg'),
('Cleisthenes', 'https://upload.wikimedia.org/wikipedia/commons/7/79/Cleisthenes.jpg'),
('Pericles', 'https://upload.wikimedia.org/wikipedia/commons/4/44/Pericles_Pio-Clementino_Inv267.jpg'),
('Alexander Hamilton', 'https://upload.wikimedia.org/wikipedia/commons/1/1d/Alexander_Hamilton_portrait.jpg'),
('Thomas Jefferson', 'https://upload.wikimedia.org/wikipedia/commons/1/1e/Thomas_Jefferson_1805.jpg'),
('John Adams', 'https://upload.wikimedia.org/wikipedia/commons/8/86/John_Adams_1772.jpg'),
('James Madison', 'https://upload.wikimedia.org/wikipedia/commons/1/15/James_Madison_White_House_portrait_1816.jpg'),
('James Monroe', 'https://upload.wikimedia.org/wikipedia/commons/3/3e/James_Monroe_White_House_portrait.jpg'),
('Andrew Jackson', 'https://upload.wikimedia.org/wikipedia/commons/4/44/Andrew_Jackson.jpg'),
('Theodore Roosevelt', 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Theodore_Roosevelt_portrait.jpg'),
('Abraham Lincoln', 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Abraham_Lincoln_November_1863.jpg'),
('Woodrow Wilson', 'https://upload.wikimedia.org/wikipedia/commons/0/0f/Woodrow_Wilson-HQ.jpg'),
('Franklin D. Roosevelt', 'https://upload.wikimedia.org/wikipedia/commons/d/d7/FDR_1944_Color_Portrait.jpg'),
('John F. Kennedy', 'https://upload.wikimedia.org/wikipedia/commons/1/17/John_F._Kennedy,_White_House_photo_portrait.jpg'),
('Richard Nixon', 'https://upload.wikimedia.org/wikipedia/commons/2/2e/Richard_Nixon_portrait.jpg'),
('Ronald Reagan', 'https://upload.wikimedia.org/wikipedia/commons/4/4b/Ronald_Reagan_presidential_portrait.jpg'),
('Barack Obama', 'https://upload.wikimedia.org/wikipedia/commons/8/8d/President_Barack_Obama.jpg');


