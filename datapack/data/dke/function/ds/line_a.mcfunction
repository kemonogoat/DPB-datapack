# DPB mod 1.0.6: marca roja en el suelo desde este tramo (marcador dke.ds.sga) hasta su torre destino. Ejecutor: el tramo. Forzar: /function dke:force/deathstrike
scoreboard players operation $dst dke.ds = @s dke.ds2
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $dst dke.ds run dpbvfx dslineto ~ ~ ~ @s redground 0.6 4
