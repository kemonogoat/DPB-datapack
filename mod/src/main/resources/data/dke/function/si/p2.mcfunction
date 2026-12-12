# DPB mod 1.0.9: el aleteo y el viento de la subida pasan a si/snd (t327-338) / ejecutor: servidor (si/run, t327) / forzar: function dke:force/summon_intro
# Ultimate v188 (huevo = block_display): fin de la parte 1: suena el intro theme parte 2 (246 ticks) y el dragon sale disparado al cielo / ejecutor: servidor (si/run, t 327) / forzar: automatico
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.si_p2 music @s ~ ~ ~ 1 1 1
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:cloud ~ ~-2 ~ 3 0.5 3 0.05 40 force
# DPB mod 1.0.12: el huevo (block_display) se vuelve aire y sin contorno: desde aqui lo dibuja el mod subiendo con las alas, las 2 llaves y el cofre de ender (IntroRelics; las alas suben 100 bloques mas que la entidad) / ejecutor: servidor (si/run, t 327) / forzar: function dke:force/summon_intro
execute as @e[type=minecraft:block_display,tag=dke.si.e] run data merge entity @s {block_state:{Name:"minecraft:air"},Glowing:0b}
