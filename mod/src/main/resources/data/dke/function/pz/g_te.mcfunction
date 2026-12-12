# v227: pausa de la liberacion de Chaos Prison: mientras $pz=1 no corre true_ending:tick
execute unless score $pz dke.compat matches 1.. run function true_ending:tick
