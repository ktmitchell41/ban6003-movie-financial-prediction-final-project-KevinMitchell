SELECT
        COUNT(*) AS abt_rows,
        COUNT(DISTINCT movieId) AS unique_movie_ids,
        COUNT(DISTINCT tmdbId) AS unique_tmdb_ids,
        SUM(CASE WHEN revenue IS NULL THEN 1 ELSE 0 END)
            AS missing_revenue,
        SUM(CASE WHEN budget IS NULL THEN 1 ELSE 0 END)
            AS missing_budget,
        SUM(CASE WHEN avg_rating IS NULL THEN 1 ELSE 0 END)
            AS missing_avg_rating,
        SUM(CASE WHEN rating_count IS NULL THEN 1 ELSE 0 END)
            AS missing_rating_count,
        SUM(CASE WHEN director IS NULL THEN 1 ELSE 0 END)
            AS missing_director,
        SUM(CASE WHEN keywords_list IS NULL THEN 1 ELSE 0 END)
            AS missing_keywords,
        SUM(CASE WHEN release_month IS NULL THEN 1 ELSE 0 END)
            AS missing_release_month,
        SUM(CASE WHEN movie_age IS NULL THEN 1 ELSE 0 END)
            AS missing_movie_age,
        SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END)
            AS missing_profit,
        SUM(CASE WHEN budget_category IS NULL THEN 1 ELSE 0 END)
            AS missing_budget_category,
        SUM(CASE WHEN high_revenue IS NULL THEN 1 ELSE 0 END)
            AS missing_high_revenue,
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
            AS negative_profit_movies,
        SUM(CASE WHEN profitable IS NULL THEN 1 ELSE 0 END)
            AS missing_profitable,

SUM(high_revenue)
    AS high_revenue_movies
    FROM movies_abt;