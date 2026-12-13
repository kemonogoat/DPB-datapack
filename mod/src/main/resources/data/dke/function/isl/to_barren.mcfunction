# DPB mod 1.0.26: deja la isla yerma como en la Chaos Prison si aun no lo esta (los skips se saltaban isl/sof e isl/barren); si nunca paso por Set of Fools, antes quita animales y agua (isl/sof). Lee $state dke.isl (Garden: 0 jardin, 1 Set of Fools, 2 raid, 3 yerma) / ejecutor: cualquiera / forzar: /function dke:isl/to_barren
execute if score $state dke.isl matches 3 run return 0
execute unless score $state dke.isl matches 1..2 run function dke:isl/sof
function dke:isl/barren
