# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Un sub-paso de 0,325 bloques (v252: antes 0,25; 8 sub-pasos = 2,6 bloques/tick, +30 %). IMPORTANTE: tras un tp la posicion del contexto no se actualiza, por eso cada comprobacion usa 'execute at @s' (posicion actual del tridente)
scoreboard players add $k dke.omt 1
execute at @s run tp @s ^ ^ ^0.325
execute at @s unless block ~ ~ ~ #dke:omt_pass run function dke:omt/stick
execute if entity @s[tag=dke.omt.f] at @s unless entity @s[tag=dke.omt.hit] if entity @a[gamemode=!spectator,distance=..1.2,limit=1] run function dke:omt/hurt
execute if entity @s[tag=dke.omt.f] if score $k dke.omt matches ..7 run function dke:omt/fly_step
