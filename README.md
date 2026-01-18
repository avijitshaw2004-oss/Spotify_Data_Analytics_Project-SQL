🎵 Spotify Data Analytics: End-to-End SQL & Power BI Project:

📌 Project Overview
This project focuses on analyzing a comprehensive Spotify dataset to uncover trends in music popularity, artist engagement, and content strategy. By leveraging SQL for data engineering and Power BI for storytelling, the project answers key business questions such as what makes a track "popular" and how artist followings correlate with streaming success.
🛠️ Tech Stack
Database: PostgreSQL (Data Cleaning & Complex Querying)
Visualization: Power BI (Interactive Dashboarding & DAX)
Data Source: Spotify Dataset (Track IDs, Artist Metrics, Popularity, Genres)
Languages: SQL, DAX
📂 Dataset Columns
The analysis is performed on the following data points:
Track Details: track_name, track_popularity, explicit, track_duration_min
Artist Details: artist_popularity, artist_followers, artist_genres
Album Details: album_name, album_release_date, album_type, album_total_tracks
🔍 Key Business Questions Answered
1. SQL Analysis (Data Deep Dive)
I performed a multi-level SQL analysis to extract insights:
Easy: Filtering top-performing tracks and identifying explicit content ratios.
Intermediate: Aggregating average popularity by genre and analyzing release trends by year.
Advanced: Using Window Functions (RANK()) to find the top track within every album and CTEs to identify "High Impact" artists.
2. Power BI Dashboard (Data Visualization)
Built an interactive "Spotify Wrapped" style dashboard featuring:
KPI Cards: Real-time metrics for Total Tracks, Avg Popularity, and Total Followers.
Trend Analysis: Line charts showing the Release Count Over Time.
Artist Leaderboard: Dynamic Top 10 Artists ranking using DAX.
Feature Distribution: Donut charts comparing Album vs Single types and Explicit vs Clean tracks.


Questions:
1. list top 10 most popular tracks and their duration?
2. find all tracks that are "explict" and have a popularity score over 80?
3. count the total number of albums in the dataset?
4. which artist has the highest average track popularity?
5. calculate the average duration of tracks for each album type ?
6. rank tracks within each album based on their popularity ?
7. find artist who have more than 5 tracks in the dataset and an average artist popularity greater than 70 ?
8. cumulative sum of artist followers by release date ?
