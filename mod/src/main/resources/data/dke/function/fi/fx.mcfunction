# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v121: efectos de la cuenta atras: anillo en el suelo que se cierra (16 -> 2) cada 2 ticks con color que cambia (lila -> naranja -> rojo parpadeando), implosion en el centro los ultimos 10 %. Ejecutor: centro (dke.fi.c). Forzar: /function dke:force/ender_fission (o furious_fission)
scoreboard players set $fr dke.fi 100
scoreboard players operation $fr dke.fi -= $fx dke.fi
scoreboard players operation $fr dke.fi *= $14 dke.fi
scoreboard players operation $fr dke.fi /= $100 dke.fi
scoreboard players add $fr dke.fi 2
execute if score $fr dke.fi matches ..1 run scoreboard players set $fr dke.fi 2
execute if score $fr dke.fi matches 17.. run scoreboard players set $fr dke.fi 16
execute store result storage dke:fi fx.r int 1 run scoreboard players get $fr dke.fi
data modify storage dke:fi fx.s set value 1.8
data modify storage dke:fi fx.c set value "FF7A1A"
execute if score $fx dke.fi matches 50..79 run data modify storage dke:fi fx.c set value "FF8C1A"
execute if score $fx dke.fi matches 80.. run data modify storage dke:fi fx.c set value "FF1A1A"
execute if score $fx dke.fi matches 80.. if score 5tick trueEnding_clock matches 1 run data modify storage dke:fi fx.c set value "59EEFF"
# DPB mod 1.0.28: circulo y convergencia con lineas del mod (antes anillo de puntos y portal). Ejecutor: centro. Forzar: /dpb attack ender_fission
execute if score 2tick trueEnding_clock matches 1 positioned over motion_blocking run function dke:fi/fx_ring with storage dke:fi fx
execute if score $fx dke.fi matches 90..99 if score 5tick trueEnding_clock matches 1 run dpbvfx lines implode ~ ~ ~ 12 0 FF1A1A 8
