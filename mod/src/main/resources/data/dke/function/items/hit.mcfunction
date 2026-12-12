playsound entity.dragon_fireball.explode player @a ~ ~ ~ 2.1 1.2
playsound entity.ender_dragon.growl player @a ~ ~ ~ 0.7 1.6
particle dragon_breath ~ ~ ~ 0.3 0.3 0.3 0.05 10 normal
execute as @e[distance=..1,type=!ender_dragon] run damage @s 15.0 minecraft:arrow by @p[predicate=dke:enchantments/exhalation] from @n[tag=dke.exhalation_arrow,distance=..8]