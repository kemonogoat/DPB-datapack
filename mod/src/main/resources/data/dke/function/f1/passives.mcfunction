# DPB mod 1.0: sin enderman mutante ni zombies en la pelea con el dragon (solo en la raid) / ejecutor: dragon / forzar: automatico en Chaos Prison
# Durante el ataque a11 ($big=1) todos los temporizadores pasivos (regeneracion, endermen, proyectil) estan congelados
execute if score $big dke.f1 matches 1 run return 0
scoreboard players add $p2 dke.f1 1
scoreboard players add $p3 dke.f1 1
scoreboard players add $p5 dke.f1 1
# DPB mod 1.0.35: preselecciona las torres que se van a regenerar (capa de TowerFx) / ejecutor: dragon / forzar: romper un cristal en Chaos Prison
scoreboard players operation $nxt dke.f1 = $p2 dke.f1
scoreboard players operation $nxt dke.f1 %= $20 dke.f1
execute if score $nxt dke.f1 matches 0 run function dke:f1/next_pick
# DPB mod 1.0.43: regeneracion mas lenta: cada 900 ticks (45 s; antes 400) / ejecutor: dragon / forzar: romper un cristal en Chaos Prison y esperar 45 s
execute if score $p2 dke.f1 matches 900.. run function dke:f1/p2
execute if score $p3 dke.f1 matches 800.. run function dke:f1/p3
execute if score $p5 dke.f1 matches 40.. run function dke:f1/p5
