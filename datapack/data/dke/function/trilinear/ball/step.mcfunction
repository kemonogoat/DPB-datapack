# dke:trilinear/ball/step (as marcador) mueve las 8 cremas en 3D (velocidad individual 85-115 %), rebotan en las caras y chocan entre si; estela, efectos y dano
execute if score #sndcd ender_tri matches 1.. run scoreboard players remove #sndcd ender_tri 1
scoreboard players set #t1b ender_tri 0
scoreboard players set #t2b ender_tri 0
scoreboard players set #t3b ender_tri 0
scoreboard players set #t4b ender_tri 0
scoreboard players set #t5b ender_tri 0
scoreboard players set #t6b ender_tri 0
scoreboard players set #t7b ender_tri 0
scoreboard players set #t8b ender_tri 0
scoreboard players operation #sx ender_tri = #speed ender_tri
scoreboard players operation #sz ender_tri = #speed ender_tri
scoreboard players operation #sz ender_tri *= #80 ender_tri
scoreboard players operation #sz ender_tri /= #100 ender_tri
scoreboard players operation #sy ender_tri = #speed ender_tri
scoreboard players operation #sy ender_tri *= #65 ender_tri
scoreboard players operation #sy ender_tri /= #100 ender_tri
scoreboard players operation #st ender_tri = #t1dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t1v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t1x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t1dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t1v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t1y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t1dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t1v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t1z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t2dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t2v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t2x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t2dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t2v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t2y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t2dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t2v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t2z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t3dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t3v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t3x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t3dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t3v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t3y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t3dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t3v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t3z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t4dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t4v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t4x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t4dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t4v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t4y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t4dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t4v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t4z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t5dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t5v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t5x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t5dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t5v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t5y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t5dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t5v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t5z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t6dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t6v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t6x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t6dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t6v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t6y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t6dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t6v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t6z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t7dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t7v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t7x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t7dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t7v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t7y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t7dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t7v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t7z ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t8dx ender_tri
scoreboard players operation #st ender_tri *= #sx ender_tri
scoreboard players operation #st ender_tri *= #t8v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t8x ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t8dy ender_tri
scoreboard players operation #st ender_tri *= #sy ender_tri
scoreboard players operation #st ender_tri *= #t8v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t8y ender_tri += #st ender_tri
scoreboard players operation #st ender_tri = #t8dz ender_tri
scoreboard players operation #st ender_tri *= #sz ender_tri
scoreboard players operation #st ender_tri *= #t8v ender_tri
scoreboard players operation #st ender_tri /= #100 ender_tri
scoreboard players operation #t8z ender_tri += #st ender_tri
execute if score #t1x ender_tri matches 3750.. run scoreboard players set #t1x ender_tri 3750
execute if score #t1x ender_tri matches 3750.. run scoreboard players set #t1dx ender_tri -1
execute if score #t1x ender_tri matches 3750.. run scoreboard players set #t1b ender_tri 1
execute if score #t1x ender_tri matches ..-3750 run scoreboard players set #t1x ender_tri -3750
execute if score #t1x ender_tri matches ..-3750 run scoreboard players set #t1dx ender_tri 1
execute if score #t1x ender_tri matches ..-3750 run scoreboard players set #t1b ender_tri 1
execute if score #t1y ender_tri matches 3750.. run scoreboard players set #t1y ender_tri 3750
execute if score #t1y ender_tri matches 3750.. run scoreboard players set #t1dy ender_tri -1
execute if score #t1y ender_tri matches 3750.. run scoreboard players set #t1b ender_tri 1
execute if score #t1y ender_tri matches ..250 run scoreboard players set #t1y ender_tri 250
execute if score #t1y ender_tri matches ..250 run scoreboard players set #t1dy ender_tri 1
execute if score #t1y ender_tri matches ..250 run scoreboard players set #t1b ender_tri 1
execute if score #t1z ender_tri matches 3750.. run scoreboard players set #t1z ender_tri 3750
execute if score #t1z ender_tri matches 3750.. run scoreboard players set #t1dz ender_tri -1
execute if score #t1z ender_tri matches 3750.. run scoreboard players set #t1b ender_tri 1
execute if score #t1z ender_tri matches ..-3750 run scoreboard players set #t1z ender_tri -3750
execute if score #t1z ender_tri matches ..-3750 run scoreboard players set #t1dz ender_tri 1
execute if score #t1z ender_tri matches ..-3750 run scoreboard players set #t1b ender_tri 1
execute if score #t2x ender_tri matches 3750.. run scoreboard players set #t2x ender_tri 3750
execute if score #t2x ender_tri matches 3750.. run scoreboard players set #t2dx ender_tri -1
execute if score #t2x ender_tri matches 3750.. run scoreboard players set #t2b ender_tri 1
execute if score #t2x ender_tri matches ..-3750 run scoreboard players set #t2x ender_tri -3750
execute if score #t2x ender_tri matches ..-3750 run scoreboard players set #t2dx ender_tri 1
execute if score #t2x ender_tri matches ..-3750 run scoreboard players set #t2b ender_tri 1
execute if score #t2y ender_tri matches 3750.. run scoreboard players set #t2y ender_tri 3750
execute if score #t2y ender_tri matches 3750.. run scoreboard players set #t2dy ender_tri -1
execute if score #t2y ender_tri matches 3750.. run scoreboard players set #t2b ender_tri 1
execute if score #t2y ender_tri matches ..250 run scoreboard players set #t2y ender_tri 250
execute if score #t2y ender_tri matches ..250 run scoreboard players set #t2dy ender_tri 1
execute if score #t2y ender_tri matches ..250 run scoreboard players set #t2b ender_tri 1
execute if score #t2z ender_tri matches 3750.. run scoreboard players set #t2z ender_tri 3750
execute if score #t2z ender_tri matches 3750.. run scoreboard players set #t2dz ender_tri -1
execute if score #t2z ender_tri matches 3750.. run scoreboard players set #t2b ender_tri 1
execute if score #t2z ender_tri matches ..-3750 run scoreboard players set #t2z ender_tri -3750
execute if score #t2z ender_tri matches ..-3750 run scoreboard players set #t2dz ender_tri 1
execute if score #t2z ender_tri matches ..-3750 run scoreboard players set #t2b ender_tri 1
execute if score #t3x ender_tri matches 3750.. run scoreboard players set #t3x ender_tri 3750
execute if score #t3x ender_tri matches 3750.. run scoreboard players set #t3dx ender_tri -1
execute if score #t3x ender_tri matches 3750.. run scoreboard players set #t3b ender_tri 1
execute if score #t3x ender_tri matches ..-3750 run scoreboard players set #t3x ender_tri -3750
execute if score #t3x ender_tri matches ..-3750 run scoreboard players set #t3dx ender_tri 1
execute if score #t3x ender_tri matches ..-3750 run scoreboard players set #t3b ender_tri 1
execute if score #t3y ender_tri matches 3750.. run scoreboard players set #t3y ender_tri 3750
execute if score #t3y ender_tri matches 3750.. run scoreboard players set #t3dy ender_tri -1
execute if score #t3y ender_tri matches 3750.. run scoreboard players set #t3b ender_tri 1
execute if score #t3y ender_tri matches ..250 run scoreboard players set #t3y ender_tri 250
execute if score #t3y ender_tri matches ..250 run scoreboard players set #t3dy ender_tri 1
execute if score #t3y ender_tri matches ..250 run scoreboard players set #t3b ender_tri 1
execute if score #t3z ender_tri matches 3750.. run scoreboard players set #t3z ender_tri 3750
execute if score #t3z ender_tri matches 3750.. run scoreboard players set #t3dz ender_tri -1
execute if score #t3z ender_tri matches 3750.. run scoreboard players set #t3b ender_tri 1
execute if score #t3z ender_tri matches ..-3750 run scoreboard players set #t3z ender_tri -3750
execute if score #t3z ender_tri matches ..-3750 run scoreboard players set #t3dz ender_tri 1
execute if score #t3z ender_tri matches ..-3750 run scoreboard players set #t3b ender_tri 1
execute if score #t4x ender_tri matches 3750.. run scoreboard players set #t4x ender_tri 3750
execute if score #t4x ender_tri matches 3750.. run scoreboard players set #t4dx ender_tri -1
execute if score #t4x ender_tri matches 3750.. run scoreboard players set #t4b ender_tri 1
execute if score #t4x ender_tri matches ..-3750 run scoreboard players set #t4x ender_tri -3750
execute if score #t4x ender_tri matches ..-3750 run scoreboard players set #t4dx ender_tri 1
execute if score #t4x ender_tri matches ..-3750 run scoreboard players set #t4b ender_tri 1
execute if score #t4y ender_tri matches 3750.. run scoreboard players set #t4y ender_tri 3750
execute if score #t4y ender_tri matches 3750.. run scoreboard players set #t4dy ender_tri -1
execute if score #t4y ender_tri matches 3750.. run scoreboard players set #t4b ender_tri 1
execute if score #t4y ender_tri matches ..250 run scoreboard players set #t4y ender_tri 250
execute if score #t4y ender_tri matches ..250 run scoreboard players set #t4dy ender_tri 1
execute if score #t4y ender_tri matches ..250 run scoreboard players set #t4b ender_tri 1
execute if score #t4z ender_tri matches 3750.. run scoreboard players set #t4z ender_tri 3750
execute if score #t4z ender_tri matches 3750.. run scoreboard players set #t4dz ender_tri -1
execute if score #t4z ender_tri matches 3750.. run scoreboard players set #t4b ender_tri 1
execute if score #t4z ender_tri matches ..-3750 run scoreboard players set #t4z ender_tri -3750
execute if score #t4z ender_tri matches ..-3750 run scoreboard players set #t4dz ender_tri 1
execute if score #t4z ender_tri matches ..-3750 run scoreboard players set #t4b ender_tri 1
execute if score #t5x ender_tri matches 3750.. run scoreboard players set #t5x ender_tri 3750
execute if score #t5x ender_tri matches 3750.. run scoreboard players set #t5dx ender_tri -1
execute if score #t5x ender_tri matches 3750.. run scoreboard players set #t5b ender_tri 1
execute if score #t5x ender_tri matches ..-3750 run scoreboard players set #t5x ender_tri -3750
execute if score #t5x ender_tri matches ..-3750 run scoreboard players set #t5dx ender_tri 1
execute if score #t5x ender_tri matches ..-3750 run scoreboard players set #t5b ender_tri 1
execute if score #t5y ender_tri matches 3750.. run scoreboard players set #t5y ender_tri 3750
execute if score #t5y ender_tri matches 3750.. run scoreboard players set #t5dy ender_tri -1
execute if score #t5y ender_tri matches 3750.. run scoreboard players set #t5b ender_tri 1
execute if score #t5y ender_tri matches ..250 run scoreboard players set #t5y ender_tri 250
execute if score #t5y ender_tri matches ..250 run scoreboard players set #t5dy ender_tri 1
execute if score #t5y ender_tri matches ..250 run scoreboard players set #t5b ender_tri 1
execute if score #t5z ender_tri matches 3750.. run scoreboard players set #t5z ender_tri 3750
execute if score #t5z ender_tri matches 3750.. run scoreboard players set #t5dz ender_tri -1
execute if score #t5z ender_tri matches 3750.. run scoreboard players set #t5b ender_tri 1
execute if score #t5z ender_tri matches ..-3750 run scoreboard players set #t5z ender_tri -3750
execute if score #t5z ender_tri matches ..-3750 run scoreboard players set #t5dz ender_tri 1
execute if score #t5z ender_tri matches ..-3750 run scoreboard players set #t5b ender_tri 1
execute if score #t6x ender_tri matches 3750.. run scoreboard players set #t6x ender_tri 3750
execute if score #t6x ender_tri matches 3750.. run scoreboard players set #t6dx ender_tri -1
execute if score #t6x ender_tri matches 3750.. run scoreboard players set #t6b ender_tri 1
execute if score #t6x ender_tri matches ..-3750 run scoreboard players set #t6x ender_tri -3750
execute if score #t6x ender_tri matches ..-3750 run scoreboard players set #t6dx ender_tri 1
execute if score #t6x ender_tri matches ..-3750 run scoreboard players set #t6b ender_tri 1
execute if score #t6y ender_tri matches 3750.. run scoreboard players set #t6y ender_tri 3750
execute if score #t6y ender_tri matches 3750.. run scoreboard players set #t6dy ender_tri -1
execute if score #t6y ender_tri matches 3750.. run scoreboard players set #t6b ender_tri 1
execute if score #t6y ender_tri matches ..250 run scoreboard players set #t6y ender_tri 250
execute if score #t6y ender_tri matches ..250 run scoreboard players set #t6dy ender_tri 1
execute if score #t6y ender_tri matches ..250 run scoreboard players set #t6b ender_tri 1
execute if score #t6z ender_tri matches 3750.. run scoreboard players set #t6z ender_tri 3750
execute if score #t6z ender_tri matches 3750.. run scoreboard players set #t6dz ender_tri -1
execute if score #t6z ender_tri matches 3750.. run scoreboard players set #t6b ender_tri 1
execute if score #t6z ender_tri matches ..-3750 run scoreboard players set #t6z ender_tri -3750
execute if score #t6z ender_tri matches ..-3750 run scoreboard players set #t6dz ender_tri 1
execute if score #t6z ender_tri matches ..-3750 run scoreboard players set #t6b ender_tri 1
execute if score #t7x ender_tri matches 3750.. run scoreboard players set #t7x ender_tri 3750
execute if score #t7x ender_tri matches 3750.. run scoreboard players set #t7dx ender_tri -1
execute if score #t7x ender_tri matches 3750.. run scoreboard players set #t7b ender_tri 1
execute if score #t7x ender_tri matches ..-3750 run scoreboard players set #t7x ender_tri -3750
execute if score #t7x ender_tri matches ..-3750 run scoreboard players set #t7dx ender_tri 1
execute if score #t7x ender_tri matches ..-3750 run scoreboard players set #t7b ender_tri 1
execute if score #t7y ender_tri matches 3750.. run scoreboard players set #t7y ender_tri 3750
execute if score #t7y ender_tri matches 3750.. run scoreboard players set #t7dy ender_tri -1
execute if score #t7y ender_tri matches 3750.. run scoreboard players set #t7b ender_tri 1
execute if score #t7y ender_tri matches ..250 run scoreboard players set #t7y ender_tri 250
execute if score #t7y ender_tri matches ..250 run scoreboard players set #t7dy ender_tri 1
execute if score #t7y ender_tri matches ..250 run scoreboard players set #t7b ender_tri 1
execute if score #t7z ender_tri matches 3750.. run scoreboard players set #t7z ender_tri 3750
execute if score #t7z ender_tri matches 3750.. run scoreboard players set #t7dz ender_tri -1
execute if score #t7z ender_tri matches 3750.. run scoreboard players set #t7b ender_tri 1
execute if score #t7z ender_tri matches ..-3750 run scoreboard players set #t7z ender_tri -3750
execute if score #t7z ender_tri matches ..-3750 run scoreboard players set #t7dz ender_tri 1
execute if score #t7z ender_tri matches ..-3750 run scoreboard players set #t7b ender_tri 1
execute if score #t8x ender_tri matches 3750.. run scoreboard players set #t8x ender_tri 3750
execute if score #t8x ender_tri matches 3750.. run scoreboard players set #t8dx ender_tri -1
execute if score #t8x ender_tri matches 3750.. run scoreboard players set #t8b ender_tri 1
execute if score #t8x ender_tri matches ..-3750 run scoreboard players set #t8x ender_tri -3750
execute if score #t8x ender_tri matches ..-3750 run scoreboard players set #t8dx ender_tri 1
execute if score #t8x ender_tri matches ..-3750 run scoreboard players set #t8b ender_tri 1
execute if score #t8y ender_tri matches 3750.. run scoreboard players set #t8y ender_tri 3750
execute if score #t8y ender_tri matches 3750.. run scoreboard players set #t8dy ender_tri -1
execute if score #t8y ender_tri matches 3750.. run scoreboard players set #t8b ender_tri 1
execute if score #t8y ender_tri matches ..250 run scoreboard players set #t8y ender_tri 250
execute if score #t8y ender_tri matches ..250 run scoreboard players set #t8dy ender_tri 1
execute if score #t8y ender_tri matches ..250 run scoreboard players set #t8b ender_tri 1
execute if score #t8z ender_tri matches 3750.. run scoreboard players set #t8z ender_tri 3750
execute if score #t8z ender_tri matches 3750.. run scoreboard players set #t8dz ender_tri -1
execute if score #t8z ender_tri matches 3750.. run scoreboard players set #t8b ender_tri 1
execute if score #t8z ender_tri matches ..-3750 run scoreboard players set #t8z ender_tri -3750
execute if score #t8z ender_tri matches ..-3750 run scoreboard players set #t8dz ender_tri 1
execute if score #t8z ender_tri matches ..-3750 run scoreboard players set #t8b ender_tri 1
function dke:trilinear/ball/col_t1_t2
function dke:trilinear/ball/col_t1_t3
function dke:trilinear/ball/col_t1_t4
function dke:trilinear/ball/col_t1_t5
function dke:trilinear/ball/col_t1_t6
function dke:trilinear/ball/col_t1_t7
function dke:trilinear/ball/col_t1_t8
function dke:trilinear/ball/col_t2_t3
function dke:trilinear/ball/col_t2_t4
function dke:trilinear/ball/col_t2_t5
function dke:trilinear/ball/col_t2_t6
function dke:trilinear/ball/col_t2_t7
function dke:trilinear/ball/col_t2_t8
function dke:trilinear/ball/col_t3_t4
function dke:trilinear/ball/col_t3_t5
function dke:trilinear/ball/col_t3_t6
function dke:trilinear/ball/col_t3_t7
function dke:trilinear/ball/col_t3_t8
function dke:trilinear/ball/col_t4_t5
function dke:trilinear/ball/col_t4_t6
function dke:trilinear/ball/col_t4_t7
function dke:trilinear/ball/col_t4_t8
function dke:trilinear/ball/col_t5_t6
function dke:trilinear/ball/col_t5_t7
function dke:trilinear/ball/col_t5_t8
function dke:trilinear/ball/col_t6_t7
function dke:trilinear/ball/col_t6_t8
function dke:trilinear/ball/col_t7_t8
execute store result storage dke:trilinear i_t1.x double 0.01 run scoreboard players get #t1x ender_tri
execute store result storage dke:trilinear i_t1.y double 0.01 run scoreboard players get #t1y ender_tri
execute store result storage dke:trilinear i_t1.z double 0.01 run scoreboard players get #t1z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t1,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t1
execute store result storage dke:trilinear i_t2.x double 0.01 run scoreboard players get #t2x ender_tri
execute store result storage dke:trilinear i_t2.y double 0.01 run scoreboard players get #t2y ender_tri
execute store result storage dke:trilinear i_t2.z double 0.01 run scoreboard players get #t2z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t2,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t2
execute store result storage dke:trilinear i_t3.x double 0.01 run scoreboard players get #t3x ender_tri
execute store result storage dke:trilinear i_t3.y double 0.01 run scoreboard players get #t3y ender_tri
execute store result storage dke:trilinear i_t3.z double 0.01 run scoreboard players get #t3z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t3,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t3
execute store result storage dke:trilinear i_t4.x double 0.01 run scoreboard players get #t4x ender_tri
execute store result storage dke:trilinear i_t4.y double 0.01 run scoreboard players get #t4y ender_tri
execute store result storage dke:trilinear i_t4.z double 0.01 run scoreboard players get #t4z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t4,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t4
execute store result storage dke:trilinear i_t5.x double 0.01 run scoreboard players get #t5x ender_tri
execute store result storage dke:trilinear i_t5.y double 0.01 run scoreboard players get #t5y ender_tri
execute store result storage dke:trilinear i_t5.z double 0.01 run scoreboard players get #t5z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t5,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t5
execute store result storage dke:trilinear i_t6.x double 0.01 run scoreboard players get #t6x ender_tri
execute store result storage dke:trilinear i_t6.y double 0.01 run scoreboard players get #t6y ender_tri
execute store result storage dke:trilinear i_t6.z double 0.01 run scoreboard players get #t6z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t6,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t6
execute store result storage dke:trilinear i_t7.x double 0.01 run scoreboard players get #t7x ender_tri
execute store result storage dke:trilinear i_t7.y double 0.01 run scoreboard players get #t7y ender_tri
execute store result storage dke:trilinear i_t7.z double 0.01 run scoreboard players get #t7z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t7,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t7
execute store result storage dke:trilinear i_t8.x double 0.01 run scoreboard players get #t8x ender_tri
execute store result storage dke:trilinear i_t8.y double 0.01 run scoreboard players get #t8y ender_tri
execute store result storage dke:trilinear i_t8.z double 0.01 run scoreboard players get #t8z ender_tri
execute as @e[type=minecraft:item_display,tag=tl_t8,limit=1] run function dke:trilinear/ball/move with storage dke:trilinear i_t8
# DPB mod 1.0.6: rebote contra el terreno (suelo, pilares, relieve): mira 1.8 bloques por delante en cada eje; si la bola ya esta dentro de un bloque no se comprueba (la deja salir)
execute as @e[type=minecraft:item_display,tag=tl_t1,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t1
execute as @e[type=minecraft:item_display,tag=tl_t2,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t2
execute as @e[type=minecraft:item_display,tag=tl_t3,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t3
execute as @e[type=minecraft:item_display,tag=tl_t4,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t4
execute as @e[type=minecraft:item_display,tag=tl_t5,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t5
execute as @e[type=minecraft:item_display,tag=tl_t6,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t6
execute as @e[type=minecraft:item_display,tag=tl_t7,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t7
execute as @e[type=minecraft:item_display,tag=tl_t8,limit=1] at @s if block ~ ~ ~ #dke:nonsolid run function dke:trilinear/ball/terr_t8
execute as @e[type=minecraft:item_display,tag=tl_ball] at @s run function dke:trilinear/ball/trail
execute if score #t1b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t1] at @s run function dke:trilinear/ball/bounce
execute if score #t1b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t1] at @s run function dke:trilinear/ball/clash
execute if score #t2b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t2] at @s run function dke:trilinear/ball/bounce
execute if score #t2b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t2] at @s run function dke:trilinear/ball/clash
execute if score #t3b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t3] at @s run function dke:trilinear/ball/bounce
execute if score #t3b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t3] at @s run function dke:trilinear/ball/clash
execute if score #t4b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t4] at @s run function dke:trilinear/ball/bounce
execute if score #t4b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t4] at @s run function dke:trilinear/ball/clash
execute if score #t5b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t5] at @s run function dke:trilinear/ball/bounce
execute if score #t5b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t5] at @s run function dke:trilinear/ball/clash
execute if score #t6b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t6] at @s run function dke:trilinear/ball/bounce
execute if score #t6b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t6] at @s run function dke:trilinear/ball/clash
execute if score #t7b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t7] at @s run function dke:trilinear/ball/bounce
execute if score #t7b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t7] at @s run function dke:trilinear/ball/clash
execute if score #t8b ender_tri matches 1 as @e[type=minecraft:item_display,tag=tl_t8] at @s run function dke:trilinear/ball/bounce
execute if score #t8b ender_tri matches 2 as @e[type=minecraft:item_display,tag=tl_t8] at @s run function dke:trilinear/ball/clash
execute as @e[type=minecraft:item_display,tag=tl_ball] at @s as @a[gamemode=!creative,gamemode=!spectator,distance=..2.6] unless score @s ender_tri_imm matches 1.. run function dke:trilinear/hit
