# 


== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

# prompt

Create and populate the following tables by writing a SQL script. 

Be aware that the tables are not listed in the order that they need to be created. You need to get them in the proper order. Remember that if a table has a Foreign Key reference to another table, the other table needs to be created first.

Organize the script so that you have DROP TABLE statements at the top.

Have a section to create the tables.

Next, have a section to define the Primary Keys.

Have a section that defines the Foreign Keys.

Finally, have a section that inserts each table row individually.

Do not use the Dual table, a UNION, or INSERT ALL commands to insert rows.

NOTE: Special characters may be inserted using ASCII Code. For instance, a dash ( - ) is the ASCII character 39. To do this you would do pipes and then the ASCII Code, like the following example:

( || chr(39) || )

Also, a single quote acts as an escape character. So if you need a single quote in a string value do two single quotes together (not the double quote).

You must use individual INSERT INTO statements to enter each row into the tables. You may not use the dual table or union statements.

Project:

Create a table called ARTIST that has the following fields:

    ArtistId: is a number 3 digits long with no decimals and is the primary key and is required.
    Name: is a string of length 120 and is required.

 

Create a table called ALBUM that has the following fields:

    AlbumId: is a number 3 digits long with no decimals and is required and is the Primary Key.
    Title: is a string of length 160 and is required.
    ArtistId: is a number 3 digits long with no decimals and is required. Make this an FK to ArtistID in the Artist table.

 

Create a table called Genre that has the following fields:

    GenreID: is a number 3 digits long with no decimals and is required and is the Primary Key.
    Name: is a string of length 120 and is required.

 

Create a table called MediaType that has the following fields:

    MediaTypeID: is a number 3 digits long with no decimals and is required and is the Primary Key.
    Name: is a string of length 120 and is required.

 

Create a table called Track that has the following fields:

    TrackId: is a number 4 digits long with no decimals and is required and is the primary key.
    Name: is a string of length 200 and is required.
    AlbumId: is a number 3 digits long with no decimals. Make this an FK to AlbumID and have it reference the Album table.
    MediaTypeId: is a number 3 digits long with no decimals and is required. Make this an FK to MediaTypeID in the MediaType table.
    GenreId: is a number 3 digits long with no decimals and is an FK to GenreID in the Genre table.
    Composer: is a string of length 220.
    Milliseconds: is a number of length 10 digits and is required.
    Bytes: is a number of length 10 digits and is required.
    UnitPrice: that is a number of length 10 with 2 decimals and is required.
