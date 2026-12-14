# DPB mod 1.0.69: parte de REAPER (Prime)
# tras el impacto del laser: tajos de la ender blade (solo espada) en rs=8,16,24,32,40; alternan IZQ/DER y NO se pueden esquivar (golpean directo al jugador marcado)
scoreboard players add $rs dke.sq 1
scoreboard players operation $rm dke.sq = $rs dke.sq
scoreboard players set $8 dke.sq 8
scoreboard players operation $rm dke.sq %= $8 dke.sq
execute if score $rs dke.sq matches ..40 if score $rm dke.sq matches 0 as @a[tag=dke.rpr.t,gamemode=!spectator] at @s run function dke:rpr/slash
# Ultimate v115: estela por fotogramas en cada tick y golpe final. Ejecutor: global. Forzar: /function dke:force/reaper
execute if score $rs dke.sq matches 8..47 as @a[tag=dke.rpr.t,gamemode=!spectator] at @s run function dke:rpr/trail
execute if score $rs dke.sq matches 40 as @a[tag=dke.rpr.t,gamemode=!spectator] at @s run function dke:rpr/reap with storage dke:rpr fx
execute if score $rs dke.sq matches 50.. run function dke:rpr/end
