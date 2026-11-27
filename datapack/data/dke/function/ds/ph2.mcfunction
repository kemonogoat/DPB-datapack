# aviso (v318): TODO el recorrido se marca de golpe (las 8 torres, sus lineas y las torres extra) y a 1 s (20 ticks) sale el laser. Antes: 106 ticks (sonido de carga) con una torre cada 9 ticks. El barrido (ph4, 140 ticks/7 s) no cambia.
scoreboard players add $w dke.ds 1
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal
execute if score $w dke.ds matches 1 run function dke:ds/reveal_x
execute if score $w dke.ds matches 20.. run function dke:ds/to_fire
