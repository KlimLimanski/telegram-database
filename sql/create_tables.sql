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
	`language` enum('russian', 'english', 'french', 'german', 'italian', 'serbian'),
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
	reply_to_id bigint UNSIGNED NULL,
	media_type enum('text', 'image', 'video', 'audio'),
	# media_type_id BIGINT UNSIGNED NOT NULL
	body text,
    # file BLOB
	filename varchar(100),
	created_at datetime DEFAULT now(),
	
	FOREIGN KEY (reply_to_id) REFERENCES messages(id),
	FOREIGN KEY (sender_id) REFERENCES users(id),
	FOREIGN KEY (receiver_id) REFERENCES users(id)
);

ALTER TABLE user_settings ADD PRIMARY KEY (user_id);

CREATE TABLE `groups`(
	id SERIAL,
	title varchar(50),
	icon varchar(70),
	invite_link varchar(70),
	settings JSON,
	owner_user_id bigint UNSIGNED NOT NULL,
	is_private bit,
	created_at datetime DEFAULT NOW(),

	FOREIGN KEY (owner_user_id) REFERENCES users(id)
);

CREATE TABLE group_members(
	id SERIAL,
	group_id bigint UNSIGNED NOT NULL,
	user_id bigint UNSIGNED NOT NULL,
	created_at datetime DEFAULT NOW(),
	
	FOREIGN KEY (user_id) REFERENCES users(id),
	FOREIGN KEY (group_id) REFERENCES `groups`(id)
);

CREATE TABLE group_messages(
	id SERIAL,
	group_id bigint UNSIGNED NOT NULL,
	sender_id bigint UNSIGNED NOT NULL,
	reply_to_id bigint UNSIGNED NOT NULL,
	media_type enum('text', 'image', 'video', 'audio'),
	body text,
	filename varchar(100) NULL,
	created_at datetime DEFAULT NOW(),
	
	FOREIGN KEY (sender_id) REFERENCES users(id),
	FOREIGN KEY (group_id) REFERENCES `groups`(id),
	FOREIGN KEY (reply_to_id) REFERENCES `group_messages`(id)
);

CREATE TABLE channels(
	id SERIAL,
	title varchar(50),
	icon varchar(70),
	invite_link varchar(70),
	settings JSON,
	owner_user_id bigint UNSIGNED NOT NULL,
	is_private bit,
	created_at datetime DEFAULT now(),
	
	FOREIGN KEY (owner_user_id) REFERENCES users(id)
);

CREATE TABLE channels_subscribers(
	channel_id bigint UNSIGNED NOT NULL,
	status enum('requested', 'joined', 'left'),
	user_id bigint UNSIGNED NOT NULL,
	created_at datetime DEFAULT now(),
	updated_at datetime ON UPDATE CURRENT_TIMESTAMP,
	
	PRIMARY KEY (user_id, channel_id),
	FOREIGN KEY (user_id) REFERENCES users(id),
	FOREIGN KEY (channel_id) REFERENCES channels(id)
);


CREATE TABLE chanel_messages(
	id SERIAL,
	channel_id bigint UNSIGNED NOT NULL,
	sender_id bigint UNSIGNED NOT NULL,
	media_type enum('text', 'image', 'video', 'audio'),
	body text,
	filename varchar(100) NULL,
	created_at datetime DEFAULT NOW(),
	
	FOREIGN KEY (sender_id) REFERENCES users(id),
	FOREIGN KEY (channel_id) REFERENCES `channels`(id)
);

CREATE TABLE saved_messages(
	id SERIAL,
	user_id bigint UNSIGNED NOT NULL,
	body text,
	created_at datetime DEFAULT NOW(),
	
	FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE stories(
	id SERIAL,
	user_id bigint UNSIGNED NOT NULL,
	caption varchar(40),
	filename varchar(100),
	views_count int UNSIGNED,
	created_at datetime DEFAULT NOW(),
	
	FOREIGN KEY (user_id) REFERENCES users(id)
);