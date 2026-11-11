SELECT *
FROM databricksmovielens.default.movie_summary
ORDER BY weighted_score DESC
LIMIT 20;