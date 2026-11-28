# Ultimate v129: quemadura del suelo: 5 de dano cada 1 s al pisar la obsidiana. Ejecutor: jugador (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fblc 0
execute if score @s dke.fblc matches 1.. run scoreboard players remove @s dke.fblc 1
execute unless entity @e[type=minecraft:marker,tag=dke.fbl.b,distance=..1.0,limit=1] run return 0
execute if score @s dke.fblc matches 1.. run return 0
damage @s 5 minecraft:on_fire
particle minecraft:dust{color:[0.62,0.1,0.95],scale:1.2} ~ ~0.4 ~ 0.3 0.3 0.3 0 8 force @a[distance=..64]
particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.3 0.2 0.3 0.01 4 force @a[distance=..64]
scoreboard players set @s dke.fblc 20
