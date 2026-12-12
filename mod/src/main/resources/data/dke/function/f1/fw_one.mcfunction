# ejecutor: cohete de ballesta. Sin tiempo de vida propio (no explota en el aire); al impactar con una entidad explota normalmente
execute unless score @s dke.f1b matches 1.. run data modify entity @s LifeTime set value 400
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 60.. run return run kill @s
execute positioned ^ ^ ^1.6 unless block ~ ~ ~ #minecraft:air run kill @s
