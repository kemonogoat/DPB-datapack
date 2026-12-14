# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.28: SUPERNOVA de la ultima FURIOUS FISSION dibujada por el mod con lineas (nucleo, 60 fragmentos de colores, 3 anillos de choque y 2 chorros; 46 ticks). Solo queda el marcador del nucleo para los sonidos (antes ~60 marcadores con shapes). Ejecutor: dragon, en el centro. Forzar: /dpb attack furious_fission
dpbvfx lines nova ~ ~ ~ 1 0 59EEFF 46
kill @e[type=minecraft:marker,tag=dke.sn]
summon minecraft:marker ~ ~ ~ {Tags:["dke.sn","dke.snk"]}
schedule function dke:fi/sn_loop 1t replace
