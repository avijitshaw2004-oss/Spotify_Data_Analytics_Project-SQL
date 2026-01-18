--Spotify Dataset

create table spotify_dataset(
	track_id varchar(50),
	track_name varchar(100),
	track_number int,
	track_popularity int,
	explicit varchar(100),
	artist_name varchar(100),
	artist_popularity int,
	artist_followers int,
	artist_genres varchar(1000),
	album_id varchar(100),
	album_name varchar(100),
	album_release_date date,
	album_total_tracks int,
	album_type varchar(100),
	track_duration_min decimal(10,2)

)
drop table spotify_dataset;

select * from spotify_dataset;

--SQL Quries:-

--1. list the top 10 most popular tracks and their duration.

SELECT
	TRACK_NAME,
	TRACK_NUMBER,
	TRACK_POPULARITY,
	ARTIST_NAME
FROM
	SPOTIFY_DATASET
ORDER BY
	TRACK_POPULARITY DESC
LIMIT
	10;

--2. find all tracks that are "explict" and have a popularity score over 80.

SELECT
	TRACK_NAME,
	ARTIST_NAME,
	ARTIST_POPULARITY
FROM
	SPOTIFY_DATASET
WHERE
	EXPLICIT = 'TRUE'
	AND TRACK_POPULARITY > 80;

--3. count the total number of albums in the dataset.

SELECT
	COUNT(DISTINCT ALBUM_ID) AS TOTAL_ALBUM
FROM
	SPOTIFY_DATASET;

--Intermediate Queries (Aggregations & Grouping )

--4. which artist has the highest average track popularity?

SELECT
	ARTIST_GENRES,
	AVG(TRACK_POPULARITY) AS AVG_POPULARITY
FROM
	SPOTIFY_DATASET
GROUP BY
	ARTIST_GENRES
ORDER BY
	AVG_POPULARITY DESC
LIMIT
	5;

--5. calculate the average duration of tracks for each album type (single vs album).

select album_type, avg(track_duration_min) as avg_duration from spotify_dataset group by album_type;

--Advance Queries (window function & CTEs)

--6. rank tracks within each album based on their popularity.

SELECT
	ALBUM_NAME,
	TRACK_NAME,
	TRACK_POPULARITY,
	ARTIST_NAME,
	RANK() OVER (
		PARTITION BY
			ALBUM_ID
		ORDER BY
			TRACK_POPULARITY DESC
	) AS TRACK_RANK
FROM
	SPOTIFY_DATASET;

--7. find artists who have more than 5 tracks in the dataset and an average artist popularity greater than 70.

WITH
	ARTISTSTATS AS (
		SELECT
			ARTIST_GENRES,
			COUNT(TRACK_ID) AS TOTAL_SONGS,
			AVG(ARTIST_POPULARITY) AS AVG_ARTIST_POP
		FROM
			SPOTIFY_DATASET
		GROUP BY
			ARTIST_GENRES
	)
SELECT
	*
FROM
	ARTISTSTATS
WHERE
	TOTAL_SONGS > 5
	AND AVG_ARTIST_POP > 70;

--8. cumulative sum of artist followers by release date.

SELECT
	ALBUM_RELEASE_DATE,
	TRACK_NAME,
	ARTIST_FOLLOWERS,
	SUM(ARTIST_FOLLOWERS) OVER (
		ORDER BY
			ALBUM_RELEASE_DATE
	) AS RUNNING_TOTAL_FOLLOWERS
FROM
	SPOTIFY_DATASET;