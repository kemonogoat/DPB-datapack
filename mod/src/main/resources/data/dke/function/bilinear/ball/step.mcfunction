# dke:bilinear/ball/step (as marcador) mueve las 20 magical fire charges (10 por plano; velocidad individual 85-115 %), rebotan en los bordes y chocan entre si; estela, efectos y dano
execute if score #sndcd ender_bil matches 1.. run scoreboard players remove #sndcd ender_bil 1
scoreboard players set #a1b ender_bil 0
scoreboard players set #a2b ender_bil 0
scoreboard players set #a3b ender_bil 0
scoreboard players set #a4b ender_bil 0
scoreboard players set #a5b ender_bil 0
scoreboard players set #a6b ender_bil 0
scoreboard players set #a7b ender_bil 0
scoreboard players set #a8b ender_bil 0
scoreboard players set #a9b ender_bil 0
scoreboard players set #a10b ender_bil 0
scoreboard players set #b1b ender_bil 0
scoreboard players set #b2b ender_bil 0
scoreboard players set #b3b ender_bil 0
scoreboard players set #b4b ender_bil 0
scoreboard players set #b5b ender_bil 0
scoreboard players set #b6b ender_bil 0
scoreboard players set #b7b ender_bil 0
scoreboard players set #b8b ender_bil 0
scoreboard players set #b9b ender_bil 0
scoreboard players set #b10b ender_bil 0
scoreboard players operation #st ender_bil = #a1dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a1v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a1x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a1dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a1v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a1y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a2dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a2v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a2x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a2dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a2v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a2y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a3dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a3v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a3x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a3dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a3v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a3y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a4dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a4v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a4x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a4dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a4v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a4y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a5dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a5v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a5x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a5dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a5v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a5y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a6dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a6v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a6x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a6dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a6v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a6y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a7dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a7v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a7x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a7dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a7v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a7y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a8dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a8v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a8x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a8dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a8v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a8y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a9dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a9v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a9x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a9dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a9v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a9y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a10dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a10v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a10x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #a10dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #a10v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #a10y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b1dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b1v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b1x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b1dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b1v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b1y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b2dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b2v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b2x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b2dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b2v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b2y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b3dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b3v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b3x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b3dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b3v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b3y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b4dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b4v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b4x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b4dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b4v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b4y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b5dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b5v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b5x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b5dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b5v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b5y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b6dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b6v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b6x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b6dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b6v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b6y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b7dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b7v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b7x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b7dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b7v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b7y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b8dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b8v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b8x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b8dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b8v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b8y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b9dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b9v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b9x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b9dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b9v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b9y ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b10dx ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b10v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b10x ender_bil += #st ender_bil
scoreboard players operation #st ender_bil = #b10dy ender_bil
scoreboard players operation #st ender_bil *= #speed ender_bil
scoreboard players operation #st ender_bil *= #b10v ender_bil
scoreboard players operation #st ender_bil /= #100 ender_bil
scoreboard players operation #b10y ender_bil += #st ender_bil
execute if score #a1x ender_bil matches 9650.. run scoreboard players set #a1x ender_bil 9650
execute if score #a1x ender_bil matches 9650.. run scoreboard players set #a1dx ender_bil -1
execute if score #a1x ender_bil matches 9650.. run scoreboard players set #a1b ender_bil 1
execute if score #a1x ender_bil matches ..-9650 run scoreboard players set #a1x ender_bil -9650
execute if score #a1x ender_bil matches ..-9650 run scoreboard players set #a1dx ender_bil 1
execute if score #a1x ender_bil matches ..-9650 run scoreboard players set #a1b ender_bil 1
execute if score #a1y ender_bil matches 4050.. run scoreboard players set #a1y ender_bil 4050
execute if score #a1y ender_bil matches 4050.. run scoreboard players set #a1dy ender_bil -1
execute if score #a1y ender_bil matches 4050.. run scoreboard players set #a1b ender_bil 1
execute if score #a1y ender_bil matches ..350 run scoreboard players set #a1y ender_bil 350
execute if score #a1y ender_bil matches ..350 run scoreboard players set #a1dy ender_bil 1
execute if score #a1y ender_bil matches ..350 run scoreboard players set #a1b ender_bil 1
execute if score #a2x ender_bil matches 9650.. run scoreboard players set #a2x ender_bil 9650
execute if score #a2x ender_bil matches 9650.. run scoreboard players set #a2dx ender_bil -1
execute if score #a2x ender_bil matches 9650.. run scoreboard players set #a2b ender_bil 1
execute if score #a2x ender_bil matches ..-9650 run scoreboard players set #a2x ender_bil -9650
execute if score #a2x ender_bil matches ..-9650 run scoreboard players set #a2dx ender_bil 1
execute if score #a2x ender_bil matches ..-9650 run scoreboard players set #a2b ender_bil 1
execute if score #a2y ender_bil matches 4050.. run scoreboard players set #a2y ender_bil 4050
execute if score #a2y ender_bil matches 4050.. run scoreboard players set #a2dy ender_bil -1
execute if score #a2y ender_bil matches 4050.. run scoreboard players set #a2b ender_bil 1
execute if score #a2y ender_bil matches ..350 run scoreboard players set #a2y ender_bil 350
execute if score #a2y ender_bil matches ..350 run scoreboard players set #a2dy ender_bil 1
execute if score #a2y ender_bil matches ..350 run scoreboard players set #a2b ender_bil 1
execute if score #a3x ender_bil matches 9650.. run scoreboard players set #a3x ender_bil 9650
execute if score #a3x ender_bil matches 9650.. run scoreboard players set #a3dx ender_bil -1
execute if score #a3x ender_bil matches 9650.. run scoreboard players set #a3b ender_bil 1
execute if score #a3x ender_bil matches ..-9650 run scoreboard players set #a3x ender_bil -9650
execute if score #a3x ender_bil matches ..-9650 run scoreboard players set #a3dx ender_bil 1
execute if score #a3x ender_bil matches ..-9650 run scoreboard players set #a3b ender_bil 1
execute if score #a3y ender_bil matches 4050.. run scoreboard players set #a3y ender_bil 4050
execute if score #a3y ender_bil matches 4050.. run scoreboard players set #a3dy ender_bil -1
execute if score #a3y ender_bil matches 4050.. run scoreboard players set #a3b ender_bil 1
execute if score #a3y ender_bil matches ..350 run scoreboard players set #a3y ender_bil 350
execute if score #a3y ender_bil matches ..350 run scoreboard players set #a3dy ender_bil 1
execute if score #a3y ender_bil matches ..350 run scoreboard players set #a3b ender_bil 1
execute if score #a4x ender_bil matches 9650.. run scoreboard players set #a4x ender_bil 9650
execute if score #a4x ender_bil matches 9650.. run scoreboard players set #a4dx ender_bil -1
execute if score #a4x ender_bil matches 9650.. run scoreboard players set #a4b ender_bil 1
execute if score #a4x ender_bil matches ..-9650 run scoreboard players set #a4x ender_bil -9650
execute if score #a4x ender_bil matches ..-9650 run scoreboard players set #a4dx ender_bil 1
execute if score #a4x ender_bil matches ..-9650 run scoreboard players set #a4b ender_bil 1
execute if score #a4y ender_bil matches 4050.. run scoreboard players set #a4y ender_bil 4050
execute if score #a4y ender_bil matches 4050.. run scoreboard players set #a4dy ender_bil -1
execute if score #a4y ender_bil matches 4050.. run scoreboard players set #a4b ender_bil 1
execute if score #a4y ender_bil matches ..350 run scoreboard players set #a4y ender_bil 350
execute if score #a4y ender_bil matches ..350 run scoreboard players set #a4dy ender_bil 1
execute if score #a4y ender_bil matches ..350 run scoreboard players set #a4b ender_bil 1
execute if score #a5x ender_bil matches 9650.. run scoreboard players set #a5x ender_bil 9650
execute if score #a5x ender_bil matches 9650.. run scoreboard players set #a5dx ender_bil -1
execute if score #a5x ender_bil matches 9650.. run scoreboard players set #a5b ender_bil 1
execute if score #a5x ender_bil matches ..-9650 run scoreboard players set #a5x ender_bil -9650
execute if score #a5x ender_bil matches ..-9650 run scoreboard players set #a5dx ender_bil 1
execute if score #a5x ender_bil matches ..-9650 run scoreboard players set #a5b ender_bil 1
execute if score #a5y ender_bil matches 4050.. run scoreboard players set #a5y ender_bil 4050
execute if score #a5y ender_bil matches 4050.. run scoreboard players set #a5dy ender_bil -1
execute if score #a5y ender_bil matches 4050.. run scoreboard players set #a5b ender_bil 1
execute if score #a5y ender_bil matches ..350 run scoreboard players set #a5y ender_bil 350
execute if score #a5y ender_bil matches ..350 run scoreboard players set #a5dy ender_bil 1
execute if score #a5y ender_bil matches ..350 run scoreboard players set #a5b ender_bil 1
execute if score #a6x ender_bil matches 9650.. run scoreboard players set #a6x ender_bil 9650
execute if score #a6x ender_bil matches 9650.. run scoreboard players set #a6dx ender_bil -1
execute if score #a6x ender_bil matches 9650.. run scoreboard players set #a6b ender_bil 1
execute if score #a6x ender_bil matches ..-9650 run scoreboard players set #a6x ender_bil -9650
execute if score #a6x ender_bil matches ..-9650 run scoreboard players set #a6dx ender_bil 1
execute if score #a6x ender_bil matches ..-9650 run scoreboard players set #a6b ender_bil 1
execute if score #a6y ender_bil matches 4050.. run scoreboard players set #a6y ender_bil 4050
execute if score #a6y ender_bil matches 4050.. run scoreboard players set #a6dy ender_bil -1
execute if score #a6y ender_bil matches 4050.. run scoreboard players set #a6b ender_bil 1
execute if score #a6y ender_bil matches ..350 run scoreboard players set #a6y ender_bil 350
execute if score #a6y ender_bil matches ..350 run scoreboard players set #a6dy ender_bil 1
execute if score #a6y ender_bil matches ..350 run scoreboard players set #a6b ender_bil 1
execute if score #a7x ender_bil matches 9650.. run scoreboard players set #a7x ender_bil 9650
execute if score #a7x ender_bil matches 9650.. run scoreboard players set #a7dx ender_bil -1
execute if score #a7x ender_bil matches 9650.. run scoreboard players set #a7b ender_bil 1
execute if score #a7x ender_bil matches ..-9650 run scoreboard players set #a7x ender_bil -9650
execute if score #a7x ender_bil matches ..-9650 run scoreboard players set #a7dx ender_bil 1
execute if score #a7x ender_bil matches ..-9650 run scoreboard players set #a7b ender_bil 1
execute if score #a7y ender_bil matches 4050.. run scoreboard players set #a7y ender_bil 4050
execute if score #a7y ender_bil matches 4050.. run scoreboard players set #a7dy ender_bil -1
execute if score #a7y ender_bil matches 4050.. run scoreboard players set #a7b ender_bil 1
execute if score #a7y ender_bil matches ..350 run scoreboard players set #a7y ender_bil 350
execute if score #a7y ender_bil matches ..350 run scoreboard players set #a7dy ender_bil 1
execute if score #a7y ender_bil matches ..350 run scoreboard players set #a7b ender_bil 1
execute if score #a8x ender_bil matches 9650.. run scoreboard players set #a8x ender_bil 9650
execute if score #a8x ender_bil matches 9650.. run scoreboard players set #a8dx ender_bil -1
execute if score #a8x ender_bil matches 9650.. run scoreboard players set #a8b ender_bil 1
execute if score #a8x ender_bil matches ..-9650 run scoreboard players set #a8x ender_bil -9650
execute if score #a8x ender_bil matches ..-9650 run scoreboard players set #a8dx ender_bil 1
execute if score #a8x ender_bil matches ..-9650 run scoreboard players set #a8b ender_bil 1
execute if score #a8y ender_bil matches 4050.. run scoreboard players set #a8y ender_bil 4050
execute if score #a8y ender_bil matches 4050.. run scoreboard players set #a8dy ender_bil -1
execute if score #a8y ender_bil matches 4050.. run scoreboard players set #a8b ender_bil 1
execute if score #a8y ender_bil matches ..350 run scoreboard players set #a8y ender_bil 350
execute if score #a8y ender_bil matches ..350 run scoreboard players set #a8dy ender_bil 1
execute if score #a8y ender_bil matches ..350 run scoreboard players set #a8b ender_bil 1
execute if score #a9x ender_bil matches 9650.. run scoreboard players set #a9x ender_bil 9650
execute if score #a9x ender_bil matches 9650.. run scoreboard players set #a9dx ender_bil -1
execute if score #a9x ender_bil matches 9650.. run scoreboard players set #a9b ender_bil 1
execute if score #a9x ender_bil matches ..-9650 run scoreboard players set #a9x ender_bil -9650
execute if score #a9x ender_bil matches ..-9650 run scoreboard players set #a9dx ender_bil 1
execute if score #a9x ender_bil matches ..-9650 run scoreboard players set #a9b ender_bil 1
execute if score #a9y ender_bil matches 4050.. run scoreboard players set #a9y ender_bil 4050
execute if score #a9y ender_bil matches 4050.. run scoreboard players set #a9dy ender_bil -1
execute if score #a9y ender_bil matches 4050.. run scoreboard players set #a9b ender_bil 1
execute if score #a9y ender_bil matches ..350 run scoreboard players set #a9y ender_bil 350
execute if score #a9y ender_bil matches ..350 run scoreboard players set #a9dy ender_bil 1
execute if score #a9y ender_bil matches ..350 run scoreboard players set #a9b ender_bil 1
execute if score #a10x ender_bil matches 9650.. run scoreboard players set #a10x ender_bil 9650
execute if score #a10x ender_bil matches 9650.. run scoreboard players set #a10dx ender_bil -1
execute if score #a10x ender_bil matches 9650.. run scoreboard players set #a10b ender_bil 1
execute if score #a10x ender_bil matches ..-9650 run scoreboard players set #a10x ender_bil -9650
execute if score #a10x ender_bil matches ..-9650 run scoreboard players set #a10dx ender_bil 1
execute if score #a10x ender_bil matches ..-9650 run scoreboard players set #a10b ender_bil 1
execute if score #a10y ender_bil matches 4050.. run scoreboard players set #a10y ender_bil 4050
execute if score #a10y ender_bil matches 4050.. run scoreboard players set #a10dy ender_bil -1
execute if score #a10y ender_bil matches 4050.. run scoreboard players set #a10b ender_bil 1
execute if score #a10y ender_bil matches ..350 run scoreboard players set #a10y ender_bil 350
execute if score #a10y ender_bil matches ..350 run scoreboard players set #a10dy ender_bil 1
execute if score #a10y ender_bil matches ..350 run scoreboard players set #a10b ender_bil 1
execute if score #b1x ender_bil matches 9650.. run scoreboard players set #b1x ender_bil 9650
execute if score #b1x ender_bil matches 9650.. run scoreboard players set #b1dx ender_bil -1
execute if score #b1x ender_bil matches 9650.. run scoreboard players set #b1b ender_bil 1
execute if score #b1x ender_bil matches ..-9650 run scoreboard players set #b1x ender_bil -9650
execute if score #b1x ender_bil matches ..-9650 run scoreboard players set #b1dx ender_bil 1
execute if score #b1x ender_bil matches ..-9650 run scoreboard players set #b1b ender_bil 1
execute if score #b1y ender_bil matches 4050.. run scoreboard players set #b1y ender_bil 4050
execute if score #b1y ender_bil matches 4050.. run scoreboard players set #b1dy ender_bil -1
execute if score #b1y ender_bil matches 4050.. run scoreboard players set #b1b ender_bil 1
execute if score #b1y ender_bil matches ..350 run scoreboard players set #b1y ender_bil 350
execute if score #b1y ender_bil matches ..350 run scoreboard players set #b1dy ender_bil 1
execute if score #b1y ender_bil matches ..350 run scoreboard players set #b1b ender_bil 1
execute if score #b2x ender_bil matches 9650.. run scoreboard players set #b2x ender_bil 9650
execute if score #b2x ender_bil matches 9650.. run scoreboard players set #b2dx ender_bil -1
execute if score #b2x ender_bil matches 9650.. run scoreboard players set #b2b ender_bil 1
execute if score #b2x ender_bil matches ..-9650 run scoreboard players set #b2x ender_bil -9650
execute if score #b2x ender_bil matches ..-9650 run scoreboard players set #b2dx ender_bil 1
execute if score #b2x ender_bil matches ..-9650 run scoreboard players set #b2b ender_bil 1
execute if score #b2y ender_bil matches 4050.. run scoreboard players set #b2y ender_bil 4050
execute if score #b2y ender_bil matches 4050.. run scoreboard players set #b2dy ender_bil -1
execute if score #b2y ender_bil matches 4050.. run scoreboard players set #b2b ender_bil 1
execute if score #b2y ender_bil matches ..350 run scoreboard players set #b2y ender_bil 350
execute if score #b2y ender_bil matches ..350 run scoreboard players set #b2dy ender_bil 1
execute if score #b2y ender_bil matches ..350 run scoreboard players set #b2b ender_bil 1
execute if score #b3x ender_bil matches 9650.. run scoreboard players set #b3x ender_bil 9650
execute if score #b3x ender_bil matches 9650.. run scoreboard players set #b3dx ender_bil -1
execute if score #b3x ender_bil matches 9650.. run scoreboard players set #b3b ender_bil 1
execute if score #b3x ender_bil matches ..-9650 run scoreboard players set #b3x ender_bil -9650
execute if score #b3x ender_bil matches ..-9650 run scoreboard players set #b3dx ender_bil 1
execute if score #b3x ender_bil matches ..-9650 run scoreboard players set #b3b ender_bil 1
execute if score #b3y ender_bil matches 4050.. run scoreboard players set #b3y ender_bil 4050
execute if score #b3y ender_bil matches 4050.. run scoreboard players set #b3dy ender_bil -1
execute if score #b3y ender_bil matches 4050.. run scoreboard players set #b3b ender_bil 1
execute if score #b3y ender_bil matches ..350 run scoreboard players set #b3y ender_bil 350
execute if score #b3y ender_bil matches ..350 run scoreboard players set #b3dy ender_bil 1
execute if score #b3y ender_bil matches ..350 run scoreboard players set #b3b ender_bil 1
execute if score #b4x ender_bil matches 9650.. run scoreboard players set #b4x ender_bil 9650
execute if score #b4x ender_bil matches 9650.. run scoreboard players set #b4dx ender_bil -1
execute if score #b4x ender_bil matches 9650.. run scoreboard players set #b4b ender_bil 1
execute if score #b4x ender_bil matches ..-9650 run scoreboard players set #b4x ender_bil -9650
execute if score #b4x ender_bil matches ..-9650 run scoreboard players set #b4dx ender_bil 1
execute if score #b4x ender_bil matches ..-9650 run scoreboard players set #b4b ender_bil 1
execute if score #b4y ender_bil matches 4050.. run scoreboard players set #b4y ender_bil 4050
execute if score #b4y ender_bil matches 4050.. run scoreboard players set #b4dy ender_bil -1
execute if score #b4y ender_bil matches 4050.. run scoreboard players set #b4b ender_bil 1
execute if score #b4y ender_bil matches ..350 run scoreboard players set #b4y ender_bil 350
execute if score #b4y ender_bil matches ..350 run scoreboard players set #b4dy ender_bil 1
execute if score #b4y ender_bil matches ..350 run scoreboard players set #b4b ender_bil 1
execute if score #b5x ender_bil matches 9650.. run scoreboard players set #b5x ender_bil 9650
execute if score #b5x ender_bil matches 9650.. run scoreboard players set #b5dx ender_bil -1
execute if score #b5x ender_bil matches 9650.. run scoreboard players set #b5b ender_bil 1
execute if score #b5x ender_bil matches ..-9650 run scoreboard players set #b5x ender_bil -9650
execute if score #b5x ender_bil matches ..-9650 run scoreboard players set #b5dx ender_bil 1
execute if score #b5x ender_bil matches ..-9650 run scoreboard players set #b5b ender_bil 1
execute if score #b5y ender_bil matches 4050.. run scoreboard players set #b5y ender_bil 4050
execute if score #b5y ender_bil matches 4050.. run scoreboard players set #b5dy ender_bil -1
execute if score #b5y ender_bil matches 4050.. run scoreboard players set #b5b ender_bil 1
execute if score #b5y ender_bil matches ..350 run scoreboard players set #b5y ender_bil 350
execute if score #b5y ender_bil matches ..350 run scoreboard players set #b5dy ender_bil 1
execute if score #b5y ender_bil matches ..350 run scoreboard players set #b5b ender_bil 1
execute if score #b6x ender_bil matches 9650.. run scoreboard players set #b6x ender_bil 9650
execute if score #b6x ender_bil matches 9650.. run scoreboard players set #b6dx ender_bil -1
execute if score #b6x ender_bil matches 9650.. run scoreboard players set #b6b ender_bil 1
execute if score #b6x ender_bil matches ..-9650 run scoreboard players set #b6x ender_bil -9650
execute if score #b6x ender_bil matches ..-9650 run scoreboard players set #b6dx ender_bil 1
execute if score #b6x ender_bil matches ..-9650 run scoreboard players set #b6b ender_bil 1
execute if score #b6y ender_bil matches 4050.. run scoreboard players set #b6y ender_bil 4050
execute if score #b6y ender_bil matches 4050.. run scoreboard players set #b6dy ender_bil -1
execute if score #b6y ender_bil matches 4050.. run scoreboard players set #b6b ender_bil 1
execute if score #b6y ender_bil matches ..350 run scoreboard players set #b6y ender_bil 350
execute if score #b6y ender_bil matches ..350 run scoreboard players set #b6dy ender_bil 1
execute if score #b6y ender_bil matches ..350 run scoreboard players set #b6b ender_bil 1
execute if score #b7x ender_bil matches 9650.. run scoreboard players set #b7x ender_bil 9650
execute if score #b7x ender_bil matches 9650.. run scoreboard players set #b7dx ender_bil -1
execute if score #b7x ender_bil matches 9650.. run scoreboard players set #b7b ender_bil 1
execute if score #b7x ender_bil matches ..-9650 run scoreboard players set #b7x ender_bil -9650
execute if score #b7x ender_bil matches ..-9650 run scoreboard players set #b7dx ender_bil 1
execute if score #b7x ender_bil matches ..-9650 run scoreboard players set #b7b ender_bil 1
execute if score #b7y ender_bil matches 4050.. run scoreboard players set #b7y ender_bil 4050
execute if score #b7y ender_bil matches 4050.. run scoreboard players set #b7dy ender_bil -1
execute if score #b7y ender_bil matches 4050.. run scoreboard players set #b7b ender_bil 1
execute if score #b7y ender_bil matches ..350 run scoreboard players set #b7y ender_bil 350
execute if score #b7y ender_bil matches ..350 run scoreboard players set #b7dy ender_bil 1
execute if score #b7y ender_bil matches ..350 run scoreboard players set #b7b ender_bil 1
execute if score #b8x ender_bil matches 9650.. run scoreboard players set #b8x ender_bil 9650
execute if score #b8x ender_bil matches 9650.. run scoreboard players set #b8dx ender_bil -1
execute if score #b8x ender_bil matches 9650.. run scoreboard players set #b8b ender_bil 1
execute if score #b8x ender_bil matches ..-9650 run scoreboard players set #b8x ender_bil -9650
execute if score #b8x ender_bil matches ..-9650 run scoreboard players set #b8dx ender_bil 1
execute if score #b8x ender_bil matches ..-9650 run scoreboard players set #b8b ender_bil 1
execute if score #b8y ender_bil matches 4050.. run scoreboard players set #b8y ender_bil 4050
execute if score #b8y ender_bil matches 4050.. run scoreboard players set #b8dy ender_bil -1
execute if score #b8y ender_bil matches 4050.. run scoreboard players set #b8b ender_bil 1
execute if score #b8y ender_bil matches ..350 run scoreboard players set #b8y ender_bil 350
execute if score #b8y ender_bil matches ..350 run scoreboard players set #b8dy ender_bil 1
execute if score #b8y ender_bil matches ..350 run scoreboard players set #b8b ender_bil 1
execute if score #b9x ender_bil matches 9650.. run scoreboard players set #b9x ender_bil 9650
execute if score #b9x ender_bil matches 9650.. run scoreboard players set #b9dx ender_bil -1
execute if score #b9x ender_bil matches 9650.. run scoreboard players set #b9b ender_bil 1
execute if score #b9x ender_bil matches ..-9650 run scoreboard players set #b9x ender_bil -9650
execute if score #b9x ender_bil matches ..-9650 run scoreboard players set #b9dx ender_bil 1
execute if score #b9x ender_bil matches ..-9650 run scoreboard players set #b9b ender_bil 1
execute if score #b9y ender_bil matches 4050.. run scoreboard players set #b9y ender_bil 4050
execute if score #b9y ender_bil matches 4050.. run scoreboard players set #b9dy ender_bil -1
execute if score #b9y ender_bil matches 4050.. run scoreboard players set #b9b ender_bil 1
execute if score #b9y ender_bil matches ..350 run scoreboard players set #b9y ender_bil 350
execute if score #b9y ender_bil matches ..350 run scoreboard players set #b9dy ender_bil 1
execute if score #b9y ender_bil matches ..350 run scoreboard players set #b9b ender_bil 1
execute if score #b10x ender_bil matches 9650.. run scoreboard players set #b10x ender_bil 9650
execute if score #b10x ender_bil matches 9650.. run scoreboard players set #b10dx ender_bil -1
execute if score #b10x ender_bil matches 9650.. run scoreboard players set #b10b ender_bil 1
execute if score #b10x ender_bil matches ..-9650 run scoreboard players set #b10x ender_bil -9650
execute if score #b10x ender_bil matches ..-9650 run scoreboard players set #b10dx ender_bil 1
execute if score #b10x ender_bil matches ..-9650 run scoreboard players set #b10b ender_bil 1
execute if score #b10y ender_bil matches 4050.. run scoreboard players set #b10y ender_bil 4050
execute if score #b10y ender_bil matches 4050.. run scoreboard players set #b10dy ender_bil -1
execute if score #b10y ender_bil matches 4050.. run scoreboard players set #b10b ender_bil 1
execute if score #b10y ender_bil matches ..350 run scoreboard players set #b10y ender_bil 350
execute if score #b10y ender_bil matches ..350 run scoreboard players set #b10dy ender_bil 1
execute if score #b10y ender_bil matches ..350 run scoreboard players set #b10b ender_bil 1
scoreboard players operation #nr ender_bil = #a1x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a1n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a1n ender_bil 1
scoreboard players operation #nr ender_bil = #a2x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a2n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a2n ender_bil 1
scoreboard players operation #nr ender_bil = #a3x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a3n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a3n ender_bil 1
scoreboard players operation #nr ender_bil = #a4x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a4n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a4n ender_bil 1
scoreboard players operation #nr ender_bil = #a5x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a5n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a5n ender_bil 1
scoreboard players operation #nr ender_bil = #a6x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a6n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a6n ender_bil 1
scoreboard players operation #nr ender_bil = #a7x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a7n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a7n ender_bil 1
scoreboard players operation #nr ender_bil = #a8x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a8n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a8n ender_bil 1
scoreboard players operation #nr ender_bil = #a9x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a9n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a9n ender_bil 1
scoreboard players operation #nr ender_bil = #a10x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #a10n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #a10n ender_bil 1
scoreboard players operation #nr ender_bil = #b1x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b1n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b1n ender_bil 1
scoreboard players operation #nr ender_bil = #b2x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b2n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b2n ender_bil 1
scoreboard players operation #nr ender_bil = #b3x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b3n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b3n ender_bil 1
scoreboard players operation #nr ender_bil = #b4x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b4n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b4n ender_bil 1
scoreboard players operation #nr ender_bil = #b5x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b5n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b5n ender_bil 1
scoreboard players operation #nr ender_bil = #b6x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b6n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b6n ender_bil 1
scoreboard players operation #nr ender_bil = #b7x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b7n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b7n ender_bil 1
scoreboard players operation #nr ender_bil = #b8x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b8n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b8n ender_bil 1
scoreboard players operation #nr ender_bil = #b9x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b9n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b9n ender_bil 1
scoreboard players operation #nr ender_bil = #b10x ender_bil
execute if score #nr ender_bil matches ..-1 run scoreboard players operation #nr ender_bil *= #m1 ender_bil
scoreboard players set #b10n ender_bil 0
execute if score #nr ender_bil matches ..599 run scoreboard players set #b10n ender_bil 1
function dke:bilinear/ball/col_a1_a2
function dke:bilinear/ball/col_a1_a3
function dke:bilinear/ball/col_a1_a4
function dke:bilinear/ball/col_a1_a5
function dke:bilinear/ball/col_a1_a6
function dke:bilinear/ball/col_a1_a7
function dke:bilinear/ball/col_a1_a8
function dke:bilinear/ball/col_a1_a9
function dke:bilinear/ball/col_a1_a10
function dke:bilinear/ball/col_a2_a3
function dke:bilinear/ball/col_a2_a4
function dke:bilinear/ball/col_a2_a5
function dke:bilinear/ball/col_a2_a6
function dke:bilinear/ball/col_a2_a7
function dke:bilinear/ball/col_a2_a8
function dke:bilinear/ball/col_a2_a9
function dke:bilinear/ball/col_a2_a10
function dke:bilinear/ball/col_a3_a4
function dke:bilinear/ball/col_a3_a5
function dke:bilinear/ball/col_a3_a6
function dke:bilinear/ball/col_a3_a7
function dke:bilinear/ball/col_a3_a8
function dke:bilinear/ball/col_a3_a9
function dke:bilinear/ball/col_a3_a10
function dke:bilinear/ball/col_a4_a5
function dke:bilinear/ball/col_a4_a6
function dke:bilinear/ball/col_a4_a7
function dke:bilinear/ball/col_a4_a8
function dke:bilinear/ball/col_a4_a9
function dke:bilinear/ball/col_a4_a10
function dke:bilinear/ball/col_a5_a6
function dke:bilinear/ball/col_a5_a7
function dke:bilinear/ball/col_a5_a8
function dke:bilinear/ball/col_a5_a9
function dke:bilinear/ball/col_a5_a10
function dke:bilinear/ball/col_a6_a7
function dke:bilinear/ball/col_a6_a8
function dke:bilinear/ball/col_a6_a9
function dke:bilinear/ball/col_a6_a10
function dke:bilinear/ball/col_a7_a8
function dke:bilinear/ball/col_a7_a9
function dke:bilinear/ball/col_a7_a10
function dke:bilinear/ball/col_a8_a9
function dke:bilinear/ball/col_a8_a10
function dke:bilinear/ball/col_a9_a10
function dke:bilinear/ball/col_b1_b2
function dke:bilinear/ball/col_b1_b3
function dke:bilinear/ball/col_b1_b4
function dke:bilinear/ball/col_b1_b5
function dke:bilinear/ball/col_b1_b6
function dke:bilinear/ball/col_b1_b7
function dke:bilinear/ball/col_b1_b8
function dke:bilinear/ball/col_b1_b9
function dke:bilinear/ball/col_b1_b10
function dke:bilinear/ball/col_b2_b3
function dke:bilinear/ball/col_b2_b4
function dke:bilinear/ball/col_b2_b5
function dke:bilinear/ball/col_b2_b6
function dke:bilinear/ball/col_b2_b7
function dke:bilinear/ball/col_b2_b8
function dke:bilinear/ball/col_b2_b9
function dke:bilinear/ball/col_b2_b10
function dke:bilinear/ball/col_b3_b4
function dke:bilinear/ball/col_b3_b5
function dke:bilinear/ball/col_b3_b6
function dke:bilinear/ball/col_b3_b7
function dke:bilinear/ball/col_b3_b8
function dke:bilinear/ball/col_b3_b9
function dke:bilinear/ball/col_b3_b10
function dke:bilinear/ball/col_b4_b5
function dke:bilinear/ball/col_b4_b6
function dke:bilinear/ball/col_b4_b7
function dke:bilinear/ball/col_b4_b8
function dke:bilinear/ball/col_b4_b9
function dke:bilinear/ball/col_b4_b10
function dke:bilinear/ball/col_b5_b6
function dke:bilinear/ball/col_b5_b7
function dke:bilinear/ball/col_b5_b8
function dke:bilinear/ball/col_b5_b9
function dke:bilinear/ball/col_b5_b10
function dke:bilinear/ball/col_b6_b7
function dke:bilinear/ball/col_b6_b8
function dke:bilinear/ball/col_b6_b9
function dke:bilinear/ball/col_b6_b10
function dke:bilinear/ball/col_b7_b8
function dke:bilinear/ball/col_b7_b9
function dke:bilinear/ball/col_b7_b10
function dke:bilinear/ball/col_b8_b9
function dke:bilinear/ball/col_b8_b10
function dke:bilinear/ball/col_b9_b10
execute if score #a1n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b1
execute if score #a1n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b2
execute if score #a1n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b3
execute if score #a1n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b4
execute if score #a1n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b5
execute if score #a1n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b6
execute if score #a1n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b7
execute if score #a1n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b8
execute if score #a1n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b9
execute if score #a1n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a1_b10
execute if score #a2n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b1
execute if score #a2n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b2
execute if score #a2n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b3
execute if score #a2n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b4
execute if score #a2n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b5
execute if score #a2n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b6
execute if score #a2n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b7
execute if score #a2n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b8
execute if score #a2n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b9
execute if score #a2n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a2_b10
execute if score #a3n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b1
execute if score #a3n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b2
execute if score #a3n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b3
execute if score #a3n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b4
execute if score #a3n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b5
execute if score #a3n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b6
execute if score #a3n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b7
execute if score #a3n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b8
execute if score #a3n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b9
execute if score #a3n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a3_b10
execute if score #a4n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b1
execute if score #a4n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b2
execute if score #a4n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b3
execute if score #a4n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b4
execute if score #a4n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b5
execute if score #a4n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b6
execute if score #a4n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b7
execute if score #a4n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b8
execute if score #a4n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b9
execute if score #a4n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a4_b10
execute if score #a5n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b1
execute if score #a5n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b2
execute if score #a5n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b3
execute if score #a5n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b4
execute if score #a5n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b5
execute if score #a5n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b6
execute if score #a5n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b7
execute if score #a5n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b8
execute if score #a5n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b9
execute if score #a5n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a5_b10
execute if score #a6n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b1
execute if score #a6n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b2
execute if score #a6n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b3
execute if score #a6n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b4
execute if score #a6n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b5
execute if score #a6n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b6
execute if score #a6n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b7
execute if score #a6n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b8
execute if score #a6n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b9
execute if score #a6n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a6_b10
execute if score #a7n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b1
execute if score #a7n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b2
execute if score #a7n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b3
execute if score #a7n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b4
execute if score #a7n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b5
execute if score #a7n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b6
execute if score #a7n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b7
execute if score #a7n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b8
execute if score #a7n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b9
execute if score #a7n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a7_b10
execute if score #a8n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b1
execute if score #a8n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b2
execute if score #a8n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b3
execute if score #a8n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b4
execute if score #a8n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b5
execute if score #a8n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b6
execute if score #a8n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b7
execute if score #a8n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b8
execute if score #a8n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b9
execute if score #a8n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a8_b10
execute if score #a9n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b1
execute if score #a9n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b2
execute if score #a9n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b3
execute if score #a9n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b4
execute if score #a9n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b5
execute if score #a9n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b6
execute if score #a9n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b7
execute if score #a9n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b8
execute if score #a9n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b9
execute if score #a9n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a9_b10
execute if score #a10n ender_bil matches 1 if score #b1n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b1
execute if score #a10n ender_bil matches 1 if score #b2n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b2
execute if score #a10n ender_bil matches 1 if score #b3n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b3
execute if score #a10n ender_bil matches 1 if score #b4n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b4
execute if score #a10n ender_bil matches 1 if score #b5n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b5
execute if score #a10n ender_bil matches 1 if score #b6n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b6
execute if score #a10n ender_bil matches 1 if score #b7n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b7
execute if score #a10n ender_bil matches 1 if score #b8n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b8
execute if score #a10n ender_bil matches 1 if score #b9n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b9
execute if score #a10n ender_bil matches 1 if score #b10n ender_bil matches 1 run function dke:bilinear/ball/col_a10_b10
execute store result storage dke:bilinear i_a1.x double 0.01 run scoreboard players get #a1x ender_bil
execute store result storage dke:bilinear i_a1.y double 0.01 run scoreboard players get #a1y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a1,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a1
execute store result storage dke:bilinear i_a2.x double 0.01 run scoreboard players get #a2x ender_bil
execute store result storage dke:bilinear i_a2.y double 0.01 run scoreboard players get #a2y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a2,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a2
execute store result storage dke:bilinear i_a3.x double 0.01 run scoreboard players get #a3x ender_bil
execute store result storage dke:bilinear i_a3.y double 0.01 run scoreboard players get #a3y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a3,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a3
execute store result storage dke:bilinear i_a4.x double 0.01 run scoreboard players get #a4x ender_bil
execute store result storage dke:bilinear i_a4.y double 0.01 run scoreboard players get #a4y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a4,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a4
execute store result storage dke:bilinear i_a5.x double 0.01 run scoreboard players get #a5x ender_bil
execute store result storage dke:bilinear i_a5.y double 0.01 run scoreboard players get #a5y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a5,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a5
execute store result storage dke:bilinear i_a6.x double 0.01 run scoreboard players get #a6x ender_bil
execute store result storage dke:bilinear i_a6.y double 0.01 run scoreboard players get #a6y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a6,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a6
execute store result storage dke:bilinear i_a7.x double 0.01 run scoreboard players get #a7x ender_bil
execute store result storage dke:bilinear i_a7.y double 0.01 run scoreboard players get #a7y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a7,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a7
execute store result storage dke:bilinear i_a8.x double 0.01 run scoreboard players get #a8x ender_bil
execute store result storage dke:bilinear i_a8.y double 0.01 run scoreboard players get #a8y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a8,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a8
execute store result storage dke:bilinear i_a9.x double 0.01 run scoreboard players get #a9x ender_bil
execute store result storage dke:bilinear i_a9.y double 0.01 run scoreboard players get #a9y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a9,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a9
execute store result storage dke:bilinear i_a10.x double 0.01 run scoreboard players get #a10x ender_bil
execute store result storage dke:bilinear i_a10.y double 0.01 run scoreboard players get #a10y ender_bil
execute rotated 0 0 as @e[type=minecraft:item_display,tag=bl_a10,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_a10
execute store result storage dke:bilinear i_b1.x double 0.01 run scoreboard players get #b1x ender_bil
execute store result storage dke:bilinear i_b1.y double 0.01 run scoreboard players get #b1y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b1,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b1
execute store result storage dke:bilinear i_b2.x double 0.01 run scoreboard players get #b2x ender_bil
execute store result storage dke:bilinear i_b2.y double 0.01 run scoreboard players get #b2y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b2,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b2
execute store result storage dke:bilinear i_b3.x double 0.01 run scoreboard players get #b3x ender_bil
execute store result storage dke:bilinear i_b3.y double 0.01 run scoreboard players get #b3y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b3,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b3
execute store result storage dke:bilinear i_b4.x double 0.01 run scoreboard players get #b4x ender_bil
execute store result storage dke:bilinear i_b4.y double 0.01 run scoreboard players get #b4y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b4,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b4
execute store result storage dke:bilinear i_b5.x double 0.01 run scoreboard players get #b5x ender_bil
execute store result storage dke:bilinear i_b5.y double 0.01 run scoreboard players get #b5y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b5,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b5
execute store result storage dke:bilinear i_b6.x double 0.01 run scoreboard players get #b6x ender_bil
execute store result storage dke:bilinear i_b6.y double 0.01 run scoreboard players get #b6y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b6,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b6
execute store result storage dke:bilinear i_b7.x double 0.01 run scoreboard players get #b7x ender_bil
execute store result storage dke:bilinear i_b7.y double 0.01 run scoreboard players get #b7y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b7,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b7
execute store result storage dke:bilinear i_b8.x double 0.01 run scoreboard players get #b8x ender_bil
execute store result storage dke:bilinear i_b8.y double 0.01 run scoreboard players get #b8y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b8,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b8
execute store result storage dke:bilinear i_b9.x double 0.01 run scoreboard players get #b9x ender_bil
execute store result storage dke:bilinear i_b9.y double 0.01 run scoreboard players get #b9y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b9,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b9
execute store result storage dke:bilinear i_b10.x double 0.01 run scoreboard players get #b10x ender_bil
execute store result storage dke:bilinear i_b10.y double 0.01 run scoreboard players get #b10y ender_bil
execute rotated 90 0 as @e[type=minecraft:item_display,tag=bl_b10,limit=1] run function dke:bilinear/ball/move with storage dke:bilinear i_b10
# DPB mod 1.0.6: rebote contra el terreno (suelo, pilares, relieve): mira 1.8 bloques por delante en cada eje; si la bola ya esta dentro de un bloque no se comprueba (la deja salir)
execute as @e[type=minecraft:item_display,tag=bl_a1,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a1
execute as @e[type=minecraft:item_display,tag=bl_a2,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a2
execute as @e[type=minecraft:item_display,tag=bl_a3,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a3
execute as @e[type=minecraft:item_display,tag=bl_a4,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a4
execute as @e[type=minecraft:item_display,tag=bl_a5,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a5
execute as @e[type=minecraft:item_display,tag=bl_a6,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a6
execute as @e[type=minecraft:item_display,tag=bl_a7,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a7
execute as @e[type=minecraft:item_display,tag=bl_a8,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a8
execute as @e[type=minecraft:item_display,tag=bl_a9,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a9
execute as @e[type=minecraft:item_display,tag=bl_a10,limit=1] at @s rotated 0 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_a10
execute as @e[type=minecraft:item_display,tag=bl_b1,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b1
execute as @e[type=minecraft:item_display,tag=bl_b2,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b2
execute as @e[type=minecraft:item_display,tag=bl_b3,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b3
execute as @e[type=minecraft:item_display,tag=bl_b4,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b4
execute as @e[type=minecraft:item_display,tag=bl_b5,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b5
execute as @e[type=minecraft:item_display,tag=bl_b6,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b6
execute as @e[type=minecraft:item_display,tag=bl_b7,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b7
execute as @e[type=minecraft:item_display,tag=bl_b8,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b8
execute as @e[type=minecraft:item_display,tag=bl_b9,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b9
execute as @e[type=minecraft:item_display,tag=bl_b10,limit=1] at @s rotated 90 0 if block ~ ~ ~ #dke:nonsolid run function dke:bilinear/ball/terr_b10
execute as @e[type=minecraft:item_display,tag=bl_ball] at @s run function dke:bilinear/ball/trail
execute if score #a1b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a1] at @s run function dke:bilinear/ball/bounce
execute if score #a1b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a1] at @s run function dke:bilinear/ball/clash
execute if score #a2b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a2] at @s run function dke:bilinear/ball/bounce
execute if score #a2b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a2] at @s run function dke:bilinear/ball/clash
execute if score #a3b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a3] at @s run function dke:bilinear/ball/bounce
execute if score #a3b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a3] at @s run function dke:bilinear/ball/clash
execute if score #a4b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a4] at @s run function dke:bilinear/ball/bounce
execute if score #a4b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a4] at @s run function dke:bilinear/ball/clash
execute if score #a5b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a5] at @s run function dke:bilinear/ball/bounce
execute if score #a5b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a5] at @s run function dke:bilinear/ball/clash
execute if score #a6b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a6] at @s run function dke:bilinear/ball/bounce
execute if score #a6b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a6] at @s run function dke:bilinear/ball/clash
execute if score #a7b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a7] at @s run function dke:bilinear/ball/bounce
execute if score #a7b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a7] at @s run function dke:bilinear/ball/clash
execute if score #a8b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a8] at @s run function dke:bilinear/ball/bounce
execute if score #a8b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a8] at @s run function dke:bilinear/ball/clash
execute if score #a9b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a9] at @s run function dke:bilinear/ball/bounce
execute if score #a9b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a9] at @s run function dke:bilinear/ball/clash
execute if score #a10b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_a10] at @s run function dke:bilinear/ball/bounce
execute if score #a10b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_a10] at @s run function dke:bilinear/ball/clash
execute if score #b1b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b1] at @s run function dke:bilinear/ball/bounce
execute if score #b1b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b1] at @s run function dke:bilinear/ball/clash
execute if score #b2b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b2] at @s run function dke:bilinear/ball/bounce
execute if score #b2b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b2] at @s run function dke:bilinear/ball/clash
execute if score #b3b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b3] at @s run function dke:bilinear/ball/bounce
execute if score #b3b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b3] at @s run function dke:bilinear/ball/clash
execute if score #b4b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b4] at @s run function dke:bilinear/ball/bounce
execute if score #b4b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b4] at @s run function dke:bilinear/ball/clash
execute if score #b5b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b5] at @s run function dke:bilinear/ball/bounce
execute if score #b5b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b5] at @s run function dke:bilinear/ball/clash
execute if score #b6b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b6] at @s run function dke:bilinear/ball/bounce
execute if score #b6b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b6] at @s run function dke:bilinear/ball/clash
execute if score #b7b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b7] at @s run function dke:bilinear/ball/bounce
execute if score #b7b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b7] at @s run function dke:bilinear/ball/clash
execute if score #b8b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b8] at @s run function dke:bilinear/ball/bounce
execute if score #b8b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b8] at @s run function dke:bilinear/ball/clash
execute if score #b9b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b9] at @s run function dke:bilinear/ball/bounce
execute if score #b9b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b9] at @s run function dke:bilinear/ball/clash
execute if score #b10b ender_bil matches 1 as @e[type=minecraft:item_display,tag=bl_b10] at @s run function dke:bilinear/ball/bounce
execute if score #b10b ender_bil matches 2 as @e[type=minecraft:item_display,tag=bl_b10] at @s run function dke:bilinear/ball/clash
execute as @e[type=minecraft:item_display,tag=bl_ball] at @s as @a[gamemode=!creative,gamemode=!spectator,distance=..4.2] unless score @s ender_bil_imm matches 1.. run function dke:bilinear/hit
