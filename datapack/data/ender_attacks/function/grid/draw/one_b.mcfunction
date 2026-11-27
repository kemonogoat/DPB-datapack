# ender_attacks:grid/draw/one_b   dibuja la paridad de este tick
execute store result storage ender_attacks:grid/tmp p int 1 run scoreboard players get #par ender_grid
function ender_attacks:grid/draw/call_b with storage ender_attacks:grid/tmp
