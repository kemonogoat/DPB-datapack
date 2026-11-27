execute if score $t dke.f1 matches 1 run scoreboard players set $n dke.f1 0
execute if score $t dke.f1 matches 1 run scoreboard players set $s dke.f1 0
scoreboard players remove $s dke.f1 1
execute if score $s dke.f1 matches ..0 run function dke:f1/a5_fire
