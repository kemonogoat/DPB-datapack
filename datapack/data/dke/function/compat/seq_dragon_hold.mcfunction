# Como el dragon real, cada tick durante la secuencia: quieto. Oculto (bajo la isla) hasta que aparece en el dialogo; luego en el centro elevado (como la fase 1).
data modify entity @s DragonPhase set value 10
execute unless score @s dke.seqshow matches 1 in minecraft:the_end run tp @s 0 -50 0
execute if score @s dke.seqshow matches 1 in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run tp @s ~ ~ ~
# Ultimate v24: mientras esta oculto: invisible y mudo (sin aleteos)
execute unless score @s dke.seqshow matches 1 run data modify entity @s Invisible set value 1b
execute unless score @s dke.seqshow matches 1 run data modify entity @s Silent set value 1b
execute unless score @s dke.seqshow matches 1 run data modify entity @s CustomName set value '{"text":""}'
