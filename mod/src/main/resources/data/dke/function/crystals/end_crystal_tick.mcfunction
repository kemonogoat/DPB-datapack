execute if predicate dke:end_crystal/forcefield run function dke:crystals/forcefield
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/fiery run function dke:crystals/fiery
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/laser run function dke:crystals/laser
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/item_drop run function dke:crystals/item_drop
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/witch run function dke:crystals/witch
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/antigrav run function dke:crystals/antigrav
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/launcher run function dke:crystals/launcher
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/portal run function dke:crystals/portal
execute unless score $dke.f1 dke.compat matches 1 unless score $p3 dke.compat matches 1 unless score $p2off dke.compat matches 1 if predicate dke:end_crystal/10k run function dke:crystals/10k
# v176: subfase de 4 cristales: el contador de recarga corre a mitad de velocidad (doble de espera)
execute if score $p1s dke.compat matches 1 if score $p1h dke.compat matches 1 unless entity @s[tag=dke.charging] if score @s dke.time matches 1.. run scoreboard players remove @s dke.time 1
