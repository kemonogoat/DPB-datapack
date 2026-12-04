# Ultimate v195: aparecen las 2 llaves dentro de la prision (trial key naranja dke.pk1, ominosa celeste dke.pk2) y su marcador de giro dke.pkm (centro del dragon) / ejecutor: marcador del cubo dke.p1cube / forzar: automatico (p1s/pk_tick, en Chaos Prison)
summon minecraft:marker ~ ~-1 ~ {Tags:["dke.p1s","dke.pkm"]}
summon minecraft:item_display ^ ^0.5 ^7 {Tags:["dke.p1s","dke.pk","dke.pk1"],item:{id:"minecraft:trial_key",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,glow_color_override:16752448,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.4f,2.4f,2.4f]}}
summon minecraft:item_display ^ ^-2.5 ^-7 {Tags:["dke.p1s","dke.pk","dke.pk2"],item:{id:"minecraft:ominous_trial_key",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,glow_color_override:5631999,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.4f,2.4f,2.4f]}}
particle minecraft:flash ~ ~-1 ~ 0 0 0 0 1 force @a[distance=..200]
particle minecraft:end_rod ~ ~-1 ~ 3 3 3 0.1 40 force @a[distance=..200]
playsound minecraft:block.vault.open_shutter hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
playsound minecraft:block.trial_spawner.ominous_activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
