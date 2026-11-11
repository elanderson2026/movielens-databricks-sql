# MovieLens SQL Analysis in Azure Databricks

A SQL project that analyzes MovieLens ratings and ranks movies using a weighted scoring method in Azure Databricks.

## Project Overview

This project combines movie information with user ratings to calculate:

- The number of ratings for each movie
- Each movie’s average rating
- A weighted score that balances the movie’s average with the overall average rating

Only movies with at least 500 ratings are included in the summary table. A separate query retrieves the top 20 movies by weighted score.

## Repository Files

| File | Purpose |
|------|---------|
| `movie_summary.sql` | Creates the movie summary table and calculates weighted scores. |
| `top_20_movies.sql` | Retrieves the top 20 movies by weighted score. |
| `README.md` | Explains the analysis, requirements, and execution steps. |

## Data Requirements

The queries use these existing tables in Azure Databricks:

- `databricksmovielens.default.movies`
- `databricksmovielens.default.ratings`

Required columns:

- **movies:** `movieId`, `title`, `genres`
- **ratings:** `movieId`, `rating`

The source dataset is not included in this repository. Import the MovieLens data into these tables before running the queries, or update the table references to match your environment.

## How the Analysis Works

### 1. Calculate the Overall Average

The `global_average` common table expression calculates the average across all ratings.

### 2. Calculate Movie Statistics

The `movie_stats` common table expression joins movies with ratings and groups the results by movie.

It calculates the rating count and average rating for each movie.

### 3. Calculate a Weighted Score

The query uses this formula:

    weighted_score = (v / (v + m)) × R + (m / (v + m)) × C

Where:

- **v** = number of ratings for the movie
- **m** = weighting constant of 500
- **R** = the movie’s average rating
- **C** = the overall average across all ratings

Movies with fewer ratings are pulled more toward the overall average. Movies with more ratings rely more heavily on their own average.

The query keeps only movies with at least 500 ratings.

### 4. Retrieve the Top 20 Movies

The second query sorts the summary table by weighted score in descending order and returns 20 rows.

## How to Run

1. Open the SQL Editor in Azure Databricks.
2. Select a running SQL warehouse.
3. Confirm that the source `movies` and `ratings` tables are available.
4. Run `movie_summary.sql` once to create the summary table.
5. Run `top_20_movies.sql` to display the rankings.

The user running the queries needs permission to read the source tables and create a table in the target schema.

## Existing Table Notice

`movie_summary.sql` uses `CREATE TABLE`.

If `movie_summary` already exists, running the creation query again will return a “table already exists” error. This does not prevent you from running `top_20_movies.sql` against the existing table.

The summary is a saved snapshot of the source data at creation time; it does not automatically refresh when new ratings are added.

## Results

The top-20 query was successfully executed in Azure Databricks and returned 20 rows.

The results include:

- Movie ID
- Title
- Genres
- Rating count
- Average rating, rounded to two decimal places
- Weighted score, rounded to three decimal places

## SQL Skills Demonstrated

- Common table expressions (CTEs)
- `LEFT JOIN` and `CROSS JOIN`
- Aggregation with `COUNT` and `AVG`
- Grouping with `GROUP BY`
- Filtering with `WHERE`
- Calculated columns and rounding
- Sorting with `ORDER BY`
- Limiting results with `LIMIT`
- Creating a table from query results

## Tools Used

- Azure Databricks
- Databricks SQL
- MovieLens data
- GitHub
