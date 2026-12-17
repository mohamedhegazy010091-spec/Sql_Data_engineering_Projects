/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?

• Create a ranking column that combines demand count and median salary to identify the most valuable skills.
• Focus only on remote Data Engineer positions with specified annual salaries.
• Why?
	• This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately, rather than letting rare, outlier skills distort the results.
*/



SELECT 
    sd.skills,
	COUNT(jpf.salary_year_avg) AS skill_demand,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) :: INT64 AS median_salary,
    ROUND(LN(COUNT(jpf.salary_year_avg)), 1) AS skill_demand_ln,
    ROUND(LN(COUNT(jpf.salary_year_avg)), 1)  * ROUND(MEDIAN(jpf.salary_year_avg), 0) :: INT64 AS skill_value_rank
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd 
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd
    ON sd.skill_id = sjd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY sd.skills 
HAVING COUNT(jpf.salary_year_avg) > 100
ORDER BY skill_value_rank DESC
LIMIT 20;


/*

Terraform (#1, score 975,200) takes the top spot as the most optimal skill for remote data engineers, edging out Python (#2) and AWS (#3) by combining solid job availability (193 postings) with a standout $184,000 median salary.

Key Insights

• Best Overall Value (Infrastructure as Code): Terraform beats out high-volume staples because its $184,000 median salary is $49,000 higher than Python's ($135,000), proving how well the LN() weighting works—it lets high-paying infrastructure skills shine without letting ultra-rare outliers distort the list.
• The Core Foundation Still Dominates the Top 5: Python (1,133 demand | $135,000), AWS (783 | $137,320), SQL (1,128 | $130,000), and Airflow (386 | $150,000) round out the top 5, showing that core languages plus cloud and orchestration remain the safest career foundation.
• High-Pay Mid-Tier Gems: Airflow ($150,000), Kafka ($145,000), Spark ($140,000), and Kubernetes ($150,500) offer the strongest salary bumps among widely adopted data engineering tools.
• Cloud & Warehouse Comparison: AWS (#3) outranks Azure (#9) and GCP (#16) in both demand and pay, while Snowflake (#7 at $135,500) slightly edges out Databricks (#13 at $132,750) and Redshift (#15 at $130,000).



┌────────────┬──────────────┬───────────────┬─────────────────┬──────────────────┐
│   skills   │ skill_demand │ median_salary │ skill_demand_ln │ skill_value_rank │
│  varchar   │    int64     │     int64     │     double      │      double      │
├────────────┼──────────────┼───────────────┼─────────────────┼──────────────────┤
│ terraform  │          193 │       184,000 │             5.3 │        975,200.0 │
│ python     │        1,133 │       135,000 │             7.0 │        945,000.0 │
│ aws        │          783 │       137,320 │             6.7 │        920,044.0 │
│ sql        │        1,128 │       130,000 │             7.0 │        910,000.0 │
│ airflow    │          386 │       150,000 │             6.0 │        900,000.0 │
│ spark      │          503 │       140,000 │             6.2 │        868,000.0 │
│ snowflake  │          438 │       135,500 │             6.1 │        826,550.0 │
│ kafka      │          292 │       145,000 │             5.7 │        826,500.0 │
│ azure      │          475 │       128,000 │             6.2 │        793,600.0 │
│ java       │          303 │       135,000 │             5.7 │        769,500.0 │
│ scala      │          247 │       137,290 │             5.5 │        755,095.0 │
│ kubernetes │          147 │       150,500 │             5.0 │        752,500.0 │
│ databricks │          266 │       132,750 │             5.6 │        743,400.0 │
│ git        │          208 │       140,000 │             5.3 │        742,000.0 │
│ redshift   │          274 │       130,000 │             5.6 │        728,000.0 │
│ gcp        │          196 │       136,000 │             5.3 │        720,800.0 │
│ hadoop     │          198 │       135,000 │             5.3 │        715,500.0 │
│ nosql      │          193 │       134,415 │             5.3 │        712,399.5 │
│ pyspark    │          152 │       140,000 │             5.0 │        700,000.0 │
│ docker     │          144 │       135,000 │             5.0 │        675,000.0 │
└────────────┴──────────────┴───────────────┴─────────────────┴──────────────────┘
  20 rows                                                              5 columns
*/