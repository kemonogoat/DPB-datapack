# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador (3 impactos), en su posicion. Jaula electrica 4x4 sin techo y 3 de alto durante 10 s: 4 breeze rod en las esquinas y 2 lineas de cable (alturas 0,8 y 2,2) alrededor. Tocar el cable = 10 hp cada 0,5 s
scoreboard players set @s dke.spc 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.cr.cg"]}
summon minecraft:item_display ~-2 ~1.75 ~-2 {Tags:["dke.cr.cgr"],item:{id:"minecraft:breeze_rod",count:1},item_display:"fixed",billboard:"vertical",teleport_duration:1,view_range:6f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,-0.38268f,0.92388f],right_rotation:[0f,0f,0f,1f],scale:[3f,3f,3f],translation:[0f,0f,0f]}}
summon minecraft:item_display ~-2 ~1.75 ~2 {Tags:["dke.cr.cgr"],item:{id:"minecraft:breeze_rod",count:1},item_display:"fixed",billboard:"vertical",teleport_duration:1,view_range:6f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,-0.38268f,0.92388f],right_rotation:[0f,0f,0f,1f],scale:[3f,3f,3f],translation:[0f,0f,0f]}}
summon minecraft:item_display ~2 ~1.75 ~-2 {Tags:["dke.cr.cgr"],item:{id:"minecraft:breeze_rod",count:1},item_display:"fixed",billboard:"vertical",teleport_duration:1,view_range:6f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,-0.38268f,0.92388f],right_rotation:[0f,0f,0f,1f],scale:[3f,3f,3f],translation:[0f,0f,0f]}}
summon minecraft:item_display ~2 ~1.75 ~2 {Tags:["dke.cr.cgr"],item:{id:"minecraft:breeze_rod",count:1},item_display:"fixed",billboard:"vertical",teleport_duration:1,view_range:6f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,-0.38268f,0.92388f],right_rotation:[0f,0f,0f,1f],scale:[3f,3f,3f],translation:[0f,0f,0f]}}
playsound dke:omt.electric1 hostile @a[distance=..60] ~ ~ ~ 2 1
playsound minecraft:block.beacon.activate hostile @a[distance=..60] ~ ~ ~ 1.5 1.6
