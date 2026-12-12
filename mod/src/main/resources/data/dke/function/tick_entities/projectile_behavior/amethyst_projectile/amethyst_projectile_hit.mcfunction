playsound block.amethyst_cluster.break block @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
playsound entity.dragon_fireball.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1
particle block{block_state: "minecraft:amethyst_block"} ~ ~ ~ 2 2 2 0.1 15 normal
particle explosion ~ ~ ~ 2 2 2 0 5 force
# v106: las amatistas de HYPER-SHOCK (etiqueta dke.gs.am) hacen 16; las demas (DKE) 8
execute if entity @s[tag=dke.gs.am] as @a[distance=..5] run damage @s 16.0 mob_projectile by @n[type=minecraft:ender_dragon,tag=dke.started]
execute unless entity @s[tag=dke.gs.am] as @a[distance=..5] run damage @s 8.0 mob_projectile by @n[type=minecraft:ender_dragon,tag=dke.started]
kill @s