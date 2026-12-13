# DPB mod 1.0.17: sin particulas: la rotura la dibuja el mod (dpbvfx fx prison) / ejecutor: dragon / forzar: function dke:force/free_dragon
# v70: Chaos Prison al 50 % de vida (<= 512 de 1024): el dragon se libera (deja de estar fijo en el centro) pero sigue en la fase 1.
tag @s add dke.freed
data modify entity @s DragonPhase set value 0
execute if predicate dke:chance40 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 2.5 0.7
function dke:p1s/free
# DPB mod 1.0: las torres se corrompen: vetas de obsidiana llorosa, cristales de colores que salen de ellas y campo de cristales alrededor (Java: dpb.island.TowerBloom) / ejecutor: dragon / forzar: /dpbhook island bloom
# DPB mod 1.0.2i: la corrupcion de las torres (cristales y rocas) ya no sale aqui: sale cuando aparece el dragon Prime (compat/seq_end, p2/skip_do)
# DPB mod 1.0.2g: niebla morada del End: solo en la raid y la Chaos Prison (/dpbvfx fog) / ejecutor: servidor / forzar: /dpbvfx fog <0..1> <ticks> (al liberarse el dragon se apaga despacio, 12 s)
execute in minecraft:the_end run dpbvfx fog 0 240
