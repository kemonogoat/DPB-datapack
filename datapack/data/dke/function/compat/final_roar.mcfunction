# Fase 4 (v316): 100 s (2000 ticks) de ataques de Prime en cadena (1 ataque, 1 s de cooldown, otro ataque... ver p2/sched con $fr=1); luego final_roar_end (golpe de gracia a TRU.E y muerte).
scoreboard players add @s dke.phase_t 1
# temporizador sobre la hotbar: segundos que le quedan al dragon
scoreboard players set $frs dke.sq 2019
scoreboard players operation $frs dke.sq -= @s dke.phase_t
scoreboard players set $c20 dke.sq 20
scoreboard players operation $frs dke.sq /= $c20 dke.sq
execute if score @s dke.phase_t matches ..2000 run title @a[predicate=dke:dragon_lair] actionbar [{"text":"THE FINAL ROAR  ","color":"dark_purple","bold":true},{"score":{"name":"$frs","objective":"dke.sq"},"color":"red","bold":true},{"text":" s","color":"red"}]
execute if score @s dke.phase_t matches 2000 run function dke:compat/final_roar_end

# v358: pasados los 100 s el dragon muere SOLO, como cuando el jugador lo remata en TRUE ENDING (se posa, se carga y empieza su animacion de muerte)
execute if score @s dke.phase_t matches 2001.. run function dke:compat/final_death
