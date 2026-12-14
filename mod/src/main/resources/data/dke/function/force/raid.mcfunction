# v236: fuerza la raid de 7 oleadas sin Bad Omen 5 (solo funciona durante la fase 1 'Set of Fools', etapa de cristales)
execute if score $p1s dke.compat matches 1 if score $rd dke.raid matches 0 run function dke:raid/start
