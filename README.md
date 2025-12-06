This project is a PostgreSQL database representing a simplified model of our universe. It contains tables for galaxies, stars, planets, moons, and comets, with relationships and sample data. The database is designed to meet the requirements of the freeCodeCamp Relational Database Project.

Project Structure

## Tables

**galaxy** – contains galaxies with attributes such as name, type, distance from Earth, size, and life potential.
**star** – contains stars linked to galaxies, with attributes like name, color, age, and shape.

**planet** – planets orbiting stars, with attributes such as name, age, description, and whether life exists.

**moon** – moons orbiting planets, with attributes like name, tidal presence, and interesting facts.

**comet** – comets with orbital periods, discovery info, and periodicity.

## Relationships

Each star belongs to a galaxy (galaxy_id foreign key).

Each planet orbits a star (star_id foreign key).

Each moon orbits a planet (planet_id foreign key).

## Data Types & Constraints

Uses SERIAL for primary keys.

Includes VARCHAR, TEXT, BOOLEAN, NUMERIC, and INT data types.

Enforces NOT NULL and UNIQUE constraints where required.

## Sample Data

6 galaxies

6 stars

12 planets

25 moons

3 comets

This ensures enough data to demonstrate relational integrity and queries.

## Setup Instructions

Clone the repository:

git clone https://github.com/YOUR_USERNAME/universe-database.git
cd universe-database


Restore the database from the SQL dump:

psql -U postgres < universe.sql


Connect to the universe database in PostgreSQL:

psql -U postgres -d universe


## Query the tables to explore relationships:

SELECT * FROM galaxy;

SELECT * FROM star;

SELECT * FROM planet;

SELECT * FROM moon;

SELECT * FROM comet;

## Project Author

Name: Frejus Ibatta

GitHub: Elombrasco
