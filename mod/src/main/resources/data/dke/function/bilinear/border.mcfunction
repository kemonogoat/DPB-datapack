# dke:bilinear/border (as marcador) DPB 1.0: borde de los dos planos (X y Z) con un marco de luz del mod; se refresca cada 30 ticks
execute if score #m ender_bil matches 0 run dpbvfx frame ~-100 ~-15 ~ ~100 ~44 ~ d9a6ff 34
execute if score #m ender_bil matches 0 run dpbvfx frame ~ ~-15 ~-100 ~ ~44 ~100 d9a6ff 34
