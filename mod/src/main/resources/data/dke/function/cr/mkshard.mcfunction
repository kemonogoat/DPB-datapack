# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# en la posicion de origen; $kind dke.cr = 0 (dragon) / 1 (shulker); marcador dke.cr.t ya creado. La amatista mira al objetivo y vuela recta (sin teledireccion).
summon minecraft:item_display ~ ~ ~ {Tags:["dke.cr.s","dke.cr.n"],teleport_duration:1,item:{id:"minecraft:amethyst_shard",count:1},item_display:"fixed",brightness:{sky:15,block:15},transformation:{left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],right_rotation:[0f,0f,0f,1f],scale:[3.6f,3.6f,3.6f],translation:[0f,0f,0f]}}
scoreboard players operation @e[type=minecraft:item_display,tag=dke.cr.n] dke.crk = $kind dke.cr
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.n] dke.crd 0
execute as @e[type=minecraft:item_display,tag=dke.cr.n] at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ ~
# DPB mod 1.0.33: estela morada de luz en cada amatista (dpbvfx trail). Ejecutor: origen de la amatista. Forzar: /dpb attack crystal_raid (o la raid de blazes)
dpbvfx trail @e[type=minecraft:item_display,tag=dke.cr.n] A040FF 0.45 14 0.6
tag @e[type=minecraft:item_display,tag=dke.cr.n] remove dke.cr.n
