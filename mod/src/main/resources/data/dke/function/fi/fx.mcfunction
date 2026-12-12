# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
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
data modify storage dke:fi fx.c set value "[0.75,0.3,1.0]"
execute if score $fx dke.fi matches 50..79 run data modify storage dke:fi fx.c set value "[1.0,0.55,0.1]"
execute if score $fx dke.fi matches 80.. run data modify storage dke:fi fx.c set value "[1.0,0.1,0.1]"
execute if score $fx dke.fi matches 80.. if score 5tick trueEnding_clock matches 1 run data modify storage dke:fi fx.c set value "[1.0,1.0,1.0]"
execute if score 2tick trueEnding_clock matches 1 positioned over motion_blocking run function dke:vfx/gr with storage dke:fi fx
execute if score $fx dke.fi matches 90..99 run function dke:vfx/conv {c:"[1.0,0.1,0.1]"}
execute if score $fx dke.fi matches 90..99 run dpbvfx shape portal 1 0 C060FF 0,0,0,4,4,4,0.6,20
