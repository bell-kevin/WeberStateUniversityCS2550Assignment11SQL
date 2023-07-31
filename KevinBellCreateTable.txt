-- Drop tables (if they exist) to ensure clean execution
DROP TABLE IF EXISTS Track;
DROP TABLE IF EXISTS Album;
DROP TABLE IF EXISTS Artist;
DROP TABLE IF EXISTS Genre;
DROP TABLE IF EXISTS MediaType;

-- Create tables
CREATE TABLE Artist (
  ArtistId INT NOT NULL,
  Name VARCHAR(120) NOT NULL,
  PRIMARY KEY (ArtistId)
);

CREATE TABLE Album (
  AlbumId INT NOT NULL,
  Title VARCHAR(160) NOT NULL,
  ArtistId INT NOT NULL,
  PRIMARY KEY (AlbumId),
  FOREIGN KEY (ArtistId) REFERENCES Artist(ArtistId)
);

CREATE TABLE Genre (
  GenreId INT NOT NULL,
  Name VARCHAR(120) NOT NULL,
  PRIMARY KEY (GenreId)
);

CREATE TABLE MediaType (
  MediaTypeID INT NOT NULL,
  Name VARCHAR(120) NOT NULL,
  PRIMARY KEY (MediaTypeID)
);

CREATE TABLE Track (
  TrackId INT NOT NULL,
  Name VARCHAR(200) NOT NULL,
  AlbumId INT,
  MediaTypeId INT NOT NULL,
  GenreId INT,
  Composer VARCHAR(220),
  Milliseconds INT NOT NULL,
  Bytes INT NOT NULL,
  UnitPrice DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (TrackId),
  FOREIGN KEY (AlbumId) REFERENCES Album(AlbumId),
  FOREIGN KEY (MediaTypeId) REFERENCES MediaType(MediaTypeID),
  FOREIGN KEY (GenreId) REFERENCES Genre(GenreId)
);

-- Insert data into tables
INSERT INTO Genre (GenreId, Name) VALUES
(1, 'Rock'),
(2, 'Jazz'),
(3, 'Metal'),
(4, 'Alternative Punk'),
(5, 'Rock And Roll'),
(6, 'Blues'),
(7, 'Latin'),
(8, 'Reggae'),
(9, 'Pop'),
(10, 'Soundtrack'),
(11, 'Bossa Nova'),
(12, 'Easy Listening'),
(13, 'Heavy Metal'),
(14, 'R ' || chr(38) || ' B Soul'),
(15, 'Electronica Dance'),
(16, 'World'),
(17, 'Hip Hop Rap'),
(18, 'Science Fiction'),
(19, 'TV Shows'),
(20, 'Sci Fi and Fantasy'),
(21, 'Drama'),
(22, 'Comedy'),
(23, 'Alternative'),
(24, 'Classicaly'),
(25, 'Opera');

INSERT INTO MediaType (MediaTypeID, Name) VALUES
(1, 'MPEG audio file'),
(2, 'Protected AAC audio file'),
(3, 'Protected MPEG4 video file'),
(4, 'Purchased AAC audio file'),
(5, 'AAC audio file');

INSERT INTO Artist (ArtistId, Name) VALUES
(1, 'AC DC'),
(2, 'Accept'),
(3, 'Aerosmith'),
(4, 'Alanis Morissette'),
(5, 'Alice In Chains'),
(6, 'Antonio Carlos Jobim'),
(7, 'Apocalyptica'),
(8, 'Audioslave'),
(9, 'BackBeat'),
(10, 'Billy Cobham'),
(11, 'Black Label Society'),
(12, 'Black Sabbath');

