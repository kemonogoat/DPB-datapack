# v227: pausa de la liberacion de Chaos Prison: mientras $pz=1 no corre dke:tick
execute unless score $pz dke.compat matches 1.. run function dke:tick
