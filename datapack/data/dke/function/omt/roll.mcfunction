execute store result score $er dke.omt run random value 1..1000
execute if score $er dke.omt <= $opm dke.omt run function dke:omt/start
