# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# fin de una fision. En FURIOUS FISSION encadena la siguiente (1 -> 2 -> 3) en el mismo tick
function dke:fi/end
execute if score $ffn dke.fi matches 3 run scoreboard players set $ffn dke.fi 0
execute if score $ffn dke.fi matches 1..2 run function dke:fi/ff_next
