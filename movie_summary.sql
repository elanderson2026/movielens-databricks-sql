CREATE TABLE databricksmovielens.default.movie_summary AS
WITH global_average AS (
    SELECT AVG(rating) AS overall_average
    FROM databricksmovielens.default.ratings
),
movie_stats AS (
    SELECT
        m.movieId,
        m.title,
        m.genres,
        COUNT(r.rating) AS rating_count,
        AVG(r.rating) AS average_rating
    FROM databricksmovielens.default.movies AS m
    LEFT JOIN databricksmovielens.default.ratings AS r
        ON m.movieId = r.movieId
    GROUP BY m.movieId, m.title, m.genres
)
SELECT
    movie_stats.movieId,
    movie_stats.title,
    movie_stats.genres,
    movie_stats.rating_count,
    ROUND(movie_stats.average_rating, 2) AS average_rating,
    ROUND(
        (movie_stats.rating_count / (movie_stats.rating_count + 500.0))
            * movie_stats.average_rating
        + (500.0 / (movie_stats.rating_count + 500.0))
            * global_average.overall_average,
        3
    ) AS weighted_score
FROM movie_stats
CROSS JOIN global_average
WHERE movie_stats.rating_count >= 500;