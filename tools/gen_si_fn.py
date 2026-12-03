# Escribe las funciones de logica de dke:si/* (Ultimate v180). Uso: python3 gen_si_fn.py <data/dke/function>
import os, sys
os.chdir(sys.argv[1])
V = "# Ultimate v184: "
F = {}
F["si/tick"] = V + """INVOCACION NUEVA (sustituye la del mod BEI): perlas de ender en el borde del portal y animacion sincronizada con el intro theme / ejecutor: servidor (gate/tick) / forzar: function dke:force/summon_intro (animacion) | dke:force/summon_pearls (perlas)
execute if score $si dke.si matches 1 run scoreboard players set $idl dke.gate 0
execute if score $si dke.si matches 1 run return run function dke:si/run
scoreboard players add $pc dke.si 1
execute if score $pc dke.si matches 20.. run function dke:si/pl_chk
execute as @e[type=minecraft:item_display,tag=dke.si.pl] at @s run function dke:si/pl_tick"""
F["si/pl_chk"] = V + """cada segundo: pone las 4 perlas si se puede invocar al dragon (sin dragon, sin Set of Fools, isla hecha, alguien cerca) y las quita si no / ejecutor: servidor (si/tick) / forzar: function dke:force/summon_pearls
scoreboard players set $pc dke.si 0
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run function dke:si/pl_off
execute if score $p1s dke.compat matches 1.. run return run function dke:si/pl_off
execute unless score $init dke.isl matches 4 run return 0
execute if entity @e[type=minecraft:item_display,tag=dke.si.pl,limit=1] run return 0
execute in minecraft:the_end unless loaded 0 64 0 run return 0
execute in minecraft:the_end unless entity @a[x=0,y=64,z=0,distance=..160,gamemode=!spectator,limit=1] run return 0
function dke:si/pl_spawn"""
F["si/pl_off"] = V + """quita las perlas (hay dragon o pelea) / ejecutor: servidor (si/pl_chk) / forzar: function dke:si/pl_off
kill @e[type=minecraft:item_display,tag=dke.si.pl]"""
F["si/pl_spawn"] = V + """4 perlas de ender en el borde del portal (N, E, S, O a 7 bloques del centro, donde iban los cristales de invocacion) / ejecutor: servidor (si/pl_chk) / forzar: function dke:force/summon_pearls
kill @e[type=minecraft:item_display,tag=dke.si.pl]
scoreboard players set $go dke.si 0
execute in minecraft:the_end positioned 7.5 0 0.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:90}
execute in minecraft:the_end positioned -6.5 0 0.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:270}
execute in minecraft:the_end positioned 0.5 0 7.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:0}
execute in minecraft:the_end positioned 0.5 0 -6.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:180}"""
F["si/pl_one"] = V + """macro r: una perla plana (item_display fixed = 1 pixel de grosor) que gira y flota / ejecutor: servidor en su sitio (si/pl_spawn) / forzar: function dke:force/summon_pearls
$summon minecraft:item_display ~ ~ ~ {Tags:["dke.si","dke.si.pl"],Rotation:[$(r)f,0f],item:{id:"minecraft:ender_pearl",count:1},item_display:"fixed",billboard:"fixed",teleport_duration:1,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.4f,1.4f,1.4f]}}
particle minecraft:reverse_portal ~ ~ ~ 0.2 0.2 0.2 0.3 20 force"""
F["si/pl_tick"] = V + """cada perla: gira, sube y baja, brilla; si un jugador esta a 2 bloques desaparece / ejecutor: perla dke.si.pl / forzar: automatico
execute if entity @a[distance=..2.5,gamemode=!spectator,limit=1] run return run function dke:si/pl_take
tp @s ~ ~ ~ ~5 ~
execute store result score #b dke.si run time query gametime
scoreboard players operation #b dke.si %= #40 dke.si
execute if score #b dke.si matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0f,0.25f,0f]}}
execute if score #b dke.si matches 20 run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0f,0f,0f]}}
execute if score #b dke.si matches 5 run particle minecraft:portal ~ ~ ~ 0.15 0.2 0.15 0.4 6 force
execute if score #b dke.si matches 25 run particle minecraft:end_rod ~ ~0.2 ~ 0.15 0.15 0.15 0.01 1 force"""
F["si/pl_take"] = V + """la perla desaparece con el sonido del ojo de ender que se rompe; con las 4 empieza la animacion / ejecutor: perla dke.si.pl / forzar: automatico
particle minecraft:item{item:{id:"minecraft:ender_pearl",count:1}} ~ ~ ~ 0.12 0.12 0.12 0.08 14 force
particle minecraft:portal ~ ~ ~ 0.2 0.3 0.2 0.8 30 force
playsound minecraft:entity.ender_eye.death neutral @a ~ ~ ~ 1.5 1
kill @s
execute unless entity @e[type=minecraft:item_display,tag=dke.si.pl,limit=1] run function dke:si/start"""
F["si/start"] = V + """empieza la animacion de invocacion: intro theme parte 1 (327 ticks) y espiral hacia el centro / ejecutor: servidor / forzar: function dke:force/summon_intro
function dke:si/kill
scoreboard players set $si dke.si 1
scoreboard players set $t dke.si 0
scoreboard players set $go dke.si 0
stopsound @a music dke:music.p1_pre
scoreboard players reset @a dke.ma
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.si_p1 music @s ~ ~ ~ 1 1 1
execute in minecraft:the_end positioned 0.5 0 0.5 positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.si","dke.si.c"]}"""
F["si/run"] = V + """cada tick de la animacion ($t): 0-41 espiral | 42 ojo | 42-259 bloom | 260-275 bloom -> dragon | 276-287 alas | 288-326 aleteo | 327 parte 2, sube | 341 explosion | 549 dragon y cristales (en el fade out de la parte 2) | 573 raid + tema 1-3 (v184). Golpear o disparar al ojo (42-340) lo salta / ejecutor: servidor (si/tick) / forzar: function dke:force/summon_intro
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run function dke:si/abort
execute if score $t dke.si matches ..41 store result storage dke:si t int 1 run scoreboard players get $t dke.si
execute if score $t dke.si matches ..41 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run function dke:si/sp_go with storage dke:si
execute if score $t dke.si matches 42 run function dke:si/eye_on
execute if score $t dke.si matches 43..326 as @e[type=minecraft:item_display,tag=dke.si.e] at @s run function dke:si/e_mv {d:0.085}
execute if score $t dke.si matches 278 run function dke:si/wing_fx
execute if score $t dke.si matches 327 run function dke:si/p2
execute if score $t dke.si matches 327..340 run function dke:si/up_mv
execute if score $t dke.si matches 42..340 run function dke:si/hit_chk
execute unless score $si dke.si matches 1 run return 0
execute if score $t dke.si matches 42..340 run function dke:si/draw
execute if score $t dke.si matches 341 run function dke:si/boom
execute if score $t dke.si matches 341..372 run function dke:si/sw
execute if score $t dke.si matches 342..440 run function dke:si/after
execute if score $t dke.si matches 525..548 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run particle minecraft:reverse_portal ~ ~2 ~ 1.5 3 1.5 0.6 25 force
execute if score $t dke.si matches 549.. run return run function dke:si/finish
scoreboard players add $t dke.si 1"""
F["si/sp_go"] = V + """macro t: dibuja el fotograma t de la espiral / ejecutor: marcador dke.si.c / forzar: automatico (si/run)
$function dke:si/sp/t$(t)"""
F["si/eye_on"] = V + """segundo 2,10: aparece el ojo de ender (display dke.si.e) y su interaccion dke.si.ei (cuerpo a cuerpo) 4 bloques sobre el pincho / ejecutor: servidor (si/run) / forzar: automatico
execute as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s positioned ~ ~4 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["dke.si","dke.si.e"],item:{id:"minecraft:ender_eye",count:1},billboard:"center",teleport_duration:1,Glowing:1b,glow_color_override:11550975,brightness:{sky:15,block:15},view_range:4f,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f]}}
execute as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s positioned ~ ~2.55 ~ run summon minecraft:interaction ~ ~ ~ {Tags:["dke.si","dke.si.ei"],width:3f,height:2.9f,response:1b}
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:reverse_portal ~ ~ ~ 0.6 0.6 0.6 1 120 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run playsound minecraft:block.end_portal_frame.fill neutral @a ~ ~ ~ 4 0.6 0.4"""
F["si/e_mv"] = V + """macro d: el ojo sube d bloques y la interaccion lo sigue / ejecutor: ojo dke.si.e / forzar: automatico
$tp @s ~ ~$(d) ~
$execute positioned ~ ~$(d) ~ run tp @e[type=minecraft:interaction,tag=dke.si.ei] ~ ~-1.45 ~"""
F["si/hit_chk"] = V + """golpe cuerpo a cuerpo a la interaccion o proyectil (#dke:projectile) junto al ojo: salta la animacion / ejecutor: servidor (si/run) / forzar: function dke:si/skip
execute as @e[type=minecraft:interaction,tag=dke.si.ei] if data entity @s attack run return run function dke:si/skip
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s if entity @e[type=#dke:projectile,distance=..2.6,limit=1] run return run function dke:si/skip"""
F["si/draw"] = V + """cada 2 ticks elige el fotograma (prefijo p + numero n en storage dke:si) y lo dibuja mirando a cada jugador / ejecutor: servidor (si/run) / forzar: automatico
scoreboard players operation #m dke.si = $t dke.si
scoreboard players operation #m dke.si %= #2 dke.si
execute if score #m dke.si matches 1 run return 0
execute if score $t dke.si matches 42..61 run data modify storage dke:si p set value "b_g"
execute if score $t dke.si matches 42..61 store result storage dke:si n int 1 run function dke:si/fr {a:42,d:5,m:4,o:1}
execute if score $t dke.si matches 62..259 run data modify storage dke:si p set value "b_f"
execute if score $t dke.si matches 62..259 store result storage dke:si n int 1 run function dke:si/fr {a:62,d:2,m:4,o:0}
execute if score $t dke.si matches 260..275 run data modify storage dke:si p set value "m"
execute if score $t dke.si matches 260..275 store result storage dke:si n int 1 run function dke:si/fr {a:260,d:2,m:8,o:1}
execute if score $t dke.si matches 276..287 run data modify storage dke:si p set value "s"
execute if score $t dke.si matches 276..287 store result storage dke:si n int 1 run function dke:si/fr {a:276,d:2,m:6,o:1}
execute if score $t dke.si matches 288..326 run data modify storage dke:si p set value "i"
execute if score $t dke.si matches 288..326 store result storage dke:si n int 1 run function dke:si/fr {a:288,d:2,m:6,o:0}
execute if score $t dke.si matches 327..340 run data modify storage dke:si p set value "up"
execute if score $t dke.si matches 327..340 run data modify storage dke:si n set value ""
execute as @a[predicate=dke:music_zone] run function dke:si/view with storage dke:si"""
F["si/fr"] = V + """macro a,d,m,o: numero de fotograma = ((t - a) / d) % m + o (devuelve el valor) / ejecutor: servidor (si/draw) / forzar: automatico
scoreboard players operation #f dke.si = $t dke.si
$scoreboard players remove #f dke.si $(a)
$scoreboard players set #d dke.si $(d)
scoreboard players operation #f dke.si /= #d dke.si
$scoreboard players set #d dke.si $(m)
scoreboard players operation #f dke.si %= #d dke.si
$scoreboard players add #f dke.si $(o)
return run scoreboard players get #f dke.si"""
F["si/view"] = V + """macro p,n: dibuja la figura si/fig/<p><n> en el ojo mirando al jugador (solo la ve el) / ejecutor: jugador / forzar: automatico (si/draw)
$execute at @e[type=minecraft:item_display,tag=dke.si.e,limit=1] facing entity @s eyes run function dke:si/fig/$(p)$(n)"""
F["si/wing_fx"] = V + """impacto al estirar las alas: onda, destello y aleteo / ejecutor: servidor (si/run, t 278) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.0} ~ ~ ~ 9 3 9 0 160 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 6 0.5"""
F["si/p2"] = V + """fin de la parte 1: suena el intro theme parte 2 (246 ticks) y el dragon sale disparado al cielo / ejecutor: servidor (si/run, t 327) / forzar: automatico
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.si_p2 music @s ~ ~ ~ 1 1 1
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 6 0.8
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:cloud ~ ~-2 ~ 3 0.5 3 0.05 40 force"""
up = [0.4, 0.6, 0.9, 1.3, 1.8, 2.4, 3.0, 3.6, 4.2, 4.8, 5.4, 6.0, 6.6, 7.2]
F["si/up_mv"] = V + "subida rapida del ojo y el dragon (t 327-340, cada vez mas rapido) / ejecutor: servidor (si/run) / forzar: automatico\n" + "\n".join(
    "execute if score $t dke.si matches %d as @e[type=minecraft:item_display,tag=dke.si.e] at @s run function dke:si/e_mv {d:%s}" % (327 + i, v) for i, v in enumerate(up))
