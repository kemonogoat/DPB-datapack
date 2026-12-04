# Ultimate v156: rompe los 4 cristales de Set of Fools (sin explosion); p1s/s1 lo detecta en el tick siguiente -> to_s2 (Ultimate v160: outro, ojo de ender que hay que golpear, warden/wither, espiral, gateway, Chaos Prison) / ejecutor: jugador / forzar: /function dke:force/wave_skip (con la raid superada)
# Ultimate v196: quita la jaula de obsidiana antes de romperlos (antes se quedaba puesta) / ejecutor: jugador / forzar: function dke:force/wave_skip en la oleada 7
execute unless score $cv dke.raid matches 1 run function dke:raid/cg_off
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.8 0.3
kill @e[type=minecraft:end_crystal,tag=dke.p1c]
tellraw @s {"text":"Cristales rotos: empieza el final de Set of Fools","color":"light_purple"}
