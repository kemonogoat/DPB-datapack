# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# Ultimate v100: disparo del laser: chasquido con eco (dke:fx.blast.shot, 3 variantes) + disparo vanilla del dragon; guarda el origen del rayo para la estela. Ejecutor: dragon. Forzar: /function dke:force/blast
kill @e[type=minecraft:marker,tag=dke.lzr.org]
execute rotated ~ 0 positioned ^ ^1 ^-6 run summon minecraft:marker ~ ~ ~ {Tags:["dke.lzr.org"]}
execute as @e[type=minecraft:marker,tag=dke.lzr.org,limit=1] at @s run tp @s ~ ~ ~ facing entity @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] feet
execute if score $rep dke.lzr matches 1 run playsound dke:fx.blast.shot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.1
execute if score $rep dke.lzr matches 2 run playsound dke:fx.blast.shot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4.5 1.0
execute if score $rep dke.lzr matches 3 run playsound dke:fx.blast.shot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.5 0.85
playsound minecraft:entity.ender_dragon.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
