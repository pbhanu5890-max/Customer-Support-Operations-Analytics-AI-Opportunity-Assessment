SELECT
    EXTRACT(MONTH FROM date) AS month,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Circle K'
    ) AS circle_k,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Cvs'
    ) AS cvs,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Independent Agent'
    ) AS independent_agent,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Kwik Trip'
    ) AS kwik_trip,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Speedway'
    ) AS speedway,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Other Partner'
    ) AS other_partner,

    COUNT(interaction_id) FILTER (
        WHERE partner_chain_sorted = 'Regional Chain'
    ) AS regional_chain

FROM raw_interactions
GROUP BY 1
ORDER BY 1;