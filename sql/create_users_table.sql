DROP DATABASE IF EXISTS telegram;
CREATE SCHEMA telegram;
USE telegram;

CREATE TABLE users(
	id bigint UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
	firstname varchar(100),
	lastname varchar(100),
	login varchar(100) UNIQUE,
	email varchar(100) UNIQUE,
	password_hash varchar(256),
	phone_num bigint UNSIGNED UNIQUE,
	INDEX idx_users_username(firstname, lastname)
);

CREATE TABLE user_settings(
	user_id bigint UNSIGNED NOT NULL,
	is_premium bit,
	LANGUAGE enum('russian', 'english', 'french', 'german', 'italian', 'serbian'),
	color_scheme enum('dark', 'bright'),
	status varchar(70),
	notifications json,
	sounds json,
	created_at datetime DEFAULT now()
);

ALTER TABLE user_settings ADD CONSTRAINT fk_user_settings_id
FOREIGN KEY (user_id) REFERENCES users(id);

CREATE TABLE messages(
	id SERIAL,
	sender_id bigint UNSIGNED NOT NULL,
	receiver_id bigint UNSIGNED NOT NULL,
	media_type enum('text', 'image', 'video', 'audio'),
	body text,
	filename varchar(100),
	created_at datetime DEFAULT now(),
	
	FOREIGN KEY (sender_id) REFERENCES users(id),
	FOREIGN KEY (receiver_id) REFERENCES users(id)

	
	
	
);

