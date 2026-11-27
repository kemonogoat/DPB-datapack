# ender_attacks:grid/draw/both_b   dibuja las dos paridades (fase de espera)
data modify storage ender_attacks:grid/tmp p set value 0
function ender_attacks:grid/draw/call_b with storage ender_attacks:grid/tmp
data modify storage ender_attacks:grid/tmp p set value 1
function ender_attacks:grid/draw/call_b with storage ender_attacks:grid/tmp
