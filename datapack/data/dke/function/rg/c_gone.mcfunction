# Ultimate v210: REGENERACION DEL TERRENO: cristal desaparecido: zona de radio 8 a regenerar en 20 s y se borra el marcador / ejecutor: marcador dke.rgc / forzar: romper un cristal en Chaos Prison o Prime
scoreboard players set $r dke.rg 8
execute at @s run function dke:rg/mark
kill @s
