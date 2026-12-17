/*
Question: What are the most in-demand skills for data engineers?
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job postings
    providing insights into the most valuable skills for data engineers seeking remote opportunities
*/

SELECT 
    sd.skills,
    COUNT(*) AS skill_demand
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd 
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd
    ON sd.skill_id = sjd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY sd.skills
ORDER BY skill_demand DESC
LIMIT 10;


/*

SQL (29,221) and Python (28,776) are the clear foundation for remote data engineering, appearing nearly twice as often as any cloud or big data tool.

Key Takeaways

• The Essential Core: SQL and Python lead by a massive margin (over 10,000 postings ahead of #3), making them mandatory for almost every role.
• Cloud Leaders: AWS (17,823) is the top cloud platform, followed by Azure (14,143) and GCP (6,446).
• Big Data & Pipelines: Spark (12,799) and Airflow (9,996) are the standard tools for processing large datasets and automating workflows.
• Modern Data Warehouses: Snowflake (8,639) and Databricks (8,183) share nearly equal demand as top cloud data platforms, alongside Java (7,267) for backend/big data ecosystems.

Quick Stack Summary

• Languages: SQL, Python, Java
• Cloud: AWS, Azure, GCP
• Data & Orchestration: Spark, Airflow, Snowflake, Databricks


┌────────────┬──────────────┐
│   skills   │ skill_demand │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns
*/