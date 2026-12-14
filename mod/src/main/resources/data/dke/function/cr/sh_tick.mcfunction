# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v234: ice breeze: nevada debajo (cr/ib_snow) / ejecutor: blaze o breeze de Crystal Raid / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# ejecutor: shulker morado, en su posicion (v257, rework). Maquina de estados por shulker (dke.crs, ticks de la fase en dke.crw, disparos hechos en dke.crn). Cualquier dano lo destruye salvo los 3 s iniciales (Invulnerable).
# 0 = 3 s inicial: invulnerable, amatista en mano que sigue al jugador (sin disparar); al acabar pasa a 1
# 1 = espera 0,5 s con la amatista fija (ultima marca) y dispara -> 2 (o 5 si fue el 5.o disparo de la ronda, 6 si fue el 10.o)
# 2 = 1 s sin amatista -> crea otra y pasa a 3;  3 = 0,5 s marcando al jugador -> 1
# 5 = recarga de 5 s entre rondas (el sonido de carga empieza 1,8 s antes de acabar) -> crea amatista y pasa a 3;  6 = tras el ultimo disparo espera 2 s y desaparece
# v58: inmunidad a todo menos jugadores
function dke:cr/imm
execute if score @s dke.crv matches 1 run function dke:cr/ib_snow
execute if score @s dke.crv matches 11 run return run function dke:cb/hb_tick
# v368: BLAST (3) y SONIC (4) llevan su propio ciclo
execute if score @s dke.crv matches 3 run return run function dke:cr/bl_tick
execute if score @s dke.crv matches 4 run return run function dke:cr/sn_tick
execute if score @s dke.crv matches 5 run return run function dke:cr/bg_tick
execute if score @s dke.crv matches 6 run return run function dke:cr/fg_tick
execute if score @s dke.crv matches 7 run return run function dke:cr/ls_tick
execute if score @s dke.crv matches 8 run return run function dke:cr/nb_tick
execute if score @s dke.crv matches 9 run return run function dke:cr/sp_tick
execute if score @s dke.crv matches 10 run return run function dke:cr/mb_tick
# v306: glow SOLO en la recarga (estado 5); el shulker de sonido (crv 2) conserva el suyo
execute unless score @s dke.crv matches 2 if score @s dke.crs matches 5 run data modify entity @s Glowing set value 1b
execute unless score @s dke.crv matches 2 unless score @s dke.crs matches 5 run data modify entity @s Glowing set value 0b
# v264: invulnerabilidad a prueba de todo (tambien jugadores en creativo, que ignoran Invulnerable): en el spawn (estado 0) y en la recarga (estado 5) la vida se restaura cada tick antes de comprobar si lo golpearon
execute unless score @s dke.crv matches 2 if score @s dke.crs matches 0 run data modify entity @s Health set value 1000f
execute unless score @s dke.crv matches 2 if score @s dke.crs matches 5 run data modify entity @s Health set value 1000f
# hielo: invulnerable siempre salvo en el estado 1 (los 0,5 s previos al disparo, cuando dispara)
# v53: hielo vulnerable mientras apunta (estados 3 y 1)
execute if score @s dke.crv matches 1 unless score @s dke.crs matches 1 unless score @s dke.crs matches 3 run data modify entity @s Health set value 1000f
execute store result score @s dke.crh run dpbhook dget health 1
# v272: necesita 2 golpes: cada golpe baja la vida, se cuenta y se restaura
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
scoreboard players add @s dke.crw 1
execute if score @s dke.crv matches 2 run return run function dke:cr/snd_tick
execute if score @s dke.crs matches 0 run function dke:cr/st0
execute if score @s dke.crs matches 1 run function dke:cr/st1
execute if score @s dke.crs matches 2 if score @s dke.crv matches 1 if score @s dke.crw matches 10.. run function dke:cr/st2
execute if score @s dke.crs matches 2 unless score @s dke.crv matches 1 if score @s dke.crw matches 20.. run function dke:cr/st2
execute if score @s dke.crs matches 3 run function dke:cr/st3
execute if score @s dke.crs matches 5 run function dke:cr/st5
execute if score @s dke.crs matches 6 if score @s dke.crw matches 40.. run function dke:cr/st6
execute if score @s dke.crs matches 7 run function dke:cr/st7
