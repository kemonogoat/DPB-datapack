# ender_attacks:grid/draw/one_a   dibuja la paridad de este tick
execute store result storage ender_attacks:grid/tmp p int 1 run scoreboard players get #par ender_grid
function ender_attacks:grid/draw/call_a with storage ender_attacks:grid/tmp
