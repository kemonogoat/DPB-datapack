# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v189: gateway del inicio de Chaos Prison: 1-20 se abre (radio 0-6), 20-50 gira, 50 se cierra / ejecutor: servidor (compat/phase_tick, si existe dke.p1gw) / forzar: function dke:p1s/cpi_end
scoreboard players add $gwt dke.p1s 1
scoreboard players set #r dke.p1s 20
scoreboard players operation #r dke.p1s < $gwt dke.p1s
scoreboard players operation #r dke.p1s *= $30 dke.p1s
execute store result storage dke:p1s gw.r double 0.01 run scoreboard players get #r dke.p1s
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run tp @s ~ ~ ~ ~7 0
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run function dke:p1s/gw_fx with storage dke:p1s gw
execute if score $gwt dke.p1s matches 1 as @e[type=minecraft:marker,tag=dke.p1gw] at @s run function dke:p1s/gw_open
execute if score $gwt dke.p1s matches 50.. as @e[type=minecraft:marker,tag=dke.p1gw] at @s run dpbvfx shape portal 1 0 C060FF 0,0,0,4,0.5,4,1.5,200
execute if score $gwt dke.p1s matches 50.. as @e[type=minecraft:marker,tag=dke.p1gw] at @s run playsound minecraft:block.respawn_anchor.deplete hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.4
execute if score $gwt dke.p1s matches 50.. run kill @e[type=minecraft:marker,tag=dke.p1gw]
