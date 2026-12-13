# DPB mod 1.0.41: rayos de la jaula de la Chaos Prison (antes dragons/thunder_dragon/summon_hazards; las variantes se borraron) / ejecutor: posicion del centro (f1/run) / forzar: empieza la Chaos Prison
# Ultimate v195: los 12 rayos (beacons) de Chaos Prison NACEN EN EL CENTRO y se abren poco a poco hasta su orbita (tick_entities/hazards/arm_grow): radios 13 / 30 / 49 / 69 (3 / 4 / 5 / 6 rayos). Cada rayo y su brazo (marker dke.hz_arm) comparten id dke.hzid; mientras crecen llevan dke.hzg (sin dano) / ejecutor: servidor en el centro de la isla (f1/run) / forzar: function dke:dragons/thunder_dragon/reset_hazards y esperar 1 tick en Chaos Prison
summon marker ~ ~ ~ {Tags:[dke.entity,dke.requires_dragon,dke.hazard.center,smithed.entity,smithed.strict]}
execute rotated 0 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[0f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r1,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 1
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 120 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[120f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r1,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 2
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 240 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[240f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r1,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 3
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 45 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210020}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[45f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r2,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 4
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 135 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210020}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[135f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r2,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 5
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 225 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210020}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[225f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r2,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 6
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 315 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210020}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[315f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r2,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 7
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 0 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210021}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[0f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r3,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 8
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 72 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210021}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[72f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r3,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 9
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 144 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210021}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[144f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r3,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 10
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 216 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210021}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[216f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r3,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 11
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 288 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210021}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[288f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r3,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 12
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
# DPB mod 1.0.35: 4.a hilera de 6 rayos a 69 bloques (20 mas afuera que r3) / ejecutor: servidor en el centro (f1/run) / forzar: function dke:dragons/thunder_dragon/reset_hazards en Chaos Prison
execute rotated 30 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[30f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r4,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 13
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 90 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[90f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r4,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 14
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 150 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[150f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r4,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 15
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 210 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[210f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r4,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 16
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 270 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[270f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r4,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 17
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
execute rotated 330 0 run summon item_display ^ ^ ^0.1 {Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hazard,dke.hazard.thunder,dke.hzg,dke.hznew,smithed.entity,smithed.strict],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
summon marker ~ ~ ~ {Rotation:[330f,0f],Tags:[dke.entity,dke.ticking,dke.requires_dragon,dke.hz_arm,dke.hz_r4,dke.hzg,dke.hznew,smithed.entity,smithed.strict]}
scoreboard players set @e[tag=dke.hznew] dke.hzid 18
scoreboard players set @e[tag=dke.hznew] dke.hzr 0
tag @e[tag=dke.hznew] remove dke.hznew
particle minecraft:flash ~ ~2 ~ 0 0 0 0 2 force @a[distance=..200]
particle minecraft:end_rod ~ ~2 ~ 1 6 1 0.2 80 force @a[distance=..200]
particle minecraft:flame ~ ~1 ~ 1.5 0.5 1.5 0.15 60 force @a[distance=..200]
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6
playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7
