# Frase siguiente en orden ($tn 1..11; despues ya no se llama) + rugido grave suave
scoreboard players add $tn dke.compat 1
execute if score $tn dke.compat matches 1 run tellraw @a[predicate=dke:dragon_lair] {"text": "AHORA YO CONTROLO LAS TORRES", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 2 run tellraw @a[predicate=dke:dragon_lair] {"text": "CREÍSTE QUE NO ME DARÍA CUENTA", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 3 run tellraw @a[predicate=dke:dragon_lair] {"text": "TU MALDAD ES MUCHO MÁS QUE LA HUMANA", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 4 run tellraw @a[predicate=dke:dragon_lair] {"text": "ESTA ES LA RAZÓN POR LA QUE LOS TUYOS VIVEN EN EL VACÍO", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 5 run tellraw @a[predicate=dke:dragon_lair] {"text": "CUÁNTO MÁS NECESITAS PARASITAR", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 6 run tellraw @a[predicate=dke:dragon_lair] {"text": "TU EXISTENCIA ES UN PELIGRO PARA TODOS", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 7 run tellraw @a[predicate=dke:dragon_lair] [{"text": "CONTINUARÉ LO QUE ", "color": "#C77DFF", "italic": false},{"text": "?????????", "color": "#E0B0FF", "obfuscated": true},{"text": " DEJÓ ATRÁS", "color": "#C77DFF"}]
execute if score $tn dke.compat matches 8 run tellraw @a[predicate=dke:dragon_lair] {"text": "LAS CREATURAS DEL VACÍO NO SON NADA", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 9 run tellraw @a[predicate=dke:dragon_lair] {"text": "THE_WITHER SOLO BUSCA IMPOSIBLES", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 10 run tellraw @a[predicate=dke:dragon_lair] {"text": "¿CREES QUE MATAR AL WARDEN TIENE MÉRITO?", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 11 run tellraw @a[predicate=dke:dragon_lair] {"text": "SOLO HAS CONSEGUIDO MATAR UN EMBRIÓN DE SCULK", "color": "#C77DFF", "italic": false}
execute if score $tn dke.compat matches 12 run tellraw @a[predicate=dke:dragon_lair] {"text": "LAS FARLANDS NO FUERON SUFICIENTE CASTIGO", "color": "#C77DFF", "italic": false}
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.ambient hostile @s ~ ~ ~ 1.5 0.6
