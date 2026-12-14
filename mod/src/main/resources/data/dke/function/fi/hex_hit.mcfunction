# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# ejecutor: jugador dentro de la caja que contiene al hexagono. $cx/$cz = centro (centesimas). Hexagono: |x| <= apotema y |x/2 +- z*0,866| <= apotema
execute store result score $px dke.fi run data get entity @s Pos[0] 100
execute store result score $pz dke.fi run data get entity @s Pos[2] 100
scoreboard players operation $px dke.fi -= $cx dke.fi
scoreboard players operation $pz dke.fi -= $cz dke.fi
execute unless score $px dke.fi >= $nLx dke.fi run return 0
execute unless score $px dke.fi <= $Lx dke.fi run return 0
scoreboard players operation $t1 dke.fi = $px dke.fi
scoreboard players operation $t1 dke.fi *= $500 dke.fi
scoreboard players operation $t2 dke.fi = $pz dke.fi
scoreboard players operation $t2 dke.fi *= $866 dke.fi
scoreboard players operation $t3 dke.fi = $t1 dke.fi
scoreboard players operation $t1 dke.fi += $t2 dke.fi
scoreboard players operation $t3 dke.fi -= $t2 dke.fi
execute unless score $t1 dke.fi >= $nL dke.fi run return 0
execute unless score $t1 dke.fi <= $L dke.fi run return 0
execute unless score $t3 dke.fi >= $nL dke.fi run return 0
execute unless score $t3 dke.fi <= $L dke.fi run return 0
damage @s 100 minecraft:magic
