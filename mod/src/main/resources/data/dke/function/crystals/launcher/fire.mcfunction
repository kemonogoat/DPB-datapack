playsound entity.drowned.shoot block @a[predicate=dke:dragon_lair,predicate=dke:flying] ~ ~ ~ 2.1 1 1
summon item_display ~ ~ ~ {Tags:[dke.projectile,dke.projectile.eye,dke.entity,dke.ticking,dke.requires_dragon,smithed.entity,smithed.strict],brightness:{block:15,sky:15},teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2f,2f,2f],right_rotation:[0f,0f,0f,1f]}}
execute positioned ~ ~ ~ as @n[tag=dke.projectile.eye] run tp @s ~ ~ ~ ~ ~
# DPB mod 1.0.35: el item_display va vacio y el ojo lo dibuja el mod girando, con aura, aro, estela y chispas (TowerFx) / ejecutor: torre / forzar: /dpb attack cp/t3
execute as @n[type=minecraft:item_display,tag=dke.projectile.eye] run dpbhook tower eye @s
