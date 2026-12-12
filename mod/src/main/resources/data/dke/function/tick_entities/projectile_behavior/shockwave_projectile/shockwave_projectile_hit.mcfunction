playsound block.amethyst_cluster.break block @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
playsound entity.dragon_fireball.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1
particle minecraft:dust{color:[1.0,0.878,0.0],scale:2.0} ~ ~ ~ 0.5 0.5 0.5 0 15 force
particle minecraft:totem_of_undying ~ ~ ~ 0.5 0.5 0.5 0.05 5 force
tag @n[type=minecraft:marker,tag=dke.shockwave.center,distance=..1] add dke.shockwave.active
scoreboard players set @n[type=minecraft:marker,tag=dke.shockwave.center,distance=..1] dke.cooldown 49
kill @s