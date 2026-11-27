# ejecutor: jugador objetivo con >= 5 cargas (posicion de contexto = breeze). Laser: dano acumulado (2 hp por carga, 20 hp a 10 cargas) que ignora armadura, y la carga se reinicia
scoreboard players set $bgn dke.cr 0
execute at @s run function dke:cr/body
execute positioned ~ ~1.3 ~ facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run function dke:cr/bg_beam
execute if score @s dke.cgc matches 5.. if score @s dke.cgc matches ..5 run damage @s 10 dke:guardian_hit
execute if score @s dke.cgc matches 6.. if score @s dke.cgc matches ..6 run damage @s 12 dke:guardian_hit
execute if score @s dke.cgc matches 7.. if score @s dke.cgc matches ..7 run damage @s 14 dke:guardian_hit
execute if score @s dke.cgc matches 8.. if score @s dke.cgc matches ..8 run damage @s 16 dke:guardian_hit
execute if score @s dke.cgc matches 9.. if score @s dke.cgc matches ..9 run damage @s 18 dke:guardian_hit
execute if score @s dke.cgc matches 10.. if score @s dke.cgc matches ..10 run damage @s 20 dke:guardian_hit
playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 2 2
# v58: explosion de blast del dragon en 4 capas (fuentes distintas) que se van parando una a una = fade out
execute at @s run playsound dke:blast.explosion neutral @a[distance=..160] ~ ~ ~ 4 1
execute at @s run playsound dke:blast.explosion ambient @a[distance=..160] ~ ~ ~ 4 1
execute at @s run playsound dke:blast.explosion player @a[distance=..160] ~ ~ ~ 4 1
execute at @s run playsound dke:blast.explosion voice @a[distance=..160] ~ ~ ~ 4 1
schedule function dke:cr/bg_f1 12t append
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.3 20 force @a[distance=..64]
scoreboard players set @s dke.cgc 0
kill @e[type=minecraft:marker,tag=dke.cr.t]
