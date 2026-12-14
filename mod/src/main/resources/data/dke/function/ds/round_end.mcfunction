# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.30: corta el laser nuevo (dke:fx.ds.beam) / ejecutor: global / forzar: /function dke:force/deathstrike
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres: fin de una pasada: se quitan cabezas y marca; $rd = pasadas hechas / ejecutor: global / forzar: /function dke:force/deathstrike
kill @e[type=minecraft:marker,tag=dke.ds.hd]
dpbhook deathstrike clear
stopsound @a hostile dke:fx.ds.beam
scoreboard players add $rd dke.ds 1
execute if score $rd dke.ds >= $rmax dke.ds run return run function dke:ds/end
function dke:ds/to_pause
