-- Drop Tables
DROP TABLE track;

DROP TABLE album;

DROP TABLE mediatype;

DROP TABLE genre;

DROP TABLE artist;

-- Create Tables
CREATE TABLE artist (
    artistid NUMBER(3) PRIMARY KEY NOT NULL,
    name     VARCHAR2(120) NOT NULL
);

CREATE TABLE genre (
    genreid NUMBER(3) PRIMARY KEY NOT NULL,
    name    VARCHAR2(120) NOT NULL
);

CREATE TABLE mediatype (
    mediatypeid NUMBER(3) PRIMARY KEY NOT NULL,
    name        VARCHAR2(120) NOT NULL
);

CREATE TABLE album (
    albumid  NUMBER(3) PRIMARY KEY NOT NULL,
    title    VARCHAR2(160) NOT NULL,
    artistid NUMBER(3) NOT NULL,
    FOREIGN KEY ( artistid )
        REFERENCES artist ( artistid )
);

CREATE TABLE track (
    trackid      NUMBER(4) PRIMARY KEY NOT NULL,
    name         VARCHAR2(200) NOT NULL,
    albumid      NUMBER(3),
    mediatypeid  NUMBER(3) NOT NULL,
    genreid      NUMBER(3),
    composer     VARCHAR2(220),
    milliseconds NUMBER(10) NOT NULL,
    bytes        NUMBER(10) NOT NULL,
    unitprice    NUMBER(10, 2) NOT NULL,
    FOREIGN KEY ( albumid )
        REFERENCES album ( albumid ),
    FOREIGN KEY ( mediatypeid )
        REFERENCES mediatype ( mediatypeid ),
    FOREIGN KEY ( genreid )
        REFERENCES genre ( genreid )
);

-- Insert Genre Data
INSERT INTO genre (
    genreid,
    name
) VALUES (
    1,
    'Rock'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    2,
    'Jazz'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    3,
    'Metal'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    4,
    'Alternative Punk'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    5,
    'Rock And Roll'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    6,
    'Blues'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    7,
    'Latin'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    8,
    'Reggae'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    9,
    'Pop'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    10,
    'Soundtrack'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    11,
    'Bossa Nova'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    12,
    'Easy Listening'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    13,
    'Heavy Metal'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    14,
    'R'
    || CHR(38)
    || 'B Soul'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    15,
    'Electronica Dance'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    16,
    'World'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    17,
    'Hip Hop Rap'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    18,
    'Science Fiction'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    19,
    'TV Shows'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    20,
    'Sci Fi and Fantasy'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    21,
    'Drama'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    22,
    'Comedy'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    23,
    'Alternative'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    24,
    'Classicaly'
);

INSERT INTO genre (
    genreid,
    name
) VALUES (
    25,
    'Opera'
);

-- Insert MediaType Data
INSERT INTO mediatype (
    mediatypeid,
    name
) VALUES (
    1,
    'MPEG audio file'
);

INSERT INTO mediatype (
    mediatypeid,
    name
) VALUES (
    2,
    'Protected AAC audio file'
);

INSERT INTO mediatype (
    mediatypeid,
    name
) VALUES (
    3,
    'Protected MPEG4 video file'
);

INSERT INTO mediatype (
    mediatypeid,
    name
) VALUES (
    4,
    'Purchased AAC audio file'
);

INSERT INTO mediatype (
    mediatypeid,
    name
) VALUES (
    5,
    'AAC audio file'
);

-- Insert Artist Data
INSERT INTO artist (
    artistid,
    name
) VALUES (
    1,
    'AC DC'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    2,
    'Accept'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    3,
    'Aerosmith'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    4,
    'Alanis Morissette'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    5,
    'Alice In Chains'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    6,
    'Antonio Carlos Jobim'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    7,
    'Apocalyptica'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    8,
    'Audioslave'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    9,
    'BackBeat'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    10,
    'Billy Cobham'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    11,
    'Black Label Society'
);

INSERT INTO artist (
    artistid,
    name
) VALUES (
    12,
    'Black Sabbath'
);

-- Insert Album Data
INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    1,
    'For Those About To Rock We Salute You',
    1
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    2,
    'Balls to the Wall',
    2
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    3,
    'Restless and Wild',
    2
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    4,
    'Let There Be Rock',
    1
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    5,
    'Big Ones',
    3
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    6,
    'Jagged Little Pill',
    4
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    7,
    'Facelift',
    5
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    8,
    'Warner 25 Anos',
    6
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    9,
    'Plays Metallica By Four Cellos',
    7
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    10,
    'Audioslave',
    8
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    11,
    'Out Of Exile',
    8
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    12,
    'BackBeat Soundtrack',
    9
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    13,
    'The Best Of Billy Cobham',
    10
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    14,
    'Alcohol Fueled Brewtality Live! [Disc 1]',
    11
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    15,
    'Alcohol Fueled Brewtality Live! [Disc 2]',
    11
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    16,
    'Black Sabbath',
    12
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    17,
    'Black Sabbath Vol. 4 (Remaster)',
    12
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    34,
    'Chill: Brazil (Disc 2)',
    6
);

