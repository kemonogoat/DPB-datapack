# Ultimate v157: wave_skip en un descanso: se quita el shulker del descanso y la siguiente oleada empieza en el tick siguiente / ejecutor: jugador / forzar: /function dke:force/wave_skip (en un descanso)
function dke:raid/fb_kill
scoreboard players set $rt dke.raid 1
tellraw @s {"text":"Descanso saltado: empieza la siguiente oleada","color":"gold"}
