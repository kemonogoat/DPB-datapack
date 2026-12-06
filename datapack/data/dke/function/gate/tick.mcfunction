# Ultimate v138: unica entrada del tick. El datapack esta APAGADO hasta que un jugador entra por primera vez al End ($on dke.gate = 1, se guarda en el mundo).
# Despues calcula el modo reposo: $idl dke.gate = ticks sin pelea (sin dragon, sin Set of Fools, sin respawn, sin pausa); con $idl > 1200 (60 s), $run dke.gate = 1 solo 1 tick por segundo (los efectos sobrantes de los ataques van a 1/20).
# Ejecutor: servidor. Forzar: /function dke:gate/on (encender) | dke:gate/off (apagar para probar la deteccion)
execute unless score $on dke.gate matches 1 in minecraft:the_end if entity @a[distance=0..,limit=1] run scoreboard players set $on dke.gate 1
# Ultimate v139: espada de prueba del QTE (dke:qte/test_sword); corre aunque el datapack este apagado
execute if entity @e[type=minecraft:item_display,tag=dke.qs,limit=1] run function dke:qte/sword_tick
execute unless score $on dke.gate matches 1 run return 0
# Ultimate v180: invocacion nueva: perlas de ender + animacion con el intro theme (dke:si/*; sustituye a dke:sm/* y a la animacion del mod BEI) / ejecutor: servidor / forzar: function dke:force/summon_intro
function dke:si/tick
# Ultimate v168: ISLA JARDIN: la primera vez que se entra al End se crea la isla modificada completa (isl/init -> isl/reset; el cambio de suelo corre aparte en dke:isl/run)
execute unless score $init dke.isl matches 4 run function dke:isl/init
# Ultimate v165: PROTECCION DE CAIDA: el jugador que cae de la isla vuelve a la isla central (hasta que muere el dragon)
execute unless score $fpo dke.isl matches 1 in minecraft:the_end as @a[x=-300,y=-200,z=-300,dx=600,dy=210,dz=600,gamemode=!spectator] at @s run function dke:isl/fall_save
scoreboard players add $idl dke.gate 1
execute if entity @e[type=minecraft:ender_dragon,limit=1] run scoreboard players set $idl dke.gate 0
execute if score $p1s dke.compat matches 1.. run scoreboard players set $idl dke.gate 0
execute if score $pz dke.compat matches 1.. run scoreboard players set $idl dke.gate 0
execute if score respawn_ender_dragon trueEnding_storage matches 0.. run scoreboard players set $idl dke.gate 0
# Ultimate v224: los blazes/breezes de Crystal Raid, sus proyectiles y Chimera Blaze cuentan como pelea (sin dragon iban a 1 tick/s)
execute if entity @e[tag=dke.cr.sh,limit=1] run scoreboard players set $idl dke.gate 0
execute if entity @e[type=minecraft:marker,tag=dke.cr.ib,limit=1] run scoreboard players set $idl dke.gate 0
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run scoreboard players set $idl dke.gate 0
execute if score $idl dke.gate matches 1202.. run scoreboard players set $idl dke.gate 1201
scoreboard players set $run dke.gate 1
execute if score $idl dke.gate matches 1201.. unless score 20tick trueEnding_clock matches 1 run scoreboard players set $run dke.gate 0
function dke:pz/g_advance
function dke:pz/g_tick
function dke:pz/g_te
function dke:pz/g_pin
function dke:compat/phase_tick
function dke:pz/g_f1
function dke:pz/g_tornado
