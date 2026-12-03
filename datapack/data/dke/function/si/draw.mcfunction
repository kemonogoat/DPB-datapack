# Ultimate v182: cada 2 ticks elige el fotograma (prefijo p + numero n en storage dke:si) y lo dibuja mirando a cada jugador / ejecutor: servidor (si/run) / forzar: automatico
scoreboard players operation #m dke.si = $t dke.si
scoreboard players operation #m dke.si %= #2 dke.si
execute if score #m dke.si matches 1 run return 0
execute if score $t dke.si matches 42..61 run data modify storage dke:si p set value "b_g"
execute if score $t dke.si matches 42..61 store result storage dke:si n int 1 run function dke:si/fr {a:42,d:5,m:4,o:1}
execute if score $t dke.si matches 62..259 run data modify storage dke:si p set value "b_f"
execute if score $t dke.si matches 62..259 store result storage dke:si n int 1 run function dke:si/fr {a:62,d:2,m:4,o:0}
execute if score $t dke.si matches 260..275 run data modify storage dke:si p set value "m"
execute if score $t dke.si matches 260..275 store result storage dke:si n int 1 run function dke:si/fr {a:260,d:2,m:8,o:1}
execute if score $t dke.si matches 276..287 run data modify storage dke:si p set value "s"
execute if score $t dke.si matches 276..287 store result storage dke:si n int 1 run function dke:si/fr {a:276,d:2,m:6,o:1}
execute if score $t dke.si matches 288..326 run data modify storage dke:si p set value "i"
execute if score $t dke.si matches 288..326 store result storage dke:si n int 1 run function dke:si/fr {a:288,d:2,m:6,o:0}
execute if score $t dke.si matches 327..340 run data modify storage dke:si p set value "up"
execute if score $t dke.si matches 327..340 run data modify storage dke:si n set value ""
execute as @a[predicate=dke:music_zone] run function dke:si/view with storage dke:si