INSERT INTO album (
    albumid,
    title,
    artistid
) VALUES (
    271,
    'Revelations',
    8
);

-- Insert Track Data
INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    4,
    'Restless and Wild',
    3,
    2,
    1,
    'F. Baltes, R.A. Smith-Diesel, S. Kaufman, U. Dirkscneider and W. Hoffman',
    252051,
    4331779,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    16,
    'Dog Eat Dog',
    4,
    1,
    1,
    'AC DC',
    215196,
    7032162,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    17,
    'Let There Be Rock',
    4,
    1,
    1,
    'AC DC',
    366654,
    12021261,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    23,
    'Walk On Water',
    5,
    1,
    1,
    'Steven Tyler, Joe Perry, Jack Blades, Tommy Shaw',
    295680,
    9719579,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    24,
    'Love In An Elevator',
    5,
    1,
    1,
    'Steven Tyler, Joe Perry',
    321828,
    10552051,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    38,
    'All I Really Want',
    6,
    1,
    1,
    'Alanis Morissette and Glenn Ballard',
    284891,
    9375567,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    39,
    'You Oughta Know',
    6,
    1,
    1,
    'Alanis Morissette and Glenn Ballard',
    249234,
    8196916,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    40,
    'Perfect',
    6,
    1,
    1,
    'Alanis Morissette and Glenn Ballard',
    188133,
    6145404,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    51,
    'We Die Young',
    7,
    1,
    1,
    'Jerry Cantrell',
    152084,
    4925362,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    52,
    'Man In The Box',
    7,
    1,
    1,
    'Jerry Cantrell, Layne Staley',
    286641,
    9310272,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    63,
    'Desafinado',
    8,
    1,
    2,
    NULL,
    185338,
    5990473,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    64,
    'Garota De Ipanema',
    8,
    1,
    2,
    NULL,
    285048,
    9348428,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    77,
    'Enter Sandman',
    9,
    1,
    3,
    'Apocalyptica',
    221701,
    7286305,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    78,
    'Master Of Puppets',
    9,
    1,
    3,
    'Apocalyptica',
    436453,
    14375310,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    85,
    'Cochise',
    10,
    1,
    1,
    'Audioslave Chris Cornell',
    222380,
    5339931,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    86,
    'Show Me How to Live',
    10,
    1,
    1,
    'Audioslave Chris Cornell',
    277890,
    6672176,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    99,
    'Your Time Has Come',
    11,
    1,
    4,
    'Cornell, Commerford, Morello, Wilk',
    255529,
    8273592,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    100,
    'Out Of Exile',
    11,
    1,
    4,
    'Cornell, Commerford, Morello, Wilk',
    291291,
    9506571,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    111,
    'Money',
    12,
    1,
    5,
    'Berry Gordy, Jr. Janie Bradford',
    147591,
    2365897,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    112,
    'Long Tall Sally',
    12,
    1,
    5,
    'Enotris Johnson Little Richard Robert "Bumps" Blackwell',
    106396,
    1707084,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    123,
    'Quadrant',
    13,
    1,
    2,
    'Billy Cobham',
    261851,
    8538199,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    124,
    'Snoopy''s search-Red baron',
    13,
    1,
    2,
    'Billy Cobham',
    456071,
    15075616,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    131,
    'Intro/ Low Down',
    14,
    1,
    3,
    NULL,
    323683,
    10642901,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    132,
    '13 Years Of Grief',
    14,
    1,
    3,
    NULL,
    246987,
    8137421,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    144,
    'Heart Of Gold',
    15,
    1,
    3,
    NULL,
    194873,
    6417460,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    145,
    'Snowblind',
    15,
    1,
    3,
    NULL,
    420022,
    13842549,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    149,
    'Black Sabbath',
    16,
    1,
    3,
    NULL,
    382066,
    12440200,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    150,
    'The Wizard',
    16,
    1,
    3,
    NULL,
    264829,
    8646737,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    156,
    'Wheels Of Confusion The Straightener',
    17,
    1,
    3,
    'Tony Iommi, Bill Ward, Geezer Butler, Ozzy Osbourne',
    494524,
    16065830,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    157,
    'Tomorrow''s Dream',
    17,
    1,
    3,
    'Tony Iommi, Bill Ward, Geezer Butler, Ozzy Osbourne',
    192496,
    6252071,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    403,
    'Bumbo Da Mangueira',
    34,
    1,
    7,
    'Various',
    270158,
    9073350,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    404,
    'Mr Funk Samba',
    34,
    1,
    7,
    'Various',
    213890,
    7102545,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    3389,
    'Revelations',
    271,
    2,
    23,
    NULL,
    252376,
    4111051,
    0.99
);

INSERT INTO track (
    trackid,
    name,
    albumid,
    mediatypeid,
    genreid,
    composer,
    milliseconds,
    bytes,
    unitprice
) VALUES (
    3390,
    'One and the Same',
    271,
    2,
    23,
    NULL,
    217732,
    3559040,
    0.99
);
