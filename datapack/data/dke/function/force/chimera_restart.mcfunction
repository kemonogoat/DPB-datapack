# reinicia Chimera Blaze desde su animacion de spawn (cada torre dispara al centro -> aparece el blaze): limpia todo lo anterior y vuelve a empezar
function dke:cb/reset
execute in minecraft:the_end run function dke:cb/start
tellraw @s {"text":"Chimera Blaze reiniciado desde su animacion de spawn","color":"gold"}
