# Ultimate v182: PRUEBA: lanza la animacion de invocacion sin recoger las perlas (solo sin dragon) / ejecutor: cualquiera / forzar: function dke:force/summon_intro
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run tellraw @s {"text":"Hay un dragon: no se puede invocar.","color":"red"}
function dke:si/start
