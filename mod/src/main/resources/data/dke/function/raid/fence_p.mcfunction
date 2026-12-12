# v324: la misma barrera de la raid (radio 70 desde 0,0; altura y=0..120) aplicada a los JUGADORES (supervivencia/aventura). En vez de ir al centro, el jugador vuelve 2 bloques dentro del limite: radio 68 en la misma direccion (conserva y y rotacion), o y=118 / y=2.
execute as @a[gamemode=!spectator,gamemode=!creative] at @s if dimension minecraft:the_end positioned 0.0 ~ 0.0 if entity @s[distance=70..] facing entity @s feet positioned ^ ^ ^68 run tp @s ~ ~ ~
execute as @a[gamemode=!spectator,gamemode=!creative] at @s if dimension minecraft:the_end if entity @s[y=120,dy=1000] run tp @s ~ 118 ~
execute as @a[gamemode=!spectator,gamemode=!creative] at @s if dimension minecraft:the_end if entity @s[y=-1000,dy=999.9] run tp @s ~ 2 ~
