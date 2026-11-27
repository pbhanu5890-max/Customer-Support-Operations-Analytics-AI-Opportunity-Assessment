select shift,
   count(interaction_id)total_volume
From Raw_interactions
group by 1
order by 2 desc