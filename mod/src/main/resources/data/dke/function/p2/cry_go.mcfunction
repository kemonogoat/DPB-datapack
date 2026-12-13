# v339: ejecutor: dragon (libre), en su posicion. Un cristal acaba de ser destruido: ataque FURIOUS al azar (1 FURIOUS DIVE, 2 FURIOUS SHOT, 3 FURIOUS VIRTUE-H, 4 FURIOUS FISSION). Si el elegido no se puede usar, prueba el siguiente
scoreboard players set $ccq dke.sq 0
# v357: este furious cuenta en la lista de ataques (se marca como cualquier otro)
scoreboard players set $busy dke.sq 1
scoreboard players set $gap dke.sq 0
execute store result score $cp dke.sq run random value 1..4
execute if score $cp dke.sq matches 1 run function dke:p2/fd_start
execute if score $cp dke.sq matches 2 if score $p2fs dke.compat matches 1 run function dke:fs/start
execute if score $cp dke.sq matches 3 if score $p2fvh dke.compat matches 1 run function dke:vrt/start_fh
execute if score $cp dke.sq matches 4 if score $p2fi dke.compat matches 1 run function dke:fi/ff_start
