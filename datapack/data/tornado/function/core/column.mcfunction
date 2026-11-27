# tornado:core/column   (GENERADO por _tools/tornado_gen.py)
# Embudo de 30 capas: radio de punta 1.8 que se ensancha con la altura hasta ~8 (como la imagen).
# Cada capa: n brazos equiespaciados (n crece con el radio) y se desfasa 12 grados respecto a la anterior.
# Casi todo gris/blanco (cloud + electric_spark); unos pocos acentos magicos (dust morado/rosa/blanco, witch, end_rod).
# El nucleo rota 20 grados por tick (core/tick). Las coordenadas ^ giran con el nucleo.
# capa 0: radio 1.80, 2 brazos
execute rotated ~ 0 run particle minecraft:cloud ^1.8 ^ ^ 0.2 0.1 0.2 0.01 1 force
execute rotated ~ 0 run particle minecraft:dust{color:[0.65,0.25,0.95],scale:1.0} ^1.8 ^ ^ 0.15 0.1 0.15 0 1 force
execute rotated ~ 0 run particle minecraft:cloud ^-1.8 ^ ^ 0.2 0.1 0.2 0.01 1 force
# capa 1: radio 1.81, 2 brazos
execute rotated ~12 0 run particle minecraft:cloud ^1.81 ^1 ^ 0.2 0.1 0.2 0.01 1 force
execute rotated ~12 0 run particle minecraft:cloud ^-1.81 ^1 ^ 0.2 0.1 0.2 0.01 1 force
# capa 2: radio 1.83, 2 brazos
execute rotated ~24 0 run particle minecraft:cloud ^1.83 ^2 ^ 0.2 0.1 0.2 0.01 1 force
execute rotated ~24 0 run particle minecraft:electric_spark ^1.83 ^2 ^ 0 0 0 0.2 1 force
execute rotated ~24 0 run particle minecraft:cloud ^-1.83 ^2 ^ 0.2 0.1 0.2 0.01 1 force
execute rotated ~24 0 run particle minecraft:electric_spark ^-1.83 ^2 ^ 0 0 0 0.2 1 force
# capa 3: radio 1.87, 2 brazos
execute rotated ~36 0 run particle minecraft:dust{color:[1.0,0.5,0.85],scale:1.0} ^1.87 ^3 ^ 0.15 0.1 0.15 0 1 force
# capa 4: radio 1.92, 2 brazos
execute rotated ~48 0 run particle minecraft:cloud ^1.92 ^4 ^ 0.21 0.1 0.21 0.01 1 force
execute rotated ~48 0 run particle minecraft:electric_spark ^1.92 ^4 ^ 0 0 0 0.2 1 force
execute rotated ~48 0 run particle minecraft:cloud ^-1.92 ^4 ^ 0.21 0.1 0.21 0.01 1 force
# capa 5: radio 1.98, 2 brazos
execute rotated ~60 0 run particle minecraft:cloud ^1.98 ^5 ^ 0.21 0.1 0.21 0.01 1 force
execute rotated ~60 0 run particle minecraft:cloud ^-1.98 ^5 ^ 0.21 0.1 0.21 0.01 1 force
execute rotated ~60 0 run particle minecraft:end_rod ^-1.98 ^5 ^ 0.1 0.1 0.1 0.01 1 force
# capa 6: radio 2.07, 2 brazos
execute rotated ~72 0 run particle minecraft:cloud ^2.07 ^6 ^ 0.22 0.1 0.22 0.01 1 force
execute rotated ~72 0 run particle minecraft:witch ^2.07 ^6 ^ 0.3 0.3 0.3 0.05 1 force
execute rotated ~72 0 run particle minecraft:cloud ^-2.07 ^6 ^ 0.22 0.1 0.22 0.01 1 force
# capa 7: radio 2.16, 2 brazos
execute rotated ~84 0 run particle minecraft:electric_spark ^2.16 ^7 ^ 0 0 0 0.2 1 force
execute rotated ~84 0 run particle minecraft:electric_spark ^-2.16 ^7 ^ 0 0 0 0.2 1 force
# capa 8: radio 2.27, 2 brazos
execute rotated ~96 0 run particle minecraft:cloud ^2.27 ^8 ^ 0.23 0.1 0.23 0.01 1 force
execute rotated ~96 0 run particle minecraft:cloud ^-2.27 ^8 ^ 0.23 0.1 0.23 0.01 1 force
execute rotated ~96 0 run particle minecraft:electric_spark ^-2.27 ^8 ^ 0 0 0 0.2 1 force
# capa 9: radio 2.40, 3 brazos
execute rotated ~108 0 run particle minecraft:dust{color:[0.65,0.25,0.95],scale:1.0} ^2.4 ^9 ^ 0.15 0.1 0.15 0 1 force
execute rotated ~108 0 run particle minecraft:cloud ^-1.2 ^9 ^-2.08 0.24 0.1 0.24 0.01 1 force
# capa 10: radio 2.54, 3 brazos
execute rotated ~120 0 run particle minecraft:cloud ^2.54 ^10 ^ 0.25 0.1 0.25 0.01 1 force
execute rotated ~120 0 run particle minecraft:witch ^2.54 ^10 ^ 0.3 0.3 0.3 0.05 1 force
execute rotated ~120 0 run particle minecraft:cloud ^-1.27 ^10 ^2.2 0.25 0.1 0.25 0.01 1 force
execute rotated ~120 0 run particle minecraft:end_rod ^-1.27 ^10 ^2.2 0.1 0.1 0.1 0.01 1 force
execute rotated ~120 0 run particle minecraft:cloud ^-1.27 ^10 ^-2.2 0.25 0.1 0.25 0.01 1 force
# capa 11: radio 2.69, 3 brazos
execute rotated ~132 0 run particle minecraft:cloud ^2.69 ^11 ^ 0.26 0.1 0.26 0.01 1 force
execute rotated ~132 0 run particle minecraft:cloud ^-1.35 ^11 ^2.33 0.26 0.1 0.26 0.01 1 force
execute rotated ~132 0 run particle minecraft:cloud ^-1.35 ^11 ^-2.33 0.26 0.1 0.26 0.01 1 force
# capa 12: radio 2.86, 3 brazos
execute rotated ~144 0 run particle minecraft:cloud ^2.86 ^12 ^ 0.27 0.1 0.27 0.01 1 force
execute rotated ~144 0 run particle minecraft:dust{color:[1.0,0.5,0.85],scale:1.0} ^2.86 ^12 ^ 0.15 0.1 0.15 0 1 force
execute rotated ~144 0 run particle minecraft:cloud ^-1.43 ^12 ^2.48 0.27 0.1 0.27 0.01 1 force
execute rotated ~144 0 run particle minecraft:cloud ^-1.43 ^12 ^-2.48 0.27 0.1 0.27 0.01 1 force
# capa 13: radio 3.05, 3 brazos
execute rotated ~156 0 run particle minecraft:electric_spark ^3.05 ^13 ^ 0 0 0 0.2 1 force
execute rotated ~156 0 run particle minecraft:cloud ^-1.52 ^13 ^-2.64 0.29 0.1 0.29 0.01 1 force
# capa 14: radio 3.24, 3 brazos
execute rotated ~168 0 run particle minecraft:cloud ^3.24 ^14 ^ 0.3 0.1 0.3 0.01 1 force
execute rotated ~168 0 run particle minecraft:electric_spark ^3.24 ^14 ^ 0 0 0 0.2 1 force
execute rotated ~168 0 run particle minecraft:cloud ^-1.62 ^14 ^2.81 0.3 0.1 0.3 0.01 1 force
execute rotated ~168 0 run particle minecraft:cloud ^-1.62 ^14 ^-2.81 0.3 0.1 0.3 0.01 1 force
execute rotated ~168 0 run particle minecraft:electric_spark ^-1.62 ^14 ^-2.81 0 0 0 0.2 1 force
# capa 15: radio 3.46, 3 brazos
execute rotated ~180 0 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.0} ^3.46 ^15 ^ 0.15 0.1 0.15 0 1 force
execute rotated ~180 0 run particle minecraft:end_rod ^-1.73 ^15 ^3 0.1 0.1 0.1 0.01 1 force
# capa 16: radio 3.69, 4 brazos
execute rotated ~192 0 run particle minecraft:cloud ^3.69 ^16 ^ 0.33 0.1 0.33 0.01 1 force
execute rotated ~192 0 run particle minecraft:electric_spark ^3.69 ^16 ^ 0 0 0 0.2 1 force
execute rotated ~192 0 run particle minecraft:cloud ^ ^16 ^3.69 0.33 0.1 0.33 0.01 1 force
execute rotated ~192 0 run particle minecraft:cloud ^-3.69 ^16 ^ 0.33 0.1 0.33 0.01 1 force
execute rotated ~192 0 run particle minecraft:cloud ^ ^16 ^-3.69 0.33 0.1 0.33 0.01 1 force
# capa 17: radio 3.93, 4 brazos
execute rotated ~204 0 run particle minecraft:cloud ^3.93 ^17 ^ 0.35 0.1 0.35 0.01 1 force
execute rotated ~204 0 run particle minecraft:cloud ^ ^17 ^3.93 0.35 0.1 0.35 0.01 1 force
execute rotated ~204 0 run particle minecraft:electric_spark ^-3.93 ^17 ^ 0 0 0 0.2 1 force
# capa 18: radio 4.19, 4 brazos
execute rotated ~216 0 run particle minecraft:cloud ^4.19 ^18 ^ 0.37 0.1 0.37 0.01 1 force
execute rotated ~216 0 run particle minecraft:dust{color:[0.65,0.25,0.95],scale:1.0} ^4.19 ^18 ^ 0.15 0.1 0.15 0 1 force
execute rotated ~216 0 run particle minecraft:cloud ^ ^18 ^4.19 0.37 0.1 0.37 0.01 1 force
execute rotated ~216 0 run particle minecraft:cloud ^-4.19 ^18 ^ 0.37 0.1 0.37 0.01 1 force
execute rotated ~216 0 run particle minecraft:cloud ^ ^18 ^-4.19 0.37 0.1 0.37 0.01 1 force
# capa 19: radio 4.46, 4 brazos
execute rotated ~228 0 run particle minecraft:cloud ^4.46 ^19 ^ 0.39 0.1 0.39 0.01 2 force
execute rotated ~228 0 run particle minecraft:electric_spark ^4.46 ^19 ^ 0 0 0 0.2 1 force
execute rotated ~228 0 run particle minecraft:cloud ^ ^19 ^4.46 0.39 0.1 0.39 0.01 1 force
execute rotated ~228 0 run particle minecraft:cloud ^-4.46 ^19 ^ 0.39 0.1 0.39 0.01 2 force
execute rotated ~228 0 run particle minecraft:cloud ^ ^19 ^-4.46 0.39 0.1 0.39 0.01 1 force
# capa 20: radio 4.75, 5 brazos
execute rotated ~240 0 run particle minecraft:cloud ^4.75 ^20 ^ 0.41 0.1 0.41 0.01 2 force
execute rotated ~240 0 run particle minecraft:electric_spark ^4.75 ^20 ^ 0 0 0 0.2 1 force
execute rotated ~240 0 run particle minecraft:cloud ^1.47 ^20 ^4.52 0.41 0.1 0.41 0.01 1 force
execute rotated ~240 0 run particle minecraft:cloud ^-3.84 ^20 ^2.79 0.41 0.1 0.41 0.01 2 force
execute rotated ~240 0 run particle minecraft:electric_spark ^-3.84 ^20 ^2.79 0 0 0 0.2 1 force
execute rotated ~240 0 run particle minecraft:cloud ^-3.84 ^20 ^-2.79 0.41 0.1 0.41 0.01 1 force
execute rotated ~240 0 run particle minecraft:cloud ^1.47 ^20 ^-4.52 0.41 0.1 0.41 0.01 2 force
# capa 21: radio 5.05, 5 brazos
execute rotated ~252 0 run particle minecraft:cloud ^5.05 ^21 ^ 0.43 0.1 0.43 0.01 1 force
execute rotated ~252 0 run particle minecraft:dust{color:[1.0,0.5,0.85],scale:1.0} ^5.05 ^21 ^ 0.15 0.1 0.15 0 1 force
execute rotated ~252 0 run particle minecraft:cloud ^1.56 ^21 ^4.8 0.43 0.1 0.43 0.01 2 force
execute rotated ~252 0 run particle minecraft:cloud ^-4.09 ^21 ^2.97 0.43 0.1 0.43 0.01 1 force
execute rotated ~252 0 run particle minecraft:cloud ^-4.09 ^21 ^-2.97 0.43 0.1 0.43 0.01 2 force
execute rotated ~252 0 run particle minecraft:cloud ^1.56 ^21 ^-4.8 0.43 0.1 0.43 0.01 1 force
# capa 22: radio 5.37, 5 brazos
execute rotated ~264 0 run particle minecraft:cloud ^5.37 ^22 ^ 0.45 0.1 0.45 0.01 2 force
execute rotated ~264 0 run particle minecraft:witch ^5.37 ^22 ^ 0.3 0.3 0.3 0.05 1 force
execute rotated ~264 0 run particle minecraft:cloud ^1.66 ^22 ^5.11 0.45 0.1 0.45 0.01 1 force
execute rotated ~264 0 run particle minecraft:cloud ^-4.34 ^22 ^3.16 0.45 0.1 0.45 0.01 2 force
execute rotated ~264 0 run particle minecraft:cloud ^-4.34 ^22 ^-3.16 0.45 0.1 0.45 0.01 1 force
execute rotated ~264 0 run particle minecraft:cloud ^1.66 ^22 ^-5.11 0.45 0.1 0.45 0.01 2 force
execute rotated ~264 0 run particle minecraft:electric_spark ^1.66 ^22 ^-5.11 0 0 0 0.2 1 force
# capa 23: radio 5.70, 6 brazos
execute rotated ~276 0 run particle minecraft:cloud ^5.7 ^23 ^ 0.47 0.1 0.47 0.01 1 force
execute rotated ~276 0 run particle minecraft:cloud ^2.85 ^23 ^4.94 0.47 0.1 0.47 0.01 2 force
execute rotated ~276 0 run particle minecraft:cloud ^-2.85 ^23 ^4.94 0.47 0.1 0.47 0.01 1 force
execute rotated ~276 0 run particle minecraft:electric_spark ^-2.85 ^23 ^4.94 0 0 0 0.2 1 force
execute rotated ~276 0 run particle minecraft:cloud ^-5.7 ^23 ^ 0.47 0.1 0.47 0.01 2 force
execute rotated ~276 0 run particle minecraft:cloud ^-2.85 ^23 ^-4.94 0.47 0.1 0.47 0.01 1 force
execute rotated ~276 0 run particle minecraft:cloud ^2.85 ^23 ^-4.94 0.47 0.1 0.47 0.01 2 force
# capa 24: radio 6.05, 6 brazos
execute rotated ~288 0 run particle minecraft:cloud ^6.05 ^24 ^ 0.5 0.1 0.5 0.01 1 force
execute rotated ~288 0 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.0} ^6.05 ^24 ^ 0.15 0.1 0.15 0 1 force
execute rotated ~288 0 run particle minecraft:cloud ^3.02 ^24 ^5.24 0.5 0.1 0.5 0.01 2 force
execute rotated ~288 0 run particle minecraft:cloud ^-3.02 ^24 ^5.24 0.5 0.1 0.5 0.01 1 force
execute rotated ~288 0 run particle minecraft:cloud ^-6.05 ^24 ^ 0.5 0.1 0.5 0.01 2 force
execute rotated ~288 0 run particle minecraft:cloud ^-3.02 ^24 ^-5.24 0.5 0.1 0.5 0.01 1 force
execute rotated ~288 0 run particle minecraft:cloud ^3.02 ^24 ^-5.24 0.5 0.1 0.5 0.01 2 force
# capa 25: radio 6.41, 6 brazos
execute rotated ~300 0 run particle minecraft:cloud ^6.41 ^25 ^ 0.52 0.1 0.52 0.01 1 force
execute rotated ~300 0 run particle minecraft:cloud ^3.2 ^25 ^5.55 0.52 0.1 0.52 0.01 2 force
execute rotated ~300 0 run particle minecraft:end_rod ^3.2 ^25 ^5.55 0.1 0.1 0.1 0.01 1 force
execute rotated ~300 0 run particle minecraft:cloud ^-3.2 ^25 ^5.55 0.52 0.1 0.52 0.01 1 force
execute rotated ~300 0 run particle minecraft:cloud ^-6.41 ^25 ^ 0.52 0.1 0.52 0.01 2 force
execute rotated ~300 0 run particle minecraft:cloud ^-3.2 ^25 ^-5.55 0.52 0.1 0.52 0.01 1 force
execute rotated ~300 0 run particle minecraft:electric_spark ^-3.2 ^25 ^-5.55 0 0 0 0.2 1 force
execute rotated ~300 0 run particle minecraft:cloud ^3.2 ^25 ^-5.55 0.52 0.1 0.52 0.01 2 force
# capa 26: radio 6.78, 6 brazos
execute rotated ~312 0 run particle minecraft:cloud ^6.78 ^26 ^ 0.55 0.1 0.55 0.01 1 force
execute rotated ~312 0 run particle minecraft:witch ^6.78 ^26 ^ 0.3 0.3 0.3 0.05 1 force
execute rotated ~312 0 run particle minecraft:cloud ^3.39 ^26 ^5.87 0.55 0.1 0.55 0.01 2 force
execute rotated ~312 0 run particle minecraft:cloud ^-3.39 ^26 ^5.87 0.55 0.1 0.55 0.01 1 force
execute rotated ~312 0 run particle minecraft:cloud ^-6.78 ^26 ^ 0.55 0.1 0.55 0.01 2 force
execute rotated ~312 0 run particle minecraft:cloud ^-3.39 ^26 ^-5.87 0.55 0.1 0.55 0.01 1 force
execute rotated ~312 0 run particle minecraft:electric_spark ^-3.39 ^26 ^-5.87 0 0 0 0.2 1 force
execute rotated ~312 0 run particle minecraft:cloud ^3.39 ^26 ^-5.87 0.55 0.1 0.55 0.01 2 force
# capa 27: radio 7.17, 7 brazos
execute rotated ~324 0 run particle minecraft:cloud ^7.17 ^27 ^ 0.58 0.1 0.58 0.01 2 force
execute rotated ~324 0 run particle minecraft:cloud ^4.47 ^27 ^5.61 0.58 0.1 0.58 0.01 2 force
execute rotated ~324 0 run particle minecraft:cloud ^-1.6 ^27 ^6.99 0.58 0.1 0.58 0.01 2 force
execute rotated ~324 0 run particle minecraft:cloud ^-6.46 ^27 ^3.11 0.58 0.1 0.58 0.01 2 force
execute rotated ~324 0 run particle minecraft:cloud ^-6.46 ^27 ^-3.11 0.58 0.1 0.58 0.01 2 force
execute rotated ~324 0 run particle minecraft:cloud ^-1.6 ^27 ^-6.99 0.58 0.1 0.58 0.01 2 force
execute rotated ~324 0 run particle minecraft:cloud ^4.47 ^27 ^-5.61 0.58 0.1 0.58 0.01 2 force
# capa 28: radio 7.58, 7 brazos
execute rotated ~336 0 run particle minecraft:cloud ^7.58 ^28 ^ 0.6 0.1 0.6 0.01 2 force
execute rotated ~336 0 run particle minecraft:electric_spark ^7.58 ^28 ^ 0 0 0 0.2 1 force
execute rotated ~336 0 run particle minecraft:cloud ^4.73 ^28 ^5.93 0.6 0.1 0.6 0.01 2 force
execute rotated ~336 0 run particle minecraft:cloud ^-1.69 ^28 ^7.39 0.6 0.1 0.6 0.01 2 force
execute rotated ~336 0 run particle minecraft:cloud ^-6.83 ^28 ^3.29 0.6 0.1 0.6 0.01 2 force
execute rotated ~336 0 run particle minecraft:cloud ^-6.83 ^28 ^-3.29 0.6 0.1 0.6 0.01 2 force
execute rotated ~336 0 run particle minecraft:electric_spark ^-6.83 ^28 ^-3.29 0 0 0 0.2 1 force
execute rotated ~336 0 run particle minecraft:cloud ^-1.69 ^28 ^-7.39 0.6 0.1 0.6 0.01 2 force
execute rotated ~336 0 run particle minecraft:cloud ^4.73 ^28 ^-5.93 0.6 0.1 0.6 0.01 2 force
# capa 29: radio 8.00, 8 brazos
execute rotated ~348 0 run particle minecraft:cloud ^8 ^29 ^ 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:electric_spark ^8 ^29 ^ 0 0 0 0.2 1 force
execute rotated ~348 0 run particle minecraft:cloud ^5.66 ^29 ^5.66 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:cloud ^ ^29 ^8 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:cloud ^-5.66 ^29 ^5.66 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:cloud ^-8 ^29 ^ 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:electric_spark ^-8 ^29 ^ 0 0 0 0.2 1 force
execute rotated ~348 0 run particle minecraft:cloud ^-5.66 ^29 ^-5.66 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:cloud ^ ^29 ^-8 0.63 0.1 0.63 0.01 2 force
execute rotated ~348 0 run particle minecraft:cloud ^5.66 ^29 ^-5.66 0.63 0.1 0.63 0.01 2 force
