# Limita la vida de toda nube (aliento de dragon) a 7 s (140 ticks); se procesa una sola vez por nube
tag @s add dke.cc7
execute store result score $cd dke.compat run data get entity @s Duration
execute if score $cd dke.compat matches 141.. run data modify entity @s Duration set value 140