INSERT INTO Album (AlbumId, Title, ArtistId) VALUES
(1, 'For Those About To Rock We Salute You', 1),
(2, 'Balls to the Wall', 2),
(3, 'Restless and Wild', 2),
(4, 'Let There Be Rock', 1),
(5, 'Big Ones', 3),
(6, 'Jagged Little Pill', 4),
(7, 'Facelift', 5),
(8, 'Warner 25 Anos', 6),
(9, 'Plays Metallica By Four Cellos', 7),
(10, 'Audioslave', 8),
(11, 'Out Of Exile', 8),
(12, 'BackBeat Soundtrack', 9),
(13, 'The Best Of Billy Cobham', 10),
(14, 'Alcohol Fueled Brewtality Live! [Disc 1]', 11),
(15, 'Alcohol Fueled Brewtality Live! [Disc 2]', 11),
(16, 'Black Sabbath', 12),
(17, 'Black Sabbath Vol. 4 (Remaster)', 12),
(34, 'Chill: Brazil (Disc 2)', 6),
(271, 'Revelations', 8);

INSERT INTO Track (TrackId, Name, AlbumId, MediaTypeId, GenreId, Composer, Milliseconds, Bytes, UnitPrice) VALUES
(51, 'We Die Young', 7, 1, 1, 'Jerry Cantrell', 152084, 4925362, 0.99),
(52, 'Man In The Box', 7, 1, 1, 'Jerry Cantrell, Layne Staley', 286641, 9310272, 0.99),
(63, 'Desafinado', 8, 1, 2, NULL, 185338, 5990473, 0.99),
(64, 'Garota De Ipanema', 8, 1, 2, NULL, 285048, 9348428, 0.99),
(77, 'Enter Sandman', 9, 1, 3, 'Apocalyptica', 221701, 7286305, 0.99),
(78, 'Master Of Puppets', 9, 1, 3, 'Apocalyptica', 436453, 14375310, 0.99),
(85, 'Cochise', 10, 1, 1, 'Audioslave Chris Cornell', 222380, 5339931, 0.99),
(86, 'Show Me How to Live', 10, 1, 1, 'Audioslave Chris Cornell', 277890, 6672176, 0.99),
(99, 'Your Time Has Come', 11, 1, 4, 'Cornell, Commerford, Morello, Wilk', 255529, 8273592, 0.99),
(100, 'Out Of Exile', 11, 1, 4, 'Cornell, Commerford, Morello, Wilk', 291291, 9506571, 0.99),
(111, 'Money', 12, 1, 5, 'Berry Gordy, Jr. Janie Bradford', 147591, 2365897, 0.99),
(112, 'Long Tall Sally', 12, 1, 5, 'Enotris Johnson Little Richard Robert "Bumps" Blackwell', 106396, 1707084, 0.99),
(123, 'Quadrant', 13, 1, 2, 'Billy Cobham', 261851, 8538199, 0.99),
(124, 'Snoopy''s search-Red baron', 13, 1, 2, 'Billy Cobham', 456071, 15075616, 0.99),
(131, 'Intro/ Low Down', 14, 1, 3, NULL, 323683, 10642901, 0.99),
(132, '13 Years Of Grief', 14, 1, 3, NULL, 246987, 8137421, 0.99),
(144, 'Heart Of Gold', 15, 1, 3, NULL, 194873, 6417460, 0.99),
(145, 'Snowblind', 15, 1, 3, NULL, 420022, 13842549, 0.99),
(149, 'Black Sabbath', 16, 1, 3, NULL, 382066, 12440200, 0.99),
(150, 'The Wizard', 16, 1, 3, NULL, 264829, 8646737, 0.99),
(156, 'Wheels Of Confusion The Straightener', 17, 1, 3, 'Tony Iommi, Bill Ward, Geezer Butler, Ozzy Osbourne', 494524, 16065830, 0.99),
(157, 'Tomorrow''s Dream', 17, 1, 3, 'Tony Iommi, Bill Ward, Geezer Butler, Ozzy Osbourne', 192496, 6252071, 0.99),
(403, 'Bumbo Da Mangueira', 34, 1, 7, 'Various', 270158, 9073350, 0.99),
(404, 'Mr Funk Samba', 34, 1, 7, 'Various', 213890, 7102545, 0.99),
(3389, 'Revelations', 271, 2, 23, NULL, 252376, 4111051, 0.99),
(3390, 'One and the Same', 271, 2, 23, NULL, 217732, 3559040, 0.99);
