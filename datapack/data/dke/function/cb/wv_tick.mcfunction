# ejecutor: marcador de onda de fangs. dke.cbw < 0: espera a que llegue la linea; despues 1 circulo de fangs por segundo, radio = segundos transcurridos (hasta 15)
execute if score @s dke.cbw matches ..-1 run return run scoreboard players add @s dke.cbw 1
scoreboard players add @s dke.cbw 1
scoreboard players operation $m dke.cb = @s dke.cbw
scoreboard players operation $m dke.cb %= $c20 dke.cb
execute if score $m dke.cb matches 0 run function dke:cb/wv_ring
execute if score @s dke.cbw matches 300.. run kill @s
