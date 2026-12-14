# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: laser con rayo del mod hasta el pecho (beamto), destello y chispas; ejecutor: jugador objetivo / forzar: Crystal Raid o Chimera
# ejecutor: jugador objetivo con >= 5 cargas (posicion de contexto = breeze). Laser: dano acumulado (2 hp por carga, 20 hp a 10 cargas) que ignora armadura, y la carga se reinicia
scoreboard players set $bgn dke.cr 0
execute at @s run function dke:cr/body
execute positioned ~ ~1.3 ~ run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.t,limit=1] ffffff 0.9 12"}
execute at @s run function dke:dv/c {c:"flash ~ ~1 ~ ffffff 3 8"}
# DPB mod 1.0.5: impacto pixelado BLUE SWIFT donde da el rayo / forzar: /function dke:force/crystal_raid_mob_v {v:5}
execute at @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run function dke:dv/c {c:"phit ~ ~ ~ 1 1.2"}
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
execute at @s run function dke:dv/c {c:"sparks ~ ~1 ~ e8f4ff 18 0.4 14"}
scoreboard players set @s dke.cgc 0
kill @e[type=minecraft:marker,tag=dke.cr.t]
