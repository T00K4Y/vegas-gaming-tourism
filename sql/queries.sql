-- Las Vegas gaming & tourism: analysis queries (SQLite)

-- Q1. Year-over-year growth in visitors and gaming revenue
-- name: yoy_growth
SELECT year,
       visitor_volume,
       ROUND(100.0 * (visitor_volume - LAG(visitor_volume) OVER w) / LAG(visitor_volume) OVER w, 1) AS visitor_yoy_pct,
       ROUND(clark_county_gaming_revenue / 1e9, 2) AS gaming_rev_bn,
       ROUND(100.0 * (clark_county_gaming_revenue - LAG(clark_county_gaming_revenue) OVER w)
             / LAG(clark_county_gaming_revenue) OVER w, 1) AS gaming_yoy_pct
FROM tourism
WINDOW w AS (ORDER BY year)
ORDER BY year;

-- Q2. Gaming revenue per visitor (spend intensity) over time
-- name: revenue_per_visitor
SELECT year,
       ROUND(1.0 * clark_county_gaming_revenue / visitor_volume, 2) AS gaming_rev_per_visitor,
       occupancy_pct
FROM tourism
ORDER BY year;

-- Q3. Recovery vs. the 2019 peak (index 2019 = 100)
-- name: recovery_index
SELECT t.year,
       ROUND(100.0 * t.visitor_volume / b.visitor_volume, 1)                           AS visitors_idx,
       ROUND(100.0 * t.clark_county_gaming_revenue / b.clark_county_gaming_revenue, 1) AS gaming_idx,
       ROUND(100.0 * t.convention_attendance / b.convention_attendance, 1)             AS convention_idx,
       ROUND(100.0 * t.airport_passengers / b.airport_passengers, 1)                   AS airport_idx
FROM tourism t CROSS JOIN (SELECT * FROM tourism WHERE year = 2019) b
WHERE t.year >= 2019
ORDER BY t.year;

-- Q4. Era comparison: average visitors, occupancy and spend per visitor
-- name: era_summary
SELECT CASE WHEN year BETWEEN 2005 AND 2007 THEN '1 Pre-recession (05-07)'
            WHEN year BETWEEN 2008 AND 2011 THEN '2 Recession (08-11)'
            WHEN year BETWEEN 2012 AND 2019 THEN '3 Expansion (12-19)'
            WHEN year BETWEEN 2020 AND 2021 THEN '4 Pandemic (20-21)'
            ELSE '5 Post-pandemic (22-24)' END AS era,
       ROUND(AVG(visitor_volume) / 1e6, 1)                               AS avg_visitors_mn,
       ROUND(AVG(occupancy_pct), 1)                                      AS avg_occupancy_pct,
       ROUND(AVG(1.0 * clark_county_gaming_revenue / visitor_volume), 0) AS avg_gaming_per_visitor
FROM tourism
GROUP BY era
ORDER BY era;
