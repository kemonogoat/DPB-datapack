# tornado:core/capture   (as player, at player)
# Marca al jugador, crea su asiento invisible y lo monta.
# El jugador y su asiento comparten un id unico en tornado_id.
scoreboard players add #next tornado_id 1
scoreboard players operation @s tornado_id = #next tornado_id
tag @s add tornado_caught

# Si iba en caballo, barco, etc. se baja primero
ride @s dismount

# Ajusta aqui la altura de la montura si el jugador queda muy alto o muy bajo (~-0.2)
summon minecraft:armor_stand ~ ~-0.2 ~ {Tags:["tornado_seat","tornado_new"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
scoreboard players operation @n[type=minecraft:armor_stand,tag=tornado_new] tornado_id = @s tornado_id
scoreboard players set @n[type=minecraft:armor_stand,tag=tornado_new] tornado_t 0
ride @s mount @n[type=minecraft:armor_stand,tag=tornado_new]
tag @n[type=minecraft:armor_stand,tag=tornado_new] remove tornado_new

playsound minecraft:entity.wind_charge.wind_burst player @a ~ ~ ~ 1.05 0.8
particle minecraft:gust_emitter_large ~ ~1 ~ 0 0 0 0 1 force

# Dentro del tornado: wither II sin particulas del efecto. Dura hasta player/free (lanzamiento, soltar, fin del tornado)
effect give @s minecraft:wither infinite 1 true
