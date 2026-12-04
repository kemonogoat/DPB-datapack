# dke:grid/draw/one_a   dibuja la paridad de este tick
execute store result storage dke:grid/tmp p int 1 run scoreboard players get #par ender_grid
function dke:grid/draw/call_a with storage dke:grid/tmp
