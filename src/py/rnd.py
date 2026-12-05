import math
from tabulate import tabulate

out: dict[str, list[float|int]] = {
    "Level": [],
    "Attack" : [],
    "ItemHealth": [],
    "itemExp": [],
    "Crit" : [],
    "CritDmg" : [],
    "AimMagnification": [],
    "Enemy": [],
    "EnemyEXP": [],
}

for level in range(1, 100):
    out["Level"].append(level)
    out["Attack"].append( 20 + 10 * math.pow( (level - 1) , 1.48) )
    out["ItemHealth"].append( 40 + 18 * math.pow( (level - 1) , 1.657545179)  )
    out["itemExp"].append(20 + 20 * math.pow((level - 1), 0.5))
    out["Crit"].append(0.05 + 0.4532 * math.pow((level - 1)  /99, 0.7))
    out["CritDmg"].append(1.05 + 9.0505 * math.pow((level - 1) / 99, 1.1))
    out["AimMagnification"].append(1.25 + 1.7697 * math.pow((level - 1) / 99, 1.1))
    out["Enemy"].append(200 + 25 * math.pow((level - 1), 1.6968244925))
    out["EnemyEXP"].append(50 + 50.0 * math.pow((level - 1), 0.8))
    # player_health = 1.05 + 9.128 * math.pow( (level - 1) / 99, 1.95)
    # print(level, 1.05 + 9.128 * math.pow( (level - 1) / 99, 1.95)  )

with open("table.txt", "w", encoding="utf-8") as datei:
    print(tabulate(out, headers="keys", floatfmt=".4f", tablefmt="simple"), file=datei)