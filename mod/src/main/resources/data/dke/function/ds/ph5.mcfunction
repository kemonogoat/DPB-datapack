# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres: pausa de 10 ticks entre pasadas / ejecutor: global / forzar: /function dke:force/deathstrike
scoreboard players add $w dke.ds 1
execute if score $w dke.ds matches 10.. run function dke:ds/pass_init
