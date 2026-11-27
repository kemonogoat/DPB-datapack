# tornado:player/falling   (as player con tag tornado_falling, at player, cada tick)
scoreboard players add @s tornado_t 1
scoreboard players set @s tornado_imm 80
particle minecraft:cloud ~ ~0.5 ~ 0.25 0.5 0.25 0.02 1 force
particle minecraft:smoke ~ ~1 ~ 0.2 0.4 0.2 0.01 1 force
# aterrizaje (se espera 10 ticks por si el primer tick aun cuenta como suelo)
execute if score @s tornado_t matches 10.. if entity @s[nbt={OnGround:1b}] run return run function tornado:player/impact
# seguridad: si tras 20 s sigue en el aire (agua, telarana...), se limpia el estado sin efecto
execute if score @s tornado_t matches 400.. run function tornado:player/land
