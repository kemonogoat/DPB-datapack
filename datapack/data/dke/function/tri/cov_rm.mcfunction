# ejecutor: marcador de cobertura. Solo se retira si no es el anillo del ataque de torres de la fase 1 (dke.f1tw), que lo retira por su cuenta
execute unless entity @e[type=minecraft:marker,tag=dke.f1tw,distance=..2,limit=1] run function dke:tri/cov_rm_do
kill @s
