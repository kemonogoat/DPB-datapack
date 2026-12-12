# v176: SUBFASE INICIAL de la Chaos Prison (solo 4 cristales). Ejecutor: dragon recien inicializado. Interruptor: /scoreboard players set $p1on dke.compat 0
# FASE 1 "¿?" (id interno dke.phase=0; Chaos Prison = 2a fase, id 1; Prime = 3a, id 3; Final Roar = 4a, id 4). $p1s = 1 mientras dura; el dragon esta oculto (bajo la isla, como en el dialogo del interludio), invisible, callado y no ataca ni se mueve
# DPB mod 1.0.2g: niebla morada del End: solo en la raid y la Chaos Prison (/dpbvfx fog) / ejecutor: servidor / forzar: /dpbvfx fog <0..1> <ticks>
execute in minecraft:the_end run dpbvfx fog 1 100
# DPB mod 1.0.4: fuera de Prime vuelve el cielo normal del End
execute in minecraft:the_end run dpbvfx skyclear 0
# DPB mod 1.0.4: un dragon que no viene de la invocacion (el de vanilla la primera vez) se quita: se empieza siempre rompiendo las 4 perlas (animacion + raid); ya no hay ojo de inicio que salte la raid / ejecutor: dragon
execute unless score $go dke.si matches 1 run return run dpbhook nofight
execute unless score $p1on dke.compat matches 1 run return 0
scoreboard players set $p1s dke.compat 1
function dke:raid/stop
tag @s add dke.p1pre
scoreboard players set @s dke.phase 0
function dke:compat/phase_apply
data modify entity @s Invisible set value 1b
data modify entity @s Silent set value 1b
data modify entity @s Invulnerable set value 1b
# se quedan 4 cristales: los mas cercanos a N, E, S y O; los demas se quitan sin explosion
tag @e[type=minecraft:end_crystal,tag=dke.p1c] remove dke.p1c
tag @e[type=minecraft:end_crystal,tag=dke.sof0] remove dke.sof0
tag @e[type=minecraft:end_crystal,tag=dke.sof1] remove dke.sof1
tag @e[type=minecraft:end_crystal,tag=dke.sof2] remove dke.sof2
tag @e[type=minecraft:end_crystal,tag=dke.sof3] remove dke.sof3
execute in minecraft:the_end positioned 0 64 -1000 as @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] run function dke:p1s/tag_c0
execute in minecraft:the_end positioned 1000 64 0 as @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] run function dke:p1s/tag_c1
execute in minecraft:the_end positioned 0 64 1000 as @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] run function dke:p1s/tag_c2
execute in minecraft:the_end positioned -1000 64 0 as @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] run function dke:p1s/tag_c3
tag @e[type=minecraft:end_crystal,tag=dke.sof] remove dke.sof
tag @e[type=minecraft:end_crystal,tag=dke.p1c] add dke.sof
# DPB mod 1.0.20: Set of Fools sin cristales del End: se guardan las torres este y oeste (dke.ptw1/ptw3, warden y wither de la intro de la Chaos Prison) y se quitan TODOS los cristales; sin ataques de torre hasta la Chaos Prison / ejecutor: dragon / forzar: function dke:p1s/begin
kill @e[type=minecraft:marker,tag=dke.ptw]
execute as @e[type=minecraft:end_crystal,tag=dke.sof1] at @s run summon minecraft:marker ~ ~1 ~ {Tags:["dke.p1s","dke.ptw","dke.ptw1"]}
execute as @e[type=minecraft:end_crystal,tag=dke.sof3] at @s run summon minecraft:marker ~ ~1 ~ {Tags:["dke.p1s","dke.ptw","dke.ptw3"]}
execute as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] at @s run function dke:p1s/crystal_off
# Ultimate v155: ataques de torre: cooldown fijo de 17 s ($tcv = 340 ticks, tambien durante la raid) / ejecutor: dragon / forzar: function dke:p1s/begin
# (antes 10 s) y habilidades de los cristales a mitad de velocidad
scoreboard players set $tcv dke.f1 340
scoreboard players set $init dke.f1 0
# punto donde estara el dragon en la Chaos Prison (centro, 12 sobre el suelo): ahi cae la estrella
kill @e[type=minecraft:marker,tag=dke.p1tgt]
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.p1s","dke.p1tgt"]}
# sin los rayos/beacons giratorios del centro (solo en la Chaos Prison)
kill @e[tag=dke.hazard]
kill @e[tag=dke.hazard.center]
scoreboard players reset @a dke.pmh
scoreboard players set $pmn dke.compat 1
scoreboard players set $im dke.compat 2
# Ultimate v163: desaparecen los animales y el estanque pasa a lana azul claro
function dke:isl/sof
# Ultimate v165: se reactiva la proteccion de caida en cada pelea
scoreboard players set $fpo dke.isl 0
function dke:p1s/park
# Ultimate v180: si la pelea viene de la invocacion nueva (perlas + animacion) no hay ojo del inicio: la raid empieza ya (si/sof) / ejecutor: dragon / forzar: function dke:p1s/begin
function dke:si/sof
