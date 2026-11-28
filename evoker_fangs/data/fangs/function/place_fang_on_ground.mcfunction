# Prüft auf gültigen Boden (fester Block unter ~ ~-1 ~, Luft/Pflanze auf ~ ~ ~), solange noch kein Fang gesetzt wurde
execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ air run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ air run scoreboard players set @s fang_found 1

execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ short_grass run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ short_grass run scoreboard players set @s fang_found 1

execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ tall_grass run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ tall_grass run scoreboard players set @s fang_found 1

execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute if score @s fang_found matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern if block ~ ~ ~ fern run scoreboard players set @s fang_found 1

# Einen Block nach oben weiterprüfen (insgesamt 11 Schritte = -5 bis +5 Blöcke)
scoreboard players add @s fang_drop 1
execute if score @s fang_found matches 0 if score @s fang_drop matches ..10 positioned ~ ~1 ~ run function fangs:place_fang_on_ground
scoreboard players reset @s fang_drop