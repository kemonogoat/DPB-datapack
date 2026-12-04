# Ultimate v172: RIO: rio nuevo en la isla ya hecha (mundo sin rio o para cambiarlo de sitio): carga los chunks y a los 40 ticks quita el viejo y dibuja uno nuevo en direccion al azar (rv_q -> rv_new2; solo con la isla de pasto, $gr 1) / ejecutor: cualquiera / forzar: function dke:isl/river_new
execute unless score $gr dke.isl matches 1 run return run tellraw @a {"text":"Isla: el rio solo se crea con la isla de pasto","color":"red"}
execute if score $rv dke.isl matches 1 run return run tellraw @a {"text":"Isla: ya se esta dibujando un rio","color":"red"}
execute in minecraft:the_end run forceload add -144 -144 -1 143
execute in minecraft:the_end run forceload add 0 -144 143 143
scoreboard players set $rvq dke.isl 40
tellraw @a {"text":"Isla: rio nuevo en unos 4 s","color":"aqua"}
