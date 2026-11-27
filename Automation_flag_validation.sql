SELECT issue_subcategory,
       count(interaction_id)
FROM raw_interactions
where automation_candidate_flag = 'Review'
Group by 1
order by 2 desc;