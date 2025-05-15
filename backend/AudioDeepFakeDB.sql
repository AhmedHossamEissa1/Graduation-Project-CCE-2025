-- Creation --
CREATE TABLE users (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(45) NOT NULL,
	last_name VARCHAR(45) NOT NULL,
	email TEXT NOT NULL UNIQUE,
	password TEXT NOT NULL,
	country VARCHAR(45)
);

-- If table user Table use the following --

CREATE TYPE real_fake AS ENUM('Real', 'Fake');

CREATE TABLE detected_audios (
	id SERIAL PRIMARY KEY,
	file_name TEXT NOT NULL,
	audio_data BYTEA NOT NULL, -- Storing the actual audio file
	audio_type CHAR(5),
	detection_value real_fake NOT NULL,
	date TIMESTAMPTZ NOT NULL,
	confidence_score NUMERIC(3,2) NOT NULL,
	user_id INTEGER REFERENCES users(id) NOT NULL
);

CREATE TABLE converted_audios (
	id SERIAL PRIMARY KEY,
	--uploaded_audio_name TEXT NOT NULL,
    --uploaded_audio_data BYTEA NOT NULL, -- Storing the original uploaded audio	audio_type CHAR(5),
	--conveted_audio_name TEXT,
    --converted_audio_data BYTEA, -- Storing the converted audio
	--date TIMESTAMPTZ NOT NULL,
	user_id INTEGER REFERENCES users(id) NOT NULL
);

CREATE TABLE text_to_speech (
	id SERIAL PRIMARY KEY, 
	input_text TEXT NOT NULL,
	audio_of_text BYTEA,
	character_id INTEGER,
	user_id INTEGER REFERENCES users(id) NOT NULL
);


CREATE TABLE game_audios (
	id SERIAL PRIMARY KEY,
	file_name TEXT NOT NULL UNIQUE,
    audio_data BYTEA NOT NULL, -- Storing the actual audio file	bestScore INTEGER NOT NULL,
	typeOfAudio real_fake NOT NULL 
);

CREATE TABLE interactive_game (
	user_id INTEGER REFERENCES users(id),
	game_audio_id INTEGER REFERENCES game_audios(id),
	PRIMARY KEY (user_id, game_audio_id)
);


-- CREATE TABLE admin_contact_detail (
-- 	id SERIAL PRIMARY KEY,
-- 	admin_name VARCHAR(60),
-- 	phone_number TEXT,
-- 	email TEXT
-- );

-- Insertion Value to Test SingIn -- 
INSERT INTO users (first_name, last_name, email, password)
VALUES ('Nour', 'Nafady', 'nour@gmail.com', 12345);

-- Code to inset audios in the game
INSERT INTO game_audios (file_name, audio_data, typeOfAudio)
VALUES ('audio1.mp3', pg_read_binary_file('/path/to/audio.mp3'), 'Real' or 'Fake');


-- Code to Modify Converted_audios Table 
ALTER TABLE converted_audios 
--DROP COLUMN uploaded_audio_name;
--DROP COLUMN uploaded_audio_data;
--DROP COLUMN conveted_audio_name;
--DROP COLUMN converted_audio_data;
--DROP COLUMN date;
--ADD character_id INTEGER;