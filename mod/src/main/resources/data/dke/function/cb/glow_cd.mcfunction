# descanso (cooldown): Chimera brilla en naranja mientras no ataca (equipo gold); cb/done lo quita
data modify entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] Glowing set value 1b
team join dke_cb_1 @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1]
