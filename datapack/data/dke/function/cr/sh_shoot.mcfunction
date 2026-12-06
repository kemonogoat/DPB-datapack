# Ultimate v235: fuego: tras el ultimo disparo (estado 6) el aura se apaga con un fundido de 8 ticks / ejecutor: blaze o breeze / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# Ultimate v226: hielo con los mismos efectos que el fuego en azul (shockwave_ice, casquillo azul, chispas); ejecutor: blaze/breeze / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# Ultimate v225: fuego: onda expansiva propia (sprite shockwave, 10 ticks) en la vara + 1 casquillo amarillo que cae y rebota (shells); hielo: destello; chispas del mod en la vara; ejecutor: blaze/breeze / forzar: Crystal Raid o Chimera
# disparo instantaneo (rayo) desde la vara en la direccion marcada; la vara desaparece. v266: variante en dke.crv (0 fuego: 3 rondas de 6 = 18 disparos; 1 hielo: 2 rondas de 6 = 12 disparos)
scoreboard players add @s dke.crn 1
scoreboard players operation @s dke.crm = @s dke.crn
scoreboard players operation @s dke.crm %= $6 dke.cr
scoreboard players operation $cv dke.cr = @s dke.crv
execute if score @s dke.crv matches 0 if score @s dke.crm matches 1..5 run playsound dke:cr.fire_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crv matches 0 if score @s dke.crm matches 0 run playsound dke:cr.fire_crystal_last_shot hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crv matches 0 as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"sprite ~ ~ ~ shockwave ffffff 8 1.2 4 10 face"}
execute if score @s dke.crv matches 0 run function dke:dv/c {c:"shells ~ ~1.2 ~ ffd23a 1 0.22 40"}
execute if score @s dke.crv matches 0 as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"sparks ~ ~ ~ ffa020 10 0.3 10"}
execute if score @s dke.crv matches 1 as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"sprite ~ ~ ~ shockwave_ice ffffff 8 1.2 4 10 face"}
execute if score @s dke.crv matches 1 run function dke:dv/c {c:"shells ~ ~1.2 ~ 8fd8ff 1 0.22 40"}
execute if score @s dke.crv matches 1 as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"sparks ~ ~ ~ 9fdcff 10 0.3 10"}
scoreboard players set $n dke.cr 0
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cr/ray
kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
scoreboard players set @s dke.crw 0
# sin pausa: tras un disparo normal vuelve a crear la vara y a marcar al instante (0,5 s marcando + 0,5 s fija = 1 s)
execute if score @s dke.crm matches 1..5 run function dke:cr/sh_new
execute if score @s dke.crm matches 1..5 run scoreboard players set @s dke.crs 3
# fin de ronda: recarga (estado 5) salvo que fuera el ultimo disparo (estado 6)
execute if score @s dke.crm matches 0 run scoreboard players set @s dke.crs 5
execute if score @s dke.crv matches 0 if score @s dke.crn matches 18.. run scoreboard players set @s dke.crs 6
# v283 SNIPER TOWER: tras el 10.o disparo muere (estado 6)
execute if entity @s[tag=dke.st] if score @s dke.crn matches 10.. run scoreboard players set @s dke.crs 6
execute if score @s dke.crv matches 0 if score @s dke.crs matches 6 run function dke:dv/c {c:"aura @s flame_aura ffffff 2.4 8"}
execute if score @s dke.crs matches 5 run data modify entity @s Invulnerable set value 1b
