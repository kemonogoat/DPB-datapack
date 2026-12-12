# ejecutor: mob fuera del anillo. Lo devuelve 2 bloques hacia el centro
execute at @s facing 0.0 ~ 0.0 run tp @s ^ ^ ^2
particle minecraft:dragon_breath ~ ~1 ~ 0.3 0.5 0.3 0.05 8 force @a[distance=..110]
