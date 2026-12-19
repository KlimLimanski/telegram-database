USE telegram;
DROP TABLE IF EXISTS users;
CREATE TABLE users(
	id bigint UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
	firstname varchar(100),
	lastname varchar(100),
	login varchar(100) UNIQUE,
	email varchar(100) UNIQUE,
	password_hash varchar(256),
	phone_num bigint UNSIGNED UNIQUE,
	
	INDEX (firstname, lastname)
)



