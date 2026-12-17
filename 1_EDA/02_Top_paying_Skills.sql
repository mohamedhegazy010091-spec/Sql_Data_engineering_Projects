/*
Question: What are the highest-paying skills for data engineers?

• Calculate the median salary for each skill required in data engineer positions
• Focus on remote positions with specified salaries
• Include skill frequency to identify both salary and demand
• Why?
	• Helps identify which skills command the highest compensation while also showing how common those skills are, providing a more complete picture for skill development priorities.
	• The median is used instead of the average to reduce the impact of outlier salaries.
*/


SELECT 
    sd.skills,
	COUNT(*) AS skill_demand,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) :: INT64 AS median_salary
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd 
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd
    ON sd.skill_id = sjd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY sd.skills 
HAVING COUNT(*) > 100
ORDER BY median_salary DESC
LIMIT 20;


/*

Rust ($210,000) offers the highest pay, while Airflow (9,996 postings at $150,000) and Terraform (3,248 postings at $184,000) offer the best balance of high salary and high demand.

Key Takeaways

• Highest Pay (Niche Languages): Rust ($210,000) and Golang ($184,000) lead compensation due to lower talent supply and high-performance engineering demands, though they have fewer open roles (232–912).
• Best Overall ROI: Airflow (9,996 demand | $150,000), Kubernetes (4,202 demand | $150,500), and Terraform (3,248 demand | $184,000) combine strong salaries with thousands of job openings.
• Backend & Specialized Tools: Frameworks like Spring ($175,500) and databases like Neo4j ($170,000) pay well for specialized data-service skills, while tools like Zoom ($168,438) simply reflect remote tech company perks rather than core salary drivers.


┌────────────┬──────────────┬───────────────┐
│   skills   │ skill_demand │ median_salary │
│  varchar   │    int64     │     int64     │
├────────────┼──────────────┼───────────────┤
│ rust       │          232 │       210,000 │
│ terraform  │        3,248 │       184,000 │
│ golang     │          912 │       184,000 │
│ spring     │          364 │       175,500 │
│ neo4j      │          277 │       170,000 │
│ gdpr       │          582 │       169,616 │
│ zoom       │          127 │       168,438 │
│ graphql    │          445 │       167,500 │
│ mongo      │          265 │       162,250 │
│ fastapi    │          204 │       157,500 │
│ bitbucket  │          478 │       155,000 │
│ django     │          265 │       155,000 │
│ crystal    │          129 │       154,224 │
│ c          │          444 │       151,500 │
│ atlassian  │          249 │       151,500 │
│ typescript │          388 │       151,000 │
│ kubernetes │        4,202 │       150,500 │
│ node       │          179 │       150,000 │
│ ruby       │          736 │       150,000 │
│ airflow    │        9,996 │       150,000 │
└────────────┴──────────────┴───────────────┘
  20 rows                         3 columns
*/