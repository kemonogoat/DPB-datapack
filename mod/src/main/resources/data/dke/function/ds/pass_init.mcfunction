# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres: empieza una pasada: ruta nueva y marca completa en el suelo / ejecutor: global / forzar: /function dke:force/deathstrike
kill @e[type=minecraft:marker,tag=dke.ds.hd]
scoreboard players set $w dke.ds 0
scoreboard players set $ph dke.ds 2
dpbhook deathstrike warn
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4.2 1.4
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.respawn_anchor.charge hostile @s ~ ~ ~ 1.5 0.6
