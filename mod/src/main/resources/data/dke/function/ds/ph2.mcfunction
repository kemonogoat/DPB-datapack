# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres: aviso: la marca se dibuja entera en 1 s y 0,8 s despues salen los lasers / ejecutor: global / forzar: /function dke:force/deathstrike
scoreboard players add $w dke.ds 1
execute if score $w dke.ds matches 36.. run function dke:ds/to_fire
