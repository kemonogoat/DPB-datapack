# ender_attacks:bilinear/erupt (as marcador) Los planos emergen: borde completo y las 20 magical fire charges (10 por plano) en posiciones, sentidos y velocidades ALEATORIOS (sin parejas enfrentadas: evita armonizar los choques)
function ender_attacks:bilinear/border_all
function #ender_attacks:bilinear/on_erupt
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a1"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a1x ender_bil run random value -9000..9000
execute store result score #a1y ender_bil run random value 700..3700
execute store result score #a1v ender_bil run random value 85..115
execute store result score #a1dx ender_bil run random value 0..1
scoreboard players operation #a1dx ender_bil *= #2 ender_bil
scoreboard players remove #a1dx ender_bil 1
execute store result score #a1dy ender_bil run random value 0..1
scoreboard players operation #a1dy ender_bil *= #2 ender_bil
scoreboard players remove #a1dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a2"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a2x ender_bil run random value -9000..9000
execute store result score #a2y ender_bil run random value 700..3700
execute store result score #a2v ender_bil run random value 85..115
execute store result score #a2dx ender_bil run random value 0..1
scoreboard players operation #a2dx ender_bil *= #2 ender_bil
scoreboard players remove #a2dx ender_bil 1
execute store result score #a2dy ender_bil run random value 0..1
scoreboard players operation #a2dy ender_bil *= #2 ender_bil
scoreboard players remove #a2dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a3"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a3x ender_bil run random value -9000..9000
execute store result score #a3y ender_bil run random value 700..3700
execute store result score #a3v ender_bil run random value 85..115
execute store result score #a3dx ender_bil run random value 0..1
scoreboard players operation #a3dx ender_bil *= #2 ender_bil
scoreboard players remove #a3dx ender_bil 1
execute store result score #a3dy ender_bil run random value 0..1
scoreboard players operation #a3dy ender_bil *= #2 ender_bil
scoreboard players remove #a3dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a4"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a4x ender_bil run random value -9000..9000
execute store result score #a4y ender_bil run random value 700..3700
execute store result score #a4v ender_bil run random value 85..115
execute store result score #a4dx ender_bil run random value 0..1
scoreboard players operation #a4dx ender_bil *= #2 ender_bil
scoreboard players remove #a4dx ender_bil 1
execute store result score #a4dy ender_bil run random value 0..1
scoreboard players operation #a4dy ender_bil *= #2 ender_bil
scoreboard players remove #a4dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a5"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a5x ender_bil run random value -9000..9000
execute store result score #a5y ender_bil run random value 700..3700
execute store result score #a5v ender_bil run random value 85..115
execute store result score #a5dx ender_bil run random value 0..1
scoreboard players operation #a5dx ender_bil *= #2 ender_bil
scoreboard players remove #a5dx ender_bil 1
execute store result score #a5dy ender_bil run random value 0..1
scoreboard players operation #a5dy ender_bil *= #2 ender_bil
scoreboard players remove #a5dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a6"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a6x ender_bil run random value -9000..9000
execute store result score #a6y ender_bil run random value 700..3700
execute store result score #a6v ender_bil run random value 85..115
execute store result score #a6dx ender_bil run random value 0..1
scoreboard players operation #a6dx ender_bil *= #2 ender_bil
scoreboard players remove #a6dx ender_bil 1
execute store result score #a6dy ender_bil run random value 0..1
scoreboard players operation #a6dy ender_bil *= #2 ender_bil
scoreboard players remove #a6dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a7"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a7x ender_bil run random value -9000..9000
execute store result score #a7y ender_bil run random value 700..3700
execute store result score #a7v ender_bil run random value 85..115
execute store result score #a7dx ender_bil run random value 0..1
scoreboard players operation #a7dx ender_bil *= #2 ender_bil
scoreboard players remove #a7dx ender_bil 1
execute store result score #a7dy ender_bil run random value 0..1
scoreboard players operation #a7dy ender_bil *= #2 ender_bil
scoreboard players remove #a7dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a8"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a8x ender_bil run random value -9000..9000
execute store result score #a8y ender_bil run random value 700..3700
execute store result score #a8v ender_bil run random value 85..115
execute store result score #a8dx ender_bil run random value 0..1
scoreboard players operation #a8dx ender_bil *= #2 ender_bil
scoreboard players remove #a8dx ender_bil 1
execute store result score #a8dy ender_bil run random value 0..1
scoreboard players operation #a8dy ender_bil *= #2 ender_bil
scoreboard players remove #a8dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a9"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a9x ender_bil run random value -9000..9000
execute store result score #a9y ender_bil run random value 700..3700
execute store result score #a9v ender_bil run random value 85..115
execute store result score #a9dx ender_bil run random value 0..1
scoreboard players operation #a9dx ender_bil *= #2 ender_bil
scoreboard players remove #a9dx ender_bil 1
execute store result score #a9dy ender_bil run random value 0..1
scoreboard players operation #a9dy ender_bil *= #2 ender_bil
scoreboard players remove #a9dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_a10"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[0f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #a10x ender_bil run random value -9000..9000
execute store result score #a10y ender_bil run random value 700..3700
execute store result score #a10v ender_bil run random value 85..115
execute store result score #a10dx ender_bil run random value 0..1
scoreboard players operation #a10dx ender_bil *= #2 ender_bil
scoreboard players remove #a10dx ender_bil 1
execute store result score #a10dy ender_bil run random value 0..1
scoreboard players operation #a10dy ender_bil *= #2 ender_bil
scoreboard players remove #a10dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b1"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b1x ender_bil run random value -9000..9000
execute store result score #b1y ender_bil run random value 700..3700
execute store result score #b1v ender_bil run random value 85..115
execute store result score #b1dx ender_bil run random value 0..1
scoreboard players operation #b1dx ender_bil *= #2 ender_bil
scoreboard players remove #b1dx ender_bil 1
execute store result score #b1dy ender_bil run random value 0..1
scoreboard players operation #b1dy ender_bil *= #2 ender_bil
scoreboard players remove #b1dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b2"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b2x ender_bil run random value -9000..9000
execute store result score #b2y ender_bil run random value 700..3700
execute store result score #b2v ender_bil run random value 85..115
execute store result score #b2dx ender_bil run random value 0..1
scoreboard players operation #b2dx ender_bil *= #2 ender_bil
scoreboard players remove #b2dx ender_bil 1
execute store result score #b2dy ender_bil run random value 0..1
scoreboard players operation #b2dy ender_bil *= #2 ender_bil
scoreboard players remove #b2dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b3"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b3x ender_bil run random value -9000..9000
execute store result score #b3y ender_bil run random value 700..3700
execute store result score #b3v ender_bil run random value 85..115
execute store result score #b3dx ender_bil run random value 0..1
scoreboard players operation #b3dx ender_bil *= #2 ender_bil
scoreboard players remove #b3dx ender_bil 1
execute store result score #b3dy ender_bil run random value 0..1
scoreboard players operation #b3dy ender_bil *= #2 ender_bil
scoreboard players remove #b3dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b4"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b4x ender_bil run random value -9000..9000
execute store result score #b4y ender_bil run random value 700..3700
execute store result score #b4v ender_bil run random value 85..115
execute store result score #b4dx ender_bil run random value 0..1
scoreboard players operation #b4dx ender_bil *= #2 ender_bil
scoreboard players remove #b4dx ender_bil 1
execute store result score #b4dy ender_bil run random value 0..1
scoreboard players operation #b4dy ender_bil *= #2 ender_bil
scoreboard players remove #b4dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b5"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b5x ender_bil run random value -9000..9000
execute store result score #b5y ender_bil run random value 700..3700
execute store result score #b5v ender_bil run random value 85..115
execute store result score #b5dx ender_bil run random value 0..1
scoreboard players operation #b5dx ender_bil *= #2 ender_bil
scoreboard players remove #b5dx ender_bil 1
execute store result score #b5dy ender_bil run random value 0..1
scoreboard players operation #b5dy ender_bil *= #2 ender_bil
scoreboard players remove #b5dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b6"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b6x ender_bil run random value -9000..9000
execute store result score #b6y ender_bil run random value 700..3700
execute store result score #b6v ender_bil run random value 85..115
execute store result score #b6dx ender_bil run random value 0..1
scoreboard players operation #b6dx ender_bil *= #2 ender_bil
scoreboard players remove #b6dx ender_bil 1
execute store result score #b6dy ender_bil run random value 0..1
scoreboard players operation #b6dy ender_bil *= #2 ender_bil
scoreboard players remove #b6dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b7"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b7x ender_bil run random value -9000..9000
execute store result score #b7y ender_bil run random value 700..3700
execute store result score #b7v ender_bil run random value 85..115
execute store result score #b7dx ender_bil run random value 0..1
scoreboard players operation #b7dx ender_bil *= #2 ender_bil
scoreboard players remove #b7dx ender_bil 1
execute store result score #b7dy ender_bil run random value 0..1
scoreboard players operation #b7dy ender_bil *= #2 ender_bil
scoreboard players remove #b7dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b8"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b8x ender_bil run random value -9000..9000
execute store result score #b8y ender_bil run random value 700..3700
execute store result score #b8v ender_bil run random value 85..115
execute store result score #b8dx ender_bil run random value 0..1
scoreboard players operation #b8dx ender_bil *= #2 ender_bil
scoreboard players remove #b8dx ender_bil 1
execute store result score #b8dy ender_bil run random value 0..1
scoreboard players operation #b8dy ender_bil *= #2 ender_bil
scoreboard players remove #b8dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b9"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b9x ender_bil run random value -9000..9000
execute store result score #b9y ender_bil run random value 700..3700
execute store result score #b9v ender_bil run random value 85..115
execute store result score #b9dx ender_bil run random value 0..1
scoreboard players operation #b9dx ender_bil *= #2 ender_bil
scoreboard players remove #b9dx ender_bil 1
execute store result score #b9dy ender_bil run random value 0..1
scoreboard players operation #b9dy ender_bil *= #2 ender_bil
scoreboard players remove #b9dy ender_bil 1
summon minecraft:item_display ~ ~ ~ {Tags:["bl_ball","bl_b10"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"fixed",Rotation:[90f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}
execute store result score #b10x ender_bil run random value -9000..9000
execute store result score #b10y ender_bil run random value 700..3700
execute store result score #b10v ender_bil run random value 85..115
execute store result score #b10dx ender_bil run random value 0..1
scoreboard players operation #b10dx ender_bil *= #2 ender_bil
scoreboard players remove #b10dx ender_bil 1
execute store result score #b10dy ender_bil run random value 0..1
scoreboard players operation #b10dy ender_bil *= #2 ender_bil
scoreboard players remove #b10dy ender_bil 1
