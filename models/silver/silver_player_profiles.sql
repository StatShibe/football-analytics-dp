{{
config(materialized = 'incremental')
}}


SELECT 
	*
FROM 
	{{ source('landing', 'player_profiles') }}