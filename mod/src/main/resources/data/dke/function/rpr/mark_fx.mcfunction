# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v115: efectos de la marca de muerte (ticks 2..40): guadana girando, anillo que se cierra bajo el jugador (llega al centro en el disparo), calavera que late, almas. Ejecutor: jugador marcado. Forzar: /function dke:force/reaper
scoreboard players operation $rq dke.sq = $rp dke.sq
scoreboard players set $8 dke.sq 8
scoreboard players operation $rq dke.sq %= $8 dke.sq
execute store result storage dke:rpr fx.k int 1 run scoreboard players get $rq dke.sq
scoreboard players operation $rq dke.sq = $rp dke.sq
scoreboard players remove $rq dke.sq 2
scoreboard players operation $rq dke.sq /= $2s dke.sq
execute if score $rq dke.sq matches 20.. run scoreboard players set $rq dke.sq 19
execute store result storage dke:rpr fx.r int 1 run scoreboard players get $rq dke.sq
function dke:rpr/mark_m with storage dke:rpr fx
# calavera que late: mas grande en cada latido (ticks 2, 14, 23, 30, 35, 38)
execute if score $rq dke.sq matches 0..19 run dpbvfx shape soul 0.8 0 3FD0FF 0,0.3,0,0.6,0.1,0.6,0.01,1
execute if score $rp dke.sq matches 2 run dpbvfx shape glow 3.0 0 [1.0,0.0,0.0] 0,2.7,0,0.2,0.2,0.2,0,10
execute if score $rp dke.sq matches 14 run dpbvfx shape glow 3.0 0 [1.0,0.0,0.0] 0,2.7,0,0.2,0.2,0.2,0,10
execute if score $rp dke.sq matches 23 run dpbvfx shape glow 3.0 0 [1.0,0.0,0.0] 0,2.7,0,0.2,0.2,0.2,0,10
execute if score $rp dke.sq matches 30 run dpbvfx shape glow 3.0 0 [1.0,0.0,0.0] 0,2.7,0,0.2,0.2,0.2,0,10
execute if score $rp dke.sq matches 35 run dpbvfx shape glow 3.0 0 [1.0,0.0,0.0] 0,2.7,0,0.2,0.2,0.2,0,10
execute if score $rp dke.sq matches 38 run dpbvfx shape glow 3.0 0 [1.0,0.0,0.0] 0,2.7,0,0.2,0.2,0.2,0,10
execute if score $rp dke.sq matches 2 run dpbvfx shape soul 0.8 0 2EE6FF 0,2.7,0,0.3,0.3,0.3,0.02,4
execute if score $rp dke.sq matches 14 run dpbvfx shape soul 0.8 0 2EE6FF 0,2.7,0,0.3,0.3,0.3,0.02,4
execute if score $rp dke.sq matches 23 run dpbvfx shape soul 0.8 0 2EE6FF 0,2.7,0,0.3,0.3,0.3,0.02,4
execute if score $rp dke.sq matches 30 run dpbvfx shape soul 0.8 0 2EE6FF 0,2.7,0,0.3,0.3,0.3,0.02,4
execute if score $rp dke.sq matches 35 run dpbvfx shape soul 0.8 0 2EE6FF 0,2.7,0,0.3,0.3,0.3,0.02,4
execute if score $rp dke.sq matches 38 run dpbvfx shape soul 0.8 0 2EE6FF 0,2.7,0,0.3,0.3,0.3,0.02,4
