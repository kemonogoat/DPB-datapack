# ender_attacks:trilinear/erupt (as marcador) El cubo emerge: aristas y las 8 magical fire charges en posiciones, sentidos y velocidades ALEATORIOS (sin parejas encaminadas: evita armonizar los choques). Las paredes y el techo los lanza step
function ender_attacks:trilinear/border_all
function #ender_attacks:trilinear/on_erupt
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t1"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t1x ender_tri run random value -3200..3200
execute store result score #t1z ender_tri run random value -3200..3200
execute store result score #t1y ender_tri run random value 700..3000
execute store result score #t1v ender_tri run random value 85..115
execute store result score #t1dx ender_tri run random value 0..1
scoreboard players operation #t1dx ender_tri *= #2 ender_tri
scoreboard players remove #t1dx ender_tri 1
execute store result score #t1dy ender_tri run random value 0..1
scoreboard players operation #t1dy ender_tri *= #2 ender_tri
scoreboard players remove #t1dy ender_tri 1
execute store result score #t1dz ender_tri run random value 0..1
scoreboard players operation #t1dz ender_tri *= #2 ender_tri
scoreboard players remove #t1dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t2"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t2x ender_tri run random value -3200..3200
execute store result score #t2z ender_tri run random value -3200..3200
execute store result score #t2y ender_tri run random value 700..3000
execute store result score #t2v ender_tri run random value 85..115
execute store result score #t2dx ender_tri run random value 0..1
scoreboard players operation #t2dx ender_tri *= #2 ender_tri
scoreboard players remove #t2dx ender_tri 1
execute store result score #t2dy ender_tri run random value 0..1
scoreboard players operation #t2dy ender_tri *= #2 ender_tri
scoreboard players remove #t2dy ender_tri 1
execute store result score #t2dz ender_tri run random value 0..1
scoreboard players operation #t2dz ender_tri *= #2 ender_tri
scoreboard players remove #t2dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t3"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t3x ender_tri run random value -3200..3200
execute store result score #t3z ender_tri run random value -3200..3200
execute store result score #t3y ender_tri run random value 700..3000
execute store result score #t3v ender_tri run random value 85..115
execute store result score #t3dx ender_tri run random value 0..1
scoreboard players operation #t3dx ender_tri *= #2 ender_tri
scoreboard players remove #t3dx ender_tri 1
execute store result score #t3dy ender_tri run random value 0..1
scoreboard players operation #t3dy ender_tri *= #2 ender_tri
scoreboard players remove #t3dy ender_tri 1
execute store result score #t3dz ender_tri run random value 0..1
scoreboard players operation #t3dz ender_tri *= #2 ender_tri
scoreboard players remove #t3dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t4"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t4x ender_tri run random value -3200..3200
execute store result score #t4z ender_tri run random value -3200..3200
execute store result score #t4y ender_tri run random value 700..3000
execute store result score #t4v ender_tri run random value 85..115
execute store result score #t4dx ender_tri run random value 0..1
scoreboard players operation #t4dx ender_tri *= #2 ender_tri
scoreboard players remove #t4dx ender_tri 1
execute store result score #t4dy ender_tri run random value 0..1
scoreboard players operation #t4dy ender_tri *= #2 ender_tri
scoreboard players remove #t4dy ender_tri 1
execute store result score #t4dz ender_tri run random value 0..1
scoreboard players operation #t4dz ender_tri *= #2 ender_tri
scoreboard players remove #t4dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t5"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t5x ender_tri run random value -3200..3200
execute store result score #t5z ender_tri run random value -3200..3200
execute store result score #t5y ender_tri run random value 700..3000
execute store result score #t5v ender_tri run random value 85..115
execute store result score #t5dx ender_tri run random value 0..1
scoreboard players operation #t5dx ender_tri *= #2 ender_tri
scoreboard players remove #t5dx ender_tri 1
execute store result score #t5dy ender_tri run random value 0..1
scoreboard players operation #t5dy ender_tri *= #2 ender_tri
scoreboard players remove #t5dy ender_tri 1
execute store result score #t5dz ender_tri run random value 0..1
scoreboard players operation #t5dz ender_tri *= #2 ender_tri
scoreboard players remove #t5dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t6"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t6x ender_tri run random value -3200..3200
execute store result score #t6z ender_tri run random value -3200..3200
execute store result score #t6y ender_tri run random value 700..3000
execute store result score #t6v ender_tri run random value 85..115
execute store result score #t6dx ender_tri run random value 0..1
scoreboard players operation #t6dx ender_tri *= #2 ender_tri
scoreboard players remove #t6dx ender_tri 1
execute store result score #t6dy ender_tri run random value 0..1
scoreboard players operation #t6dy ender_tri *= #2 ender_tri
scoreboard players remove #t6dy ender_tri 1
execute store result score #t6dz ender_tri run random value 0..1
scoreboard players operation #t6dz ender_tri *= #2 ender_tri
scoreboard players remove #t6dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t7"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t7x ender_tri run random value -3200..3200
execute store result score #t7z ender_tri run random value -3200..3200
execute store result score #t7y ender_tri run random value 700..3000
execute store result score #t7v ender_tri run random value 85..115
execute store result score #t7dx ender_tri run random value 0..1
scoreboard players operation #t7dx ender_tri *= #2 ender_tri
scoreboard players remove #t7dx ender_tri 1
execute store result score #t7dy ender_tri run random value 0..1
scoreboard players operation #t7dy ender_tri *= #2 ender_tri
scoreboard players remove #t7dy ender_tri 1
execute store result score #t7dz ender_tri run random value 0..1
scoreboard players operation #t7dz ender_tri *= #2 ender_tri
scoreboard players remove #t7dz ender_tri 1
summon minecraft:item_display ~ ~ ~ {Tags:["tl_ball","tl_t8"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}
execute store result score #t8x ender_tri run random value -3200..3200
execute store result score #t8z ender_tri run random value -3200..3200
execute store result score #t8y ender_tri run random value 700..3000
execute store result score #t8v ender_tri run random value 85..115
execute store result score #t8dx ender_tri run random value 0..1
scoreboard players operation #t8dx ender_tri *= #2 ender_tri
scoreboard players remove #t8dx ender_tri 1
execute store result score #t8dy ender_tri run random value 0..1
scoreboard players operation #t8dy ender_tri *= #2 ender_tri
scoreboard players remove #t8dy ender_tri 1
execute store result score #t8dz ender_tri run random value 0..1
scoreboard players operation #t8dz ender_tri *= #2 ender_tri
scoreboard players remove #t8dz ender_tri 1
