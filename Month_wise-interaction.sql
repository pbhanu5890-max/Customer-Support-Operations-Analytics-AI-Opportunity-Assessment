select extract(month from date),
       count(interaction_id)
From Raw_interactions
group by 1
order by 1 asc