F["si/boom"] = V + """el dragon y el ojo explotan en el cielo; queda el marcador dke.si.x para las chispas que caen / ejecutor: servidor (si/run, t 341) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.si","dke.si.x"]}
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run function dke:si/boom_fx
kill @e[type=minecraft:item_display,tag=dke.si.e]
kill @e[type=minecraft:interaction,tag=dke.si.ei]"""
F["si/boom_fx"] = V + """efectos de la explosion del cielo / ejecutor: punto de la explosion / forzar: execute positioned ~ ~10 ~ run function dke:si/boom_fx
particle minecraft:explosion_emitter ~ ~ ~ 2 2 2 0 6 force
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.5} ~ ~ ~ 10 5 10 0 250 force
particle minecraft:dust{color:[0.95,1.0,0.4],scale:1.8} ~ ~ ~ 7 4 7 0 120 force
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.6 150 force
particle minecraft:reverse_portal ~ ~ ~ 3 3 3 2 300 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 12 0.6 0.6
playsound minecraft:entity.firework_rocket.large_blast hostile @a ~ ~ ~ 12 0.7 0.6"""
F["si/sw"] = V + """onda expansiva en el aire tras la explosion: fotograma $t-341 de 32 (si/sw/w0..w31, radio hasta 108) / ejecutor: servidor (si/run, t 341-372) / forzar: automatico
scoreboard players operation #w dke.si = $t dke.si
scoreboard players remove #w dke.si 341
execute store result storage dke:si w int 1 run scoreboard players get #w dke.si
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @a ~ ~ ~ 20 0.6 1
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 20 0.5 1
execute if score #w dke.si matches 4 as @a[predicate=dke:music_zone] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 1 0.5 1
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run function dke:si/sw_go with storage dke:si"""
F["si/sw_go"] = V + """macro w: dibuja el fotograma w de la onda expansiva / ejecutor: marcador dke.si.x / forzar: execute positioned ~ ~20 ~ run function dke:si/sw_go {w:0}
$function dke:si/sw/w$(w)"""
F["si/after"] = V + """tras la explosion caen chispas moradas y amarillas (t 342-440) / ejecutor: servidor (si/run) / forzar: automatico
scoreboard players operation #m dke.si = $t dke.si
scoreboard players operation #m dke.si %= #4 dke.si
execute unless score #m dke.si matches 0 run return 0
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run particle minecraft:falling_dust{block_state:"minecraft:magenta_concrete"} ~ ~ ~ 12 3 12 0 14 force
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run particle minecraft:falling_dust{block_state:"minecraft:yellow_concrete"} ~ ~ ~ 9 3 9 0 6 force
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run particle minecraft:end_rod ~ ~ ~ 10 3 10 0.02 4 force"""
F["si/skip"] = V + """alguien golpeo o disparo al ojo: se salta la animacion y empieza la raid / ejecutor: servidor (si/hit_chk) / forzar: function dke:si/skip
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run kill @e[type=#dke:projectile,distance=..4]
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:explosion_emitter ~ ~ ~ 2 2 2 0 4 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.6 120 force
stopsound @a music dke:music.si_p1
stopsound @a music dke:music.si_p2
function dke:si/finish"""
F["si/finish"] = V + """final: el mod crea el dragon y los pilares con cristales (/end_island dpb_summon); quedan solo los 4 cristales N/E/S/O, que aparecen con una explosion; $go hace que p1s/begin empiece la raid sin el ojo / ejecutor: servidor / forzar: function dke:si/finish
function dke:si/kill
scoreboard players set $si dke.si 0
scoreboard players set $t dke.si 0
scoreboard players set $go dke.si 1
function dke:si/cmd {c:"end_island dpb_summon"}
tag @e[type=minecraft:end_crystal] remove dke.si.k
execute in minecraft:the_end positioned 0 64 -1000 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute in minecraft:the_end positioned 1000 64 0 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute in minecraft:the_end positioned 0 64 1000 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute in minecraft:the_end positioned -1000 64 0 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b},tag=!dke.si.k] run kill @s
execute as @e[type=minecraft:end_crystal,tag=dke.si.k] at @s run function dke:si/cr_fx
execute as @a[predicate=dke:music_zone] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 1 0.7 1
tag @e[type=minecraft:end_crystal] remove dke.si.k"""
F["si/cr_fx"] = V + """explosion de aparicion de cada cristal, solo particulas (v182: el sonido es uno solo, en si/finish) / ejecutor: cristal / forzar: execute as @n[type=end_crystal] at @s run function dke:si/cr_fx
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.0} ~ ~1 ~ 2 2 2 0 60 force"""
F["si/cmd"] = V + """macro c: ejecuta un comando del mod (si el mod falta la funcion carga igual) / ejecutor: servidor / forzar: function dke:si/cmd {c:"end_island dpb_summon"}
$$(c)"""
F["si/kill"] = V + """borra todo lo de la invocacion (perlas, marcadores, ojo, interaccion) / ejecutor: cualquiera / forzar: function dke:si/kill
kill @e[tag=dke.si]"""
F["si/abort"] = V + """aparecio un dragon por otro lado: se cancela la animacion / ejecutor: servidor (si/run) / forzar: function dke:si/abort
function dke:si/kill
scoreboard players set $si dke.si 0
scoreboard players set $go dke.si 0
stopsound @a music dke:music.si_p1
stopsound @a music dke:music.si_p2"""
F["si/sof"] = V + """la pelea viene de la invocacion nueva: Set of Fools empieza sin el ojo del inicio (la raid arranca sola con $p1w 0); v181: la raid empieza ya (oleada 1 en el siguiente tick de la raid) sin titulos; v182: sin welcome (antes sonaba 1 tick y se cortaba junto al tema 1-3): v184: el dragon aparece durante el fade out de la parte 2 y la oleada 1 + tema 1-3 (raid/next -> music/rm_set) empiezan 24 ticks despues, al acabar la parte 2, separados del tick del dragon; el ojo de los descansos sigue / ejecutor: dragon (p1s/begin) / forzar: automatico
scoreboard players set $p1w dke.compat 0
scoreboard players set $pmn dke.compat 0
stopsound @a * dke:music.p1_pre
scoreboard players reset @a dke.pmh
function dke:raid/start
scoreboard players set $rt dke.raid 24
scoreboard players set $go dke.si 0"""
F["force/summon_intro"] = V + """PRUEBA: lanza la animacion de invocacion sin recoger las perlas (solo sin dragon) / ejecutor: cualquiera / forzar: function dke:force/summon_intro
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run tellraw @s {"text":"Hay un dragon: no se puede invocar.","color":"red"}
function dke:si/start"""
F["force/summon_pearls"] = V + """PRUEBA: vuelve a poner las 4 perlas ahora / ejecutor: cualquiera / forzar: function dke:force/summon_pearls
function dke:si/abort
function dke:si/pl_spawn"""
for k, v in F.items():
    open(k + ".mcfunction", "w").write(v + "\n")
print(len(F))
