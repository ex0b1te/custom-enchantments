# Startet die Höhensuche 5 Blöcke tiefer und läuft in place_fang_on_ground bis zu 11 Schritte nach oben (-5 bis +5)
scoreboard players set @s fang_drop 0
scoreboard players set @s fang_found 0
execute positioned ~ ~-5 ~ run function fangs:place_fang_on_ground

# Nächsten Schritt der 16-Block-Linie ausführen
scoreboard players add @s fangs_step 1
execute if score @s fangs_step matches ..12 rotated ~0 0 positioned ^ ^ ^1.25 run function fangs:line_step
execute if score @s fangs_step matches 13.. run scoreboard players reset @s fangs_step