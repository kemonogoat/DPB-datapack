# Ultimate v220: golpe del fireshot grande (vara gigante): el doble (40) + ceguera y veneno como el fireshot / ejecutor: jugador / forzar: /function dke:force/chimera_fire
damage @s 40 minecraft:player_attack
effect give @s minecraft:blindness 1 0 true
effect give @s minecraft:poison 2 0 true
scoreboard players set @s dke.crb 10
playsound minecraft:entity.generic.extinguish_fire hostile @a[distance=..48] ~ ~1 ~ 1.5 0.8
