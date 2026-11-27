{{
	config(
		materialized = 'incremental'
	)
}}


SELECT
    player_id,
    REGEXP_EXTRACT(player_name, r"^([^(]+)", 1) as player_name,
    date_of_birth,
    height,
    citizenship,
    position as suitable_positions,
    main_position,
    foot AS dominant_foot,
    current_club_id,
    current_club_name,
    player_agent_id,
    player_agent_name,
    on_loan_from_club_id,
    on_loan_from_club_name,
	current_timestamp() AS load_timestamp
FROM
    {{ source('landing', 'player_profiles') }}

{% if is_incremental() %}
WHERE 
	ingested_timestamp > SELECT max(load_timestamp) FROM {{ this }}
{% endif %}

