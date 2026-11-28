# --- INNERER RING (max. 3 Fangs, Warmup 0, Distanz 1.4, feste Himmelsrichtungen) ---
# Norden
scoreboard players set #aoe_found fangs_cd 0
execute facing ~ ~ ~-1 positioned ^ ^ ^1.4 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~ ~ ~-1 positioned ^ ^ ^1.4 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~ ~ ~-1 positioned ^ ^ ^1.4 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~ ~ ~-1 positioned ^ ^ ^1.4 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~ ~ ~-1 positioned ^ ^ ^1.4 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~ ~ ~-1 positioned ^ ^ ^1.4 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Südost (~120 Grad)
scoreboard players set #aoe_found fangs_cd 0
execute facing ~0.866 ~ ~0.5 positioned ^ ^ ^1.4 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~0.866 ~ ~0.5 positioned ^ ^ ^1.4 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Südwest (~-120 Grad)
scoreboard players set #aoe_found fangs_cd 0
execute facing ~-0.866 ~ ~0.5 positioned ^ ^ ^1.4 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~-0.866 ~ ~0.5 positioned ^ ^ ^1.4 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~-0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["hoe_fang"]}
execute facing ~-0.866 ~ ~0.5 positioned ^ ^ ^1.4 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# --- ÄUSSERER RING (max. 8 Fangs, Warmup 3, Distanz 2.8, feste 8 Himmelsrichtungen) ---
# Norden
scoreboard players set #aoe_found fangs_cd 0
execute facing ~ ~ ~-1 positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~ ~ ~-1 positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~ ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~ ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~ ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~ ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Nordost
scoreboard players set #aoe_found fangs_cd 0
execute facing ~1 ~ ~-1 positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~-1 positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Osten
scoreboard players set #aoe_found fangs_cd 0
execute facing ~1 ~ ~ positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~ positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Südost
scoreboard players set #aoe_found fangs_cd 0
execute facing ~1 ~ ~1 positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~1 positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Süden
scoreboard players set #aoe_found fangs_cd 0
execute facing ~ ~ ~1 positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~ ~ ~1 positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~ ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~ ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~ ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~ ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Südwest
scoreboard players set #aoe_found fangs_cd 0
execute facing ~-1 ~ ~1 positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~1 positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Westen
scoreboard players set #aoe_found fangs_cd 0
execute facing ~-1 ~ ~ positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~ positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~ positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1

# Nordwest
scoreboard players set #aoe_found fangs_cd 0
execute facing ~-1 ~ ~-1 positioned ^ ^ ^2.8 if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~-1 positioned ^ ^ ^2.8 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~-1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1
execute facing ~-1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ if score #aoe_found fangs_cd matches 0 unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:3,Tags:["hoe_fang"]}
execute facing ~-1 ~ ~-1 positioned ^ ^ ^2.8 positioned ~ ~1 ~ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ short_grass unless block ~ ~-1 ~ tall_grass unless block ~ ~-1 ~ fern run scoreboard players set #aoe_found fangs_cd 1