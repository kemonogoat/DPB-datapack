# ejecutor: jugador objetivo escondido tras un bloque: la carga acumulada se pierde
execute if score @s dke.cgc matches 3.. run playsound minecraft:entity.guardian.hurt hostile @a[distance=..64] ~ ~ ~ 0.6 1.2
scoreboard players set @s dke.cgc 0
