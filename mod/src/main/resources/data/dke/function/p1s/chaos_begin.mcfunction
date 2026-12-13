# Termina la secuencia de la estrella: termina la fase 1 "¿?" y empieza la fase 2: Chaos Prison. Ejecutor: dragon. Aparece en el centro (12 sobre el suelo, como en la fase 1 original) y se generan TODOS los cristales a la vez (phase1_start -> seq_regen)
tag @s remove dke.p1pre
# DPB mod 1.0.57: sin niebla morada en la Chaos Prison (se ve el cielo) / ejecutor: dragon / forzar: /dpbvfx fog 0 1
execute in minecraft:the_end run dpbvfx fog 0 60
scoreboard players set @s dke.phase 1
scoreboard players set @s dke.shield 1
scoreboard players set @s dke.hp 1024
scoreboard players set @s dke.intro 210
scoreboard players set @s dke.phase_t 0
function dke:compat/phase_apply
data modify entity @s Invulnerable set value 1b
scoreboard players set $p1t dke.compat 0
data modify entity @s Invisible set value 0b
data modify entity @s Silent set value 0b
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run tp @s ~ ~ ~
scoreboard players set $p1s dke.compat 0
scoreboard players set $tcv dke.f1 20
# limpia cualquier ataque de torre a medias de la fase ¿? y fuerza reinicio completo (init: $tc=$tcv=20 ticks, bolsas de ataques, torres)
function dke:f1/off
scoreboard players set $init dke.f1 0
scoreboard players set $tc dke.f1 20
# DPB mod 1.0.2g: 5 s de gracia antes del primer ataque (f1/tick)
scoreboard players set $grace dke.f1 100
scoreboard players set $p1h dke.compat 0
scoreboard players set #seen dke.compat 0
scoreboard players set #cz dke.compat 0
tag @e[type=minecraft:end_crystal,tag=dke.p1c] remove dke.p1c
tag @e[type=minecraft:end_crystal,tag=dke.sof] remove dke.sof
tag @e[type=minecraft:end_crystal,tag=dke.sof0] remove dke.sof0
tag @e[type=minecraft:end_crystal,tag=dke.sof1] remove dke.sof1
tag @e[type=minecraft:end_crystal,tag=dke.sof2] remove dke.sof2
tag @e[type=minecraft:end_crystal,tag=dke.sof3] remove dke.sof3
function dke:compat/phase1_start
kill @e[type=minecraft:marker,tag=dke.p1cube]
summon minecraft:marker ~ ~3 ~ {Tags:["dke.p1s","dke.p1cube"]}
# DPB mod 1.0.2i: al aparecer la jaula sale el titulo de Chaos Prison (ya no se veia)
title @a[predicate=dke:dragon_lair] times 10 80 25
title @a[predicate=dke:dragon_lair] subtitle {"text":""}
title @a[predicate=dke:dragon_lair] title {"text":"> CHAOS PRISON <","color":"#D8B4FE","bold":true}
# Ultimate v26: al entrar a la prision se apaga TODO lo de la raid (Set of Fools viejo, Versus y los clips de fade)
stopsound @a * dke:music.p1_pre
# Ultimate v154: para la musica nueva de la raid (intros/temas de las oleadas 3-7 y outro)
execute as @a run function dke:music/rm_stop
tag @a remove dke.pfd
scoreboard players reset @a dke.pmh
scoreboard players set $pmn dke.compat 2

# Ultimate v163: el pasto y la tierra desaparecen poco a poco y queda end stone. DPB mod 1.0.2g: si la intro (p1s/s3) ya preparo la arena no se repite
execute unless score $bar dke.p1s matches 1 run function dke:isl/barren
scoreboard players set $bar dke.p1s 0
# DPB 1.0: la camara tiembla y entra en modo cinematico: enfoca al dragon en la prision 5 s, pasa por cada jugador y vuelve
execute in minecraft:the_end run dpbvfx shake 1.4 60 fade
execute in minecraft:the_end run dpbvfx cinema @s 100
