local addonName, addon = ...

addon.ProfessionAtlas = {
    [171] = "Mobile-Alchemy",
    [164] = "Mobile-Blacksmithing",
    [333] = "Mobile-Enchanting",
    [202] = "Mobile-Enginnering",
    [165] = "Mobile-Leatherworking",
    [197] = "Mobile-Tailoring",
    --185,
    --356,
    --129,
    [182] = "Mobile-Herbalism",
    [186] = "Mobile-Mining",
    [393] = "Mobile-Skinning",
}

addon.ProfessionData = {
    [129] = { -- First Aid
        skillLineID = 2942,
        categories = {
            [2530] = { -- Bandages
                recipes = {
                    {recipeID = 3275, skillupLow = 30, skillupHigh = 60, outputItemID = 1251, reagentData = {[2589] = 1}, abilityRowID = 1838}, -- Linen Bandage
                    {recipeID = 3276, skillupLow = 50, skillupHigh = 100, outputItemID = 2581, reagentData = {[2589] = 2}, abilityRowID = 1839}, -- Heavy Linen Bandage
                    {recipeID = 3277, skillupLow = 80, skillupHigh = 150, outputItemID = 3530, reagentData = {[2592] = 1}, abilityRowID = 1840}, -- Wool Bandage
                    {recipeID = 3278, skillupLow = 115, skillupHigh = 185, outputItemID = 3531, reagentData = {[2592] = 2}, abilityRowID = 1841}, -- Heavy Wool Bandage
                    {recipeID = 7928, skillupLow = 150, skillupHigh = 210, outputItemID = 6450, reagentData = {[4306] = 1}, abilityRowID = 4414}, -- Silk Bandage
                    {recipeID = 7929, skillupLow = 180, skillupHigh = 240, outputItemID = 6451, reagentData = {[4306] = 2}, abilityRowID = 4415}, -- Heavy Silk Bandage
                    {recipeID = 10840, skillupLow = 210, skillupHigh = 270, outputItemID = 8544, reagentData = {[4338] = 1}, abilityRowID = 5767}, -- Mageweave Bandage
                    {recipeID = 10841, skillupLow = 240, skillupHigh = 300, outputItemID = 8545, reagentData = {[4338] = 2}, abilityRowID = 5768}, -- Heavy Mageweave Bandage
                    {recipeID = 18629, skillupLow = 260, skillupHigh = 320, outputItemID = 14529, reagentData = {[14047] = 1}, abilityRowID = 10488}, -- Runecloth Bandage
                    {recipeID = 18630, skillupLow = 290, skillupHigh = 350, outputItemID = 14530, reagentData = {[14047] = 2}, abilityRowID = 10489}, -- Heavy Runecloth Bandage
                    {recipeID = 30021, skillupLow = 300, skillupHigh = 360, outputItemID = 23684, outputMin = 4, outputMax = 4, reagentData = {[23567] = 1, [14047] = 10}, abilityRowID = 14274}, -- Crystal Infused Bandage
                    {recipeID = 470349, skillupLow = 315, skillupHigh = 340, outputItemID = 232433, reagentData = {[14530] = 2}, abilityRowID = 51728}, -- Dense Runecloth Bandage
                },
            },
            [2531] = { -- Healing Potions
                recipes = {
                    {recipeID = 1244431, skillupLow = 55, skillupHigh = 95, outputItemID = 118, reagentData = {[3371] = 1, [2678] = 1, [2447] = 1}, abilityRowID = 54191}, -- Minor Healing Potion
                    {recipeID = 1244432, skillupLow = 85, skillupHigh = 125, outputItemID = 858, reagentData = {[3371] = 1, [2678] = 2, [2450] = 1}, abilityRowID = 54192}, -- Lesser Healing Potion
                    {recipeID = 1244433, skillupLow = 135, skillupHigh = 175, outputItemID = 929, reagentData = {[3372] = 1, [2692] = 1, [2453] = 1}, abilityRowID = 54193}, -- Healing Potion
                    {recipeID = 1244434, skillupLow = 175, skillupHigh = 215, outputItemID = 1710, reagentData = {[3372] = 1, [2692] = 3, [3357] = 1}, abilityRowID = 54194}, -- Greater Healing Potion
                    {recipeID = 1244435, skillupLow = 230, skillupHigh = 270, outputItemID = 3928, reagentData = {[8925] = 1, [3713] = 1, [8838] = 1}, abilityRowID = 54195}, -- Superior Healing Potion
                    {recipeID = 1244436, skillupLow = 290, skillupHigh = 330, outputItemID = 13446, reagentData = {[8925] = 1, [3713] = 3, [13464] = 1}, abilityRowID = 54196}, -- Major Healing Potion
                },
            },
            [2533] = { -- Curatives
                recipes = {
                    {recipeID = 7934, skillupLow = 80, skillupHigh = 150, outputItemID = 6452, outputMin = 3, outputMax = 3, reagentData = {[1475] = 1}, abilityRowID = 4417}, -- Anti-Venom
                    {recipeID = 1259342, skillupLow = 90, skillupHigh = 160, outputItemID = 255716, outputMin = 3, outputMax = 3, reagentData = {[3174] = 1, [2678] = 1, [2723] = 1}, abilityRowID = 55747}, -- Simple Poultice
                    {recipeID = 1259347, skillupLow = 120, skillupHigh = 190, outputItemID = 255720, reagentData = {[2592] = 2, [2321] = 2}, abilityRowID = 55743}, -- Woolen Tourniquet
                    {recipeID = 7935, skillupLow = 130, skillupHigh = 200, outputItemID = 6453, outputMin = 3, outputMax = 3, reagentData = {[1288] = 1}, abilityRowID = 4418}, -- Strong Anti-Venom
                    {recipeID = 1259343, skillupLow = 160, skillupHigh = 220, outputItemID = 255717, outputMin = 3, outputMax = 3, reagentData = {[1468] = 1, [3713] = 1, [2686] = 1}, abilityRowID = 55746}, -- Clever Poultice
                    {recipeID = 1259348, skillupLow = 220, skillupHigh = 280, outputItemID = 255721, reagentData = {[4304] = 2, [4291] = 2}, abilityRowID = 55742}, -- Leather Tourniquet
                    {recipeID = 1259344, skillupLow = 225, skillupHigh = 285, outputItemID = 255718, outputMin = 3, outputMax = 3, reagentData = {[7070] = 1, [2692] = 1, [2596] = 1}, abilityRowID = 55745}, -- Superior Poultice
                    {recipeID = 1259341, skillupLow = 230, skillupHigh = 290, outputItemID = 255715, outputMin = 3, outputMax = 3, reagentData = {[255645] = 1}, abilityRowID = 55748}, -- Potent Anti-Venom
                    {recipeID = 1259349, skillupLow = 280, skillupHigh = 340, outputItemID = 255722, reagentData = {[8170] = 2, [14047] = 2, [8343] = 2}, abilityRowID = 55741}, -- Surgical Tourniquet
                    {recipeID = 1259345, skillupLow = 295, skillupHigh = 355, outputItemID = 255719, outputMin = 3, outputMax = 3, reagentData = {[7080] = 1, [2692] = 1, [2594] = 1}, abilityRowID = 55744}, -- Powerful Poultice
                    {recipeID = 23787, skillupLow = 300, skillupHigh = 360, outputItemID = 19440, outputMin = 3, outputMax = 3, reagentData = {[19441] = 1}, abilityRowID = 12716}, -- Powerful Anti-Venom
                },
            },
            [2535] = { -- Camping
                recipes = {
                    {recipeID = 1230117, skillupLow = 20, skillupHigh = 25, outputItemID = 279968, reagentData = {[1251] = 3, [159] = 1}, abilityRowID = 52641}, -- First Aid Kit
                    {recipeID = 1262996, skillupLow = 140, skillupHigh = 145, outputItemID = 279940, reagentData = {[6452] = 1, [8544] = 2, [4470] = 2}, abilityRowID = 57024}, -- Toxin Study
                    {recipeID = 1263001, skillupLow = 300, skillupHigh = 300, outputItemID = 279951, reagentData = {[4470] = 2, [6453] = 2, [14530] = 5}, abilityRowID = 57036}, -- Plague Doctor's Laboratory
                },
            },
        },
    },
    [164] = { -- Blacksmithing
        skillLineID = 2938,
        categories = {
            [2459] = { -- Reagents
                recipes = {
                    {recipeID = 3320, skillupLow = 45, skillupHigh = 85, outputItemID = 3470, reagentData = {[2835] = 2}, abilityRowID = 1856}, -- Rough Grinding Stone
                    {recipeID = 3326, skillupLow = 50, skillupHigh = 75, outputItemID = 3478, reagentData = {[2836] = 2}, abilityRowID = 1861}, -- Coarse Grinding Stone
                    {recipeID = 3337, skillupLow = 100, skillupHigh = 125, outputItemID = 3486, reagentData = {[2838] = 3}, abilityRowID = 1868}, -- Heavy Grinding Stone
                    {recipeID = 8768, skillupLow = 125, skillupHigh = 130, outputItemID = 7071, outputMin = 2, outputMax = 2, reagentData = {[3575] = 1}, abilityRowID = 4847}, -- Iron Buckle
                    {recipeID = 9920, skillupLow = 175, skillupHigh = 185, outputItemID = 7966, reagentData = {[7912] = 4}, abilityRowID = 5314}, -- Solid Grinding Stone
                    {recipeID = 11454, skillupLow = 200, skillupHigh = 225, outputItemID = 9060, reagentData = {[3860] = 5, [3577] = 1, [6037] = 1}, abilityRowID = 7417}, -- Inlaid Mithril Cylinder
                    {recipeID = 16639, skillupLow = 230, skillupHigh = 235, outputItemID = 12644, reagentData = {[12365] = 4}, abilityRowID = 9158}, -- Dense Grinding Stone
                },
            },
            [2460] = { -- Weapon Stones
                recipes = {
                    {recipeID = 2660, skillupLow = 15, skillupHigh = 55, outputItemID = 2862, reagentData = {[2835] = 1}, abilityRowID = 1631}, -- Rough Sharpening Stone
                    {recipeID = 3115, skillupLow = 15, skillupHigh = 55, outputItemID = 3239, reagentData = {[2835] = 1}, abilityRowID = 1798}, -- Rough Weightstone
                    {recipeID = 2665, skillupLow = 40, skillupHigh = 55, outputItemID = 2863, reagentData = {[2836] = 1}, abilityRowID = 1636}, -- Coarse Sharpening Stone
                    {recipeID = 3116, skillupLow = 40, skillupHigh = 55, outputItemID = 3240, reagentData = {[2836] = 1}, abilityRowID = 1800}, -- Coarse Weightstone
                    {recipeID = 2674, skillupLow = 100, skillupHigh = 115, outputItemID = 2871, reagentData = {[2838] = 1}, abilityRowID = 1644}, -- Heavy Sharpening Stone
                    {recipeID = 3117, skillupLow = 100, skillupHigh = 115, outputItemID = 3241, reagentData = {[2838] = 1}, abilityRowID = 1799}, -- Heavy Weightstone
                    {recipeID = 9918, skillupLow = 175, skillupHigh = 185, outputItemID = 7964, reagentData = {[7912] = 1}, abilityRowID = 5312}, -- Solid Sharpening Stone
                    {recipeID = 9921, skillupLow = 175, skillupHigh = 185, outputItemID = 7965, reagentData = {[7912] = 1}, abilityRowID = 5313}, -- Solid Weightstone
                    {recipeID = 16640, skillupLow = 230, skillupHigh = 235, outputItemID = 12643, reagentData = {[12365] = 1}, abilityRowID = 9157}, -- Dense Weightstone
                    {recipeID = 16641, skillupLow = 230, skillupHigh = 235, outputItemID = 12404, reagentData = {[12365] = 1}, abilityRowID = 9156}, -- Dense Sharpening Stone
                    {recipeID = 22757, skillupLow = 275, skillupHigh = 295, outputItemID = 18262, reagentData = {[7067] = 2, [12365] = 3}, abilityRowID = 12302}, -- Elemental Sharpening Stone
                },
            },
            [2461] = { -- Mail Helmets
                recipes = {
                    {recipeID = 1252277, skillupLow = 125, skillupHigh = 155, outputItemID = 250528, reagentData = {[2841] = 15, [3478] = 6, [2842] = 4, [249427] = 4, [5498] = 6}, abilityRowID = 54740}, -- Veteran's Silvered Chain Helm
                    {recipeID = 1252278, skillupLow = 125, skillupHigh = 155, outputItemID = 250529, reagentData = {[2841] = 15, [3478] = 6, [2842] = 4, [249427] = 4, [1210] = 6}, abilityRowID = 54741}, -- Guard's Silvered Chain Helm
                    {recipeID = 1252279, skillupLow = 125, skillupHigh = 155, outputItemID = 250530, reagentData = {[2841] = 15, [3478] = 6, [2842] = 4, [249427] = 4, [818] = 6}, abilityRowID = 54742}, -- Protector's Silvered Chain Helm
                    {recipeID = 1252280, skillupLow = 125, skillupHigh = 155, outputItemID = 250531, reagentData = {[2841] = 15, [3478] = 6, [2842] = 4, [249427] = 4, [10940] = 6}, abilityRowID = 54743}, -- Acolyte's Silvered Chain Helm
                    {recipeID = 1252281, skillupLow = 125, skillupHigh = 155, outputItemID = 250532, reagentData = {[2841] = 15, [3478] = 6, [2842] = 4, [249427] = 4, [10938] = 6}, abilityRowID = 54744}, -- Crusader's Silvered Chain Helm
                    {recipeID = 1252247, skillupLow = 130, skillupHigh = 130, outputItemID = 250498, reagentData = {[2841] = 8, [3478] = 2, [5498] = 6}, abilityRowID = 54710}, -- Veteran's Chain Helm
                    {recipeID = 1252248, skillupLow = 130, skillupHigh = 130, outputItemID = 250499, reagentData = {[2841] = 8, [3478] = 2, [1210] = 6}, abilityRowID = 54711}, -- Guard's Chain Helm
                    {recipeID = 1252249, skillupLow = 130, skillupHigh = 130, outputItemID = 250500, reagentData = {[2841] = 8, [3478] = 2, [818] = 6}, abilityRowID = 54712}, -- Protector's Chain Helm
                    {recipeID = 1252250, skillupLow = 130, skillupHigh = 130, outputItemID = 250501, reagentData = {[2841] = 8, [3478] = 2, [10940] = 6}, abilityRowID = 54713}, -- Acolyte's Chain Helm
                    {recipeID = 1252251, skillupLow = 130, skillupHigh = 130, outputItemID = 250502, reagentData = {[2841] = 8, [3478] = 2, [10938] = 6}, abilityRowID = 54714}, -- Crusader's Chain Helm
                    {recipeID = 3502, skillupLow = 170, skillupHigh = 195, outputItemID = 3836, reagentData = {[3575] = 12, [3864] = 1, [2605] = 1}, abilityRowID = 1994}, -- Green Iron Helm
                    {recipeID = 9814, skillupLow = 175, skillupHigh = 200, outputItemID = 7915, reagentData = {[3575] = 10, [5637] = 2, [5635] = 2}, abilityRowID = 5308}, -- Barbaric Iron Helm
                    {recipeID = 1301526, skillupLow = 185, skillupHigh = 190, outputItemID = 277040, reagentData = {[3575] = 18, [3486] = 5, [5498] = 1}, abilityRowID = 58715}, -- Cloudy Skyforged Helm
                    {recipeID = 1301534, skillupLow = 185, skillupHigh = 190, outputItemID = 277048, reagentData = {[3575] = 18, [3486] = 5, [7909] = 1}, abilityRowID = 58717}, -- Azure Skyforged Helm
                    {recipeID = 3503, skillupLow = 190, skillupHigh = 215, outputItemID = 3837, reagentData = {[3859] = 8, [3577] = 2, [3486] = 2}, abilityRowID = 1995}, -- Golden Scale Coif
                    {recipeID = 1252286, skillupLow = 195, skillupHigh = 220, outputItemID = 250537, reagentData = {[3577] = 10, [3859] = 2, [3486] = 2}, abilityRowID = 54749}, -- Hard Gold Coif
                    {recipeID = 9961, skillupLow = 225, skillupHigh = 245, outputItemID = 7931, reagentData = {[3860] = 10, [4338] = 6}, abilityRowID = 5329}, -- Mithril Coif
                    {recipeID = 16659, skillupLow = 290, skillupHigh = 310, outputItemID = 12417, reagentData = {[12359] = 18, [7077] = 4}, abilityRowID = 9178}, -- Radiant Circlet
                },
            },
            [2462] = { -- Mail Pauldrons
                recipes = {
                    {recipeID = 3328, skillupLow = 115, skillupHigh = 145, outputItemID = 3480, reagentData = {[2841] = 5, [1210] = 1, [3478] = 1}, abilityRowID = 1862}, -- Rough Bronze Shoulders
                    {recipeID = 3330, skillupLow = 130, skillupHigh = 160, outputItemID = 3481, reagentData = {[2841] = 8, [2842] = 2, [3478] = 2}, abilityRowID = 1863}, -- Silvered Bronze Shoulders
                    {recipeID = 1252235, skillupLow = 140, skillupHigh = 170, outputItemID = 250486, reagentData = {[2842] = 6, [2840] = 2, [3478] = 2}, abilityRowID = 54698}, -- Sterling Silver Shoulders
                    {recipeID = 3504, skillupLow = 160, skillupHigh = 185, outputItemID = 3840, reagentData = {[3575] = 7, [3486] = 1, [2605] = 1}, abilityRowID = 1996}, -- Green Iron Shoulders
                    {recipeID = 9811, skillupLow = 160, skillupHigh = 185, outputItemID = 7913, reagentData = {[3575] = 8, [5635] = 4, [1210] = 2, [3486] = 2}, abilityRowID = 5306}, -- Barbaric Iron Shoulders
                    {recipeID = 3505, skillupLow = 175, skillupHigh = 200, outputItemID = 3841, reagentData = {[3859] = 6, [3577] = 2, [3486] = 1}, abilityRowID = 1997}, -- Golden Scale Shoulders
                    {recipeID = 1301527, skillupLow = 185, skillupHigh = 190, outputItemID = 277041, reagentData = {[3575] = 14, [3486] = 3, [5498] = 1}, abilityRowID = 58716}, -- Cloudy Skyforged Pauldrons
                    {recipeID = 1301535, skillupLow = 185, skillupHigh = 190, outputItemID = 277049, reagentData = {[3575] = 14, [3486] = 3, [7909] = 1}, abilityRowID = 58718}, -- Azure Skyforged Pauldrons
                    {recipeID = 1252288, skillupLow = 200, skillupHigh = 225, outputItemID = 250539, reagentData = {[3577] = 8, [3859] = 2, [3486] = 2}, abilityRowID = 54751}, -- Hard Gold Pauldrons
                    {recipeID = 9966, skillupLow = 230, skillupHigh = 250, outputItemID = 7932, reagentData = {[3860] = 14, [4304] = 4, [3864] = 4}, abilityRowID = 5331}, -- Mithril Plate Shoulders
                    {recipeID = 20873, skillupLow = 320, skillupHigh = 340, outputItemID = 16988, reagentData = {[11371] = 16, [17010] = 4, [17011] = 5}, abilityRowID = 11865}, -- Fiery Chain Shoulders
                    {recipeID = 24137, skillupLow = 320, skillupHigh = 340, outputItemID = 19691, reagentData = {[12359] = 16, [19774] = 8, [19726] = 2, [7910] = 1}, abilityRowID = 12831}, -- Bloodsoul Shoulders
                },
            },
            [2463] = { -- Mail Chestguards
                recipes = {
                    {recipeID = 12260, skillupLow = 15, skillupHigh = 55, outputItemID = 10421, reagentData = {[2840] = 4}, abilityRowID = 6636}, -- Rough Copper Vest
                    {recipeID = 1301421, skillupLow = 65, skillupHigh = 70, outputItemID = 276992, reagentData = {[2840] = 8, [2880] = 1}, abilityRowID = 58703}, -- Cloudy Skyforged Chainmail
                    {recipeID = 1301445, skillupLow = 65, skillupHigh = 70, outputItemID = 277016, reagentData = {[2840] = 8, [2880] = 1}, abilityRowID = 58709}, -- Azure Skyforged Chainmail
                    {recipeID = 3321, skillupLow = 70, skillupHigh = 110, outputItemID = 3471, reagentData = {[2840] = 8, [774] = 1, [3470] = 2}, abilityRowID = 1857}, -- Copper Chain Vest
                    {recipeID = 8366, skillupLow = 80, skillupHigh = 120, outputItemID = 6730, reagentData = {[2840] = 12, [774] = 2, [3470] = 2}, abilityRowID = 4628}, -- Ironforge Chain
                    {recipeID = 1252237, skillupLow = 85, skillupHigh = 85, outputItemID = 250488, reagentData = {[2841] = 4, [3470] = 2, [5498] = 2}, abilityRowID = 54700}, -- Veteran's Chain Shirt
                    {recipeID = 1252238, skillupLow = 85, skillupHigh = 85, outputItemID = 250489, reagentData = {[2841] = 4, [3470] = 2, [1210] = 2}, abilityRowID = 54701}, -- Guard's Chain Shirt
                    {recipeID = 1252239, skillupLow = 85, skillupHigh = 85, outputItemID = 250490, reagentData = {[2841] = 4, [3470] = 2, [818] = 2}, abilityRowID = 54702}, -- Protector's Chain Shirt
                    {recipeID = 1252240, skillupLow = 85, skillupHigh = 85, outputItemID = 250491, reagentData = {[2841] = 4, [3470] = 2, [10940] = 2}, abilityRowID = 54703}, -- Acolyte's Chain Shirt
                    {recipeID = 1252241, skillupLow = 85, skillupHigh = 85, outputItemID = 250492, reagentData = {[2841] = 4, [3470] = 2, [10938] = 2}, abilityRowID = 54704}, -- Crusader's Chain Shirt
                    {recipeID = 2667, skillupLow = 95, skillupHigh = 135, outputItemID = 2864, reagentData = {[2840] = 12, [1210] = 1, [3470] = 2}, abilityRowID = 1638}, -- Runed Copper Breastplate
                    {recipeID = 8367, skillupLow = 115, skillupHigh = 155, outputItemID = 6731, reagentData = {[2840] = 16, [818] = 2, [3470] = 3}, abilityRowID = 4629}, -- Ironforge Breastplate
                    {recipeID = 2670, skillupLow = 120, skillupHigh = 150, outputItemID = 2866, reagentData = {[2841] = 7}, abilityRowID = 1640}, -- Rough Bronze Cuirass
                    {recipeID = 2673, skillupLow = 135, skillupHigh = 165, outputItemID = 2869, reagentData = {[2841] = 10, [2842] = 2, [3478] = 2, [1705] = 1}, abilityRowID = 3975}, -- Silvered Bronze Breastplate
                    {recipeID = 1252267, skillupLow = 140, skillupHigh = 170, outputItemID = 250518, reagentData = {[2841] = 20, [3478] = 6, [2842] = 5, [249427] = 6, [5498] = 8}, abilityRowID = 54730}, -- Veteran's Silvered Chain Shirt
                    {recipeID = 1252268, skillupLow = 140, skillupHigh = 170, outputItemID = 250519, reagentData = {[2841] = 20, [3478] = 6, [2842] = 5, [249427] = 6, [1210] = 8}, abilityRowID = 54731}, -- Guard's Silvered Chain Shirt
                    {recipeID = 1252269, skillupLow = 140, skillupHigh = 170, outputItemID = 250520, reagentData = {[2841] = 20, [3478] = 6, [2842] = 5, [249427] = 6, [818] = 8}, abilityRowID = 54732}, -- Protector's Silvered Chain Shirt
                    {recipeID = 1252270, skillupLow = 140, skillupHigh = 170, outputItemID = 250521, reagentData = {[2841] = 20, [3478] = 6, [2842] = 5, [249427] = 6, [10940] = 8}, abilityRowID = 54733}, -- Acolyte's Silvered Chain Shirt
                    {recipeID = 1252271, skillupLow = 140, skillupHigh = 170, outputItemID = 250522, reagentData = {[2841] = 20, [3478] = 6, [2842] = 5, [249427] = 6, [10938] = 8}, abilityRowID = 54734}, -- Crusader's Silvered Chain Shirt
                    {recipeID = 2675, skillupLow = 150, skillupHigh = 180, outputItemID = 2870, reagentData = {[2841] = 20, [1206] = 2, [1705] = 2, [5500] = 2, [2842] = 4}, abilityRowID = 1645}, -- Shining Silver Breastplate
                    {recipeID = 1252236, skillupLow = 155, skillupHigh = 185, outputItemID = 250487, reagentData = {[2842] = 12, [2840] = 4, [3478] = 3}, abilityRowID = 54699}, -- Sterling Silver Breastplate
                    {recipeID = 9813, skillupLow = 160, skillupHigh = 185, outputItemID = 7914, reagentData = {[3575] = 20, [3486] = 4}, abilityRowID = 5307}, -- Barbaric Iron Breastplate
                    {recipeID = 1252282, skillupLow = 170, skillupHigh = 195, outputItemID = 250533, reagentData = {[3577] = 12, [3859] = 3, [3486] = 2}, abilityRowID = 54745}, -- Hard Gold Cuirass
                    {recipeID = 3508, skillupLow = 180, skillupHigh = 205, outputItemID = 3844, reagentData = {[3575] = 20, [3486] = 4, [1529] = 2, [1206] = 2, [4255] = 1}, abilityRowID = 2000}, -- Green Iron Hauberk
                    {recipeID = 3511, skillupLow = 195, skillupHigh = 220, outputItemID = 3845, reagentData = {[3859] = 12, [3577] = 2, [3486] = 4, [1529] = 2}, abilityRowID = 2001}, -- Golden Scale Cuirass
                    {recipeID = 9916, skillupLow = 200, skillupHigh = 225, outputItemID = 7963, reagentData = {[3859] = 16, [3486] = 3}, abilityRowID = 5311}, -- Steel Breastplate
                    {recipeID = 15293, skillupLow = 265, skillupHigh = 285, outputItemID = 11606, reagentData = {[11371] = 10, [7077] = 2}, abilityRowID = 8217}, -- Dark Iron Mail
                    {recipeID = 16648, skillupLow = 265, skillupHigh = 285, outputItemID = 12415, reagentData = {[12359] = 18, [7077] = 2, [7910] = 1}, abilityRowID = 9165}, -- Radiant Breastplate
                    {recipeID = 24136, skillupLow = 320, skillupHigh = 340, outputItemID = 19690, reagentData = {[12359] = 20, [19774] = 10, [19726] = 2, [7910] = 2}, abilityRowID = 12829}, -- Bloodsoul Breastplate
                    {recipeID = 27590, skillupLow = 320, skillupHigh = 340, outputItemID = 22191, reagentData = {[22203] = 15, [22202] = 36, [12810] = 12, [12809] = 10, [12800] = 4}, abilityRowID = 13807}, -- Obsidian Mail Tunic
                },
            },
            [2464] = { -- Mail Bracers
                recipes = {
                    {recipeID = 2663, skillupLow = 20, skillupHigh = 60, outputItemID = 2853, reagentData = {[2840] = 2}, abilityRowID = 1634}, -- Copper Bracers
                    {recipeID = 1301422, skillupLow = 55, skillupHigh = 60, outputItemID = 276993, reagentData = {[2840] = 5}, abilityRowID = 58704}, -- Cloudy Skyforged Wristguards
                    {recipeID = 1301446, skillupLow = 55, skillupHigh = 60, outputItemID = 277017, reagentData = {[2840] = 5}, abilityRowID = 58710}, -- Azure Skyforged Wristguards
                    {recipeID = 2664, skillupLow = 90, skillupHigh = 115, outputItemID = 2854, reagentData = {[2840] = 10, [3470] = 3}, abilityRowID = 1635}, -- Runed Copper Bracers
                    {recipeID = 2671, skillupLow = 115, skillupHigh = 145, outputItemID = 2867, reagentData = {[2841] = 4}, abilityRowID = 3974}, -- Rough Bronze Bracers
                    {recipeID = 2672, skillupLow = 125, skillupHigh = 155, outputItemID = 2868, reagentData = {[2841] = 5, [3478] = 2}, abilityRowID = 1642}, -- Patterned Bronze Bracers
                    {recipeID = 3501, skillupLow = 165, skillupHigh = 190, outputItemID = 3835, reagentData = {[3575] = 6, [2605] = 1}, abilityRowID = 1993}, -- Green Iron Bracers
                    {recipeID = 7223, skillupLow = 185, skillupHigh = 210, outputItemID = 6040, reagentData = {[3859] = 5, [3486] = 2}, abilityRowID = 4206}, -- Golden Scale Bracers
                    {recipeID = 1252284, skillupLow = 185, skillupHigh = 210, outputItemID = 250535, reagentData = {[3577] = 6, [3859] = 1, [3486] = 2}, abilityRowID = 54747}, -- Hard Gold Bracers
                    {recipeID = 9937, skillupLow = 210, skillupHigh = 230, outputItemID = 7924, reagentData = {[3860] = 8, [3864] = 2}, abilityRowID = 5320}, -- Mithril Plate Bracers
                },
            },
            [2465] = { -- Mail Gauntlets
                recipes = {
                    {recipeID = 1301423, skillupLow = 60, skillupHigh = 65, outputItemID = 276994, reagentData = {[2840] = 7}, abilityRowID = 58705}, -- Cloudy Skyforged Gauntlets
                    {recipeID = 1301447, skillupLow = 60, skillupHigh = 65, outputItemID = 277018, reagentData = {[2840] = 7}, abilityRowID = 58711}, -- Azure Skyforged Gauntlets
                    {recipeID = 3323, skillupLow = 75, skillupHigh = 115, outputItemID = 3472, reagentData = {[2840] = 8, [3470] = 2}, abilityRowID = 1858}, -- Runed Copper Gauntlets
                    {recipeID = 3325, skillupLow = 75, skillupHigh = 115, outputItemID = 3474, reagentData = {[2840] = 8, [818] = 1, [774] = 1}, abilityRowID = 1860}, -- Gemmed Copper Gauntlets
                    {recipeID = 1252257, skillupLow = 110, skillupHigh = 140, outputItemID = 250508, reagentData = {[2841] = 10, [3470] = 4, [249410] = 2, [5498] = 3}, abilityRowID = 54720}, -- Veteran's Gloves
                    {recipeID = 1252258, skillupLow = 110, skillupHigh = 140, outputItemID = 250509, reagentData = {[2841] = 10, [3470] = 4, [249410] = 2, [1210] = 3}, abilityRowID = 54721}, -- Guard's Gloves
                    {recipeID = 1252259, skillupLow = 110, skillupHigh = 140, outputItemID = 250510, reagentData = {[2841] = 10, [3470] = 4, [249410] = 2, [818] = 3}, abilityRowID = 54722}, -- Protector's Gloves
                    {recipeID = 1252260, skillupLow = 110, skillupHigh = 140, outputItemID = 250511, reagentData = {[2841] = 10, [3470] = 4, [249410] = 2, [10940] = 3}, abilityRowID = 54723}, -- Acolyte's Gloves
                    {recipeID = 1252261, skillupLow = 110, skillupHigh = 140, outputItemID = 250512, reagentData = {[2841] = 10, [3470] = 4, [249410] = 2, [10938] = 3}, abilityRowID = 54724}, -- Crusader's Gloves
                    {recipeID = 1252234, skillupLow = 135, skillupHigh = 165, outputItemID = 250485, reagentData = {[2842] = 6, [2840] = 2, [3478] = 2}, abilityRowID = 54697}, -- Sterling Silver Gauntlet
                    {recipeID = 3333, skillupLow = 140, skillupHigh = 170, outputItemID = 3483, reagentData = {[2841] = 8, [2842] = 1, [3478] = 2}, abilityRowID = 1865}, -- Silvered Bronze Gauntlets
                    {recipeID = 8368, skillupLow = 140, skillupHigh = 170, outputItemID = 6733, reagentData = {[2841] = 8, [1210] = 3, [3478] = 4}, abilityRowID = 4630}, -- Ironforge Gauntlets
                    {recipeID = 3336, skillupLow = 155, skillupHigh = 185, outputItemID = 3485, reagentData = {[3575] = 4, [5498] = 2, [3478] = 2, [2605] = 1}, abilityRowID = 1867}, -- Green Iron Gauntlets
                    {recipeID = 9820, skillupLow = 185, skillupHigh = 210, outputItemID = 7917, reagentData = {[3575] = 14, [3486] = 3, [5637] = 2}, abilityRowID = 5310}, -- Barbaric Iron Gloves
                    {recipeID = 11643, skillupLow = 200, skillupHigh = 220, outputItemID = 9366, reagentData = {[3859] = 10, [3577] = 4, [3486] = 4, [3864] = 1}, abilityRowID = 6136}, -- Golden Scale Gauntlets
                    {recipeID = 1252287, skillupLow = 200, skillupHigh = 225, outputItemID = 250538, reagentData = {[3577] = 8, [3859] = 2, [3486] = 2}, abilityRowID = 54750}, -- Hard Gold Gauntlet
                    {recipeID = 1252315, skillupLow = 200, skillupHigh = 225, outputItemID = 250566, reagentData = {[3859] = 10, [3486] = 4, [249432] = 4, [249410] = 2, [1529] = 4}, abilityRowID = 54778}, -- Officer's Gauntlet
                    {recipeID = 1252316, skillupLow = 200, skillupHigh = 225, outputItemID = 250567, reagentData = {[3859] = 10, [3486] = 4, [249432] = 4, [249410] = 2, [8831] = 4}, abilityRowID = 54779}, -- Sentinel's Gauntlet
                    {recipeID = 1252317, skillupLow = 200, skillupHigh = 225, outputItemID = 250568, reagentData = {[3859] = 10, [3486] = 4, [249432] = 4, [249410] = 2, [7971] = 4}, abilityRowID = 54780}, -- Warder's Gauntlet
                    {recipeID = 1252318, skillupLow = 200, skillupHigh = 225, outputItemID = 250569, reagentData = {[3859] = 10, [3486] = 4, [249432] = 4, [249410] = 2, [13926] = 4}, abilityRowID = 54781}, -- Prefect's Gauntlet
                    {recipeID = 1252319, skillupLow = 200, skillupHigh = 225, outputItemID = 250570, reagentData = {[3859] = 10, [3486] = 4, [249432] = 4, [249410] = 2, [7079] = 4}, abilityRowID = 54782}, -- Justicar's Gauntlet
                    {recipeID = 9942, skillupLow = 215, skillupHigh = 235, outputItemID = 7925, reagentData = {[3860] = 8, [4234] = 6, [4338] = 4}, abilityRowID = 5322}, -- Mithril Plate Gloves
                    {recipeID = 16654, skillupLow = 280, skillupHigh = 300, outputItemID = 12418, reagentData = {[12359] = 18, [7077] = 4}, abilityRowID = 9171}, -- Radiant Gloves
                    {recipeID = 24138, skillupLow = 320, skillupHigh = 340, outputItemID = 19692, reagentData = {[12359] = 12, [19774] = 6, [19726] = 2, [12810] = 4}, abilityRowID = 12830}, -- Bloodsoul Gauntlets
                    {recipeID = 27589, skillupLow = 320, skillupHigh = 340, outputItemID = 22194, reagentData = {[22203] = 8, [22202] = 24, [12810] = 8, [13512] = 1}, abilityRowID = 13806}, -- Black Grasp of the Destroyer
                },
            },
            [2466] = { -- Mail Belts
                recipes = {
                    {recipeID = 1301424, skillupLow = 55, skillupHigh = 60, outputItemID = 276995, reagentData = {[2840] = 6}, abilityRowID = 58706}, -- Cloudy Skyforged Chain
                    {recipeID = 1301448, skillupLow = 55, skillupHigh = 60, outputItemID = 277019, reagentData = {[2840] = 6}, abilityRowID = 58712}, -- Azure Skyforged Chain
                    {recipeID = 2661, skillupLow = 70, skillupHigh = 110, outputItemID = 2851, reagentData = {[2840] = 6}, abilityRowID = 1632}, -- Copper Chain Belt
                    {recipeID = 2666, skillupLow = 85, skillupHigh = 125, outputItemID = 2857, reagentData = {[2840] = 10}, abilityRowID = 1637}, -- Runed Copper Belt
                    {recipeID = 1252262, skillupLow = 85, skillupHigh = 125, outputItemID = 250513, reagentData = {[2840] = 12, [3470] = 4, [249427] = 2, [5498] = 2}, abilityRowID = 54725}, -- Veteran's Chain Belt
                    {recipeID = 1252263, skillupLow = 85, skillupHigh = 125, outputItemID = 250514, reagentData = {[2840] = 12, [3470] = 4, [249427] = 2, [1210] = 2}, abilityRowID = 54726}, -- Guard's Chain Belt
                    {recipeID = 1252264, skillupLow = 85, skillupHigh = 125, outputItemID = 250515, reagentData = {[2840] = 12, [3470] = 4, [249427] = 2, [818] = 2}, abilityRowID = 54727}, -- Protector's Chain Belt
                    {recipeID = 1252265, skillupLow = 85, skillupHigh = 125, outputItemID = 250516, reagentData = {[2840] = 12, [3470] = 4, [249427] = 2, [10940] = 2}, abilityRowID = 54728}, -- Acolyte's Chain Belt
                    {recipeID = 1252266, skillupLow = 85, skillupHigh = 125, outputItemID = 250517, reagentData = {[2840] = 12, [3470] = 4, [249427] = 2, [10938] = 2}, abilityRowID = 54729}, -- Crusader's Chain Belt
                    {recipeID = 1252305, skillupLow = 155, skillupHigh = 155, outputItemID = 250556, reagentData = {[3575] = 6, [3486] = 2, [1529] = 2}, abilityRowID = 54768}, -- Officer's Belt
                    {recipeID = 1252306, skillupLow = 155, skillupHigh = 155, outputItemID = 250557, reagentData = {[3575] = 6, [3486] = 2, [8831] = 2}, abilityRowID = 54769}, -- Sentinel's Belt
                    {recipeID = 1252307, skillupLow = 155, skillupHigh = 155, outputItemID = 250558, reagentData = {[3575] = 6, [3486] = 2, [7971] = 2}, abilityRowID = 54770}, -- Warder's Belt
                    {recipeID = 1252308, skillupLow = 155, skillupHigh = 155, outputItemID = 250559, reagentData = {[3575] = 6, [3486] = 2, [13926] = 2}, abilityRowID = 54771}, -- Prefect's Belt
                    {recipeID = 1252309, skillupLow = 155, skillupHigh = 155, outputItemID = 250560, reagentData = {[3575] = 6, [3486] = 2, [7079] = 2}, abilityRowID = 54772}, -- Justicar's Belt
                    {recipeID = 16645, skillupLow = 255, skillupHigh = 275, outputItemID = 12416, reagentData = {[12359] = 10, [7077] = 2}, abilityRowID = 9162}, -- Radiant Belt
                    {recipeID = 20872, skillupLow = 290, skillupHigh = 310, outputItemID = 16989, reagentData = {[11371] = 6, [17010] = 3, [17011] = 3}, abilityRowID = 11863}, -- Fiery Chain Girdle
                    {recipeID = 27588, skillupLow = 320, skillupHigh = 340, outputItemID = 22195, reagentData = {[22202] = 14, [12810] = 4}, abilityRowID = 13804}, -- Light Obsidian Belt
                },
            },
            [2467] = { -- Mail Legguards
                recipes = {
                    {recipeID = 2662, skillupLow = 50, skillupHigh = 90, outputItemID = 2852, reagentData = {[2840] = 4}, abilityRowID = 1633}, -- Copper Chain Pants
                    {recipeID = 1301425, skillupLow = 65, skillupHigh = 70, outputItemID = 276996, reagentData = {[2840] = 8, [2880] = 1}, abilityRowID = 58707}, -- Cloudy Skyforged Legguards
                    {recipeID = 1301449, skillupLow = 65, skillupHigh = 70, outputItemID = 277020, reagentData = {[2840] = 8, [2880] = 1}, abilityRowID = 58713}, -- Azure Skyforged Legguards
                    {recipeID = 3324, skillupLow = 75, skillupHigh = 115, outputItemID = 3473, reagentData = {[2840] = 8, [2320] = 3, [3470] = 3}, abilityRowID = 1859}, -- Runed Copper Pants
                    {recipeID = 1252242, skillupLow = 100, skillupHigh = 100, outputItemID = 250493, reagentData = {[2841] = 6, [3478] = 2, [5498] = 4}, abilityRowID = 54705}, -- Veteran's Chain Leggings
                    {recipeID = 1252243, skillupLow = 100, skillupHigh = 100, outputItemID = 250494, reagentData = {[2841] = 6, [3478] = 2, [1210] = 4}, abilityRowID = 54706}, -- Guard's Chain Leggings
                    {recipeID = 1252244, skillupLow = 100, skillupHigh = 100, outputItemID = 250495, reagentData = {[2841] = 6, [3478] = 2, [818] = 4}, abilityRowID = 54707}, -- Protector's Chain Leggings
                    {recipeID = 1252245, skillupLow = 100, skillupHigh = 100, outputItemID = 250496, reagentData = {[2841] = 6, [3478] = 2, [10940] = 4}, abilityRowID = 54708}, -- Acolyte's Chain Leggings
                    {recipeID = 1252246, skillupLow = 100, skillupHigh = 100, outputItemID = 250497, reagentData = {[2841] = 6, [3478] = 2, [10938] = 4}, abilityRowID = 54709}, -- Crusader's Chain Leggings
                    {recipeID = 2668, skillupLow = 120, skillupHigh = 150, outputItemID = 2865, reagentData = {[2841] = 6}, abilityRowID = 1639}, -- Rough Bronze Leggings
                    {recipeID = 1252233, skillupLow = 135, skillupHigh = 165, outputItemID = 250484, reagentData = {[2842] = 10, [2840] = 3, [3478] = 3}, abilityRowID = 54696}, -- Sterling Silver Leggings
                    {recipeID = 3506, skillupLow = 155, skillupHigh = 180, outputItemID = 3842, reagentData = {[3575] = 8, [3486] = 1, [2605] = 1}, abilityRowID = 1998}, -- Green Iron Leggings
                    {recipeID = 12259, skillupLow = 155, skillupHigh = 180, outputItemID = 10423, reagentData = {[2841] = 12, [2842] = 4, [3478] = 2}, abilityRowID = 6637}, -- Silvered Bronze Leggings
                    {recipeID = 1252272, skillupLow = 155, skillupHigh = 185, outputItemID = 250523, reagentData = {[2841] = 20, [3478] = 8, [2842] = 6, [249427] = 6, [5498] = 8}, abilityRowID = 54735}, -- Veteran's Silvered Chain Leggings
                    {recipeID = 1252273, skillupLow = 155, skillupHigh = 185, outputItemID = 250524, reagentData = {[2841] = 20, [3478] = 8, [2842] = 6, [249427] = 6, [1210] = 8}, abilityRowID = 54736}, -- Guard's Silvered Chain Leggings
                    {recipeID = 1252274, skillupLow = 155, skillupHigh = 185, outputItemID = 250525, reagentData = {[2841] = 20, [3478] = 8, [2842] = 6, [249427] = 6, [818] = 8}, abilityRowID = 54737}, -- Protector's Silvered Chain Leggings
                    {recipeID = 1252275, skillupLow = 155, skillupHigh = 185, outputItemID = 250526, reagentData = {[2841] = 20, [3478] = 8, [2842] = 6, [249427] = 6, [10940] = 8}, abilityRowID = 54738}, -- Acolyte's Silvered Chain Leggings
                    {recipeID = 1252276, skillupLow = 155, skillupHigh = 185, outputItemID = 250527, reagentData = {[2841] = 20, [3478] = 8, [2842] = 6, [249427] = 6, [10938] = 8}, abilityRowID = 54739}, -- Crusader's Silvered Chain Leggings
                    {recipeID = 3507, skillupLow = 170, skillupHigh = 195, outputItemID = 3843, reagentData = {[3575] = 10, [3577] = 2, [3486] = 1}, abilityRowID = 1999}, -- Golden Scale Leggings
                    {recipeID = 1252285, skillupLow = 190, skillupHigh = 215, outputItemID = 250536, reagentData = {[3577] = 10, [3859] = 2, [3486] = 2}, abilityRowID = 54748}, -- Hard Gold Leggings
                    {recipeID = 9931, skillupLow = 205, skillupHigh = 225, outputItemID = 7920, reagentData = {[3860] = 12}, abilityRowID = 5317}, -- Mithril Plate Pants
                    {recipeID = 9957, skillupLow = 225, skillupHigh = 245, outputItemID = 7929, reagentData = {[3860] = 12, [7067] = 1}, abilityRowID = 5327}, -- Orcish War Leggings
                    {recipeID = 16725, skillupLow = 300, skillupHigh = 320, outputItemID = 12420, reagentData = {[12359] = 20, [7077] = 4}, abilityRowID = 9322}, -- Radiant Leggings
                },
            },
            [2468] = { -- Mail Boots
                recipes = {
                    {recipeID = 1252229, skillupLow = 40, skillupHigh = 40, outputItemID = 250620, reagentData = {[2840] = 2, [818] = 2, [774] = 2, [2318] = 4}, abilityRowID = 54692}, -- Gemmed Copper Boots
                    {recipeID = 1252230, skillupLow = 40, skillupHigh = 40, outputItemID = 250621, reagentData = {[2840] = 2, [10940] = 4, [2318] = 2}, abilityRowID = 54693}, -- Strange Copper Boots
                    {recipeID = 1252231, skillupLow = 40, skillupHigh = 40, outputItemID = 250482, reagentData = {[2840] = 2, [10938] = 4, [2318] = 2}, abilityRowID = 54694}, -- Glowing Copper Boots
                    {recipeID = 1301426, skillupLow = 60, skillupHigh = 65, outputItemID = 276997, reagentData = {[2840] = 7}, abilityRowID = 58708}, -- Cloudy Skyforged Greaves
                    {recipeID = 1301450, skillupLow = 60, skillupHigh = 65, outputItemID = 277021, reagentData = {[2840] = 7}, abilityRowID = 58714}, -- Azure Skyforged Greaves
                    {recipeID = 1302598, skillupLow = 60, skillupHigh = 70, outputItemID = 277672, reagentData = {[2840] = 9}, abilityRowID = 58811}, -- Rough Copper Chain Boots
                    {recipeID = 3319, skillupLow = 60, skillupHigh = 100, outputItemID = 3469, reagentData = {[2840] = 8}, abilityRowID = 1855}, -- Copper Chain Boots
                    {recipeID = 7817, skillupLow = 100, skillupHigh = 130, outputItemID = 6350, reagentData = {[2841] = 6, [3470] = 6}, abilityRowID = 4389}, -- Rough Bronze Boots
                    {recipeID = 1252252, skillupLow = 115, skillupHigh = 145, outputItemID = 250503, reagentData = {[2841] = 12, [3478] = 2, [249427] = 4, [5498] = 5}, abilityRowID = 54715}, -- Veteran's Boots
                    {recipeID = 1252253, skillupLow = 115, skillupHigh = 145, outputItemID = 250504, reagentData = {[2841] = 12, [3478] = 2, [249427] = 4, [1210] = 5}, abilityRowID = 54716}, -- Guard's Boots
                    {recipeID = 1252254, skillupLow = 115, skillupHigh = 145, outputItemID = 250505, reagentData = {[2841] = 12, [3478] = 2, [249427] = 4, [818] = 5}, abilityRowID = 54717}, -- Protector's Boots
                    {recipeID = 1252255, skillupLow = 115, skillupHigh = 145, outputItemID = 250506, reagentData = {[2841] = 12, [3478] = 2, [249427] = 4, [10940] = 5}, abilityRowID = 54718}, -- Acolyte's Boots
                    {recipeID = 1252256, skillupLow = 115, skillupHigh = 145, outputItemID = 250507, reagentData = {[2841] = 12, [3478] = 2, [249427] = 4, [10938] = 5}, abilityRowID = 54719}, -- Crusader's Boots
                    {recipeID = 1252232, skillupLow = 130, skillupHigh = 160, outputItemID = 250483, reagentData = {[2842] = 6, [2840] = 2, [3478] = 2, [2319] = 2}, abilityRowID = 54695}, -- Sterling Silver Boots
                    {recipeID = 3331, skillupLow = 135, skillupHigh = 165, outputItemID = 3482, reagentData = {[2841] = 6, [2842] = 1, [3478] = 2}, abilityRowID = 1864}, -- Silvered Bronze Boots
                    {recipeID = 3334, skillupLow = 150, skillupHigh = 180, outputItemID = 3484, reagentData = {[3575] = 4, [1705] = 2, [3478] = 2, [2605] = 1}, abilityRowID = 1866}, -- Green Iron Boots
                    {recipeID = 1252283, skillupLow = 175, skillupHigh = 200, outputItemID = 250534, reagentData = {[3577] = 6, [3859] = 2, [3486] = 2, [4234] = 2}, abilityRowID = 54746}, -- Hard Gold Boots
                    {recipeID = 9818, skillupLow = 180, skillupHigh = 205, outputItemID = 7916, reagentData = {[3575] = 12, [5637] = 4, [818] = 4, [3486] = 2}, abilityRowID = 5309}, -- Barbaric Iron Boots
                    {recipeID = 3513, skillupLow = 185, skillupHigh = 210, outputItemID = 3846, reagentData = {[3859] = 8, [3864] = 1, [1705] = 1, [3486] = 2}, abilityRowID = 2002}, -- Polished Steel Boots
                    {recipeID = 3515, skillupLow = 200, skillupHigh = 225, outputItemID = 3847, reagentData = {[3859] = 10, [3577] = 4, [3486] = 4, [3864] = 1}, abilityRowID = 2003}, -- Golden Scale Boots
                },
            },
            [2469] = { -- Plate Helmets
                recipes = {
                    {recipeID = 9935, skillupLow = 210, skillupHigh = 230, outputItemID = 7922, reagentData = {[3859] = 14, [7966] = 1}, abilityRowID = 5319}, -- Steel Plate Helm
                    {recipeID = 9970, skillupLow = 230, skillupHigh = 250, outputItemID = 7934, reagentData = {[3860] = 14, [7909] = 1}, abilityRowID = 5333}, -- Heavy Mithril Helm
                    {recipeID = 1252292, skillupLow = 235, skillupHigh = 255, outputItemID = 250543, reagentData = {[3860] = 8, [6037] = 9, [3486] = 2, [7075] = 1}, abilityRowID = 54755}, -- Shining Mithril Helm
                    {recipeID = 9980, skillupLow = 240, skillupHigh = 260, outputItemID = 7937, reagentData = {[3860] = 16, [6037] = 2, [7971] = 1, [7966] = 1}, abilityRowID = 5337}, -- Ornate Mithril Helm
                    {recipeID = 16653, skillupLow = 275, skillupHigh = 295, outputItemID = 12410, reagentData = {[12359] = 24, [7910] = 1, [11188] = 4}, abilityRowID = 9170}, -- Thorium Helm
                    {recipeID = 16658, skillupLow = 290, skillupHigh = 310, outputItemID = 12427, reagentData = {[12359] = 34, [7910] = 2}, abilityRowID = 9177}, -- Imperial Plate Helm
                    {recipeID = 1252342, skillupLow = 295, skillupHigh = 315, outputItemID = 250593, reagentData = {[12359] = 30, [12361] = 2}, abilityRowID = 54805}, -- Blessed Plate Helm
                    {recipeID = 16726, skillupLow = 300, skillupHigh = 320, outputItemID = 12612, reagentData = {[12359] = 30, [12360] = 2, [6037] = 2, [12364] = 1}, abilityRowID = 9323}, -- Runic Plate Helm
                    {recipeID = 16724, skillupLow = 310, skillupHigh = 330, outputItemID = 12633, reagentData = {[12359] = 20, [12655] = 4, [6037] = 6, [3577] = 6, [12800] = 2}, abilityRowID = 9321}, -- Whitesoul Helm
                    {recipeID = 16729, skillupLow = 320, skillupHigh = 340, outputItemID = 12640, reagentData = {[12359] = 80, [12360] = 12, [8146] = 40, [12361] = 10, [12800] = 4}, abilityRowID = 9331}, -- Lionheart Helm
                    {recipeID = 16742, skillupLow = 320, skillupHigh = 340, outputItemID = 12620, reagentData = {[12360] = 6, [12655] = 16, [7076] = 6, [12799] = 2, [12800] = 1}, abilityRowID = 9335}, -- Enchanted Thorium Helm
                    {recipeID = 23636, skillupLow = 320, skillupHigh = 340, outputItemID = 19148, reagentData = {[17011] = 4, [17010] = 2, [11371] = 4}, abilityRowID = 12681}, -- Dark Iron Helm
                    {recipeID = 24913, skillupLow = 320, skillupHigh = 340, outputItemID = 20551, reagentData = {[12359] = 16, [20520] = 8, [6037] = 8, [11754] = 1}, abilityRowID = 13081}, -- Darkrune Helm
                    {recipeID = 1252346, skillupLow = 320, skillupHigh = 340, outputItemID = 250597, reagentData = {[251290] = 6, [251291] = 16, [7078] = 6, [249726] = 3}, abilityRowID = 54809}, -- Enriched Thorium Helm
                    {recipeID = 1252348, skillupLow = 320, skillupHigh = 340, outputItemID = 250599, reagentData = {[251290] = 12, [12359] = 80, [7910] = 10, [12800] = 4, [7971] = 20}, abilityRowID = 54811}, -- Stalwart Helm
                },
            },
            [2470] = { -- Plate Pauldrons
                recipes = {
                    {recipeID = 9926, skillupLow = 200, skillupHigh = 220, outputItemID = 7918, reagentData = {[3860] = 8, [4234] = 6}, abilityRowID = 5315}, -- Heavy Mithril Shoulder
                    {recipeID = 1252290, skillupLow = 215, skillupHigh = 235, outputItemID = 250541, reagentData = {[3860] = 6, [6037] = 3, [3486] = 2, [4304] = 2}, abilityRowID = 54753}, -- Shining Mithril Pauldrons
                    {recipeID = 9952, skillupLow = 220, skillupHigh = 240, outputItemID = 7928, reagentData = {[3860] = 12, [6037] = 1, [4304] = 6}, abilityRowID = 5325}, -- Ornate Mithril Shoulders
                    {recipeID = 1252325, skillupLow = 230, skillupHigh = 250, outputItemID = 250576, reagentData = {[3860] = 20, [7966] = 2, [249432] = 6, [249410] = 4, [1529] = 8, [11139] = 1}, abilityRowID = 54788}, -- Officer's Pauldrons
                    {recipeID = 1252326, skillupLow = 230, skillupHigh = 250, outputItemID = 250577, reagentData = {[3860] = 20, [7966] = 2, [249432] = 6, [249410] = 4, [8831] = 8, [11139] = 1}, abilityRowID = 54789}, -- Sentinel's Pauldrons
                    {recipeID = 1252327, skillupLow = 230, skillupHigh = 250, outputItemID = 250578, reagentData = {[3860] = 20, [7966] = 2, [249432] = 6, [249410] = 4, [7971] = 8, [11139] = 1}, abilityRowID = 54790}, -- Warder's Pauldrons
                    {recipeID = 1252328, skillupLow = 230, skillupHigh = 250, outputItemID = 250579, reagentData = {[3860] = 20, [7966] = 2, [249432] = 6, [249410] = 4, [13926] = 8, [11139] = 1}, abilityRowID = 54791}, -- Prefect's Pauldrons
                    {recipeID = 1252329, skillupLow = 230, skillupHigh = 250, outputItemID = 250580, reagentData = {[3860] = 20, [7966] = 2, [249432] = 6, [249410] = 4, [7079] = 8, [11139] = 1}, abilityRowID = 54792}, -- Justicar's Pauldrons
                    {recipeID = 16646, skillupLow = 260, skillupHigh = 280, outputItemID = 12428, reagentData = {[12359] = 24, [8170] = 6, [3864] = 2}, abilityRowID = 9163}, -- Imperial Plate Shoulders
                    {recipeID = 1252335, skillupLow = 260, skillupHigh = 280, outputItemID = 250586, reagentData = {[12359] = 20, [12361] = 1, [8170] = 6}, abilityRowID = 54798}, -- Blessed Plate Pauldrons
                    {recipeID = 15295, skillupLow = 275, skillupHigh = 295, outputItemID = 11605, reagentData = {[11371] = 6, [7077] = 1}, abilityRowID = 8220}, -- Dark Iron Shoulders
                    {recipeID = 16660, skillupLow = 285, skillupHigh = 305, outputItemID = 12625, reagentData = {[12359] = 20, [12360] = 4, [12364] = 2, [7080] = 2}, abilityRowID = 9174}, -- Dawnbringer Shoulders
                    {recipeID = 16664, skillupLow = 295, skillupHigh = 315, outputItemID = 12610, reagentData = {[12359] = 20, [12360] = 2, [3577] = 6}, abilityRowID = 9182}, -- Runic Plate Shoulders
                    {recipeID = 1292947, skillupLow = 320, skillupHigh = 330, outputItemID = 273910, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58331}, -- Justice Spaulders
                    {recipeID = 1292951, skillupLow = 320, skillupHigh = 330, outputItemID = 273914, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58335}, -- Justice Epaulets
                    {recipeID = 1292955, skillupLow = 320, skillupHigh = 330, outputItemID = 273918, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58339}, -- Justice Pauldrons
                    {recipeID = 1292983, skillupLow = 320, skillupHigh = 330, outputItemID = 273946, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58343}, -- Shoulders of Glory
                    {recipeID = 1292987, skillupLow = 320, skillupHigh = 330, outputItemID = 273950, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58347}, -- Pauldrons of Glory
                    {recipeID = 24141, skillupLow = 320, skillupHigh = 340, outputItemID = 19695, reagentData = {[12359] = 16, [19774] = 10, [12799] = 1}, abilityRowID = 12834}, -- Darksoul Shoulders
                },
            },
            [2471] = { -- Plate Chestguards
                recipes = {
                    {recipeID = 1252988, skillupLow = 0, skillupHigh = 0, outputItemID = 251701, reagentData = {[251652] = 6, [12359] = 24, [7078] = 2}, abilityRowID = 54858}, -- Earthcrusher's Adaptive Chestplate
                    {recipeID = 1253001, skillupLow = 0, skillupHigh = 0, outputItemID = 251713, reagentData = {[251652] = 6, [12359] = 24, [7078] = 2}, abilityRowID = 54861}, -- Earthweaver's Adaptive Plate
                    {recipeID = 1252289, skillupLow = 215, skillupHigh = 235, outputItemID = 250540, reagentData = {[3860] = 8, [6037] = 9, [3486] = 2, [7971] = 2}, abilityRowID = 54752}, -- Shining Mithril Breastplate
                    {recipeID = 9959, skillupLow = 225, skillupHigh = 245, outputItemID = 7930, reagentData = {[3860] = 16}, abilityRowID = 5328}, -- Heavy Mithril Breastplate
                    {recipeID = 9972, skillupLow = 235, skillupHigh = 255, outputItemID = 7935, reagentData = {[3860] = 16, [6037] = 6, [7077] = 1, [7966] = 1}, abilityRowID = 5334}, -- Ornate Mithril Breastplate
                    {recipeID = 9974, skillupLow = 240, skillupHigh = 260, outputItemID = 7939, reagentData = {[3860] = 12, [6037] = 24, [7910] = 4, [7971] = 4, [7966] = 2}, abilityRowID = 5335}, -- Truesilver Breastplate
                    {recipeID = 16642, skillupLow = 245, skillupHigh = 265, outputItemID = 12405, reagentData = {[12359] = 16, [12361] = 1, [11188] = 4}, abilityRowID = 9159}, -- Thorium Armor
                    {recipeID = 15296, skillupLow = 280, skillupHigh = 300, outputItemID = 11604, reagentData = {[11371] = 20, [7077] = 8}, abilityRowID = 8216}, -- Dark Iron Plate
                    {recipeID = 16667, skillupLow = 280, skillupHigh = 300, outputItemID = 12628, reagentData = {[12359] = 40, [12662] = 10, [12361] = 4, [7910] = 4}, abilityRowID = 9172}, -- Demon Forged Breastplate
                    {recipeID = 16663, skillupLow = 295, skillupHigh = 315, outputItemID = 12422, reagentData = {[12359] = 40, [7910] = 2}, abilityRowID = 9181}, -- Imperial Plate Chest
                    {recipeID = 1252343, skillupLow = 300, skillupHigh = 320, outputItemID = 250594, reagentData = {[12359] = 36, [12361] = 2}, abilityRowID = 54806}, -- Blessed Plate Chest
                    {recipeID = 16731, skillupLow = 305, skillupHigh = 325, outputItemID = 12613, reagentData = {[12359] = 40, [12360] = 2, [7910] = 1}, abilityRowID = 9332}, -- Runic Breastplate
                    {recipeID = 16745, skillupLow = 320, skillupHigh = 340, outputItemID = 12618, reagentData = {[12360] = 8, [12655] = 24, [7076] = 4, [7080] = 4, [12364] = 2, [12800] = 2}, abilityRowID = 9337}, -- Enchanted Thorium Breastplate
                    {recipeID = 24139, skillupLow = 320, skillupHigh = 340, outputItemID = 19693, reagentData = {[12359] = 20, [19774] = 14, [12799] = 2}, abilityRowID = 12832}, -- Darksoul Breastplate
                    {recipeID = 24914, skillupLow = 320, skillupHigh = 340, outputItemID = 20550, reagentData = {[12359] = 20, [20520] = 10, [6037] = 10}, abilityRowID = 13079}, -- Darkrune Breastplate
                    {recipeID = 27587, skillupLow = 320, skillupHigh = 340, outputItemID = 22196, reagentData = {[22203] = 18, [22202] = 40, [12655] = 12, [7076] = 10, [12364] = 4}, abilityRowID = 13808}, -- Thick Obsidian Breastplate
                    {recipeID = 28242, skillupLow = 320, skillupHigh = 340, outputItemID = 22669, reagentData = {[22682] = 7, [12359] = 16, [12360] = 2, [7080] = 4}, abilityRowID = 13922}, -- Icebane Breastplate
                    {recipeID = 28461, skillupLow = 320, skillupHigh = 340, outputItemID = 22762, reagentData = {[12655] = 12, [19726] = 2, [12360] = 2, [12803] = 2}, abilityRowID = 13944}, -- Ironvine Breastplate
                    {recipeID = 1252344, skillupLow = 320, skillupHigh = 340, outputItemID = 250595, reagentData = {[251290] = 8, [251291] = 24, [7082] = 4, [7078] = 4, [249726] = 4}, abilityRowID = 54807}, -- Enriched Thorium Breastplate
                    {recipeID = 1252350, skillupLow = 320, skillupHigh = 340, outputItemID = 250601, reagentData = {[251290] = 12, [12359] = 80, [12361] = 10, [12800] = 4, [12662] = 20}, abilityRowID = 54813}, -- Breastplate of Salvation
                },
            },
            [2472] = { -- Plate Bracers
                recipes = {
                    {recipeID = 1252989, skillupLow = 0, skillupHigh = 0, outputItemID = 251702, reagentData = {[251652] = 2, [12359] = 7, [7068] = 2}, abilityRowID = 54859}, -- Earthcrusher's Adaptive Armguards
                    {recipeID = 1253002, skillupLow = 0, skillupHigh = 0, outputItemID = 251714, reagentData = {[251652] = 2, [12359] = 7, [7068] = 2}, abilityRowID = 54862}, -- Earthweaver's Adaptive Links
                    {recipeID = 16644, skillupLow = 250, skillupHigh = 270, outputItemID = 12408, reagentData = {[12359] = 12, [11184] = 4}, abilityRowID = 9161}, -- Thorium Bracers
                    {recipeID = 1252330, skillupLow = 250, skillupHigh = 275, outputItemID = 250581, reagentData = {[12359] = 16, [7966] = 2, [249432] = 6, [249410] = 4, [1529] = 6, [11139] = 1}, abilityRowID = 54793}, -- Officer's Wristguards
                    {recipeID = 1252331, skillupLow = 250, skillupHigh = 275, outputItemID = 250582, reagentData = {[12359] = 16, [7966] = 2, [249432] = 6, [249410] = 4, [8831] = 6, [11139] = 1}, abilityRowID = 54794}, -- Sentinel's Wristguards
                    {recipeID = 1252332, skillupLow = 250, skillupHigh = 275, outputItemID = 250583, reagentData = {[12359] = 16, [7966] = 2, [249432] = 6, [249410] = 4, [7971] = 6, [11139] = 1}, abilityRowID = 54795}, -- Warder's Wristguards
                    {recipeID = 1252333, skillupLow = 250, skillupHigh = 275, outputItemID = 250584, reagentData = {[12359] = 16, [7966] = 2, [249432] = 6, [249410] = 4, [13926] = 6, [11139] = 1}, abilityRowID = 54796}, -- Prefect's Wristguards
                    {recipeID = 1252334, skillupLow = 250, skillupHigh = 275, outputItemID = 250585, reagentData = {[12359] = 16, [7966] = 2, [249432] = 6, [249410] = 4, [7079] = 6, [11139] = 1}, abilityRowID = 54797}, -- Justicar's Wristguards
                    {recipeID = 16649, skillupLow = 265, skillupHigh = 285, outputItemID = 12425, reagentData = {[12359] = 20, [7910] = 1}, abilityRowID = 9166}, -- Imperial Plate Bracers
                    {recipeID = 1252339, skillupLow = 275, skillupHigh = 295, outputItemID = 250590, reagentData = {[12359] = 16, [12361] = 1}, abilityRowID = 54802}, -- Blessed Plate Bracers
                    {recipeID = 20874, skillupLow = 290, skillupHigh = 310, outputItemID = 17014, reagentData = {[11371] = 4, [17010] = 2, [17011] = 2}, abilityRowID = 11862}, -- Dark Iron Bracers
                    {recipeID = 28244, skillupLow = 320, skillupHigh = 340, outputItemID = 22671, reagentData = {[22682] = 4, [12359] = 12, [12360] = 2, [7080] = 2}, abilityRowID = 13920}, -- Icebane Bracers
                },
            },
            [2473] = { -- Plate Gauntlets
                recipes = {
                    {recipeID = 9928, skillupLow = 200, skillupHigh = 220, outputItemID = 7919, reagentData = {[3860] = 6, [4338] = 4}, abilityRowID = 5316}, -- Heavy Mithril Gauntlet
                    {recipeID = 9950, skillupLow = 215, skillupHigh = 235, outputItemID = 7927, reagentData = {[3860] = 10, [4338] = 6, [6037] = 1, [7966] = 1}, abilityRowID = 5324}, -- Ornate Mithril Gloves
                    {recipeID = 9954, skillupLow = 220, skillupHigh = 240, outputItemID = 7938, reagentData = {[3860] = 10, [6037] = 8, [7909] = 3, [3864] = 3, [5966] = 1, [7966] = 2}, abilityRowID = 5326}, -- Truesilver Gauntlets
                    {recipeID = 1252294, skillupLow = 240, skillupHigh = 260, outputItemID = 250545, reagentData = {[3860] = 5, [6037] = 6, [3486] = 2, [7909] = 2}, abilityRowID = 54757}, -- Shining Mithril Gauntlet
                    {recipeID = 1252300, skillupLow = 255, skillupHigh = 255, outputItemID = 250551, reagentData = {[12359] = 8, [7966] = 4, [1529] = 4}, abilityRowID = 54763}, -- Officer's Gloves
                    {recipeID = 1252301, skillupLow = 255, skillupHigh = 255, outputItemID = 250552, reagentData = {[12359] = 8, [7966] = 4, [8831] = 4}, abilityRowID = 54764}, -- Sentinel's Gloves
                    {recipeID = 1252302, skillupLow = 255, skillupHigh = 255, outputItemID = 250553, reagentData = {[12359] = 8, [7966] = 4, [7971] = 4}, abilityRowID = 54765}, -- Warder's Gloves
                    {recipeID = 1252303, skillupLow = 255, skillupHigh = 255, outputItemID = 250554, reagentData = {[12359] = 8, [7966] = 4, [13926] = 4}, abilityRowID = 54766}, -- Prefect's Gloves
                    {recipeID = 1252304, skillupLow = 255, skillupHigh = 255, outputItemID = 250555, reagentData = {[12359] = 8, [7966] = 4, [7079] = 4}, abilityRowID = 54767}, -- Justicar's Gloves
                    {recipeID = 1252337, skillupLow = 265, skillupHigh = 285, outputItemID = 250588, reagentData = {[12359] = 20, [12361] = 2}, abilityRowID = 54800}, -- Blessed Plate Gauntlet
                    {recipeID = 1252338, skillupLow = 275, skillupHigh = 295, outputItemID = 250589, reagentData = {[12359] = 24, [7910] = 1}, abilityRowID = 54801}, -- Imperial Plate Gauntlets
                    {recipeID = 16655, skillupLow = 285, skillupHigh = 305, outputItemID = 12631, reagentData = {[12359] = 20, [12655] = 6, [7078] = 2, [7910] = 4}, abilityRowID = 9175}, -- Fiery Plate Gauntlets
                    {recipeID = 1297138, skillupLow = 290, skillupHigh = 295, outputItemID = 275622, reagentData = {[12359] = 7, [12655] = 5, [7078] = 3, [18567] = 1}, abilityRowID = 58587}, -- Goregasher Grips
                    {recipeID = 1297141, skillupLow = 290, skillupHigh = 295, outputItemID = 275625, reagentData = {[12359] = 7, [12655] = 5, [7076] = 3, [18567] = 1}, abilityRowID = 58590}, -- Clutchlord's Grips
                    {recipeID = 1306538, skillupLow = 310, skillupHigh = 325, outputItemID = 279264, reagentData = {[274030] = 2, [251290] = 1, [251291] = 14}, abilityRowID = 58895}, -- Heavy Thorium Gauntlets
                    {recipeID = 1292946, skillupLow = 320, skillupHigh = 330, outputItemID = 273909, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58330}, -- Justice Gauntlets
                    {recipeID = 1292950, skillupLow = 320, skillupHigh = 330, outputItemID = 273913, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58334}, -- Justice Gloves
                    {recipeID = 1292954, skillupLow = 320, skillupHigh = 330, outputItemID = 273917, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58338}, -- Justice Handguards
                    {recipeID = 1292982, skillupLow = 320, skillupHigh = 330, outputItemID = 273945, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58342}, -- Gauntlets of Glory
                    {recipeID = 1292986, skillupLow = 320, skillupHigh = 330, outputItemID = 273949, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58346}, -- Handguards of Glory
                    {recipeID = 16741, skillupLow = 320, skillupHigh = 340, outputItemID = 12639, reagentData = {[12360] = 15, [12655] = 20, [7076] = 10, [12361] = 4, [12799] = 4}, abilityRowID = 9334}, -- Stronghold Gauntlets
                    {recipeID = 23633, skillupLow = 320, skillupHigh = 340, outputItemID = 19057, reagentData = {[12360] = 2, [6037] = 10, [12811] = 1}, abilityRowID = 12680}, -- Gloves of the Dawn
                    {recipeID = 23637, skillupLow = 320, skillupHigh = 340, outputItemID = 19164, reagentData = {[17011] = 3, [17010] = 5, [17012] = 4, [11371] = 4, [11382] = 2}, abilityRowID = 12682}, -- Dark Iron Gauntlets
                    {recipeID = 24912, skillupLow = 320, skillupHigh = 340, outputItemID = 20549, reagentData = {[12359] = 12, [20520] = 6, [6037] = 6, [12810] = 2}, abilityRowID = 13080}, -- Darkrune Gauntlets
                    {recipeID = 28243, skillupLow = 320, skillupHigh = 340, outputItemID = 22670, reagentData = {[22682] = 5, [12359] = 12, [12360] = 2, [7080] = 2}, abilityRowID = 13923}, -- Icebane Gauntlets
                    {recipeID = 28462, skillupLow = 320, skillupHigh = 340, outputItemID = 22763, reagentData = {[12655] = 8, [19726] = 1, [12803] = 2}, abilityRowID = 13945}, -- Ironvine Gloves
                },
            },
            [2474] = { -- Plate Belts
                recipes = {
                    {recipeID = 1252990, skillupLow = 0, skillupHigh = 0, outputItemID = 251703, reagentData = {[251652] = 3, [12359] = 15, [7077] = 2}, abilityRowID = 54860}, -- Earthcrusher's Adaptive Girdle
                    {recipeID = 1253003, skillupLow = 0, skillupHigh = 0, outputItemID = 251715, reagentData = {[251652] = 3, [12359] = 15, [7077] = 2}, abilityRowID = 54863}, -- Earthweaver's Adaptive Waistguard
                    {recipeID = 16643, skillupLow = 245, skillupHigh = 265, outputItemID = 12406, reagentData = {[12359] = 12, [11186] = 4}, abilityRowID = 9160}, -- Thorium Belt
                    {recipeID = 16647, skillupLow = 260, skillupHigh = 280, outputItemID = 12424, reagentData = {[12359] = 22, [8170] = 6, [7909] = 1}, abilityRowID = 9164}, -- Imperial Plate Belt
                    {recipeID = 1252320, skillupLow = 270, skillupHigh = 290, outputItemID = 250571, reagentData = {[12359] = 24, [7966] = 4, [249432] = 6, [249410] = 6, [1529] = 10}, abilityRowID = 54783}, -- Officer's Waistguard
                    {recipeID = 1252321, skillupLow = 270, skillupHigh = 290, outputItemID = 250572, reagentData = {[12359] = 24, [7966] = 4, [249432] = 6, [249410] = 6, [8831] = 10}, abilityRowID = 54784}, -- Sentinel's Waistguard
                    {recipeID = 1252322, skillupLow = 270, skillupHigh = 290, outputItemID = 250573, reagentData = {[12359] = 24, [7966] = 4, [249432] = 6, [249410] = 6, [7971] = 10}, abilityRowID = 54785}, -- Warder's Waistguard
                    {recipeID = 1252323, skillupLow = 270, skillupHigh = 290, outputItemID = 250574, reagentData = {[12359] = 24, [7966] = 4, [249432] = 6, [249410] = 6, [13926] = 10}, abilityRowID = 54786}, -- Prefect's Waistguard
                    {recipeID = 1252324, skillupLow = 270, skillupHigh = 290, outputItemID = 250575, reagentData = {[12359] = 24, [7966] = 4, [249432] = 6, [249410] = 6, [7079] = 10}, abilityRowID = 54787}, -- Justicar's Waistguard
                    {recipeID = 23632, skillupLow = 285, skillupHigh = 305, outputItemID = 19051, reagentData = {[12359] = 8, [6037] = 6, [12811] = 1}, abilityRowID = 12679}, -- Girdle of the Dawn
                    {recipeID = 1252341, skillupLow = 290, skillupHigh = 310, outputItemID = 250592, reagentData = {[12359] = 18, [12361] = 1, [7071] = 1, [8170] = 6}, abilityRowID = 54804}, -- Blessed Plate Belt
                    {recipeID = 1297139, skillupLow = 295, skillupHigh = 300, outputItemID = 275623, reagentData = {[12359] = 11, [12655] = 5, [7078] = 3, [18567] = 1}, abilityRowID = 58588}, -- Goregasher Support
                    {recipeID = 1297142, skillupLow = 295, skillupHigh = 300, outputItemID = 275626, reagentData = {[12359] = 11, [12655] = 5, [7076] = 3, [18567] = 1}, abilityRowID = 58591}, -- Clutchlord's Support
                    {recipeID = 27585, skillupLow = 320, skillupHigh = 340, outputItemID = 22197, reagentData = {[22202] = 14, [12655] = 4, [7076] = 2}, abilityRowID = 13803}, -- Heavy Obsidian Belt
                    {recipeID = 28463, skillupLow = 320, skillupHigh = 340, outputItemID = 22764, reagentData = {[12655] = 6, [12803] = 2}, abilityRowID = 13946}, -- Ironvine Belt
                },
            },
            [2475] = { -- Plate Legguards
                recipes = {
                    {recipeID = 9933, skillupLow = 205, skillupHigh = 225, outputItemID = 7921, reagentData = {[3860] = 10, [1705] = 2}, abilityRowID = 5318}, -- Heavy Mithril Pants
                    {recipeID = 9945, skillupLow = 215, skillupHigh = 235, outputItemID = 7926, reagentData = {[3860] = 12, [6037] = 1, [7966] = 1, [7909] = 1}, abilityRowID = 5323}, -- Ornate Mithril Pants
                    {recipeID = 1252293, skillupLow = 240, skillupHigh = 260, outputItemID = 250544, reagentData = {[3860] = 6, [6037] = 9, [3486] = 2, [7075] = 1}, abilityRowID = 54756}, -- Shining Mithril Pants
                    {recipeID = 1252340, skillupLow = 290, skillupHigh = 310, outputItemID = 250591, reagentData = {[12359] = 40, [12361] = 2}, abilityRowID = 54803}, -- Blessed Plate Leggings
                    {recipeID = 16662, skillupLow = 295, skillupHigh = 315, outputItemID = 12414, reagentData = {[12359] = 26, [11186] = 4}, abilityRowID = 9180}, -- Thorium Leggings
                    {recipeID = 16730, skillupLow = 300, skillupHigh = 320, outputItemID = 12429, reagentData = {[12359] = 44, [7910] = 2}, abilityRowID = 9324}, -- Imperial Plate Leggings
                    {recipeID = 16732, skillupLow = 305, skillupHigh = 325, outputItemID = 12614, reagentData = {[12359] = 40, [12360] = 2, [7910] = 1}, abilityRowID = 9333}, -- Runic Plate Leggings
                    {recipeID = 1306539, skillupLow = 310, skillupHigh = 325, outputItemID = 279265, reagentData = {[274030] = 3, [251290] = 1, [251291] = 18}, abilityRowID = 58896}, -- Azerothium Legplates
                    {recipeID = 1292945, skillupLow = 320, skillupHigh = 330, outputItemID = 273908, reagentData = {[274030] = 5, [12360] = 4, [251291] = 18, [18567] = 1}, abilityRowID = 58332}, -- Justice Leggings
                    {recipeID = 1292949, skillupLow = 320, skillupHigh = 330, outputItemID = 273912, reagentData = {[274030] = 5, [12360] = 4, [251291] = 18, [18567] = 1}, abilityRowID = 58336}, -- Justice Legplates
                    {recipeID = 1292953, skillupLow = 320, skillupHigh = 330, outputItemID = 273916, reagentData = {[274030] = 5, [12360] = 4, [251291] = 18, [18567] = 1}, abilityRowID = 58340}, -- Justice Legguards
                    {recipeID = 1292981, skillupLow = 320, skillupHigh = 330, outputItemID = 273944, reagentData = {[274030] = 5, [12360] = 4, [251291] = 18, [18567] = 1}, abilityRowID = 58344}, -- Legplates of Glory
                    {recipeID = 1292985, skillupLow = 320, skillupHigh = 330, outputItemID = 273948, reagentData = {[274030] = 5, [12360] = 4, [251291] = 18, [18567] = 1}, abilityRowID = 58348}, -- Legguards of Glory
                    {recipeID = 16744, skillupLow = 320, skillupHigh = 340, outputItemID = 12619, reagentData = {[12360] = 10, [12655] = 20, [7080] = 6, [12361] = 2, [12364] = 1}, abilityRowID = 9336}, -- Enchanted Thorium Leggings
                    {recipeID = 20876, skillupLow = 320, skillupHigh = 340, outputItemID = 17013, reagentData = {[11371] = 16, [17010] = 4, [17011] = 6}, abilityRowID = 11864}, -- Dark Iron Leggings
                    {recipeID = 24140, skillupLow = 320, skillupHigh = 340, outputItemID = 19694, reagentData = {[12359] = 18, [19774] = 12, [12799] = 2}, abilityRowID = 12833}, -- Darksoul Leggings
                    {recipeID = 27829, skillupLow = 320, skillupHigh = 340, outputItemID = 22385, reagentData = {[12360] = 12, [12655] = 20, [7076] = 10, [13510] = 2}, abilityRowID = 13843}, -- Titanic Leggings
                    {recipeID = 1252345, skillupLow = 320, skillupHigh = 340, outputItemID = 250596, reagentData = {[251290] = 10, [251291] = 20, [7082] = 6, [249726] = 3}, abilityRowID = 54808}, -- Enriched Thorium Leggings
                    {recipeID = 1252347, skillupLow = 320, skillupHigh = 340, outputItemID = 250598, reagentData = {[251290] = 12, [251291] = 20, [7082] = 10, [13512] = 2}, abilityRowID = 54810}, -- Champion's Legplates
                    {recipeID = 1252349, skillupLow = 320, skillupHigh = 340, outputItemID = 250600, reagentData = {[251290] = 12, [251291] = 20, [7078] = 10, [13511] = 2}, abilityRowID = 54812}, -- Martyr's Legplates
                },
            },
            [2476] = { -- Plate Boots
                recipes = {
                    {recipeID = 1252295, skillupLow = 205, skillupHigh = 205, outputItemID = 250546, reagentData = {[3859] = 4, [3486] = 4, [1529] = 4}, abilityRowID = 54758}, -- Officer's Boots
                    {recipeID = 1252296, skillupLow = 205, skillupHigh = 205, outputItemID = 250547, reagentData = {[3859] = 4, [3486] = 4, [8831] = 4}, abilityRowID = 54759}, -- Sentinel's Boots
                    {recipeID = 1252297, skillupLow = 205, skillupHigh = 205, outputItemID = 250548, reagentData = {[3859] = 4, [3486] = 4, [7971] = 4}, abilityRowID = 54760}, -- Warder's Boots
                    {recipeID = 1252298, skillupLow = 205, skillupHigh = 205, outputItemID = 250549, reagentData = {[3859] = 4, [3486] = 4, [13926] = 4}, abilityRowID = 54761}, -- Prefect's Boots
                    {recipeID = 1252299, skillupLow = 205, skillupHigh = 205, outputItemID = 250550, reagentData = {[3859] = 4, [3486] = 4, [7079] = 4}, abilityRowID = 54762}, -- Justicar's Boots
                    {recipeID = 1252291, skillupLow = 220, skillupHigh = 240, outputItemID = 250542, reagentData = {[3860] = 4, [6037] = 3, [3486] = 2, [4304] = 4}, abilityRowID = 54754}, -- Shining Mithril Boots
                    {recipeID = 9968, skillupLow = 230, skillupHigh = 250, outputItemID = 7933, reagentData = {[3860] = 14, [4304] = 4}, abilityRowID = 5332}, -- Heavy Mithril Boots
                    {recipeID = 9979, skillupLow = 240, skillupHigh = 260, outputItemID = 7936, reagentData = {[3860] = 14, [6037] = 2, [4304] = 4, [7966] = 1, [7909] = 1}, abilityRowID = 5336}, -- Ornate Mithril Boots
                    {recipeID = 1252310, skillupLow = 260, skillupHigh = 280, outputItemID = 250561, reagentData = {[12359] = 20, [7966] = 3, [249432] = 4, [249410] = 4, [1529] = 6, [249427] = 4}, abilityRowID = 54773}, -- Officer's Sabatons
                    {recipeID = 1252311, skillupLow = 260, skillupHigh = 280, outputItemID = 250562, reagentData = {[12359] = 20, [7966] = 3, [249432] = 4, [249410] = 4, [8831] = 6, [249427] = 4}, abilityRowID = 54774}, -- Sentinel's Sabatons
                    {recipeID = 1252312, skillupLow = 260, skillupHigh = 280, outputItemID = 250563, reagentData = {[12359] = 20, [7966] = 3, [249432] = 4, [249410] = 4, [7971] = 6, [249427] = 4}, abilityRowID = 54775}, -- Warder's Sabatons
                    {recipeID = 1252313, skillupLow = 260, skillupHigh = 280, outputItemID = 250564, reagentData = {[12359] = 20, [7966] = 3, [249432] = 4, [249410] = 4, [13926] = 6, [249427] = 4}, abilityRowID = 54776}, -- Prefect's Sabatons
                    {recipeID = 1252314, skillupLow = 260, skillupHigh = 280, outputItemID = 250565, reagentData = {[12359] = 20, [7966] = 3, [249432] = 4, [249410] = 4, [7079] = 6, [249427] = 4}, abilityRowID = 54777}, -- Justicar's Sabatons
                    {recipeID = 1252336, skillupLow = 260, skillupHigh = 280, outputItemID = 250587, reagentData = {[12359] = 24, [12361] = 1, [8170] = 6}, abilityRowID = 54799}, -- Blessed Plate Boots
                    {recipeID = 16652, skillupLow = 275, skillupHigh = 295, outputItemID = 12409, reagentData = {[12359] = 20, [8170] = 8, [11185] = 4}, abilityRowID = 9169}, -- Thorium Boots
                    {recipeID = 16656, skillupLow = 285, skillupHigh = 305, outputItemID = 12419, reagentData = {[12359] = 14, [7077] = 4}, abilityRowID = 9173}, -- Radiant Boots
                    {recipeID = 16657, skillupLow = 290, skillupHigh = 310, outputItemID = 12426, reagentData = {[12359] = 34, [7910] = 1, [7909] = 1}, abilityRowID = 9176}, -- Imperial Plate Boots
                    {recipeID = 1297140, skillupLow = 295, skillupHigh = 300, outputItemID = 275624, reagentData = {[12359] = 9, [12655] = 5, [7078] = 3, [18567] = 1}, abilityRowID = 58589}, -- Goregasher Stompers
                    {recipeID = 1297143, skillupLow = 295, skillupHigh = 300, outputItemID = 275627, reagentData = {[12359] = 9, [12655] = 5, [7076] = 3, [18567] = 1}, abilityRowID = 58592}, -- Clutchlord's Stompers
                    {recipeID = 16665, skillupLow = 295, skillupHigh = 315, outputItemID = 12611, reagentData = {[12359] = 20, [12360] = 2, [2842] = 10}, abilityRowID = 9183}, -- Runic Plate Boots
                    {recipeID = 1306537, skillupLow = 310, skillupHigh = 325, outputItemID = 279263, reagentData = {[274030] = 2, [251290] = 1, [251291] = 12}, abilityRowID = 58894}, -- Depleted Thorium Sabatons
                    {recipeID = 1292948, skillupLow = 320, skillupHigh = 330, outputItemID = 273911, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58329}, -- Justice Greaves
                    {recipeID = 1292952, skillupLow = 320, skillupHigh = 330, outputItemID = 273915, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58333}, -- Justice Treads
                    {recipeID = 1292956, skillupLow = 320, skillupHigh = 330, outputItemID = 273919, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58337}, -- Justice Sabatons
                    {recipeID = 1292984, skillupLow = 320, skillupHigh = 330, outputItemID = 273947, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58341}, -- Greaves of Glory
                    {recipeID = 1292988, skillupLow = 320, skillupHigh = 330, outputItemID = 273951, reagentData = {[274030] = 3, [12360] = 2, [251291] = 12, [18567] = 1}, abilityRowID = 58345}, -- Sabatons of Glory
                    {recipeID = 24399, skillupLow = 320, skillupHigh = 340, outputItemID = 20039, reagentData = {[17011] = 3, [17010] = 3, [17012] = 4, [11371] = 6}, abilityRowID = 12901}, -- Dark Iron Boots
                },
            },
            [2477] = { -- Two-Handed Axes
                recipes = {
                    {recipeID = 3293, skillupLow = 70, skillupHigh = 110, outputItemID = 3488, reagentData = {[2840] = 12, [2880] = 2, [774] = 2, [3470] = 2, [2318] = 2}, abilityRowID = 1850}, -- Copper Battle Axe
                    {recipeID = 9987, skillupLow = 140, skillupHigh = 170, outputItemID = 7958, reagentData = {[2841] = 14, [3466] = 1, [2319] = 2}, abilityRowID = 5341}, -- Bronze Battle Axe
                    {recipeID = 3498, skillupLow = 185, skillupHigh = 210, outputItemID = 3855, reagentData = {[3575] = 14, [3466] = 2, [3486] = 2, [3577] = 4, [4234] = 2}, abilityRowID = 1991}, -- Massive Iron Axe
                    {recipeID = 3500, skillupLow = 200, skillupHigh = 225, outputItemID = 3856, reagentData = {[3859] = 10, [3466] = 2, [3486] = 3, [3864] = 2, [3824] = 1, [4234] = 3}, abilityRowID = 1992}, -- Shadow Crescent Axe
                    {recipeID = 1252361, skillupLow = 235, skillupHigh = 255, outputItemID = 250612, reagentData = {[3860] = 20, [7082] = 6, [7966] = 4, [4234] = 4}, abilityRowID = 54824}, -- Charged Mithril Battleaxe
                    {recipeID = 15294, skillupLow = 270, skillupHigh = 290, outputItemID = 11607, reagentData = {[11371] = 26, [7077] = 4}, abilityRowID = 8219}, -- Dark Iron Sunderer
                    {recipeID = 16965, skillupLow = 270, skillupHigh = 295, outputItemID = 12769, reagentData = {[12359] = 30, [12803] = 6, [8153] = 6, [12799] = 6, [12644] = 2, [8170] = 8}, abilityRowID = 9437}, -- Bleakwood Hew
                    {recipeID = 16971, skillupLow = 280, skillupHigh = 305, outputItemID = 12775, reagentData = {[12359] = 40, [12644] = 6, [8170] = 6}, abilityRowID = 9441}, -- Huge Thorium Battleaxe
                    {recipeID = 23653, skillupLow = 295, skillupHigh = 315, outputItemID = 19169, reagentData = {[17011] = 8, [17010] = 5, [12360] = 10, [11371] = 12, [12364] = 4}, abilityRowID = 12687}, -- Nightfall
                    {recipeID = 1306534, skillupLow = 310, skillupHigh = 325, outputItemID = 279260, reagentData = {[274030] = 4, [251290] = 1, [251291] = 20}, abilityRowID = 58891}, -- Forest Defender's Axe
                    {recipeID = 16994, skillupLow = 320, skillupHigh = 340, outputItemID = 12784, reagentData = {[12360] = 20, [12810] = 6, [12644] = 2}, abilityRowID = 9455}, -- Arcanite Reaper
                    {recipeID = 1252366, skillupLow = 320, skillupHigh = 340, outputItemID = 250617, reagentData = {[251290] = 20, [249726] = 10, [12644] = 2}, abilityRowID = 54829}, -- Stormcarver
                },
            },
            [2478] = { -- Two-Handed Maces
                recipes = {
                    {recipeID = 7408, skillupLow = 80, skillupHigh = 120, outputItemID = 6214, reagentData = {[2840] = 12, [2880] = 2, [2318] = 2}, abilityRowID = 4285}, -- Heavy Copper Maul
                    {recipeID = 3494, skillupLow = 155, skillupHigh = 180, outputItemID = 3851, reagentData = {[3575] = 8, [3466] = 2, [3486] = 1, [2842] = 4, [4234] = 2}, abilityRowID = 1987}, -- Solid Iron Maul
                    {recipeID = 9985, skillupLow = 155, skillupHigh = 185, outputItemID = 7956, reagentData = {[2841] = 8, [3466] = 1, [2319] = 1}, abilityRowID = 5339}, -- Bronze Warhammer
                    {recipeID = 3495, skillupLow = 170, skillupHigh = 195, outputItemID = 3852, reagentData = {[3575] = 10, [3577] = 4, [1705] = 2, [3466] = 2, [4234] = 2, [3486] = 2}, abilityRowID = 1988}, -- Golden Iron Destroyer
                    {recipeID = 1252357, skillupLow = 210, skillupHigh = 230, outputItemID = 250608, reagentData = {[3860] = 12, [3864] = 2, [7966] = 1, [4234] = 4}, abilityRowID = 54820}, -- Mithril Warhammer
                    {recipeID = 15292, skillupLow = 260, skillupHigh = 280, outputItemID = 11608, reagentData = {[11371] = 18, [7077] = 4}, abilityRowID = 8218}, -- Dark Iron Pulverizer
                    {recipeID = 1252362, skillupLow = 270, skillupHigh = 290, outputItemID = 250613, reagentData = {[12359] = 30, [251291] = 4, [7076] = 4, [249726] = 10, [12644] = 2}, abilityRowID = 54825}, -- Thorium Greatmace
                    {recipeID = 16967, skillupLow = 270, skillupHigh = 295, outputItemID = 12772, reagentData = {[12359] = 30, [3577] = 4, [6037] = 2, [12361] = 2, [8170] = 4}, abilityRowID = 9438}, -- Inlaid Thorium Hammer
                    {recipeID = 16973, skillupLow = 280, skillupHigh = 305, outputItemID = 12776, reagentData = {[12359] = 20, [12655] = 6, [12364] = 2, [12804] = 4, [8170] = 4}, abilityRowID = 9442}, -- Enchanted Battlehammer
                    {recipeID = 16988, skillupLow = 320, skillupHigh = 340, outputItemID = 12796, reagentData = {[12359] = 50, [12360] = 15, [12809] = 4, [12810] = 6, [7076] = 10}, abilityRowID = 9450}, -- Hammer of the Titans
                    {recipeID = 21161, skillupLow = 325, skillupHigh = 350, outputItemID = 17193, reagentData = {[17203] = 8, [11371] = 20, [12360] = 50, [7078] = 25, [11382] = 10, [17011] = 10, [17010] = 10}, abilityRowID = 11979}, -- Sulfuron Hammer
                },
            },
            [2479] = { -- Polearms
                recipes = {
                    {recipeID = 1252352, skillupLow = 125, skillupHigh = 155, outputItemID = 250603, reagentData = {[2841] = 8, [2880] = 4, [2319] = 1}, abilityRowID = 54815}, -- Bronze Dory
                    {recipeID = 1252354, skillupLow = 185, skillupHigh = 210, outputItemID = 250605, reagentData = {[3859] = 10, [3466] = 2, [7069] = 1, [3486] = 4, [4234] = 1}, abilityRowID = 54817}, -- Steel Spear
                    {recipeID = 10011, skillupLow = 250, skillupHigh = 275, outputItemID = 7959, reagentData = {[3860] = 28, [7972] = 10, [6037] = 10, [7966] = 6, [4304] = 6}, abilityRowID = 5350}, -- Blight
                    {recipeID = 1252364, skillupLow = 280, skillupHigh = 305, outputItemID = 250615, reagentData = {[12359] = 20, [251291] = 6, [249726] = 10, [12803] = 4, [8170] = 4}, abilityRowID = 54827}, -- Thorium Poleaxe
                    {recipeID = 23639, skillupLow = 320, skillupHigh = 340, outputItemID = 19167, reagentData = {[17011] = 5, [17010] = 2, [12360] = 16, [11371] = 6}, abilityRowID = 12684}, -- Blackfury
                    {recipeID = 1252368, skillupLow = 320, skillupHigh = 340, outputItemID = 250619, reagentData = {[251290] = 15, [251291] = 8, [249726] = 10, [248820] = 4, [248822] = 1}, abilityRowID = 54831}, -- Legionite Glaive
                    {recipeID = 16987, skillupLow = 325, skillupHigh = 350, outputItemID = 12802, reagentData = {[12655] = 20, [12804] = 20, [12364] = 2, [12800] = 2, [12644] = 2}, abilityRowID = 9449}, -- Darkspear
                },
            },
            [2480] = { -- Two-Handed Swords
                recipes = {
                    {recipeID = 9983, skillupLow = 65, skillupHigh = 105, outputItemID = 7955, reagentData = {[2840] = 10, [2880] = 2, [3470] = 1, [2318] = 1}, abilityRowID = 5338}, -- Copper Claymore
                    {recipeID = 3292, skillupLow = 110, skillupHigh = 150, outputItemID = 3487, reagentData = {[2840] = 14, [2880] = 2, [818] = 2, [2319] = 2}, abilityRowID = 1849}, -- Heavy Copper Broadsword
                    {recipeID = 9986, skillupLow = 135, skillupHigh = 165, outputItemID = 7957, reagentData = {[2841] = 12, [3466] = 2, [2319] = 2}, abilityRowID = 5340}, -- Bronze Greatsword
                    {recipeID = 3496, skillupLow = 180, skillupHigh = 205, outputItemID = 3853, reagentData = {[3859] = 8, [3466] = 2, [3486] = 2, [1705] = 3, [4234] = 3}, abilityRowID = 1989}, -- Moonsteel Broadsword
                    {recipeID = 3497, skillupLow = 200, skillupHigh = 225, outputItemID = 3854, reagentData = {[3859] = 8, [3466] = 2, [3486] = 2, [1529] = 2, [3829] = 1, [4234] = 4}, abilityRowID = 1990}, -- Frost Tiger Blade
                    {recipeID = 1252359, skillupLow = 215, skillupHigh = 235, outputItemID = 250610, reagentData = {[3860] = 16, [3577] = 6, [7966] = 2, [4234] = 4}, abilityRowID = 54822}, -- Mithril Claymore
                    {recipeID = 10015, skillupLow = 260, skillupHigh = 285, outputItemID = 7960, reagentData = {[3860] = 30, [6037] = 16, [7910] = 6, [7081] = 4, [7966] = 8, [4304] = 6}, abilityRowID = 5352}, -- Truesilver Champion
                    {recipeID = 16960, skillupLow = 260, skillupHigh = 285, outputItemID = 12764, reagentData = {[12359] = 16, [12644] = 2, [8170] = 4}, abilityRowID = 9436}, -- Thorium Greatsword
                    {recipeID = 16985, skillupLow = 290, skillupHigh = 315, outputItemID = 12782, reagentData = {[12359] = 40, [12360] = 2, [12662] = 16, [12808] = 8, [12361] = 2, [12644] = 2, [8170] = 4}, abilityRowID = 9447}, -- Corruption
                    {recipeID = 16990, skillupLow = 320, skillupHigh = 340, outputItemID = 12790, reagentData = {[12360] = 15, [12800] = 8, [12811] = 1, [12799] = 4, [12810] = 8, [12644] = 2}, abilityRowID = 9451}, -- Arcanite Champion
                },
            },
            [2481] = { -- One-Handed Axes
                recipes = {
                    {recipeID = 2738, skillupLow = 60, skillupHigh = 100, outputItemID = 2845, reagentData = {[2840] = 6, [2880] = 1, [2589] = 2}, abilityRowID = 1651}, -- Copper Axe
                    {recipeID = 3294, skillupLow = 85, skillupHigh = 125, outputItemID = 3489, reagentData = {[2840] = 10, [2880] = 2, [2842] = 2, [3470] = 2, [2318] = 2}, abilityRowID = 1851}, -- Thick War Axe
                    {recipeID = 2741, skillupLow = 120, skillupHigh = 150, outputItemID = 2849, reagentData = {[2841] = 7, [2880] = 4, [2319] = 1}, abilityRowID = 1650}, -- Bronze Axe
                    {recipeID = 21913, skillupLow = 190, skillupHigh = 215, outputItemID = 17704, reagentData = {[3859] = 10, [3829] = 1, [7070] = 2, [7069] = 2, [4234] = 2}, abilityRowID = 12136}, -- Edge of Winter
                    {recipeID = 9993, skillupLow = 210, skillupHigh = 235, outputItemID = 7941, reagentData = {[3860] = 12, [3864] = 2, [7966] = 1, [4234] = 4}, abilityRowID = 5342}, -- Heavy Mithril Axe
                    {recipeID = 9995, skillupLow = 220, skillupHigh = 245, outputItemID = 7942, reagentData = {[3860] = 16, [7909] = 2, [7966] = 1, [4304] = 4}, abilityRowID = 5343}, -- Blue Glittering Axe
                    {recipeID = 16969, skillupLow = 275, skillupHigh = 300, outputItemID = 12773, reagentData = {[12359] = 20, [12799] = 2, [12644] = 2, [8170] = 4}, abilityRowID = 9439}, -- Ornate Thorium Handaxe
                    {recipeID = 16970, skillupLow = 275, skillupHigh = 300, outputItemID = 12774, reagentData = {[12359] = 30, [12655] = 4, [7910] = 4, [12361] = 4, [12644] = 2, [8170] = 4}, abilityRowID = 9440}, -- Dawn's Edge
                    {recipeID = 16980, skillupLow = 285, skillupHigh = 310, outputItemID = 12779, reagentData = {[12359] = 30, [12799] = 2, [12644] = 2, [8170] = 4}, abilityRowID = 9444}, -- Rune Edge
                    {recipeID = 16991, skillupLow = 295, skillupHigh = 315, outputItemID = 12798, reagentData = {[12359] = 40, [12360] = 12, [12808] = 10, [12364] = 8, [12644] = 2, [12810] = 4}, abilityRowID = 9452}, -- Annihilator
                    {recipeID = 20897, skillupLow = 320, skillupHigh = 340, outputItemID = 17016, reagentData = {[11371] = 18, [17011] = 12, [11382] = 2, [12810] = 2}, abilityRowID = 11866}, -- Dark Iron Destroyer
                },
            },
            [2482] = { -- Daggers
                recipes = {
                    {recipeID = 8880, skillupLow = 65, skillupHigh = 105, outputItemID = 7166, reagentData = {[2840] = 6, [2880] = 1, [3470] = 1, [2318] = 1}, abilityRowID = 4910}, -- Copper Dagger
                    {recipeID = 3491, skillupLow = 110, skillupHigh = 140, outputItemID = 3848, reagentData = {[2841] = 6, [2880] = 4, [3470] = 2, [818] = 1, [2319] = 1}, abilityRowID = 1984}, -- Big Bronze Knife
                    {recipeID = 6517, skillupLow = 115, skillupHigh = 145, outputItemID = 5540, reagentData = {[2841] = 6, [3466] = 1, [5498] = 2, [3478] = 2}, abilityRowID = 3972}, -- Pearl-handled Dagger
                    {recipeID = 3295, skillupLow = 130, skillupHigh = 160, outputItemID = 3490, reagentData = {[2841] = 4, [3466] = 1, [2459] = 1, [1210] = 2, [3478] = 2, [2319] = 2}, abilityRowID = 1852}, -- Deadly Bronze Poniard
                    {recipeID = 15972, skillupLow = 180, skillupHigh = 205, outputItemID = 12259, reagentData = {[3859] = 10, [3466] = 2, [1206] = 1, [7067] = 1, [4234] = 1}, abilityRowID = 8636}, -- Glinting Steel Dagger
                    {recipeID = 15973, skillupLow = 190, skillupHigh = 215, outputItemID = 12260, reagentData = {[3859] = 10, [3577] = 4, [7068] = 2, [4234] = 2}, abilityRowID = 8637}, -- Searing Golden Blade
                    {recipeID = 1252356, skillupLow = 200, skillupHigh = 220, outputItemID = 250607, reagentData = {[3860] = 8, [3466] = 2, [3486] = 2, [1705] = 4, [4234] = 2}, abilityRowID = 54819}, -- Mithril Shortsword
                    {recipeID = 1252360, skillupLow = 230, skillupHigh = 250, outputItemID = 250611, reagentData = {[3860] = 16, [1210] = 6, [3577] = 2, [7966] = 1}, abilityRowID = 54823}, -- Mithril Stiletto
                    {recipeID = 10013, skillupLow = 255, skillupHigh = 280, outputItemID = 7947, reagentData = {[3860] = 12, [6037] = 6, [7910] = 2, [7966] = 1, [4304] = 2}, abilityRowID = 5351}, -- Ebon Shiv
                    {recipeID = 1252365, skillupLow = 290, skillupHigh = 310, outputItemID = 250616, reagentData = {[12359] = 30, [7082] = 4, [249726] = 10, [8170] = 4}, abilityRowID = 54828}, -- Bold Dirk
                    {recipeID = 16995, skillupLow = 320, skillupHigh = 340, outputItemID = 12783, reagentData = {[12360] = 10, [12655] = 10, [12810] = 2, [7910] = 6, [12800] = 6, [12799] = 6, [12644] = 4}, abilityRowID = 9456}, -- Heartseeker
                    {recipeID = 23638, skillupLow = 320, skillupHigh = 340, outputItemID = 19166, reagentData = {[17011] = 3, [17010] = 6, [12360] = 12, [11382] = 1, [11371] = 4}, abilityRowID = 12683}, -- Black Amnesty
                },
            },
            [2483] = { -- Fist Weapons
                recipes = {
                    {recipeID = 1252351, skillupLow = 110, skillupHigh = 140, outputItemID = 250602, reagentData = {[2841] = 6, [2880] = 4, [3470] = 2, [1210] = 2, [2319] = 1}, abilityRowID = 54814}, -- Brass Knuckles
                    {recipeID = 1252353, skillupLow = 155, skillupHigh = 180, outputItemID = 250604, reagentData = {[3575] = 6, [3466] = 2, [3486] = 1, [2842] = 2, [4234] = 2}, abilityRowID = 54816}, -- Iron Fists
                    {recipeID = 1252358, skillupLow = 215, skillupHigh = 235, outputItemID = 250609, reagentData = {[3860] = 8, [1529] = 1, [7966] = 1, [4234] = 2}, abilityRowID = 54821}, -- Mithril Claws
                    {recipeID = 1252363, skillupLow = 270, skillupHigh = 290, outputItemID = 250614, reagentData = {[12359] = 20, [251291] = 8, [7082] = 4, [249726] = 10, [12644] = 1}, abilityRowID = 54826}, -- Thorium Cestus
                    {recipeID = 1252367, skillupLow = 320, skillupHigh = 340, outputItemID = 250618, reagentData = {[251290] = 10, [251291] = 10, [249726] = 10, [7910] = 4, [12361] = 4}, abilityRowID = 54830}, -- Bagh Nakh
                    {recipeID = 16986, skillupLow = 325, skillupHigh = 350, outputItemID = 12795, reagentData = {[12655] = 10, [12360] = 10, [12662] = 8, [7910] = 10, [12644] = 2}, abilityRowID = 9448}, -- Blood Talon
                },
            },
            [2484] = { -- One-Handed Maces
                recipes = {
                    {recipeID = 2737, skillupLow = 55, skillupHigh = 95, outputItemID = 2844, reagentData = {[2840] = 6, [2880] = 1, [2589] = 2}, abilityRowID = 1646}, -- Copper Mace
                    {recipeID = 2740, skillupLow = 115, skillupHigh = 145, outputItemID = 2848, reagentData = {[2841] = 6, [2880] = 4, [2319] = 1}, abilityRowID = 1649}, -- Bronze Mace
                    {recipeID = 3296, skillupLow = 135, skillupHigh = 165, outputItemID = 3491, reagentData = {[2841] = 8, [3466] = 1, [1206] = 1, [1210] = 1, [3478] = 2, [2319] = 2}, abilityRowID = 1853}, -- Heavy Bronze Mace
                    {recipeID = 6518, skillupLow = 145, skillupHigh = 175, outputItemID = 5541, reagentData = {[2841] = 10, [3466] = 1, [5500] = 1, [3478] = 2, [2319] = 2}, abilityRowID = 3971}, -- Iridescent Hammer
                    {recipeID = 3297, skillupLow = 150, skillupHigh = 180, outputItemID = 3492, reagentData = {[3575] = 6, [3466] = 2, [3391] = 1, [1705] = 2, [3478] = 2, [2319] = 2}, abilityRowID = 1854}, -- Mighty Iron Hammer
                    {recipeID = 1252355, skillupLow = 190, skillupHigh = 215, outputItemID = 250606, reagentData = {[3575] = 14, [3466] = 2, [3486] = 2, [3864] = 4, [4234] = 2}, abilityRowID = 54818}, -- Iron Morningstar
                    {recipeID = 10001, skillupLow = 230, skillupHigh = 255, outputItemID = 7945, reagentData = {[3860] = 16, [7971] = 1, [1210] = 4, [7966] = 1, [4304] = 2}, abilityRowID = 5345}, -- Big Black Mace
                    {recipeID = 10003, skillupLow = 235, skillupHigh = 260, outputItemID = 7954, reagentData = {[3860] = 24, [7075] = 4, [6037] = 6, [3864] = 5, [1529] = 5, [7966] = 4, [4304] = 4}, abilityRowID = 5346}, -- The Shatterer
                    {recipeID = 10009, skillupLow = 245, skillupHigh = 270, outputItemID = 7946, reagentData = {[3860] = 18, [7075] = 2, [7966] = 1, [4304] = 4}, abilityRowID = 5349}, -- Runed Mithril Hammer
                    {recipeID = 16983, skillupLow = 285, skillupHigh = 310, outputItemID = 12781, reagentData = {[12655] = 6, [12360] = 2, [12804] = 4, [12799] = 2, [12361] = 2, [12364] = 1}, abilityRowID = 9445}, -- Serenity
                    {recipeID = 16984, skillupLow = 290, skillupHigh = 315, outputItemID = 12792, reagentData = {[12359] = 30, [7077] = 4, [7910] = 4, [8170] = 4}, abilityRowID = 9446}, -- Volcanic Hammer
                    {recipeID = 23650, skillupLow = 295, skillupHigh = 315, outputItemID = 19170, reagentData = {[17011] = 4, [17010] = 7, [12360] = 12, [11371] = 8, [12800] = 4}, abilityRowID = 12685}, -- Ebon Hand
                    {recipeID = 1306535, skillupLow = 310, skillupHigh = 325, outputItemID = 279261, reagentData = {[274030] = 2, [251290] = 1, [251291] = 16}, abilityRowID = 58892}, -- Greenhammer
                    {recipeID = 16993, skillupLow = 320, skillupHigh = 340, outputItemID = 12794, reagentData = {[12655] = 20, [12364] = 8, [12799] = 8, [7076] = 6, [12810] = 4}, abilityRowID = 9454}, -- Masterwork Stormhammer
                    {recipeID = 27830, skillupLow = 320, skillupHigh = 340, outputItemID = 22384, reagentData = {[12360] = 15, [11371] = 10, [12808] = 20, [20520] = 20, [15417] = 10, [12753] = 2}, abilityRowID = 13842}, -- Persuader
                },
            },
            [2485] = { -- One-Handed Swords
                recipes = {
                    {recipeID = 2739, skillupLow = 65, skillupHigh = 105, outputItemID = 2847, reagentData = {[2840] = 6, [2880] = 1, [2589] = 2}, abilityRowID = 1652}, -- Copper Shortsword
                    {recipeID = 2742, skillupLow = 125, skillupHigh = 155, outputItemID = 2850, reagentData = {[2841] = 5, [2880] = 4, [2319] = 2}, abilityRowID = 1653}, -- Bronze Shortsword
                    {recipeID = 3492, skillupLow = 160, skillupHigh = 185, outputItemID = 3849, reagentData = {[3575] = 6, [3466] = 2, [3486] = 1, [1705] = 2, [4234] = 3}, abilityRowID = 1985}, -- Hardened Iron Shortsword
                    {recipeID = 3493, skillupLow = 175, skillupHigh = 200, outputItemID = 3850, reagentData = {[3575] = 8, [3466] = 2, [3486] = 2, [1529] = 2, [4234] = 3}, abilityRowID = 1986}, -- Jade Serpentblade
                    {recipeID = 9997, skillupLow = 225, skillupHigh = 250, outputItemID = 7943, reagentData = {[3860] = 14, [6037] = 4, [7966] = 1, [4304] = 2}, abilityRowID = 5344}, -- Wicked Mithril Blade
                    {recipeID = 10005, skillupLow = 240, skillupHigh = 265, outputItemID = 7944, reagentData = {[3860] = 14, [7909] = 1, [1705] = 2, [1206] = 2, [7966] = 1, [4338] = 2}, abilityRowID = 5347}, -- Dazzling Mithril Rapier
                    {recipeID = 10007, skillupLow = 245, skillupHigh = 270, outputItemID = 7961, reagentData = {[3860] = 28, [7081] = 6, [6037] = 8, [3823] = 2, [7909] = 6, [7966] = 4, [4304] = 2}, abilityRowID = 5348}, -- Phantom Blade
                    {recipeID = 16978, skillupLow = 280, skillupHigh = 305, outputItemID = 12777, reagentData = {[12655] = 10, [7078] = 4, [7077] = 4, [12800] = 2, [12644] = 2}, abilityRowID = 9443}, -- Blazing Rapier
                    {recipeID = 23652, skillupLow = 295, skillupHigh = 315, outputItemID = 19168, reagentData = {[17011] = 6, [17010] = 6, [12360] = 10, [11371] = 6, [12809] = 12}, abilityRowID = 12686}, -- Blackguard
                    {recipeID = 1306533, skillupLow = 310, skillupHigh = 325, outputItemID = 279259, reagentData = {[274030] = 2, [251290] = 1, [251291] = 14}, abilityRowID = 58890}, -- Ironwood Blade
                    {recipeID = 16992, skillupLow = 320, skillupHigh = 340, outputItemID = 12797, reagentData = {[12360] = 18, [12361] = 8, [12800] = 8, [7080] = 4, [12644] = 2, [12810] = 4}, abilityRowID = 9453}, -- Frostguard
                    {recipeID = 20890, skillupLow = 320, skillupHigh = 340, outputItemID = 17015, reagentData = {[11371] = 16, [17010] = 12, [11382] = 2, [12810] = 2}, abilityRowID = 11867}, -- Dark Iron Reaver
                    {recipeID = 27832, skillupLow = 320, skillupHigh = 340, outputItemID = 22383, reagentData = {[12360] = 12, [20725] = 2, [13512] = 2, [12810] = 4}, abilityRowID = 13844}, -- Sageblade
                },
            },
            [2486] = { -- Shields
                recipes = {
                    {recipeID = 1306536, skillupLow = 310, skillupHigh = 325, outputItemID = 279262, reagentData = {[274030] = 2, [251290] = 1, [251291] = 10}, abilityRowID = 58893}, -- Evergreen Shield
                    {recipeID = 27586, skillupLow = 320, skillupHigh = 340, outputItemID = 22198, reagentData = {[22203] = 8, [22202] = 24, [12655] = 8, [7076] = 4}, abilityRowID = 13805}, -- Jagged Obsidian Shield
                },
            },
            [2487] = { -- Miscellaneous
                recipes = {
                    {recipeID = 19666, skillupLow = 75, skillupHigh = 95, outputItemID = 15869, outputMin = 2, outputMax = 2, reagentData = {[2842] = 1, [3470] = 1}, abilityRowID = 11183}, -- Silver Skeleton Key
                    {recipeID = 19667, skillupLow = 125, skillupHigh = 145, outputItemID = 15870, outputMin = 2, outputMax = 2, reagentData = {[3577] = 1, [3486] = 1}, abilityRowID = 11184}, -- Golden Skeleton Key
                    {recipeID = 7221, skillupLow = 155, skillupHigh = 185, outputItemID = 6042, reagentData = {[3575] = 6, [3478] = 4}, abilityRowID = 4207}, -- Iron Shield Spike
                    {recipeID = 7222, skillupLow = 165, skillupHigh = 190, outputItemID = 6043, reagentData = {[3575] = 4, [3478] = 2, [1705] = 1}, abilityRowID = 4208}, -- Iron Counterweight
                    {recipeID = 19668, skillupLow = 175, skillupHigh = 195, outputItemID = 15871, outputMin = 2, outputMax = 2, reagentData = {[6037] = 1, [7966] = 1}, abilityRowID = 11185}, -- Truesilver Skeleton Key
                    {recipeID = 7224, skillupLow = 190, skillupHigh = 215, outputItemID = 6041, reagentData = {[3859] = 8, [3486] = 2, [4234] = 4}, abilityRowID = 4205}, -- Steel Weapon Chain
                    {recipeID = 9939, skillupLow = 210, skillupHigh = 230, outputItemID = 7967, reagentData = {[3860] = 4, [6037] = 2, [7966] = 4}, abilityRowID = 5321}, -- Mithril Shield Spike
                    {recipeID = 9964, skillupLow = 230, skillupHigh = 250, outputItemID = 7969, reagentData = {[3860] = 4, [7966] = 3}, abilityRowID = 5330}, -- Mithril Spurs
                    {recipeID = 19669, skillupLow = 250, skillupHigh = 260, outputItemID = 15872, outputMin = 2, outputMax = 2, reagentData = {[12360] = 1, [12644] = 1}, abilityRowID = 11186}, -- Arcanite Skeleton Key
                    {recipeID = 16651, skillupLow = 270, skillupHigh = 290, outputItemID = 12645, reagentData = {[12359] = 4, [12644] = 4, [7076] = 2}, abilityRowID = 9168}, -- Thorium Shield Spike
                },
            },
            [2488] = { -- Inert Enchanting Rods
                recipes = {
                    {recipeID = 1245287, skillupLow = 10, skillupHigh = 15, outputItemID = 6217, reagentData = {[2840] = 1}, abilityRowID = 54212}, -- Copper Rod
                    {recipeID = 7818, skillupLow = 80, skillupHigh = 85, outputItemID = 6338, reagentData = {[2842] = 1, [3470] = 2}, abilityRowID = 4390}, -- Silver Rod
                    {recipeID = 14379, skillupLow = 130, skillupHigh = 135, outputItemID = 11128, reagentData = {[3577] = 1, [3478] = 2}, abilityRowID = 7836}, -- Golden Rod
                    {recipeID = 14380, skillupLow = 180, skillupHigh = 185, outputItemID = 11144, reagentData = {[6037] = 1, [3486] = 1}, abilityRowID = 7837}, -- Truesilver Rod
                    {recipeID = 20201, skillupLow = 250, skillupHigh = 260, outputItemID = 16206, reagentData = {[12360] = 3, [12644] = 1}, abilityRowID = 11480}, -- Arcanite Rod
                },
            },
            [2489] = { -- Camping
                recipes = {
                    {recipeID = 1230171, skillupLow = 20, skillupHigh = 25, outputItemID = 279944, reagentData = {[2835] = 1, [2840] = 1}, abilityRowID = 52645}, -- Sharpening Wheel
                    {recipeID = 1263041, skillupLow = 140, skillupHigh = 145, outputItemID = 279988, reagentData = {[2841] = 5, [3478] = 2, [2319] = 2}, abilityRowID = 57020}, -- Anvil
                    {recipeID = 1263073, skillupLow = 300, skillupHigh = 300, outputItemID = 279955, reagentData = {[273127] = 1, [12359] = 5, [8170] = 2}, abilityRowID = 57032}, -- Master Forge
                },
            },
            [2770] = { -- Thrown
                recipes = {
                    {recipeID = 1317962, skillupLow = 115, skillupHigh = 120, outputItemID = 285279, reagentData = {[2841] = 18, [2842] = 2, [818] = 1}, abilityRowID = 59489}, -- Cracked Blacksmith Hammer
                    {recipeID = 1317963, skillupLow = 200, skillupHigh = 205, outputItemID = 285280, reagentData = {[3860] = 10, [3577] = 2, [7910] = 1}, abilityRowID = 59490}, -- Mithril Blacksmith Hammer
                    {recipeID = 1317964, skillupLow = 275, skillupHigh = 280, outputItemID = 285281, reagentData = {[11371] = 4, [12360] = 1, [12361] = 1}, abilityRowID = 59491}, -- Arcanite Blacksmith Hammer
                },
            },
        },
    },
    [165] = { -- Leatherworking
        skillLineID = 2945,
        categories = {
            [2550] = { -- Reagents
                recipes = {
                    {recipeID = 2881, skillupLow = 20, skillupHigh = 40, outputItemID = 2318, reagentData = {[2934] = 3}, abilityRowID = 1708}, -- Light Leather
                    {recipeID = 3816, skillupLow = 50, skillupHigh = 70, outputItemID = 4231, reagentData = {[783] = 1, [4289] = 1}, abilityRowID = 2195}, -- Cured Light Hide
                    {recipeID = 20648, skillupLow = 75, skillupHigh = 85, outputItemID = 2319, reagentData = {[2318] = 4}, abilityRowID = 11756}, -- Medium Leather
                    {recipeID = 3817, skillupLow = 90, skillupHigh = 105, outputItemID = 4233, reagentData = {[4232] = 1, [4289] = 1}, abilityRowID = 2196}, -- Cured Medium Hide
                    {recipeID = 20649, skillupLow = 125, skillupHigh = 135, outputItemID = 4234, reagentData = {[2319] = 5}, abilityRowID = 11757}, -- Heavy Leather
                    {recipeID = 3818, skillupLow = 135, skillupHigh = 145, outputItemID = 4236, reagentData = {[4235] = 1, [4289] = 3}, abilityRowID = 2197}, -- Cured Heavy Hide
                    {recipeID = 10482, skillupLow = 175, skillupHigh = 175, outputItemID = 8172, reagentData = {[8169] = 1, [8150] = 1}, abilityRowID = 5666}, -- Cured Thick Hide
                    {recipeID = 20650, skillupLow = 175, skillupHigh = 180, outputItemID = 4304, reagentData = {[4234] = 6}, abilityRowID = 11758}, -- Thick Leather
                    {recipeID = 22331, skillupLow = 225, skillupHigh = 225, outputItemID = 8170, reagentData = {[4304] = 6}, abilityRowID = 12196}, -- Rugged Leather
                    {recipeID = 19047, skillupLow = 225, skillupHigh = 235, outputItemID = 15407, outputMin = 2, outputMax = 2, reagentData = {[8171] = 1, [15409] = 1}, abilityRowID = 10756}, -- Cured Rugged Hide
                },
            },
            [2551] = { -- Bags
                recipes = {
                    {recipeID = 1302604, skillupLow = 40, skillupHigh = 50, outputItemID = 277715, reagentData = {[2318] = 8, [4231] = 1, [2320] = 3}, abilityRowID = 58812}, -- Light Leather Reagent Bag
                    {recipeID = 5244, skillupLow = 65, skillupHigh = 95, outputItemID = 5081, reagentData = {[5082] = 3, [2318] = 4, [2320] = 1}, abilityRowID = 3343}, -- Kodo Hide Bag
                },
            },
            [2552] = { -- Cloaks
                recipes = {
                    {recipeID = 9058, skillupLow = 40, skillupHigh = 70, outputItemID = 7276, reagentData = {[2318] = 2, [2320] = 1}, abilityRowID = 4987}, -- Handstitched Leather Cloak
                    {recipeID = 2159, skillupLow = 70, skillupHigh = 100, outputItemID = 2308, reagentData = {[2318] = 10, [2321] = 2}, abilityRowID = 1360}, -- Fine Leather Cloak
                    {recipeID = 2162, skillupLow = 70, skillupHigh = 100, outputItemID = 2310, reagentData = {[2318] = 5, [2320] = 2}, abilityRowID = 1364}, -- Embossed Leather Cloak
                    {recipeID = 7953, skillupLow = 95, skillupHigh = 125, outputItemID = 6466, reagentData = {[6470] = 8, [4231] = 1, [2321] = 1}, abilityRowID = 4420}, -- Deviate Scale Cloak
                    {recipeID = 9070, skillupLow = 100, skillupHigh = 125, outputItemID = 7283, reagentData = {[7286] = 12, [2319] = 4, [2321] = 1}, abilityRowID = 4994}, -- Black Whelp Cloak
                    {recipeID = 2168, skillupLow = 110, skillupHigh = 135, outputItemID = 2316, reagentData = {[2319] = 8, [2321] = 1, [4340] = 1}, abilityRowID = 1370}, -- Dark Leather Cloak
                    {recipeID = 3760, skillupLow = 145, skillupHigh = 165, outputItemID = 3719, reagentData = {[4234] = 5, [2321] = 2}, abilityRowID = 2168}, -- Hillman's Cloak
                    {recipeID = 9198, skillupLow = 175, skillupHigh = 195, outputItemID = 7377, reagentData = {[4234] = 6, [7067] = 2, [7070] = 2, [2321] = 2}, abilityRowID = 5052}, -- Frost Leather Cloak
                    {recipeID = 7153, skillupLow = 180, skillupHigh = 200, outputItemID = 5965, reagentData = {[4234] = 14, [4305] = 2, [4291] = 2}, abilityRowID = 4164}, -- Guardian Cloak
                    {recipeID = 10550, skillupLow = 225, skillupHigh = 245, outputItemID = 8195, reagentData = {[4304] = 12, [4291] = 4}, abilityRowID = 5686}, -- Nightscape Cloak
                    {recipeID = 10562, skillupLow = 235, skillupHigh = 255, outputItemID = 8216, reagentData = {[4304] = 14, [8152] = 4, [8343] = 2}, abilityRowID = 5693}, -- Big Voodoo Cloak
                    {recipeID = 10574, skillupLow = 245, skillupHigh = 265, outputItemID = 8215, reagentData = {[4304] = 16, [8153] = 2, [8172] = 2}, abilityRowID = 5699}, -- Wild Leather Cloak
                    {recipeID = 19093, skillupLow = 320, skillupHigh = 340, outputItemID = 15138, reagentData = {[15410] = 1, [14044] = 1, [14341] = 1}, abilityRowID = 10800}, -- Onyxia Scale Cloak
                    {recipeID = 22926, skillupLow = 320, skillupHigh = 340, outputItemID = 18509, reagentData = {[8170] = 30, [12607] = 12, [15416] = 30, [15414] = 30, [15407] = 5, [14341] = 8}, abilityRowID = 12354}, -- Chromatic Cloak
                    {recipeID = 22927, skillupLow = 320, skillupHigh = 340, outputItemID = 18510, reagentData = {[8170] = 30, [12803] = 12, [7080] = 10, [18512] = 8, [15407] = 3, [14341] = 8}, abilityRowID = 12355}, -- Hide of the Wild
                    {recipeID = 22928, skillupLow = 320, skillupHigh = 340, outputItemID = 18511, reagentData = {[8170] = 30, [7082] = 12, [12753] = 4, [12809] = 8, [15407] = 4, [14341] = 8}, abilityRowID = 12356}, -- Shifting Cloak
                },
            },
            [2553] = { -- Leather Helmets
                recipes = {
                    {recipeID = 1255104, skillupLow = 125, skillupHigh = 150, outputItemID = 252507, reagentData = {[2319] = 8, [4233] = 2, [249427] = 4, [2321] = 2, [5498] = 4}, abilityRowID = 55165}, -- Wisdom's Leather Hood
                    {recipeID = 1255105, skillupLow = 125, skillupHigh = 150, outputItemID = 252506, reagentData = {[2319] = 8, [4233] = 2, [249427] = 4, [2321] = 2, [249409] = 4}, abilityRowID = 55166}, -- Stormrider's Leather Hood
                    {recipeID = 1255106, skillupLow = 125, skillupHigh = 150, outputItemID = 252448, reagentData = {[2319] = 8, [4233] = 2, [249427] = 4, [2321] = 2, [249410] = 4}, abilityRowID = 55167}, -- Totemic Leather Hood
                    {recipeID = 1255107, skillupLow = 125, skillupHigh = 150, outputItemID = 252447, reagentData = {[2319] = 8, [4233] = 2, [249427] = 4, [2321] = 2, [2458] = 4}, abilityRowID = 55168}, -- Defender's Leather Hood
                    {recipeID = 1255108, skillupLow = 125, skillupHigh = 150, outputItemID = 252505, reagentData = {[2319] = 8, [4233] = 2, [249427] = 4, [2321] = 2, [6470] = 4}, abilityRowID = 55169}, -- Trapper's Leather Hood
                    {recipeID = 1255109, skillupLow = 125, skillupHigh = 150, outputItemID = 252504, reagentData = {[2319] = 8, [4233] = 2, [249427] = 4, [2321] = 2, [1210] = 4}, abilityRowID = 55170}, -- Brawler's Leather Hood
                    {recipeID = 1255088, skillupLow = 130, skillupHigh = 130, outputItemID = 252515, reagentData = {[2319] = 12, [4233] = 2, [5498] = 3}, abilityRowID = 55149}, -- Wisdom's Leather Helm
                    {recipeID = 1255089, skillupLow = 130, skillupHigh = 130, outputItemID = 252514, reagentData = {[2319] = 12, [4233] = 2, [249409] = 3}, abilityRowID = 55150}, -- Stormrider's Leather Helm
                    {recipeID = 1255090, skillupLow = 130, skillupHigh = 130, outputItemID = 252456, reagentData = {[2319] = 12, [4233] = 2, [249410] = 3}, abilityRowID = 55151}, -- Totemic Leather Helm
                    {recipeID = 1255091, skillupLow = 130, skillupHigh = 130, outputItemID = 252455, reagentData = {[2319] = 12, [4233] = 2, [2458] = 3}, abilityRowID = 55152}, -- Defender's Leather Helm
                    {recipeID = 1255092, skillupLow = 130, skillupHigh = 130, outputItemID = 252513, reagentData = {[2319] = 12, [4233] = 2, [6470] = 3}, abilityRowID = 55153}, -- Trapper's Leather Helm
                    {recipeID = 1255093, skillupLow = 130, skillupHigh = 130, outputItemID = 252512, reagentData = {[2319] = 12, [4233] = 2, [1210] = 3}, abilityRowID = 55154}, -- Brawler's Leather Helm
                    {recipeID = 1301528, skillupLow = 185, skillupHigh = 190, outputItemID = 277042, reagentData = {[4234] = 15, [4236] = 3, [8343] = 1, [2324] = 8}, abilityRowID = 58743}, -- Cloudy Gustwoven Hood
                    {recipeID = 1301530, skillupLow = 185, skillupHigh = 190, outputItemID = 277044, reagentData = {[4234] = 15, [4236] = 3, [8343] = 1, [2324] = 8}, abilityRowID = 58745}, -- Cloudy Windraveled Cover
                    {recipeID = 1301536, skillupLow = 185, skillupHigh = 190, outputItemID = 277050, reagentData = {[4234] = 15, [4236] = 3, [8343] = 1, [6260] = 4}, abilityRowID = 58747}, -- Azure Gustwoven Hood
                    {recipeID = 1301538, skillupLow = 185, skillupHigh = 190, outputItemID = 277052, reagentData = {[4234] = 15, [4236] = 3, [8343] = 1, [6260] = 4}, abilityRowID = 58749}, -- Azure Windraveled Cover
                    {recipeID = 10490, skillupLow = 195, skillupHigh = 215, outputItemID = 8174, reagentData = {[4234] = 12, [4236] = 2, [4291] = 2}, abilityRowID = 5668}, -- Comfortable Leather Hat
                    {recipeID = 10507, skillupLow = 200, skillupHigh = 220, outputItemID = 8176, reagentData = {[4304] = 5, [4291] = 2}, abilityRowID = 5670}, -- Nightscape Headband
                    {recipeID = 10531, skillupLow = 215, skillupHigh = 235, outputItemID = 8201, reagentData = {[4304] = 8, [8151] = 6, [8343] = 1}, abilityRowID = 5678}, -- Big Voodoo Mask
                    {recipeID = 10546, skillupLow = 220, skillupHigh = 240, outputItemID = 8214, reagentData = {[4304] = 10, [8153] = 2, [8172] = 1}, abilityRowID = 5682}, -- Wild Leather Helmet
                    {recipeID = 10621, skillupLow = 220, skillupHigh = 240, outputItemID = 8345, reagentData = {[4304] = 18, [8368] = 2, [8146] = 8, [8343] = 4, [8172] = 2}, abilityRowID = 5684}, -- Wolfshead Helm
                    {recipeID = 10632, skillupLow = 245, skillupHigh = 265, outputItemID = 8348, reagentData = {[4304] = 40, [7077] = 8, [7075] = 4, [8172] = 2, [8343] = 4}, abilityRowID = 5700}, -- Helm of Fire
                    {recipeID = 19071, skillupLow = 275, skillupHigh = 295, outputItemID = 15086, reagentData = {[8170] = 12, [2325] = 1, [14341] = 1}, abilityRowID = 10777}, -- Wicked Leather Headband
                    {recipeID = 19082, skillupLow = 285, skillupHigh = 305, outputItemID = 15094, reagentData = {[8170] = 14, [14047] = 10, [14341] = 1}, abilityRowID = 10791}, -- Runic Leather Headband
                    {recipeID = 1255025, skillupLow = 285, skillupHigh = 305, outputItemID = 252555, reagentData = {[8170] = 14, [14341] = 1, [6261] = 1}, abilityRowID = 55086}, -- Tooled Leather Crown
                    {recipeID = 1255017, skillupLow = 300, skillupHigh = 320, outputItemID = 252482, reagentData = {[8170] = 16, [14341] = 1, [6260] = 4}, abilityRowID = 55078}, -- Blue Suede Hat
                    {recipeID = 1306527, skillupLow = 310, skillupHigh = 325, outputItemID = 279253, reagentData = {[274030] = 3, [248824] = 2, [248825] = 22}, abilityRowID = 58884}, -- Outlaw's Collar
                    {recipeID = 20854, skillupLow = 320, skillupHigh = 340, outputItemID = 16983, reagentData = {[17012] = 15, [17010] = 3, [17011] = 6, [14341] = 2}, abilityRowID = 11859}, -- Molten Helm
                    {recipeID = 28472, skillupLow = 320, skillupHigh = 340, outputItemID = 22759, reagentData = {[12810] = 12, [19726] = 2, [12803] = 2, [15407] = 2}, abilityRowID = 13949}, -- Bramblewood Helm
                    {recipeID = 1255013, skillupLow = 320, skillupHigh = 340, outputItemID = 252485, reagentData = {[8170] = 20, [15419] = 20, [14341] = 4, [15407] = 2, [249429] = 10, [248825] = 20}, abilityRowID = 55074}, -- Warbear Helm
                    {recipeID = 1255016, skillupLow = 320, skillupHigh = 340, outputItemID = 252561, reagentData = {[8170] = 20, [12803] = 20, [7080] = 20, [249429] = 10, [15407] = 4, [14341] = 10, [248825] = 20}, abilityRowID = 55077}, -- Living Crown
                },
            },
            [2554] = { -- Leather Pauldrons
                recipes = {
                    {recipeID = 3768, skillupLow = 130, skillupHigh = 155, outputItemID = 4251, reagentData = {[4233] = 1, [2319] = 4, [2321] = 1}, abilityRowID = 2177}, -- Hillman's Shoulders
                    {recipeID = 9147, skillupLow = 135, skillupHigh = 160, outputItemID = 7352, reagentData = {[2319] = 6, [7067] = 1, [2321] = 2}, abilityRowID = 5028}, -- Earthen Leather Shoulders
                    {recipeID = 3769, skillupLow = 140, skillupHigh = 165, outputItemID = 4252, reagentData = {[2319] = 12, [3390] = 1, [4340] = 1, [2321] = 2}, abilityRowID = 2178}, -- Dark Leather Shoulders
                    {recipeID = 7151, skillupLow = 170, skillupHigh = 190, outputItemID = 5964, reagentData = {[4234] = 8, [4236] = 1, [2321] = 2}, abilityRowID = 4163}, -- Barbaric Shoulders
                    {recipeID = 1301529, skillupLow = 185, skillupHigh = 190, outputItemID = 277043, reagentData = {[4234] = 12, [4236] = 2, [8343] = 1, [2324] = 6}, abilityRowID = 58744}, -- Cloudy Gustwoven Spaulders
                    {recipeID = 1301531, skillupLow = 185, skillupHigh = 190, outputItemID = 277045, reagentData = {[4234] = 12, [4236] = 2, [8343] = 1, [2324] = 6}, abilityRowID = 58746}, -- Cloudy Windraveled Drapes
                    {recipeID = 1301537, skillupLow = 185, skillupHigh = 190, outputItemID = 277051, reagentData = {[4234] = 12, [4236] = 2, [8343] = 1, [6260] = 3}, abilityRowID = 58748}, -- Azure Gustwoven Spaulders
                    {recipeID = 1301539, skillupLow = 185, skillupHigh = 190, outputItemID = 277053, reagentData = {[4234] = 12, [4236] = 2, [8343] = 1, [6260] = 3}, abilityRowID = 58750}, -- Azure Windraveled Drapes
                    {recipeID = 10516, skillupLow = 205, skillupHigh = 225, outputItemID = 8192, reagentData = {[4304] = 8, [4338] = 6, [4291] = 3}, abilityRowID = 5673}, -- Nightscape Shoulders
                    {recipeID = 10529, skillupLow = 215, skillupHigh = 235, outputItemID = 8210, reagentData = {[4304] = 10, [8153] = 1, [8172] = 1}, abilityRowID = 5677}, -- Wild Leather Shoulders
                    {recipeID = 1255055, skillupLow = 230, skillupHigh = 250, outputItemID = 252538, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [5500] = 3, [249427] = 2}, abilityRowID = 55116}, -- Mender's Leather Shoulder
                    {recipeID = 1255056, skillupLow = 230, skillupHigh = 250, outputItemID = 252537, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [7070] = 3, [249427] = 2}, abilityRowID = 55117}, -- Skycaller's Leather Shoulder
                    {recipeID = 1255057, skillupLow = 230, skillupHigh = 250, outputItemID = 252536, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [7067] = 3, [249427] = 2}, abilityRowID = 55118}, -- Warden's Leather Shoulder
                    {recipeID = 1255058, skillupLow = 230, skillupHigh = 250, outputItemID = 252535, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [3182] = 3, [249427] = 2}, abilityRowID = 55119}, -- Skulker's Leather Shoulder
                    {recipeID = 1255059, skillupLow = 230, skillupHigh = 250, outputItemID = 252534, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [1529] = 3, [249427] = 2}, abilityRowID = 55120}, -- Prowler's Leather Shoulder
                    {recipeID = 19061, skillupLow = 265, skillupHigh = 285, outputItemID = 15061, reagentData = {[8170] = 12, [12803] = 4, [14341] = 1}, abilityRowID = 10768}, -- Living Shoulders
                    {recipeID = 19062, skillupLow = 265, skillupHigh = 285, outputItemID = 15067, reagentData = {[8170] = 24, [15420] = 80, [1529] = 2, [14341] = 1}, abilityRowID = 10769}, -- Ironfeather Shoulders
                    {recipeID = 1255026, skillupLow = 280, skillupHigh = 300, outputItemID = 252554, reagentData = {[8170] = 10, [14341] = 1, [6260] = 2}, abilityRowID = 55087}, -- Blue Suede Shoulder
                    {recipeID = 19090, skillupLow = 290, skillupHigh = 310, outputItemID = 15058, reagentData = {[8170] = 12, [7080] = 3, [7082] = 3, [12810] = 2, [14341] = 1}, abilityRowID = 10796}, -- Stormshroud Shoulders
                    {recipeID = 1255023, skillupLow = 290, skillupHigh = 310, outputItemID = 252556, reagentData = {[8170] = 12, [14341] = 1, [2325] = 1, [15407] = 1}, abilityRowID = 55084}, -- Wicked Leather Shoulder
                    {recipeID = 1255020, skillupLow = 295, skillupHigh = 315, outputItemID = 252558, reagentData = {[8170] = 12, [14341] = 1, [6261] = 1, [15407] = 1}, abilityRowID = 55081}, -- Tooled Leather Epaulets
                    {recipeID = 19101, skillupLow = 300, skillupHigh = 320, outputItemID = 15055, reagentData = {[8170] = 10, [7078] = 1, [7076] = 1, [14341] = 2}, abilityRowID = 10806}, -- Volcanic Shoulders
                    {recipeID = 19103, skillupLow = 305, skillupHigh = 325, outputItemID = 15096, reagentData = {[8170] = 16, [12810] = 4, [14047] = 18, [15407] = 1, [14341] = 2}, abilityRowID = 10812}, -- Runic Leather Shoulders
                    {recipeID = 23706, skillupLow = 315, skillupHigh = 335, outputItemID = 19058, reagentData = {[12810] = 8, [12803] = 4, [12809] = 4, [15407] = 2, [14341] = 2}, abilityRowID = 12699}, -- Golden Mantle of the Dawn
                    {recipeID = 1292923, skillupLow = 320, skillupHigh = 330, outputItemID = 273886, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58351}, -- Grovekeeper Shoulderpads
                    {recipeID = 1292927, skillupLow = 320, skillupHigh = 330, outputItemID = 273890, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58355}, -- Grovekeeper Mantle
                    {recipeID = 1292931, skillupLow = 320, skillupHigh = 330, outputItemID = 273894, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58359}, -- Grovekeeper Pauldrons
                    {recipeID = 1292935, skillupLow = 320, skillupHigh = 330, outputItemID = 273898, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58363}, -- Grovekeeper Spaulders
                    {recipeID = 1292967, skillupLow = 320, skillupHigh = 330, outputItemID = 273930, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58371}, -- Grimstitch Spaulders
                    {recipeID = 24125, skillupLow = 320, skillupHigh = 340, outputItemID = 19689, reagentData = {[19768] = 25, [19726] = 2, [15407] = 3, [14341] = 3}, abilityRowID = 12820}, -- Blood Tiger Shoulders
                },
            },
            [2555] = { -- Leather Chestguards
                recipes = {
                    {recipeID = 1252982, skillupLow = 0, skillupHigh = 0, outputItemID = 251695, reagentData = {[251651] = 6, [8170] = 32, [7082] = 2}, abilityRowID = 54846}, -- Beastculler's Adaptive Vest
                    {recipeID = 1252985, skillupLow = 0, skillupHigh = 0, outputItemID = 251698, reagentData = {[251651] = 6, [8170] = 32, [7076] = 2}, abilityRowID = 54849}, -- Dinodestroyer's Adaptive Chestguard
                    {recipeID = 7126, skillupLow = 40, skillupHigh = 70, outputItemID = 5957, reagentData = {[2318] = 3, [2320] = 1}, abilityRowID = 4156}, -- Handstitched Leather Vest
                    {recipeID = 1301427, skillupLow = 65, skillupHigh = 70, outputItemID = 276998, reagentData = {[2318] = 7, [4231] = 1, [2320] = 2}, abilityRowID = 58719}, -- Cloudy Gustwoven Harness
                    {recipeID = 1301433, skillupLow = 65, skillupHigh = 70, outputItemID = 277004, reagentData = {[2318] = 7, [4231] = 1, [2320] = 2}, abilityRowID = 58725}, -- Cloudy Windraveled Jerkin
                    {recipeID = 1301451, skillupLow = 65, skillupHigh = 70, outputItemID = 277022, reagentData = {[2318] = 7, [4231] = 1, [2320] = 2}, abilityRowID = 58731}, -- Azure Gustwoven Harness
                    {recipeID = 1301457, skillupLow = 65, skillupHigh = 70, outputItemID = 277028, reagentData = {[2318] = 7, [4231] = 1, [2320] = 2}, abilityRowID = 58737}, -- Azure Windraveled Jerkin
                    {recipeID = 2160, skillupLow = 65, skillupHigh = 95, outputItemID = 2300, reagentData = {[2318] = 8, [2320] = 4}, abilityRowID = 1362}, -- Embossed Leather Vest
                    {recipeID = 2163, skillupLow = 70, skillupHigh = 100, outputItemID = 2311, reagentData = {[2318] = 8, [2320] = 2, [2324] = 1}, abilityRowID = 1365}, -- White Leather Jerkin
                    {recipeID = 1255131, skillupLow = 80, skillupHigh = 80, outputItemID = 252493, reagentData = {[2318] = 16, [4231] = 2, [5498] = 1}, abilityRowID = 55192}, -- Wisdom's Leather Armor
                    {recipeID = 1255132, skillupLow = 80, skillupHigh = 80, outputItemID = 252492, reagentData = {[2318] = 16, [4231] = 2, [249409] = 1}, abilityRowID = 55193}, -- Stormrider's Leather Armor
                    {recipeID = 1255133, skillupLow = 80, skillupHigh = 80, outputItemID = 252435, reagentData = {[2318] = 16, [4231] = 2, [249410] = 1}, abilityRowID = 55194}, -- Totemic Leather Armor
                    {recipeID = 1255134, skillupLow = 80, skillupHigh = 80, outputItemID = 252434, reagentData = {[2318] = 16, [4231] = 2, [2458] = 1}, abilityRowID = 55195}, -- Defender's Leather Armor
                    {recipeID = 1255135, skillupLow = 80, skillupHigh = 80, outputItemID = 252491, reagentData = {[2318] = 16, [4231] = 2, [6470] = 1}, abilityRowID = 55196}, -- Trapper's Leather Armor
                    {recipeID = 1255136, skillupLow = 80, skillupHigh = 80, outputItemID = 252490, reagentData = {[2318] = 16, [4231] = 2, [1210] = 1}, abilityRowID = 55197}, -- Brawler's Leather Armor
                    {recipeID = 3761, skillupLow = 90, skillupHigh = 120, outputItemID = 4243, reagentData = {[4231] = 3, [2318] = 6, [2320] = 4}, abilityRowID = 2170}, -- Fine Leather Tunic
                    {recipeID = 8322, skillupLow = 90, skillupHigh = 120, outputItemID = 6709, reagentData = {[2318] = 6, [4231] = 1, [2320] = 4, [5498] = 1}, abilityRowID = 4589}, -- Moonglow Vest
                    {recipeID = 2169, skillupLow = 100, skillupHigh = 125, outputItemID = 2317, reagentData = {[2319] = 6, [2321] = 1, [4340] = 1}, abilityRowID = 1371}, -- Dark Leather Tunic
                    {recipeID = 3762, skillupLow = 100, skillupHigh = 125, outputItemID = 4244, reagentData = {[4243] = 1, [4231] = 2, [2320] = 2}, abilityRowID = 2171}, -- Hillman's Leather Vest
                    {recipeID = 24940, skillupLow = 100, skillupHigh = 125, outputItemID = 20575, reagentData = {[2319] = 8, [7286] = 8, [4231] = 1, [2321] = 2}, abilityRowID = 13087}, -- Black Whelp Tunic
                    {recipeID = 6703, skillupLow = 100, skillupHigh = 130, outputItemID = 5781, reagentData = {[5784] = 12, [4231] = 1, [2318] = 8, [2321] = 1}, abilityRowID = 4028}, -- Murloc Scale Breastplate
                    {recipeID = 2166, skillupLow = 120, skillupHigh = 145, outputItemID = 2314, reagentData = {[2319] = 10, [4231] = 2, [2321] = 2}, abilityRowID = 1368}, -- Toughened Leather Armor
                    {recipeID = 1255097, skillupLow = 135, skillupHigh = 160, outputItemID = 252511, reagentData = {[2319] = 10, [4233] = 3, [249427] = 6, [2321] = 3, [5498] = 6}, abilityRowID = 55158}, -- Wisdom's Leather Tunic
                    {recipeID = 1255098, skillupLow = 135, skillupHigh = 160, outputItemID = 252510, reagentData = {[2319] = 10, [4233] = 3, [249427] = 6, [2321] = 3, [249409] = 6}, abilityRowID = 55159}, -- Stormrider's Leather Tunic
                    {recipeID = 1255099, skillupLow = 135, skillupHigh = 160, outputItemID = 252451, reagentData = {[2319] = 10, [4233] = 3, [249427] = 6, [2321] = 3, [249410] = 6}, abilityRowID = 55160}, -- Totemic Leather Tunic
                    {recipeID = 1255100, skillupLow = 135, skillupHigh = 160, outputItemID = 252450, reagentData = {[2319] = 10, [4233] = 3, [249427] = 6, [2321] = 3, [2458] = 6}, abilityRowID = 55161}, -- Defender's Leather Tunic
                    {recipeID = 1255101, skillupLow = 135, skillupHigh = 160, outputItemID = 252509, reagentData = {[2319] = 10, [4233] = 3, [249427] = 6, [2321] = 3, [6470] = 6}, abilityRowID = 55162}, -- Trapper's Leather Tunic
                    {recipeID = 1255102, skillupLow = 135, skillupHigh = 160, outputItemID = 252508, reagentData = {[2319] = 10, [4233] = 3, [249427] = 6, [2321] = 3, [1210] = 6}, abilityRowID = 55163}, -- Brawler's Leather Tunic
                    {recipeID = 3772, skillupLow = 150, skillupHigh = 170, outputItemID = 4255, reagentData = {[4234] = 9, [2605] = 2, [2321] = 4}, abilityRowID = 2181}, -- Green Leather Armor
                    {recipeID = 4096, skillupLow = 160, skillupHigh = 180, outputItemID = 4455, reagentData = {[4461] = 6, [4234] = 4, [2321] = 2}, abilityRowID = 2502}, -- Raptor Hide Harness
                    {recipeID = 6704, skillupLow = 165, skillupHigh = 185, outputItemID = 5782, reagentData = {[5785] = 12, [4236] = 1, [4234] = 10, [2321] = 3}, abilityRowID = 4029}, -- Thick Murloc Armor
                    {recipeID = 3773, skillupLow = 170, skillupHigh = 190, outputItemID = 4256, reagentData = {[4236] = 2, [4234] = 12, [3824] = 1, [2321] = 2}, abilityRowID = 2182}, -- Guardian Armor
                    {recipeID = 9196, skillupLow = 170, skillupHigh = 190, outputItemID = 7374, reagentData = {[4234] = 10, [3824] = 1, [2321] = 2}, abilityRowID = 5050}, -- Dusky Leather Armor
                    {recipeID = 9197, skillupLow = 170, skillupHigh = 190, outputItemID = 7375, reagentData = {[7392] = 4, [4234] = 10, [2321] = 2}, abilityRowID = 5051}, -- Green Whelp Armor
                    {recipeID = 6661, skillupLow = 185, skillupHigh = 205, outputItemID = 5739, reagentData = {[4234] = 14, [2321] = 2, [7071] = 1}, abilityRowID = 4010}, -- Barbaric Harness
                    {recipeID = 10499, skillupLow = 200, skillupHigh = 220, outputItemID = 8175, reagentData = {[4304] = 7, [4291] = 2}, abilityRowID = 5669}, -- Nightscape Tunic
                    {recipeID = 10520, skillupLow = 210, skillupHigh = 230, outputItemID = 8200, reagentData = {[4304] = 10, [8151] = 4, [8343] = 1}, abilityRowID = 5675}, -- Big Voodoo Robe
                    {recipeID = 10544, skillupLow = 220, skillupHigh = 240, outputItemID = 8211, reagentData = {[4304] = 12, [8153] = 2, [8172] = 1}, abilityRowID = 5681}, -- Wild Leather Vest
                    {recipeID = 10647, skillupLow = 245, skillupHigh = 265, outputItemID = 8349, reagentData = {[4304] = 40, [8168] = 40, [7971] = 2, [8172] = 4, [8343] = 4}, abilityRowID = 5701}, -- Feathered Breastplate
                    {recipeID = 19068, skillupLow = 270, skillupHigh = 290, outputItemID = 15064, reagentData = {[8170] = 28, [15419] = 12, [14341] = 1}, abilityRowID = 10775}, -- Warbear Harness
                    {recipeID = 1255030, skillupLow = 275, skillupHigh = 295, outputItemID = 252552, reagentData = {[8170] = 16, [14341] = 1, [6261] = 3, [15407] = 2, [13423] = 6}, abilityRowID = 55091}, -- Tooled Leather Armor
                    {recipeID = 19076, skillupLow = 280, skillupHigh = 300, outputItemID = 15053, reagentData = {[8170] = 8, [7078] = 1, [7076] = 1, [14341] = 1}, abilityRowID = 10782}, -- Volcanic Breastplate
                    {recipeID = 19079, skillupLow = 280, skillupHigh = 300, outputItemID = 15056, reagentData = {[8170] = 16, [7080] = 3, [7082] = 3, [15407] = 1, [14341] = 1}, abilityRowID = 10785}, -- Stormshroud Armor
                    {recipeID = 19081, skillupLow = 285, skillupHigh = 305, outputItemID = 15075, reagentData = {[8170] = 10, [15423] = 10, [14341] = 1}, abilityRowID = 10787}, -- Chimeric Vest
                    {recipeID = 19086, skillupLow = 285, skillupHigh = 305, outputItemID = 15066, reagentData = {[8170] = 40, [15420] = 120, [1529] = 1, [15407] = 1, [14341] = 1}, abilityRowID = 10790}, -- Ironfeather Breastplate
                    {recipeID = 23703, skillupLow = 285, skillupHigh = 305, outputItemID = 19044, reagentData = {[8170] = 30, [12804] = 2, [12803] = 4, [15407] = 2, [14341] = 2}, abilityRowID = 12696}, -- Might of the Timbermaw
                    {recipeID = 1255024, skillupLow = 285, skillupHigh = 305, outputItemID = 252480, reagentData = {[8170] = 14, [15407] = 2, [14341] = 2, [6260] = 4, [15415] = 6}, abilityRowID = 55085}, -- Blue Suede Armor
                    {recipeID = 19098, skillupLow = 300, skillupHigh = 320, outputItemID = 15085, reagentData = {[8170] = 20, [15407] = 2, [14256] = 6, [2325] = 4, [14341] = 2}, abilityRowID = 10807}, -- Wicked Leather Armor
                    {recipeID = 19102, skillupLow = 305, skillupHigh = 325, outputItemID = 15090, reagentData = {[8170] = 22, [12810] = 4, [14047] = 16, [15407] = 1, [14341] = 2}, abilityRowID = 10805}, -- Runic Leather Armor
                    {recipeID = 19095, skillupLow = 310, skillupHigh = 330, outputItemID = 15059, reagentData = {[8170] = 16, [12803] = 8, [14342] = 2, [15407] = 1, [14341] = 2}, abilityRowID = 10799}, -- Living Breastplate
                    {recipeID = 19104, skillupLow = 310, skillupHigh = 330, outputItemID = 15068, reagentData = {[8170] = 12, [15422] = 12, [15407] = 1, [14341] = 2}, abilityRowID = 10809}, -- Frostsaber Tunic
                    {recipeID = 24121, skillupLow = 320, skillupHigh = 340, outputItemID = 19685, reagentData = {[19767] = 14, [15407] = 5, [12803] = 4, [14341] = 4}, abilityRowID = 12823}, -- Primal Batskin Jerkin
                    {recipeID = 24124, skillupLow = 320, skillupHigh = 340, outputItemID = 19688, reagentData = {[19768] = 35, [19726] = 2, [15407] = 3, [14341] = 3}, abilityRowID = 12819}, -- Blood Tiger Breastplate
                    {recipeID = 28219, skillupLow = 320, skillupHigh = 340, outputItemID = 22661, reagentData = {[22682] = 7, [12810] = 16, [7080] = 2, [15407] = 4, [14227] = 4}, abilityRowID = 13919}, -- Polar Tunic
                    {recipeID = 1255014, skillupLow = 320, skillupHigh = 340, outputItemID = 252484, reagentData = {[12810] = 6, [12804] = 20, [12803] = 20, [249429] = 10, [15407] = 4, [14341] = 10, [248825] = 20}, abilityRowID = 55075}, -- Timbermaw Tunic
                    {recipeID = 1255015, skillupLow = 320, skillupHigh = 340, outputItemID = 252483, reagentData = {[12810] = 6, [12809] = 10, [7080] = 20, [249429] = 10, [15407] = 4, [14341] = 10, [248825] = 20}, abilityRowID = 55076}, -- Dawn Armor
                },
            },
            [2556] = { -- Leather Bracers
                recipes = {
                    {recipeID = 1252983, skillupLow = 0, skillupHigh = 0, outputItemID = 251696, reagentData = {[251651] = 2, [8170] = 12, [7069] = 2}, abilityRowID = 54847}, -- Beastculler's Adaptive Bracers
                    {recipeID = 1252986, skillupLow = 0, skillupHigh = 0, outputItemID = 251699, reagentData = {[251651] = 2, [8170] = 12, [7075] = 2}, abilityRowID = 54850}, -- Dinodestroyer's Adaptive Wrists
                    {recipeID = 9059, skillupLow = 40, skillupHigh = 70, outputItemID = 7277, reagentData = {[2318] = 2, [2320] = 3}, abilityRowID = 4988}, -- Handstitched Leather Bracers
                    {recipeID = 1301428, skillupLow = 55, skillupHigh = 60, outputItemID = 276999, reagentData = {[2318] = 4, [2320] = 3}, abilityRowID = 58720}, -- Cloudy Gustwoven Bracers
                    {recipeID = 1301434, skillupLow = 55, skillupHigh = 60, outputItemID = 277005, reagentData = {[2318] = 4, [2320] = 3}, abilityRowID = 58726}, -- Cloudy Windraveled Armguards
                    {recipeID = 1301452, skillupLow = 55, skillupHigh = 60, outputItemID = 277023, reagentData = {[2318] = 4, [2320] = 3}, abilityRowID = 58732}, -- Azure Gustwoven Bracers
                    {recipeID = 1301458, skillupLow = 55, skillupHigh = 60, outputItemID = 277029, reagentData = {[2318] = 4, [2320] = 3}, abilityRowID = 58738}, -- Azure Windraveled Armguards
                    {recipeID = 9065, skillupLow = 75, skillupHigh = 105, outputItemID = 7281, reagentData = {[2318] = 6, [2320] = 4}, abilityRowID = 4992}, -- Light Leather Bracers
                    {recipeID = 23399, skillupLow = 155, skillupHigh = 175, outputItemID = 18948, reagentData = {[4234] = 8, [4236] = 2, [5498] = 4, [4461] = 1, [5637] = 4}, abilityRowID = 12559}, -- Barbaric Bracers
                    {recipeID = 3776, skillupLow = 175, skillupHigh = 195, outputItemID = 4259, reagentData = {[4236] = 2, [4234] = 6, [2605] = 1, [2321] = 1}, abilityRowID = 2185}, -- Green Leather Bracers
                    {recipeID = 9201, skillupLow = 180, skillupHigh = 200, outputItemID = 7378, reagentData = {[4234] = 16, [2325] = 1, [4291] = 2}, abilityRowID = 5053}, -- Dusky Bracers
                    {recipeID = 6705, skillupLow = 185, skillupHigh = 205, outputItemID = 5783, reagentData = {[5785] = 16, [4236] = 1, [4234] = 14, [4291] = 1}, abilityRowID = 4027}, -- Murloc Scale Bracers
                    {recipeID = 9202, skillupLow = 185, skillupHigh = 205, outputItemID = 7386, reagentData = {[7392] = 6, [4234] = 8, [4291] = 2}, abilityRowID = 5054}, -- Green Whelp Bracers
                    {recipeID = 3777, skillupLow = 190, skillupHigh = 210, outputItemID = 4260, reagentData = {[4234] = 6, [4236] = 2, [4291] = 1}, abilityRowID = 2186}, -- Guardian Leather Bracers
                    {recipeID = 1255050, skillupLow = 245, skillupHigh = 265, outputItemID = 252543, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [5500] = 4, [249427] = 3}, abilityRowID = 55111}, -- Mender's Leather Bracers
                    {recipeID = 1255051, skillupLow = 245, skillupHigh = 265, outputItemID = 252542, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [7070] = 4, [249427] = 3}, abilityRowID = 55112}, -- Skycaller's Leather Bracers
                    {recipeID = 1255052, skillupLow = 245, skillupHigh = 265, outputItemID = 252541, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [7067] = 4, [249427] = 3}, abilityRowID = 55113}, -- Warden's Leather Bracers
                    {recipeID = 1255053, skillupLow = 245, skillupHigh = 265, outputItemID = 252540, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [3182] = 4, [249427] = 3}, abilityRowID = 55114}, -- Skulker's Leather Bracers
                    {recipeID = 1255054, skillupLow = 245, skillupHigh = 265, outputItemID = 252539, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [1529] = 4, [249427] = 3}, abilityRowID = 55115}, -- Prowler's Leather Bracers
                    {recipeID = 19052, skillupLow = 260, skillupHigh = 280, outputItemID = 15084, reagentData = {[8170] = 8, [2325] = 1, [14341] = 1}, abilityRowID = 10762}, -- Wicked Leather Bracers
                    {recipeID = 19065, skillupLow = 270, skillupHigh = 290, outputItemID = 15092, reagentData = {[8170] = 6, [7971] = 1, [14047] = 6, [14341] = 1}, abilityRowID = 10772}, -- Runic Leather Bracers
                    {recipeID = 1255022, skillupLow = 290, skillupHigh = 310, outputItemID = 252557, reagentData = {[8170] = 10, [14341] = 1, [6261] = 1}, abilityRowID = 55083}, -- Tooled Leather Bracers
                    {recipeID = 1255019, skillupLow = 295, skillupHigh = 315, outputItemID = 252559, reagentData = {[8170] = 10, [14341] = 1, [6260] = 1}, abilityRowID = 55080}, -- Blue Suede Bracers
                    {recipeID = 24123, skillupLow = 320, skillupHigh = 340, outputItemID = 19687, reagentData = {[19767] = 8, [15407] = 3, [12803] = 4, [14341] = 3}, abilityRowID = 12821}, -- Primal Batskin Bracers
                    {recipeID = 28221, skillupLow = 320, skillupHigh = 340, outputItemID = 22663, reagentData = {[22682] = 4, [12810] = 12, [7080] = 2, [15407] = 2, [14227] = 4}, abilityRowID = 13917}, -- Polar Bracers
                },
            },
            [2557] = { -- Leather Gauntlets
                recipes = {
                    {recipeID = 1301429, skillupLow = 60, skillupHigh = 65, outputItemID = 277000, reagentData = {[2318] = 6, [2320] = 4}, abilityRowID = 58721}, -- Cloudy Gustwoven Gloves
                    {recipeID = 1301435, skillupLow = 60, skillupHigh = 65, outputItemID = 277006, reagentData = {[2318] = 6, [2320] = 4}, abilityRowID = 58727}, -- Cloudy Windraveled Mitts
                    {recipeID = 1301453, skillupLow = 60, skillupHigh = 65, outputItemID = 277024, reagentData = {[2318] = 6, [2320] = 4}, abilityRowID = 58733}, -- Azure Gustwoven Gloves
                    {recipeID = 1301459, skillupLow = 60, skillupHigh = 65, outputItemID = 277030, reagentData = {[2318] = 6, [2320] = 4}, abilityRowID = 58739}, -- Azure Windraveled Mitts
                    {recipeID = 3756, skillupLow = 70, skillupHigh = 100, outputItemID = 4239, reagentData = {[2318] = 3, [2320] = 2}, abilityRowID = 2164}, -- Embossed Leather Gloves
                    {recipeID = 2164, skillupLow = 80, skillupHigh = 110, outputItemID = 2312, reagentData = {[4231] = 1, [2318] = 4, [2320] = 2}, abilityRowID = 1366}, -- Fine Leather Gloves
                    {recipeID = 1255125, skillupLow = 100, skillupHigh = 125, outputItemID = 252499, reagentData = {[2318] = 12, [4231] = 3, [249427] = 2, [2321] = 1, [5498] = 2}, abilityRowID = 55186}, -- Wisdom's Leather Gloves
                    {recipeID = 1255126, skillupLow = 100, skillupHigh = 125, outputItemID = 252498, reagentData = {[2318] = 12, [4231] = 3, [249427] = 2, [2321] = 1, [249409] = 2}, abilityRowID = 55187}, -- Stormrider's Leather Gloves
                    {recipeID = 1255127, skillupLow = 100, skillupHigh = 125, outputItemID = 252497, reagentData = {[2318] = 12, [4231] = 3, [249427] = 2, [2321] = 1, [249410] = 2}, abilityRowID = 55188}, -- Totemic Leather Gloves
                    {recipeID = 1255128, skillupLow = 100, skillupHigh = 125, outputItemID = 252496, reagentData = {[2318] = 12, [4231] = 3, [249427] = 2, [2321] = 1, [2458] = 2}, abilityRowID = 55189}, -- Defender's Leather Gloves
                    {recipeID = 1255129, skillupLow = 100, skillupHigh = 125, outputItemID = 252495, reagentData = {[2318] = 12, [4231] = 3, [249427] = 2, [2321] = 1, [6470] = 2}, abilityRowID = 55190}, -- Trapper's Leather Gloves
                    {recipeID = 1255130, skillupLow = 100, skillupHigh = 125, outputItemID = 252494, reagentData = {[2318] = 12, [4231] = 3, [249427] = 2, [2321] = 1, [1210] = 2}, abilityRowID = 55191}, -- Brawler's Leather Gloves
                    {recipeID = 7954, skillupLow = 105, skillupHigh = 130, outputItemID = 6467, reagentData = {[6471] = 2, [6470] = 6, [2321] = 2}, abilityRowID = 4421}, -- Deviate Scale Gloves
                    {recipeID = 9072, skillupLow = 120, skillupHigh = 145, outputItemID = 7284, reagentData = {[7287] = 6, [2319] = 4, [2321] = 1}, abilityRowID = 4995}, -- Red Whelp Gloves
                    {recipeID = 9074, skillupLow = 120, skillupHigh = 145, outputItemID = 7285, reagentData = {[2457] = 1, [2319] = 6, [2321] = 1}, abilityRowID = 4996}, -- Nimble Leather Gloves
                    {recipeID = 9145, skillupLow = 125, skillupHigh = 150, outputItemID = 7348, reagentData = {[2319] = 8, [5116] = 4, [2321] = 2}, abilityRowID = 5026}, -- Fletcher's Gloves
                    {recipeID = 3770, skillupLow = 135, skillupHigh = 160, outputItemID = 4253, reagentData = {[2319] = 4, [4233] = 2, [3389] = 2, [3182] = 2, [2321] = 2}, abilityRowID = 2179}, -- Toughened Leather Gloves
                    {recipeID = 9146, skillupLow = 135, skillupHigh = 160, outputItemID = 7349, reagentData = {[2319] = 8, [3356] = 4, [2321] = 2}, abilityRowID = 5027}, -- Herbalist's Gloves
                    {recipeID = 3765, skillupLow = 140, skillupHigh = 165, outputItemID = 4248, reagentData = {[2312] = 1, [4233] = 1, [2321] = 1, [4340] = 1}, abilityRowID = 2174}, -- Dark Leather Gloves
                    {recipeID = 9148, skillupLow = 140, skillupHigh = 165, outputItemID = 7358, reagentData = {[2319] = 10, [5373] = 2, [2321] = 2}, abilityRowID = 5029}, -- Pilferer's Gloves
                    {recipeID = 3764, skillupLow = 145, skillupHigh = 170, outputItemID = 4247, reagentData = {[2319] = 14, [2321] = 4}, abilityRowID = 2173}, -- Hillman's Leather Gloves
                    {recipeID = 9149, skillupLow = 145, skillupHigh = 170, outputItemID = 7359, reagentData = {[2319] = 12, [7067] = 2, [2997] = 2, [2321] = 2}, abilityRowID = 5030}, -- Heavy Earthen Gloves
                    {recipeID = 3771, skillupLow = 150, skillupHigh = 170, outputItemID = 4254, reagentData = {[4234] = 6, [5637] = 2, [2321] = 1}, abilityRowID = 2180}, -- Barbaric Gloves
                    {recipeID = 7156, skillupLow = 185, skillupHigh = 205, outputItemID = 5966, reagentData = {[4234] = 4, [4236] = 1, [4291] = 1}, abilityRowID = 4165}, -- Guardian Gloves
                    {recipeID = 21943, skillupLow = 185, skillupHigh = 205, outputItemID = 17721, reagentData = {[4234] = 8, [7067] = 4, [4291] = 1}, abilityRowID = 12140}, -- Gloves of the Greatfather
                    {recipeID = 22711, skillupLow = 185, skillupHigh = 205, outputItemID = 18238, reagentData = {[4304] = 6, [7428] = 8, [7971] = 2, [4236] = 2, [1210] = 4, [8343] = 1}, abilityRowID = 12297}, -- Shadowskin Gloves
                    {recipeID = 1255065, skillupLow = 195, skillupHigh = 215, outputItemID = 252530, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [5500] = 2, [249427] = 1}, abilityRowID = 55126}, -- Mender's Leather Gloves
                    {recipeID = 1255066, skillupLow = 195, skillupHigh = 215, outputItemID = 252529, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [7070] = 2, [249427] = 1}, abilityRowID = 55127}, -- Skycaller's Leather Gloves
                    {recipeID = 1255067, skillupLow = 195, skillupHigh = 215, outputItemID = 252528, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [3864] = 2, [249427] = 1}, abilityRowID = 55128}, -- Skirmisher's Leather Gloves
                    {recipeID = 1255068, skillupLow = 195, skillupHigh = 215, outputItemID = 252527, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [7067] = 2, [249427] = 1}, abilityRowID = 55129}, -- Warden's Leather Gloves
                    {recipeID = 1255069, skillupLow = 195, skillupHigh = 215, outputItemID = 252526, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [7069] = 2, [249427] = 1}, abilityRowID = 55130}, -- Stalker's Leather Gloves
                    {recipeID = 1255070, skillupLow = 195, skillupHigh = 215, outputItemID = 252525, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [3182] = 2, [249427] = 1}, abilityRowID = 55131}, -- Skulker's Leather Gloves
                    {recipeID = 1255071, skillupLow = 195, skillupHigh = 215, outputItemID = 252524, reagentData = {[4234] = 16, [4236] = 2, [249428] = 2, [4291] = 2, [1529] = 2, [249427] = 1}, abilityRowID = 55132}, -- Prowler's Leather Gloves
                    {recipeID = 10630, skillupLow = 225, skillupHigh = 245, outputItemID = 8346, reagentData = {[4304] = 20, [7079] = 8, [7075] = 2, [8172] = 1, [8343] = 4}, abilityRowID = 5688}, -- Gauntlets of the Sea
                    {recipeID = 1255036, skillupLow = 255, skillupHigh = 255, outputItemID = 252551, reagentData = {[4304] = 16, [8172] = 2, [5500] = 4}, abilityRowID = 55097}, -- Mender's Leather Gauntlets
                    {recipeID = 1255037, skillupLow = 255, skillupHigh = 255, outputItemID = 252550, reagentData = {[4304] = 16, [8172] = 2, [7070] = 4}, abilityRowID = 55098}, -- Skycaller's Leather Gauntlets
                    {recipeID = 1255038, skillupLow = 255, skillupHigh = 255, outputItemID = 252549, reagentData = {[4304] = 16, [8172] = 2, [7067] = 4}, abilityRowID = 55099}, -- Warden's Leather Gauntlets
                    {recipeID = 1255039, skillupLow = 255, skillupHigh = 255, outputItemID = 252548, reagentData = {[4304] = 16, [8172] = 2, [3182] = 4}, abilityRowID = 55100}, -- Skulker's Leather Gauntlets
                    {recipeID = 1255040, skillupLow = 255, skillupHigh = 255, outputItemID = 252547, reagentData = {[4304] = 16, [8172] = 2, [1529] = 4}, abilityRowID = 55101}, -- Prowler's Leather Gauntlets
                    {recipeID = 19049, skillupLow = 255, skillupHigh = 275, outputItemID = 15083, reagentData = {[8170] = 8, [2325] = 1, [14341] = 1}, abilityRowID = 10759}, -- Wicked Leather Gauntlets
                    {recipeID = 19053, skillupLow = 260, skillupHigh = 280, outputItemID = 15074, reagentData = {[8170] = 6, [15423] = 6, [14341] = 1}, abilityRowID = 10763}, -- Chimeric Gloves
                    {recipeID = 1255041, skillupLow = 260, skillupHigh = 280, outputItemID = 252546, reagentData = {[8170] = 8, [14341] = 1, [6260] = 1}, abilityRowID = 55102}, -- Blue Suede Gloves
                    {recipeID = 19055, skillupLow = 265, skillupHigh = 285, outputItemID = 15091, reagentData = {[8170] = 10, [14047] = 6, [14341] = 1}, abilityRowID = 10765}, -- Runic Leather Gauntlets
                    {recipeID = 1255027, skillupLow = 280, skillupHigh = 300, outputItemID = 252553, reagentData = {[8170] = 10, [14341] = 1, [6261] = 1}, abilityRowID = 55088}, -- Tooled Leather Gauntlets
                    {recipeID = 19084, skillupLow = 285, skillupHigh = 305, outputItemID = 15063, reagentData = {[8170] = 30, [15417] = 8, [14341] = 1}, abilityRowID = 10789}, -- Devilsaur Gauntlets
                    {recipeID = 1297126, skillupLow = 290, skillupHigh = 295, outputItemID = 275610, reagentData = {[8170] = 12, [12810] = 3, [7082] = 3, [14341] = 6}, abilityRowID = 58575}, -- Bileblister Claws
                    {recipeID = 1297129, skillupLow = 290, skillupHigh = 295, outputItemID = 275613, reagentData = {[8170] = 12, [12810] = 3, [7076] = 3, [14341] = 6}, abilityRowID = 58578}, -- Hivethrasher's Claws
                    {recipeID = 19087, skillupLow = 290, skillupHigh = 310, outputItemID = 15070, reagentData = {[8170] = 6, [15422] = 10, [14341] = 1}, abilityRowID = 10794}, -- Frostsaber Gloves
                    {recipeID = 26279, skillupLow = 310, skillupHigh = 330, outputItemID = 21278, reagentData = {[12810] = 6, [7080] = 4, [7082] = 4, [15407] = 2, [14227] = 2}, abilityRowID = 13416}, -- Stormshroud Gloves
                    {recipeID = 23704, skillupLow = 315, skillupHigh = 335, outputItemID = 19049, reagentData = {[12810] = 8, [12804] = 6, [12803] = 6, [15407] = 2, [14227] = 2}, abilityRowID = 12698}, -- Timbermaw Brawlers
                    {recipeID = 1292921, skillupLow = 320, skillupHigh = 330, outputItemID = 273885, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58350}, -- Grovekeeper Grips
                    {recipeID = 1292926, skillupLow = 320, skillupHigh = 330, outputItemID = 273889, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58354}, -- Grovekeeper Mitts
                    {recipeID = 1292930, skillupLow = 320, skillupHigh = 330, outputItemID = 273893, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58358}, -- Grovekeeper Handguards
                    {recipeID = 1292934, skillupLow = 320, skillupHigh = 330, outputItemID = 273897, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58362}, -- Grovekeeper Gauntlets
                    {recipeID = 1292966, skillupLow = 320, skillupHigh = 330, outputItemID = 273929, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58370}, -- Grimstitch Gloves
                    {recipeID = 24122, skillupLow = 320, skillupHigh = 340, outputItemID = 19686, reagentData = {[19767] = 10, [15407] = 4, [12803] = 4, [14341] = 3}, abilityRowID = 12822}, -- Primal Batskin Gloves
                    {recipeID = 28220, skillupLow = 320, skillupHigh = 340, outputItemID = 22662, reagentData = {[22682] = 5, [12810] = 12, [7080] = 2, [15407] = 3, [14227] = 4}, abilityRowID = 13918}, -- Polar Gloves
                },
            },
            [2558] = { -- Leather Belts
                recipes = {
                    {recipeID = 1252984, skillupLow = 0, skillupHigh = 0, outputItemID = 251697, reagentData = {[251651] = 3, [8170] = 24, [7081] = 2}, abilityRowID = 54848}, -- Beastculler's Adaptive Wrap
                    {recipeID = 1252987, skillupLow = 0, skillupHigh = 0, outputItemID = 251700, reagentData = {[251651] = 3, [8170] = 24, [7067] = 2}, abilityRowID = 54851}, -- Dinodestroyer's Adaptive Belt
                    {recipeID = 1301430, skillupLow = 55, skillupHigh = 60, outputItemID = 277001, reagentData = {[2318] = 5, [2320] = 3}, abilityRowID = 58722}, -- Cloudy Gustwoven Belt
                    {recipeID = 1301436, skillupLow = 55, skillupHigh = 60, outputItemID = 277007, reagentData = {[2318] = 5, [2320] = 3}, abilityRowID = 58728}, -- Cloudy Windraveled Strap
                    {recipeID = 1301454, skillupLow = 55, skillupHigh = 60, outputItemID = 277025, reagentData = {[2318] = 5, [2320] = 3}, abilityRowID = 58734}, -- Azure Gustwoven Belt
                    {recipeID = 1301460, skillupLow = 55, skillupHigh = 60, outputItemID = 277031, reagentData = {[2318] = 5, [2320] = 3}, abilityRowID = 58740}, -- Azure Windraveled Strap
                    {recipeID = 3753, skillupLow = 55, skillupHigh = 85, outputItemID = 4237, reagentData = {[2318] = 6, [2320] = 1}, abilityRowID = 2162}, -- Handstitched Leather Belt
                    {recipeID = 3763, skillupLow = 85, skillupHigh = 115, outputItemID = 4246, reagentData = {[2318] = 6, [2320] = 2}, abilityRowID = 2172}, -- Fine Leather Belt
                    {recipeID = 1255137, skillupLow = 90, skillupHigh = 120, outputItemID = 252433, reagentData = {[2318] = 10, [4231] = 2, [249427] = 2, [2320] = 1, [5498] = 1}, abilityRowID = 55198}, -- Wisdom's Leather Belt
                    {recipeID = 1255138, skillupLow = 90, skillupHigh = 120, outputItemID = 252432, reagentData = {[2318] = 10, [4231] = 2, [249427] = 2, [2320] = 1, [249409] = 1}, abilityRowID = 55199}, -- Stormrider's Leather Belt
                    {recipeID = 1255139, skillupLow = 90, skillupHigh = 120, outputItemID = 252431, reagentData = {[2318] = 10, [4231] = 2, [249427] = 2, [2320] = 1, [249410] = 1}, abilityRowID = 55200}, -- Totemic Leather Belt
                    {recipeID = 1255140, skillupLow = 90, skillupHigh = 120, outputItemID = 252430, reagentData = {[2318] = 10, [4231] = 2, [249427] = 2, [2320] = 1, [2458] = 1}, abilityRowID = 55201}, -- Defender's Leather Belt
                    {recipeID = 1255141, skillupLow = 90, skillupHigh = 120, outputItemID = 252429, reagentData = {[2318] = 10, [4231] = 2, [249427] = 2, [2320] = 1, [6470] = 1}, abilityRowID = 55202}, -- Trapper's Leather Belt
                    {recipeID = 1255142, skillupLow = 90, skillupHigh = 120, outputItemID = 252428, reagentData = {[2318] = 10, [4231] = 2, [249427] = 2, [2320] = 1, [1210] = 1}, abilityRowID = 55203}, -- Brawler's Leather Belt
                    {recipeID = 6702, skillupLow = 95, skillupHigh = 125, outputItemID = 5780, reagentData = {[5784] = 8, [2318] = 6, [2321] = 1}, abilityRowID = 4026}, -- Murloc Scale Belt
                    {recipeID = 7955, skillupLow = 115, skillupHigh = 140, outputItemID = 6468, reagentData = {[6471] = 10, [6470] = 10, [2321] = 2}, abilityRowID = 4419}, -- Deviate Scale Belt
                    {recipeID = 3766, skillupLow = 125, skillupHigh = 150, outputItemID = 4249, reagentData = {[4246] = 1, [4233] = 1, [2321] = 2, [4340] = 1}, abilityRowID = 2175}, -- Dark Leather Belt
                    {recipeID = 3767, skillupLow = 125, skillupHigh = 150, outputItemID = 4250, reagentData = {[2319] = 8, [3383] = 1, [2321] = 2}, abilityRowID = 2176}, -- Hillman's Belt
                    {recipeID = 1255075, skillupLow = 155, skillupHigh = 155, outputItemID = 252523, reagentData = {[4234] = 8, [4233] = 2, [5500] = 1}, abilityRowID = 55136}, -- Mender's Leather Belt
                    {recipeID = 1255076, skillupLow = 155, skillupHigh = 155, outputItemID = 252522, reagentData = {[4234] = 8, [4233] = 2, [7070] = 1}, abilityRowID = 55137}, -- Skycaller's Leather Belt
                    {recipeID = 1255077, skillupLow = 155, skillupHigh = 155, outputItemID = 252461, reagentData = {[4234] = 8, [4233] = 2, [3864] = 1}, abilityRowID = 55138}, -- Skirmisher's Leather Belt
                    {recipeID = 1255078, skillupLow = 155, skillupHigh = 155, outputItemID = 252460, reagentData = {[4234] = 8, [4233] = 2, [7067] = 1}, abilityRowID = 55139}, -- Warden's Leather Belt
                    {recipeID = 1255079, skillupLow = 155, skillupHigh = 155, outputItemID = 252521, reagentData = {[4234] = 8, [4233] = 2, [7069] = 1}, abilityRowID = 55140}, -- Stalker's Leather Belt
                    {recipeID = 1255080, skillupLow = 155, skillupHigh = 155, outputItemID = 252520, reagentData = {[4234] = 8, [4233] = 2, [3182] = 1}, abilityRowID = 55141}, -- Skulker's Leather Belt
                    {recipeID = 1255081, skillupLow = 155, skillupHigh = 155, outputItemID = 252459, reagentData = {[4234] = 8, [4233] = 2, [1529] = 1}, abilityRowID = 55142}, -- Prowler's Leather Belt
                    {recipeID = 3774, skillupLow = 155, skillupHigh = 175, outputItemID = 4257, reagentData = {[4236] = 1, [4234] = 5, [2321] = 1, [2605] = 1, [7071] = 1}, abilityRowID = 2183}, -- Green Leather Belt
                    {recipeID = 4097, skillupLow = 160, skillupHigh = 180, outputItemID = 4456, reagentData = {[4461] = 4, [4234] = 4, [2321] = 2}, abilityRowID = 2500}, -- Raptor Hide Belt
                    {recipeID = 3775, skillupLow = 165, skillupHigh = 185, outputItemID = 4258, reagentData = {[4236] = 2, [4234] = 4, [2321] = 1, [7071] = 1}, abilityRowID = 2184}, -- Guardian Belt
                    {recipeID = 3778, skillupLow = 180, skillupHigh = 200, outputItemID = 4262, reagentData = {[4236] = 4, [5500] = 2, [1529] = 2, [3864] = 1, [2321] = 1}, abilityRowID = 2187}, -- Gem-studded Leather Belt
                    {recipeID = 9206, skillupLow = 190, skillupHigh = 210, outputItemID = 7387, reagentData = {[4234] = 10, [4305] = 2, [2325] = 2, [7071] = 1}, abilityRowID = 5055}, -- Dusky Belt
                    {recipeID = 3779, skillupLow = 195, skillupHigh = 215, outputItemID = 4264, reagentData = {[4234] = 6, [4236] = 2, [4096] = 2, [5633] = 1, [4291] = 1, [7071] = 1}, abilityRowID = 2188}, -- Barbaric Belt
                    {recipeID = 1255049, skillupLow = 255, skillupHigh = 275, outputItemID = 252544, reagentData = {[8170] = 8, [14341] = 1, [6261] = 1}, abilityRowID = 55110}, -- Tooled Leather Belt
                    {recipeID = 1255031, skillupLow = 270, skillupHigh = 290, outputItemID = 252477, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [5500] = 8, [249427] = 5}, abilityRowID = 55092}, -- Mender's Leather Waistguard
                    {recipeID = 1255032, skillupLow = 270, skillupHigh = 290, outputItemID = 252476, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [7070] = 8, [249427] = 5}, abilityRowID = 55093}, -- Skycaller's Leather Waistguard
                    {recipeID = 1255033, skillupLow = 270, skillupHigh = 290, outputItemID = 252475, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [7067] = 8, [249427] = 5}, abilityRowID = 55094}, -- Warden's Leather Waistguard
                    {recipeID = 1255034, skillupLow = 270, skillupHigh = 290, outputItemID = 252474, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [3182] = 8, [249427] = 5}, abilityRowID = 55095}, -- Skulker's Leather Waistguard
                    {recipeID = 1255035, skillupLow = 270, skillupHigh = 290, outputItemID = 252473, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [1529] = 8, [249427] = 5}, abilityRowID = 55096}, -- Prowler's Leather Waistguard
                    {recipeID = 19072, skillupLow = 275, skillupHigh = 295, outputItemID = 15093, reagentData = {[8170] = 12, [14047] = 10, [14341] = 1}, abilityRowID = 10778}, -- Runic Leather Belt
                    {recipeID = 1255021, skillupLow = 290, skillupHigh = 310, outputItemID = 252481, reagentData = {[8170] = 14, [14341] = 1, [6260] = 2}, abilityRowID = 55082}, -- Blue Suede Belt
                    {recipeID = 1297127, skillupLow = 295, skillupHigh = 300, outputItemID = 275611, reagentData = {[8170] = 18, [12810] = 3, [7082] = 3, [14341] = 6}, abilityRowID = 58576}, -- Bileblister Girdle
                    {recipeID = 1297130, skillupLow = 295, skillupHigh = 300, outputItemID = 275614, reagentData = {[8170] = 18, [12810] = 3, [7076] = 3, [14341] = 6}, abilityRowID = 58579}, -- Hivethrasher's Girdle
                    {recipeID = 19092, skillupLow = 295, skillupHigh = 315, outputItemID = 15088, reagentData = {[8170] = 14, [2325] = 2, [14341] = 2}, abilityRowID = 10802}, -- Wicked Leather Belt
                    {recipeID = 1306526, skillupLow = 310, skillupHigh = 325, outputItemID = 279252, reagentData = {[274030] = 2, [248824] = 1, [248825] = 12}, abilityRowID = 58883}, -- Elderwild Waistcord
                    {recipeID = 22921, skillupLow = 310, skillupHigh = 330, outputItemID = 18504, reagentData = {[8170] = 12, [12804] = 12, [15407] = 2, [14341] = 4}, abilityRowID = 12351}, -- Girdle of Insight
                    {recipeID = 23707, skillupLow = 320, skillupHigh = 340, outputItemID = 19149, reagentData = {[17011] = 5, [15407] = 4, [14227] = 4}, abilityRowID = 12700}, -- Lava Belt
                    {recipeID = 23709, skillupLow = 320, skillupHigh = 340, outputItemID = 19162, reagentData = {[17010] = 8, [17012] = 12, [12810] = 10, [15407] = 4, [14227] = 4}, abilityRowID = 12702}, -- Corehound Belt
                    {recipeID = 23710, skillupLow = 320, skillupHigh = 340, outputItemID = 19163, reagentData = {[17010] = 2, [17011] = 7, [7076] = 6, [15407] = 4, [14227] = 4}, abilityRowID = 12703}, -- Molten Belt
                    {recipeID = 28474, skillupLow = 320, skillupHigh = 340, outputItemID = 22761, reagentData = {[12810] = 4, [12803] = 2, [15407] = 1}, abilityRowID = 13947}, -- Bramblewood Belt
                },
            },
            [2559] = { -- Leather Legguards
                recipes = {
                    {recipeID = 2153, skillupLow = 45, skillupHigh = 75, outputItemID = 2303, reagentData = {[2318] = 4, [2320] = 1}, abilityRowID = 1355}, -- Handstitched Leather Pants
                    {recipeID = 9064, skillupLow = 60, skillupHigh = 90, outputItemID = 7280, reagentData = {[2318] = 5, [2320] = 5}, abilityRowID = 4991}, -- Rugged Leather Pants
                    {recipeID = 1301431, skillupLow = 65, skillupHigh = 70, outputItemID = 277002, reagentData = {[2318] = 7, [4321] = 1, [2320] = 2}, abilityRowID = 58723}, -- Cloudy Gustwoven Trousers
                    {recipeID = 1301437, skillupLow = 65, skillupHigh = 70, outputItemID = 277008, reagentData = {[2318] = 7, [4321] = 1, [2320] = 2}, abilityRowID = 58729}, -- Cloudy Windraveled Pants
                    {recipeID = 1301455, skillupLow = 65, skillupHigh = 70, outputItemID = 277026, reagentData = {[2318] = 7, [4321] = 1, [2320] = 2}, abilityRowID = 58735}, -- Azure Gustwoven Trousers
                    {recipeID = 1301461, skillupLow = 65, skillupHigh = 70, outputItemID = 277032, reagentData = {[2318] = 7, [4321] = 1, [2320] = 2}, abilityRowID = 58741}, -- Azure Windraveled Pants
                    {recipeID = 3759, skillupLow = 80, skillupHigh = 110, outputItemID = 4242, reagentData = {[4231] = 1, [2318] = 6, [2320] = 2}, abilityRowID = 2167}, -- Embossed Leather Pants
                    {recipeID = 9068, skillupLow = 100, skillupHigh = 130, outputItemID = 7282, reagentData = {[2318] = 10, [4231] = 1, [2321] = 1}, abilityRowID = 4993}, -- Light Leather Pants
                    {recipeID = 1255110, skillupLow = 105, skillupHigh = 105, outputItemID = 252503, reagentData = {[2319] = 8, [4231] = 4, [5498] = 2}, abilityRowID = 55171}, -- Wisdom's Leather Pants
                    {recipeID = 1255111, skillupLow = 105, skillupHigh = 105, outputItemID = 252502, reagentData = {[2319] = 8, [4231] = 4, [249409] = 2}, abilityRowID = 55172}, -- Stormrider's Leather Pants
                    {recipeID = 1255112, skillupLow = 105, skillupHigh = 105, outputItemID = 252446, reagentData = {[2319] = 8, [4231] = 4, [249410] = 2}, abilityRowID = 55173}, -- Totemic Leather Pants
                    {recipeID = 1255113, skillupLow = 105, skillupHigh = 105, outputItemID = 252445, reagentData = {[2319] = 8, [4231] = 4, [2458] = 2}, abilityRowID = 55174}, -- Defender's Leather Pants
                    {recipeID = 1255114, skillupLow = 105, skillupHigh = 105, outputItemID = 252501, reagentData = {[2319] = 8, [4231] = 4, [6470] = 2}, abilityRowID = 55175}, -- Trapper's Leather Pants
                    {recipeID = 1255115, skillupLow = 105, skillupHigh = 105, outputItemID = 252500, reagentData = {[2319] = 8, [4231] = 4, [1210] = 2}, abilityRowID = 55176}, -- Brawler's Leather Pants
                    {recipeID = 7133, skillupLow = 105, skillupHigh = 130, outputItemID = 5958, reagentData = {[2319] = 8, [2997] = 1, [2321] = 1}, abilityRowID = 4158}, -- Fine Leather Pants
                    {recipeID = 7135, skillupLow = 115, skillupHigh = 140, outputItemID = 5961, reagentData = {[2319] = 12, [4340] = 1, [2321] = 1}, abilityRowID = 4159}, -- Dark Leather Pants
                    {recipeID = 1255082, skillupLow = 150, skillupHigh = 170, outputItemID = 252519, reagentData = {[2319] = 12, [4233] = 4, [249427] = 8, [2321] = 3, [5498] = 8}, abilityRowID = 55143}, -- Wisdom's Leather Leggings
                    {recipeID = 1255083, skillupLow = 150, skillupHigh = 170, outputItemID = 252518, reagentData = {[2319] = 12, [4233] = 4, [249427] = 8, [2321] = 3, [249409] = 8}, abilityRowID = 55144}, -- Stormrider's Leather Kilt
                    {recipeID = 1255084, skillupLow = 150, skillupHigh = 170, outputItemID = 252458, reagentData = {[2319] = 12, [4233] = 4, [249427] = 8, [2321] = 3, [249410] = 8}, abilityRowID = 55145}, -- Totemic Leather Leggings
                    {recipeID = 1255085, skillupLow = 150, skillupHigh = 170, outputItemID = 252457, reagentData = {[2319] = 12, [4233] = 4, [249427] = 8, [2321] = 3, [2458] = 8}, abilityRowID = 55146}, -- Defender's Leather Kilt
                    {recipeID = 1255086, skillupLow = 150, skillupHigh = 170, outputItemID = 252517, reagentData = {[2319] = 12, [4233] = 4, [249427] = 8, [2321] = 3, [6470] = 8}, abilityRowID = 55147}, -- Trapper's Leather Legguards
                    {recipeID = 1255087, skillupLow = 150, skillupHigh = 170, outputItemID = 252516, reagentData = {[2319] = 12, [4233] = 4, [249427] = 8, [2321] = 3, [1210] = 8}, abilityRowID = 55148}, -- Brawler's Leather Legguards
                    {recipeID = 7147, skillupLow = 155, skillupHigh = 175, outputItemID = 5962, reagentData = {[4234] = 12, [4305] = 2, [2321] = 2}, abilityRowID = 4160}, -- Guardian Pants
                    {recipeID = 9195, skillupLow = 160, skillupHigh = 180, outputItemID = 7373, reagentData = {[4234] = 10, [2325] = 1, [2321] = 2}, abilityRowID = 5049}, -- Dusky Leather Leggings
                    {recipeID = 7149, skillupLow = 165, skillupHigh = 185, outputItemID = 5963, reagentData = {[4234] = 10, [2321] = 2, [1206] = 1}, abilityRowID = 4161}, -- Barbaric Leggings
                    {recipeID = 10548, skillupLow = 225, skillupHigh = 245, outputItemID = 8193, reagentData = {[4304] = 14, [4291] = 4}, abilityRowID = 5685}, -- Nightscape Pants
                    {recipeID = 10560, skillupLow = 230, skillupHigh = 250, outputItemID = 8202, reagentData = {[4304] = 10, [8152] = 6, [8343] = 2}, abilityRowID = 5692}, -- Big Voodoo Pants
                    {recipeID = 10572, skillupLow = 245, skillupHigh = 265, outputItemID = 8212, reagentData = {[4304] = 16, [8153] = 2, [8172] = 2}, abilityRowID = 5698}, -- Wild Leather Leggings
                    {recipeID = 19059, skillupLow = 265, skillupHigh = 285, outputItemID = 15054, reagentData = {[8170] = 6, [7078] = 1, [7075] = 1, [14341] = 1}, abilityRowID = 10766}, -- Volcanic Leggings
                    {recipeID = 19067, skillupLow = 270, skillupHigh = 290, outputItemID = 15057, reagentData = {[8170] = 16, [7080] = 2, [7082] = 2, [14341] = 1}, abilityRowID = 10774}, -- Stormshroud Pants
                    {recipeID = 19073, skillupLow = 275, skillupHigh = 295, outputItemID = 15072, reagentData = {[8170] = 8, [15423] = 8, [14341] = 1}, abilityRowID = 10779}, -- Chimeric Leggings
                    {recipeID = 1255029, skillupLow = 275, skillupHigh = 295, outputItemID = 252478, reagentData = {[8170] = 14, [14341] = 1, [6260] = 3, [15407] = 1}, abilityRowID = 55090}, -- Blue Suede Pants
                    {recipeID = 19074, skillupLow = 280, skillupHigh = 300, outputItemID = 15069, reagentData = {[8170] = 6, [15422] = 8, [14341] = 1}, abilityRowID = 10780}, -- Frostsaber Leggings
                    {recipeID = 19078, skillupLow = 280, skillupHigh = 300, outputItemID = 15060, reagentData = {[8170] = 16, [12803] = 6, [15407] = 1, [14341] = 1}, abilityRowID = 10784}, -- Living Leggings
                    {recipeID = 19080, skillupLow = 280, skillupHigh = 300, outputItemID = 15065, reagentData = {[8170] = 24, [15419] = 14, [14341] = 1}, abilityRowID = 10786}, -- Warbear Woolies
                    {recipeID = 19083, skillupLow = 285, skillupHigh = 305, outputItemID = 15087, reagentData = {[8170] = 16, [15407] = 1, [2325] = 3, [14341] = 1}, abilityRowID = 10792}, -- Wicked Leather Pants
                    {recipeID = 19091, skillupLow = 295, skillupHigh = 315, outputItemID = 15095, reagentData = {[8170] = 18, [14047] = 12, [12810] = 2, [14341] = 1}, abilityRowID = 10801}, -- Runic Leather Pants
                    {recipeID = 1255018, skillupLow = 300, skillupHigh = 320, outputItemID = 252560, reagentData = {[8170] = 18, [14341] = 1, [6261] = 1, [15407] = 1}, abilityRowID = 55079}, -- Tooled Leather Pants
                    {recipeID = 1306528, skillupLow = 310, skillupHigh = 325, outputItemID = 279254, reagentData = {[274030] = 3, [248824] = 2, [248825] = 18}, abilityRowID = 58885}, -- Elderwild Pants
                    {recipeID = 19097, skillupLow = 310, skillupHigh = 330, outputItemID = 15062, reagentData = {[8170] = 30, [15417] = 14, [15407] = 1, [14341] = 1}, abilityRowID = 10798}, -- Devilsaur Leggings
                    {recipeID = 1292920, skillupLow = 320, skillupHigh = 330, outputItemID = 273884, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58352}, -- Grovekeeper Trousers
                    {recipeID = 1292925, skillupLow = 320, skillupHigh = 330, outputItemID = 273888, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58356}, -- Grovekeeper Kilt
                    {recipeID = 1292929, skillupLow = 320, skillupHigh = 330, outputItemID = 273892, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58360}, -- Grovekeeper Legguards
                    {recipeID = 1292933, skillupLow = 320, skillupHigh = 330, outputItemID = 273896, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58364}, -- Grovekeeper Leggings
                    {recipeID = 1292965, skillupLow = 320, skillupHigh = 330, outputItemID = 273928, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58372}, -- Grimstitch Pants
                    {recipeID = 1255012, skillupLow = 320, skillupHigh = 340, outputItemID = 252486, reagentData = {[8170] = 20, [15420] = 120, [1529] = 4, [15407] = 2, [14341] = 4, [249429] = 10, [248825] = 20}, abilityRowID = 55073}, -- Ironfeather Leggings
                },
            },
            [2560] = { -- Leather Boots
                recipes = {
                    {recipeID = 1255143, skillupLow = 40, skillupHigh = 40, outputItemID = 252427, reagentData = {[2318] = 12, [4231] = 2, [5498] = 1}, abilityRowID = 55204}, -- Moonglow Boots
                    {recipeID = 1255144, skillupLow = 40, skillupHigh = 40, outputItemID = 252426, reagentData = {[2318] = 12, [4231] = 2, [5784] = 4}, abilityRowID = 55205}, -- Murloc Scale Shoes
                    {recipeID = 1255145, skillupLow = 40, skillupHigh = 40, outputItemID = 252425, reagentData = {[2318] = 24, [4231] = 2, [4340] = 1}, abilityRowID = 55206}, -- Dark Leather Boots
                    {recipeID = 1255146, skillupLow = 40, skillupHigh = 40, outputItemID = 252424, reagentData = {[2318] = 12, [4231] = 2, [7286] = 2}, abilityRowID = 55207}, -- Black Whelp Slippers
                    {recipeID = 2149, skillupLow = 40, skillupHigh = 70, outputItemID = 2302, reagentData = {[2318] = 2, [2320] = 1}, abilityRowID = 1353}, -- Handstitched Leather Boots
                    {recipeID = 1301432, skillupLow = 60, skillupHigh = 65, outputItemID = 277003, reagentData = {[2318] = 6, [2320] = 3}, abilityRowID = 58724}, -- Cloudy Gustwoven Boots
                    {recipeID = 1301438, skillupLow = 60, skillupHigh = 65, outputItemID = 277009, reagentData = {[2318] = 6, [2320] = 3}, abilityRowID = 58730}, -- Cloudy Windraveled Footwraps
                    {recipeID = 1301456, skillupLow = 60, skillupHigh = 65, outputItemID = 277027, reagentData = {[2318] = 6, [2320] = 3}, abilityRowID = 58736}, -- Azure Gustwoven Boots
                    {recipeID = 1301462, skillupLow = 60, skillupHigh = 65, outputItemID = 277033, reagentData = {[2318] = 6, [2320] = 3}, abilityRowID = 58742}, -- Azure Windraveled Footwraps
                    {recipeID = 2161, skillupLow = 80, skillupHigh = 110, outputItemID = 2309, reagentData = {[2318] = 8, [2320] = 5}, abilityRowID = 1363}, -- Embossed Leather Boots
                    {recipeID = 2158, skillupLow = 95, skillupHigh = 125, outputItemID = 2307, reagentData = {[2318] = 7, [2320] = 2}, abilityRowID = 1359}, -- Fine Leather Boots
                    {recipeID = 2167, skillupLow = 100, skillupHigh = 125, outputItemID = 2315, reagentData = {[2319] = 4, [2321] = 2, [4340] = 1}, abilityRowID = 1369}, -- Dark Leather Boots
                    {recipeID = 1255116, skillupLow = 110, skillupHigh = 135, outputItemID = 252444, reagentData = {[2318] = 14, [4231] = 4, [249427] = 3, [2321] = 1, [5498] = 3}, abilityRowID = 55177}, -- Wisdom's Leather Boots
                    {recipeID = 1255117, skillupLow = 110, skillupHigh = 135, outputItemID = 252443, reagentData = {[2318] = 14, [4231] = 4, [249427] = 3, [2321] = 1, [249409] = 3}, abilityRowID = 55178}, -- Stormrider's Leather Boots
                    {recipeID = 1255118, skillupLow = 110, skillupHigh = 135, outputItemID = 252442, reagentData = {[2318] = 14, [4231] = 4, [249427] = 3, [2321] = 1, [249410] = 3}, abilityRowID = 55179}, -- Totemic Leather Boots
                    {recipeID = 1255119, skillupLow = 110, skillupHigh = 135, outputItemID = 252441, reagentData = {[2318] = 14, [4231] = 4, [249427] = 3, [2321] = 1, [2458] = 3}, abilityRowID = 55180}, -- Defender's Leather Boots
                    {recipeID = 1255120, skillupLow = 110, skillupHigh = 135, outputItemID = 252440, reagentData = {[2318] = 14, [4231] = 4, [249427] = 3, [2321] = 1, [6470] = 3}, abilityRowID = 55181}, -- Trapper's Leather Boots
                    {recipeID = 1255121, skillupLow = 110, skillupHigh = 135, outputItemID = 252439, reagentData = {[2318] = 14, [4231] = 4, [249427] = 3, [2321] = 1, [1210] = 3}, abilityRowID = 55182}, -- Brawler's Leather Boots
                    {recipeID = 1255103, skillupLow = 135, skillupHigh = 160, outputItemID = 252449, reagentData = {[4233] = 1, [2319] = 6, [2321] = 1}, abilityRowID = 55164}, -- Hillman's Leather Boots
                    {recipeID = 9207, skillupLow = 195, skillupHigh = 215, outputItemID = 7390, reagentData = {[4234] = 8, [7428] = 2, [3824] = 1, [4291] = 2}, abilityRowID = 5056}, -- Dusky Boots
                    {recipeID = 9208, skillupLow = 195, skillupHigh = 215, outputItemID = 7391, reagentData = {[4234] = 10, [2459] = 2, [4337] = 2, [4291] = 1}, abilityRowID = 5057}, -- Swift Boots
                    {recipeID = 1255060, skillupLow = 205, skillupHigh = 205, outputItemID = 252533, reagentData = {[4234] = 8, [4233] = 2, [5500] = 2}, abilityRowID = 55121}, -- Mender's Leather Shoes
                    {recipeID = 1255061, skillupLow = 205, skillupHigh = 205, outputItemID = 252532, reagentData = {[4234] = 8, [4233] = 2, [7070] = 2}, abilityRowID = 55122}, -- Skycaller's Leather Shoes
                    {recipeID = 1255062, skillupLow = 205, skillupHigh = 205, outputItemID = 252466, reagentData = {[4234] = 8, [4233] = 2, [7067] = 2}, abilityRowID = 55123}, -- Warden's Leather Shoes
                    {recipeID = 1255063, skillupLow = 205, skillupHigh = 205, outputItemID = 252531, reagentData = {[4234] = 8, [4233] = 2, [3182] = 2}, abilityRowID = 55124}, -- Skulker's Leather Shoes
                    {recipeID = 1255064, skillupLow = 205, skillupHigh = 205, outputItemID = 252465, reagentData = {[4234] = 8, [4233] = 2, [1529] = 2}, abilityRowID = 55125}, -- Prowler's Leather Shoes
                    {recipeID = 10558, skillupLow = 230, skillupHigh = 250, outputItemID = 8197, reagentData = {[4304] = 16, [8343] = 2}, abilityRowID = 5691}, -- Nightscape Boots
                    {recipeID = 10566, skillupLow = 240, skillupHigh = 260, outputItemID = 8213, reagentData = {[4304] = 14, [8153] = 4, [8172] = 2}, abilityRowID = 5695}, -- Wild Leather Boots
                    {recipeID = 1255043, skillupLow = 255, skillupHigh = 275, outputItemID = 252472, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [5500] = 6, [249427] = 4}, abilityRowID = 55104}, -- Mender's Leather Boots
                    {recipeID = 1255044, skillupLow = 255, skillupHigh = 275, outputItemID = 252471, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [7070] = 6, [249427] = 4}, abilityRowID = 55105}, -- Skycaller's Leather Boots
                    {recipeID = 1255045, skillupLow = 255, skillupHigh = 275, outputItemID = 252470, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [7067] = 6, [249427] = 4}, abilityRowID = 55106}, -- Warden's Leather Boots
                    {recipeID = 1255046, skillupLow = 255, skillupHigh = 275, outputItemID = 252469, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [3182] = 6, [249427] = 4}, abilityRowID = 55107}, -- Skulker's Leather Boots
                    {recipeID = 1255047, skillupLow = 255, skillupHigh = 275, outputItemID = 252468, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [1529] = 6, [249427] = 4}, abilityRowID = 55108}, -- Prowler's Leather Boots
                    {recipeID = 1255048, skillupLow = 255, skillupHigh = 275, outputItemID = 252467, reagentData = {[8170] = 8, [14341] = 1, [6260] = 1}, abilityRowID = 55109}, -- Blue Suede Shoes
                    {recipeID = 1255042, skillupLow = 260, skillupHigh = 280, outputItemID = 252545, reagentData = {[8170] = 8, [14341] = 1, [6261] = 1}, abilityRowID = 55103}, -- Tooled Leather Boots
                    {recipeID = 19063, skillupLow = 270, skillupHigh = 290, outputItemID = 15073, reagentData = {[8170] = 4, [15423] = 8, [14341] = 1}, abilityRowID = 10770}, -- Chimeric Boots
                    {recipeID = 19066, skillupLow = 270, skillupHigh = 290, outputItemID = 15071, reagentData = {[8170] = 4, [15422] = 6, [14341] = 1}, abilityRowID = 10773}, -- Frostsaber Boots
                    {recipeID = 1255028, skillupLow = 280, skillupHigh = 300, outputItemID = 252479, reagentData = {[8170] = 10, [14341] = 1, [2325] = 1}, abilityRowID = 55089}, -- Wicked Leather Boots
                    {recipeID = 44953, skillupLow = 285, skillupHigh = 290, outputItemID = 34086, reagentData = {[2840] = 1, [2997] = 1, [8170] = 4, [14341] = 1}, abilityRowID = 59526}, -- Winter Boots
                    {recipeID = 23705, skillupLow = 285, skillupHigh = 305, outputItemID = 19052, reagentData = {[8170] = 30, [12809] = 2, [7080] = 4, [15407] = 2, [14341] = 2}, abilityRowID = 12697}, -- Dawn Treaders
                    {recipeID = 1297128, skillupLow = 295, skillupHigh = 300, outputItemID = 275612, reagentData = {[8170] = 15, [12810] = 3, [7082] = 3, [14341] = 6}, abilityRowID = 58577}, -- Bileblister Boots
                    {recipeID = 1297131, skillupLow = 295, skillupHigh = 300, outputItemID = 275615, reagentData = {[8170] = 15, [12810] = 3, [7076] = 3, [14341] = 6}, abilityRowID = 58580}, -- Hivethrasher's Boots
                    {recipeID = 22922, skillupLow = 310, skillupHigh = 330, outputItemID = 18506, reagentData = {[8170] = 12, [7082] = 6, [11754] = 4, [15407] = 2, [14341] = 4}, abilityRowID = 12352}, -- Mongoose Boots
                    {recipeID = 20853, skillupLow = 315, skillupHigh = 335, outputItemID = 16982, reagentData = {[17012] = 20, [17010] = 6, [17011] = 2, [14341] = 2}, abilityRowID = 11858}, -- Corehound Boots
                    {recipeID = 1292924, skillupLow = 320, skillupHigh = 330, outputItemID = 273887, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58349}, -- Grovekeeper Stompers
                    {recipeID = 1292928, skillupLow = 320, skillupHigh = 330, outputItemID = 273891, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58353}, -- Grovekeeper Sandals
                    {recipeID = 1292932, skillupLow = 320, skillupHigh = 330, outputItemID = 273895, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58357}, -- Grovekeeper Boots
                    {recipeID = 1292936, skillupLow = 320, skillupHigh = 330, outputItemID = 273899, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58361}, -- Grovekeeper Treads
                    {recipeID = 1292968, skillupLow = 320, skillupHigh = 330, outputItemID = 273931, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58369}, -- Grimstitch Boots
                    {recipeID = 28473, skillupLow = 320, skillupHigh = 340, outputItemID = 22760, reagentData = {[12810] = 6, [18512] = 2, [12803] = 2, [15407] = 2}, abilityRowID = 13948}, -- Bramblewood Boots
                },
            },
            [2561] = { -- Mail Helmets
                recipes = {
                    {recipeID = 10552, skillupLow = 225, skillupHigh = 245, outputItemID = 8191, reagentData = {[4304] = 14, [8167] = 24, [8343] = 1}, abilityRowID = 5687}, -- Turtle Scale Helm
                    {recipeID = 10570, skillupLow = 245, skillupHigh = 265, outputItemID = 8208, reagentData = {[4304] = 10, [8154] = 20, [8343] = 2}, abilityRowID = 5697}, -- Tough Scorpid Helm
                    {recipeID = 1254992, skillupLow = 260, skillupHigh = 280, outputItemID = 252581, reagentData = {[8170] = 4, [15408] = 6, [14341] = 1, [7069] = 2}, abilityRowID = 55053}, -- Charged Scorpid Helm
                    {recipeID = 1254976, skillupLow = 280, skillupHigh = 300, outputItemID = 252597, reagentData = {[8170] = 11, [15408] = 10, [14341] = 1}, abilityRowID = 55037}, -- Supple Scorpid Helm
                    {recipeID = 16728, skillupLow = 290, skillupHigh = 310, outputItemID = 12636, reagentData = {[8170] = 40, [12810] = 4, [8168] = 60, [12799] = 6, [12364] = 2, [14341] = 1}, abilityRowID = 55347}, -- Helm of the Great Chief
                    {recipeID = 19088, skillupLow = 290, skillupHigh = 310, outputItemID = 15080, reagentData = {[8170] = 8, [15408] = 12, [15407] = 1, [14341] = 1}, abilityRowID = 10795}, -- Heavy Scorpid Helm
                    {recipeID = 1254968, skillupLow = 320, skillupHigh = 340, outputItemID = 252605, reagentData = {[8170] = 20, [15416] = 40, [12810] = 12, [15407] = 4, [249429] = 10, [14341] = 2, [248825] = 20}, abilityRowID = 55029}, -- Black Dragonscale Helm
                    {recipeID = 1254969, skillupLow = 320, skillupHigh = 340, outputItemID = 252604, reagentData = {[8170] = 20, [15415] = 40, [12810] = 12, [15407] = 6, [249429] = 10, [14341] = 2, [248825] = 20}, abilityRowID = 55030}, -- Blue Dragonscale Helm
                },
            },
            [2562] = { -- Mail Pauldrons
                recipes = {
                    {recipeID = 1255004, skillupLow = 220, skillupHigh = 240, outputItemID = 252569, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [5500] = 3, [249427] = 2}, abilityRowID = 55065}, -- Mender's Mail Shoulder
                    {recipeID = 1255005, skillupLow = 220, skillupHigh = 240, outputItemID = 252568, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [3864] = 3, [249427] = 2}, abilityRowID = 55066}, -- Skirmisher's Mail Shoulder
                    {recipeID = 1255006, skillupLow = 220, skillupHigh = 240, outputItemID = 252567, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [7070] = 3, [249427] = 2}, abilityRowID = 55067}, -- Skycaller's Mail Shoulder
                    {recipeID = 1255007, skillupLow = 220, skillupHigh = 240, outputItemID = 252566, reagentData = {[4304] = 10, [4236] = 3, [249428] = 4, [4291] = 2, [7069] = 3, [249427] = 2}, abilityRowID = 55068}, -- Stalker's Mail Shoulder
                    {recipeID = 10564, skillupLow = 235, skillupHigh = 255, outputItemID = 8207, reagentData = {[4304] = 12, [8154] = 16, [8343] = 2}, abilityRowID = 5694}, -- Tough Scorpid Shoulders
                    {recipeID = 1254990, skillupLow = 270, skillupHigh = 290, outputItemID = 252583, reagentData = {[8170] = 4, [15408] = 8, [14341] = 1, [7069] = 2}, abilityRowID = 55051}, -- Charged Scorpid Shoulder
                    {recipeID = 1254981, skillupLow = 275, skillupHigh = 295, outputItemID = 252592, reagentData = {[8170] = 9, [15408] = 6, [14341] = 1}, abilityRowID = 55042}, -- Supple Scorpid Shoulder
                    {recipeID = 19089, skillupLow = 290, skillupHigh = 310, outputItemID = 15049, reagentData = {[8170] = 28, [15415] = 30, [12810] = 2, [15407] = 1, [14341] = 1}, abilityRowID = 10793}, -- Blue Dragonscale Shoulders
                    {recipeID = 19100, skillupLow = 300, skillupHigh = 320, outputItemID = 15081, reagentData = {[8170] = 14, [15408] = 14, [15407] = 1, [14341] = 2}, abilityRowID = 10804}, -- Heavy Scorpid Shoulders
                    {recipeID = 1306529, skillupLow = 310, skillupHigh = 325, outputItemID = 279255, reagentData = {[274030] = 2, [248824] = 1, [248825] = 12}, abilityRowID = 58886}, -- Eternity Pauldrons
                    {recipeID = 19094, skillupLow = 310, skillupHigh = 330, outputItemID = 15051, reagentData = {[8170] = 44, [15416] = 45, [12810] = 2, [15407] = 1, [14341] = 1}, abilityRowID = 10797}, -- Black Dragonscale Shoulders
                    {recipeID = 1292939, skillupLow = 320, skillupHigh = 330, outputItemID = 273902, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58367}, -- Wildstalker's Spaulders
                    {recipeID = 1292971, skillupLow = 320, skillupHigh = 330, outputItemID = 273934, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58375}, -- Spiritcaller Mantle
                    {recipeID = 1292975, skillupLow = 320, skillupHigh = 330, outputItemID = 273938, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58379}, -- Spiritcaller Epaulets
                    {recipeID = 1299916, skillupLow = 320, skillupHigh = 330, outputItemID = 276540, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58668}, -- Spiritcaller Spaulders
                },
            },
            [2563] = { -- Mail Chestguards
                recipes = {
                    {recipeID = 1252995, skillupLow = 0, skillupHigh = 0, outputItemID = 251707, reagentData = {[251651] = 6, [8170] = 32, [7082] = 2}, abilityRowID = 54852}, -- Beastmender's Adaptive Robe
                    {recipeID = 1252998, skillupLow = 0, skillupHigh = 0, outputItemID = 251710, reagentData = {[251651] = 6, [8170] = 32, [7076] = 2}, abilityRowID = 54855}, -- Dinomender's Adaptive Tunic
                    {recipeID = 10511, skillupLow = 205, skillupHigh = 225, outputItemID = 8189, reagentData = {[4304] = 6, [8167] = 12, [8343] = 1}, abilityRowID = 5672}, -- Turtle Scale Breastplate
                    {recipeID = 10525, skillupLow = 215, skillupHigh = 235, outputItemID = 8203, reagentData = {[4304] = 12, [8154] = 12, [4291] = 4}, abilityRowID = 5676}, -- Tough Scorpid Breastplate
                    {recipeID = 10650, skillupLow = 250, skillupHigh = 270, outputItemID = 8367, reagentData = {[4304] = 40, [8165] = 30, [8343] = 4, [8172] = 4}, abilityRowID = 5702}, -- Dragonscale Breastplate
                    {recipeID = 19050, skillupLow = 255, skillupHigh = 275, outputItemID = 15045, reagentData = {[8170] = 20, [15412] = 25, [14341] = 2}, abilityRowID = 10760}, -- Green Dragonscale Breastplate
                    {recipeID = 19051, skillupLow = 260, skillupHigh = 280, outputItemID = 15076, reagentData = {[8170] = 6, [15408] = 6, [14341] = 1}, abilityRowID = 10761}, -- Heavy Scorpid Vest
                    {recipeID = 16650, skillupLow = 265, skillupHigh = 285, outputItemID = 12624, reagentData = {[8170] = 40, [12810] = 2, [12803] = 4, [8153] = 4, [12364] = 1, [14341] = 1}, abilityRowID = 55344}, -- Wildthorn Mail
                    {recipeID = 19077, skillupLow = 280, skillupHigh = 300, outputItemID = 15048, reagentData = {[8170] = 28, [15415] = 30, [15407] = 1, [14341] = 1}, abilityRowID = 10783}, -- Blue Dragonscale Breastplate
                    {recipeID = 1254975, skillupLow = 280, skillupHigh = 300, outputItemID = 252598, reagentData = {[8170] = 6, [15408] = 12, [14341] = 1, [7069] = 2}, abilityRowID = 55036}, -- Charged Scorpid Vest
                    {recipeID = 19085, skillupLow = 285, skillupHigh = 305, outputItemID = 15050, reagentData = {[8170] = 40, [15416] = 60, [15407] = 1, [14341] = 2}, abilityRowID = 10788}, -- Black Dragonscale Breastplate
                    {recipeID = 1254974, skillupLow = 290, skillupHigh = 310, outputItemID = 252599, reagentData = {[8170] = 20, [15408] = 10, [14341] = 1}, abilityRowID = 55035}, -- Supple Scorpid Vest
                    {recipeID = 16746, skillupLow = 295, skillupHigh = 310, outputItemID = 12641, reagentData = {[249427] = 20, [12810] = 30, [12364] = 6, [12800] = 6, [249429] = 10, [14341] = 2}, abilityRowID = 55349}, -- Invulnerable Mail
                    {recipeID = 19054, skillupLow = 310, skillupHigh = 330, outputItemID = 15047, reagentData = {[8170] = 40, [15414] = 30, [14341] = 1}, abilityRowID = 10764}, -- Red Dragonscale Breastplate
                    {recipeID = 24848, skillupLow = 310, skillupHigh = 330, outputItemID = 20479, reagentData = {[20500] = 3, [20498] = 40, [7078] = 2, [15407] = 2}, abilityRowID = 13064}, -- Spitfire Breastplate
                    {recipeID = 24851, skillupLow = 310, skillupHigh = 330, outputItemID = 20478, reagentData = {[20501] = 3, [20498] = 40, [18512] = 2, [15407] = 2}, abilityRowID = 13067}, -- Sandstalker Breastplate
                    {recipeID = 19106, skillupLow = 320, skillupHigh = 340, outputItemID = 15141, reagentData = {[8170] = 40, [15410] = 12, [15416] = 60, [14341] = 2}, abilityRowID = 10811}, -- Onyxia Scale Breastplate
                    {recipeID = 24703, skillupLow = 320, skillupHigh = 340, outputItemID = 20380, reagentData = {[12810] = 12, [20381] = 6, [12803] = 4, [15407] = 4, [14227] = 6}, abilityRowID = 13103}, -- Dreamscale Breastplate
                    {recipeID = 28222, skillupLow = 320, skillupHigh = 340, outputItemID = 22664, reagentData = {[22682] = 7, [15408] = 24, [7080] = 2, [15407] = 4, [14227] = 4}, abilityRowID = 13915}, -- Icy Scale Breastplate
                },
            },
            [2564] = { -- Mail Bracers
                recipes = {
                    {recipeID = 1252996, skillupLow = 0, skillupHigh = 0, outputItemID = 251708, reagentData = {[251651] = 2, [8170] = 12, [7069] = 2}, abilityRowID = 54853}, -- Beastmender's Adaptive Wristlinks
                    {recipeID = 1252999, skillupLow = 0, skillupHigh = 0, outputItemID = 251711, reagentData = {[251651] = 2, [8170] = 12, [7075] = 2}, abilityRowID = 54856}, -- Dinomender's Adaptive Wrists
                    {recipeID = 10518, skillupLow = 205, skillupHigh = 225, outputItemID = 8198, reagentData = {[4304] = 8, [8167] = 12, [8343] = 1}, abilityRowID = 5674}, -- Turtle Scale Bracers
                    {recipeID = 10533, skillupLow = 215, skillupHigh = 235, outputItemID = 8205, reagentData = {[4304] = 10, [8154] = 4, [4291] = 2}, abilityRowID = 5679}, -- Tough Scorpid Bracers
                    {recipeID = 1255000, skillupLow = 220, skillupHigh = 240, outputItemID = 252573, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [5500] = 4, [249427] = 3}, abilityRowID = 55061}, -- Mender's Mail Bracers
                    {recipeID = 1255001, skillupLow = 220, skillupHigh = 240, outputItemID = 252572, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [3864] = 4, [249427] = 3}, abilityRowID = 55062}, -- Skirmisher's Mail Bracers
                    {recipeID = 1255002, skillupLow = 220, skillupHigh = 240, outputItemID = 252571, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [7070] = 4, [249427] = 3}, abilityRowID = 55063}, -- Skycaller's Mail Bracers
                    {recipeID = 1255003, skillupLow = 220, skillupHigh = 240, outputItemID = 252570, reagentData = {[4304] = 12, [4236] = 4, [249428] = 6, [8343] = 2, [7069] = 4, [249427] = 3}, abilityRowID = 55064}, -- Stalker's Mail Bracers
                    {recipeID = 19048, skillupLow = 250, skillupHigh = 270, outputItemID = 15077, reagentData = {[8170] = 4, [15408] = 4, [14341] = 1}, abilityRowID = 10758}, -- Heavy Scorpid Bracers
                    {recipeID = 1254991, skillupLow = 270, skillupHigh = 290, outputItemID = 252582, reagentData = {[8170] = 7, [15408] = 2, [14341] = 1}, abilityRowID = 55052}, -- Supple Scorpid Bracers
                    {recipeID = 1254980, skillupLow = 275, skillupHigh = 295, outputItemID = 252593, reagentData = {[8170] = 2, [15408] = 4, [14341] = 1, [7069] = 2}, abilityRowID = 55041}, -- Charged Scorpid Bracers
                    {recipeID = 1306530, skillupLow = 310, skillupHigh = 325, outputItemID = 279256, reagentData = {[274030] = 1, [248824] = 1, [248825] = 10}, abilityRowID = 58887}, -- Tranquil Wristguards
                    {recipeID = 22923, skillupLow = 310, skillupHigh = 330, outputItemID = 18508, reagentData = {[8170] = 12, [18512] = 8, [15420] = 60, [15407] = 4, [14341] = 4}, abilityRowID = 12353}, -- Swift Flight Bracers
                    {recipeID = 24846, skillupLow = 310, skillupHigh = 330, outputItemID = 20481, reagentData = {[20500] = 1, [20498] = 20, [7078] = 2}, abilityRowID = 13062}, -- Spitfire Bracers
                    {recipeID = 24849, skillupLow = 310, skillupHigh = 330, outputItemID = 20476, reagentData = {[20501] = 1, [20498] = 20, [18512] = 2}, abilityRowID = 13065}, -- Sandstalker Bracers
                    {recipeID = 28224, skillupLow = 320, skillupHigh = 340, outputItemID = 22665, reagentData = {[22682] = 4, [15408] = 16, [7080] = 2, [15407] = 2, [14227] = 4}, abilityRowID = 13914}, -- Icy Scale Bracers
                },
            },
            [2565] = { -- Mail Gauntlets
                recipes = {
                    {recipeID = 10509, skillupLow = 200, skillupHigh = 220, outputItemID = 8187, reagentData = {[4304] = 6, [8167] = 8, [8343] = 1}, abilityRowID = 5671}, -- Turtle Scale Gloves
                    {recipeID = 10542, skillupLow = 220, skillupHigh = 240, outputItemID = 8204, reagentData = {[4304] = 6, [8154] = 8, [4291] = 2}, abilityRowID = 5680}, -- Tough Scorpid Gloves
                    {recipeID = 10619, skillupLow = 220, skillupHigh = 240, outputItemID = 8347, reagentData = {[4304] = 24, [8165] = 12, [8343] = 4, [8172] = 2}, abilityRowID = 5683}, -- Dragonscale Gauntlets
                    {recipeID = 1254986, skillupLow = 255, skillupHigh = 255, outputItemID = 252587, reagentData = {[4304] = 16, [8172] = 2, [5500] = 4}, abilityRowID = 55047}, -- Mender's Mail Gauntlets
                    {recipeID = 1254987, skillupLow = 255, skillupHigh = 255, outputItemID = 252586, reagentData = {[4304] = 16, [8172] = 2, [3864] = 4}, abilityRowID = 55048}, -- Skirmisher's Mail Gauntlets
                    {recipeID = 1254988, skillupLow = 255, skillupHigh = 255, outputItemID = 252585, reagentData = {[4304] = 16, [8172] = 2, [7070] = 4}, abilityRowID = 55049}, -- Skycaller's Mail Gauntlets
                    {recipeID = 1254989, skillupLow = 255, skillupHigh = 255, outputItemID = 252584, reagentData = {[4304] = 16, [8172] = 2, [7069] = 4}, abilityRowID = 55050}, -- Stalker's Mail Gauntlets
                    {recipeID = 19064, skillupLow = 270, skillupHigh = 290, outputItemID = 15078, reagentData = {[8170] = 6, [15408] = 8, [14341] = 1}, abilityRowID = 10771}, -- Heavy Scorpid Gauntlets
                    {recipeID = 24655, skillupLow = 275, skillupHigh = 295, outputItemID = 20296, reagentData = {[8170] = 20, [15412] = 30, [15407] = 1, [14341] = 2}, abilityRowID = 13042}, -- Green Dragonscale Gauntlets
                    {recipeID = 1254977, skillupLow = 275, skillupHigh = 295, outputItemID = 252596, reagentData = {[8170] = 4, [15408] = 8, [14341] = 1, [7069] = 2}, abilityRowID = 55038}, -- Charged Scorpid Gauntlets
                    {recipeID = 1297132, skillupLow = 290, skillupHigh = 295, outputItemID = 275616, reagentData = {[15408] = 5, [12810] = 3, [7078] = 3, [14341] = 6}, abilityRowID = 58581}, -- Scalegut Clenchers
                    {recipeID = 1297135, skillupLow = 290, skillupHigh = 295, outputItemID = 275619, reagentData = {[15408] = 5, [12810] = 3, [7080] = 3, [14341] = 6}, abilityRowID = 58584}, -- Broodwatcher's Clenchers
                    {recipeID = 16661, skillupLow = 290, skillupHigh = 310, outputItemID = 12632, reagentData = {[8170] = 20, [12810] = 4, [7080] = 4, [12361] = 4, [14341] = 1}, abilityRowID = 55346}, -- Storm Gauntlets
                    {recipeID = 24847, skillupLow = 305, skillupHigh = 325, outputItemID = 20480, reagentData = {[20500] = 2, [20498] = 30, [7078] = 2, [15407] = 1}, abilityRowID = 13063}, -- Spitfire Gauntlets
                    {recipeID = 1306531, skillupLow = 310, skillupHigh = 325, outputItemID = 279257, reagentData = {[274030] = 2, [248824] = 1, [248825] = 12}, abilityRowID = 58888}, -- Mourning Handguards
                    {recipeID = 24850, skillupLow = 310, skillupHigh = 330, outputItemID = 20477, reagentData = {[20501] = 2, [20498] = 30, [18512] = 2, [15407] = 1}, abilityRowID = 13066}, -- Sandstalker Gauntlets
                    {recipeID = 1292938, skillupLow = 320, skillupHigh = 330, outputItemID = 273901, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58366}, -- Wildstalker's Gauntlets
                    {recipeID = 1292970, skillupLow = 320, skillupHigh = 330, outputItemID = 273933, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58374}, -- Spiritcaller Gloves
                    {recipeID = 1292974, skillupLow = 320, skillupHigh = 330, outputItemID = 273937, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58378}, -- Spiritcaller Gauntlets
                    {recipeID = 1299915, skillupLow = 320, skillupHigh = 330, outputItemID = 276539, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58667}, -- Spiritcaller Grips
                    {recipeID = 23708, skillupLow = 320, skillupHigh = 340, outputItemID = 19157, reagentData = {[17010] = 5, [17011] = 2, [17012] = 4, [12607] = 4, [15407] = 4, [14227] = 4}, abilityRowID = 12701}, -- Chromatic Gauntlets
                    {recipeID = 28223, skillupLow = 320, skillupHigh = 340, outputItemID = 22666, reagentData = {[22682] = 5, [15408] = 16, [7080] = 2, [15407] = 3, [14227] = 4}, abilityRowID = 13916}, -- Icy Scale Gauntlets
                },
            },
            [2566] = { -- Mail Belts
                recipes = {
                    {recipeID = 1252997, skillupLow = 0, skillupHigh = 0, outputItemID = 251709, reagentData = {[251651] = 3, [8170] = 24, [7081] = 2}, abilityRowID = 54854}, -- Beastmender's Adaptive Girdle
                    {recipeID = 1253000, skillupLow = 0, skillupHigh = 0, outputItemID = 251712, reagentData = {[251651] = 3, [8170] = 24, [7067] = 2}, abilityRowID = 54857}, -- Dinomender's Adaptive Chain
                    {recipeID = 1254998, skillupLow = 250, skillupHigh = 270, outputItemID = 252575, reagentData = {[8170] = 6, [15408] = 6, [14341] = 1}, abilityRowID = 55059}, -- Charged Scorpid Belt
                    {recipeID = 1254982, skillupLow = 270, skillupHigh = 290, outputItemID = 252591, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [5500] = 8, [249427] = 5}, abilityRowID = 55043}, -- Mender's Mail Belt
                    {recipeID = 1254983, skillupLow = 270, skillupHigh = 290, outputItemID = 252590, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [3864] = 8, [249427] = 5}, abilityRowID = 55044}, -- Skirmisher's Mail Belt
                    {recipeID = 1254984, skillupLow = 270, skillupHigh = 290, outputItemID = 252589, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [7070] = 8, [249427] = 5}, abilityRowID = 55045}, -- Skycaller's Mail Belt
                    {recipeID = 1254985, skillupLow = 270, skillupHigh = 290, outputItemID = 252588, reagentData = {[8170] = 12, [8172] = 4, [249428] = 10, [8343] = 2, [7069] = 8, [249427] = 5}, abilityRowID = 55046}, -- Stalker's Mail Belt
                    {recipeID = 19070, skillupLow = 275, skillupHigh = 295, outputItemID = 15082, reagentData = {[8170] = 6, [15408] = 8, [14341] = 1}, abilityRowID = 10776}, -- Heavy Scorpid Belt
                    {recipeID = 1254978, skillupLow = 275, skillupHigh = 295, outputItemID = 252595, reagentData = {[8170] = 9, [15408] = 6, [14341] = 1}, abilityRowID = 55039}, -- Supple Scorpid Belt
                    {recipeID = 23628, skillupLow = 285, skillupHigh = 305, outputItemID = 19043, reagentData = {[8170] = 12, [7076] = 3, [12803] = 3, [14341] = 1}, abilityRowID = 55345}, -- Heavy Timbermaw Belt
                    {recipeID = 1297133, skillupLow = 295, skillupHigh = 300, outputItemID = 275617, reagentData = {[15408] = 7, [12810] = 3, [7078] = 3, [14341] = 6}, abilityRowID = 58582}, -- Scalegut Belt
                    {recipeID = 1297136, skillupLow = 295, skillupHigh = 300, outputItemID = 275620, reagentData = {[15408] = 7, [12810] = 3, [7080] = 3, [14341] = 6}, abilityRowID = 58585}, -- Broodwatcher's Belt
                },
            },
            [2567] = { -- Mail Legguards
                recipes = {
                    {recipeID = 10556, skillupLow = 230, skillupHigh = 250, outputItemID = 8185, reagentData = {[4304] = 14, [8167] = 28, [8343] = 1}, abilityRowID = 5690}, -- Turtle Scale Leggings
                    {recipeID = 10568, skillupLow = 240, skillupHigh = 260, outputItemID = 8206, reagentData = {[4304] = 14, [8154] = 8, [8343] = 2}, abilityRowID = 5696}, -- Tough Scorpid Leggings
                    {recipeID = 1254993, skillupLow = 260, skillupHigh = 280, outputItemID = 252580, reagentData = {[8170] = 9, [15408] = 4, [14341] = 1}, abilityRowID = 55054}, -- Supple Scorpid Leggings
                    {recipeID = 19060, skillupLow = 265, skillupHigh = 285, outputItemID = 15046, reagentData = {[8170] = 20, [15412] = 25, [14341] = 1}, abilityRowID = 10767}, -- Green Dragonscale Leggings
                    {recipeID = 19075, skillupLow = 280, skillupHigh = 300, outputItemID = 15079, reagentData = {[8170] = 8, [15408] = 12, [14341] = 1}, abilityRowID = 10781}, -- Heavy Scorpid Leggings
                    {recipeID = 1254973, skillupLow = 290, skillupHigh = 310, outputItemID = 252600, reagentData = {[8170] = 12, [15408] = 14, [14341] = 1, [7069] = 2}, abilityRowID = 55034}, -- Charged Scorpid Leggings
                    {recipeID = 19107, skillupLow = 310, skillupHigh = 330, outputItemID = 15052, reagentData = {[8170] = 40, [15416] = 60, [12810] = 4, [15407] = 1, [14341] = 2}, abilityRowID = 10808}, -- Black Dragonscale Leggings
                    {recipeID = 24654, skillupLow = 310, skillupHigh = 330, outputItemID = 20295, reagentData = {[8170] = 28, [15415] = 36, [15407] = 2, [14341] = 2}, abilityRowID = 13043}, -- Blue Dragonscale Leggings
                    {recipeID = 1292937, skillupLow = 320, skillupHigh = 330, outputItemID = 273900, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58368}, -- Wildstalker's Legguards
                    {recipeID = 1292969, skillupLow = 320, skillupHigh = 330, outputItemID = 273932, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58376}, -- Spiritcaller Kilt
                    {recipeID = 1292973, skillupLow = 320, skillupHigh = 330, outputItemID = 273936, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58380}, -- Spiritcaller Pants
                    {recipeID = 1299914, skillupLow = 320, skillupHigh = 330, outputItemID = 276538, reagentData = {[274030] = 5, [15407] = 4, [248825] = 24, [14341] = 8}, abilityRowID = 58669}, -- Spiritcaller Leggings
                    {recipeID = 1254967, skillupLow = 320, skillupHigh = 340, outputItemID = 252606, reagentData = {[8170] = 20, [15408] = 40, [12810] = 12, [15407] = 4, [249429] = 10, [14341] = 2, [248825] = 20}, abilityRowID = 55028}, -- Pristine Scorpid Leggings
                    {recipeID = 1254970, skillupLow = 320, skillupHigh = 340, outputItemID = 252603, reagentData = {[8170] = 20, [15414] = 40, [12810] = 12, [15407] = 4, [249429] = 10, [14341] = 2, [248825] = 20}, abilityRowID = 55031}, -- Red Dragonscale Leggings
                },
            },
            [2568] = { -- Mail Boots
                recipes = {
                    {recipeID = 1255008, skillupLow = 205, skillupHigh = 205, outputItemID = 252565, reagentData = {[4234] = 8, [4233] = 2, [5500] = 2}, abilityRowID = 55069}, -- Mender's Mail Boots
                    {recipeID = 1255009, skillupLow = 205, skillupHigh = 205, outputItemID = 252564, reagentData = {[4234] = 8, [4233] = 2, [3864] = 2}, abilityRowID = 55070}, -- Skirmisher's Mail Boots
                    {recipeID = 1255010, skillupLow = 205, skillupHigh = 205, outputItemID = 252563, reagentData = {[4234] = 8, [4233] = 2, [7070] = 2}, abilityRowID = 55071}, -- Skycaller's Mail Boots
                    {recipeID = 1255011, skillupLow = 205, skillupHigh = 205, outputItemID = 252562, reagentData = {[4234] = 8, [4233] = 2, [7069] = 2}, abilityRowID = 55072}, -- Stalker's Mail Boots
                    {recipeID = 10554, skillupLow = 230, skillupHigh = 250, outputItemID = 8209, reagentData = {[4304] = 12, [8154] = 12, [4291] = 6}, abilityRowID = 5689}, -- Tough Scorpid Boots
                    {recipeID = 1254999, skillupLow = 250, skillupHigh = 270, outputItemID = 252574, reagentData = {[8170] = 12, [15408] = 4, [14341] = 1}, abilityRowID = 55060}, -- Supple Scorpid Boots
                    {recipeID = 1254994, skillupLow = 255, skillupHigh = 275, outputItemID = 252579, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [5500] = 6, [249427] = 4}, abilityRowID = 55055}, -- Mender's Mail Sabatons
                    {recipeID = 1254995, skillupLow = 255, skillupHigh = 275, outputItemID = 252578, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [3864] = 6, [249427] = 4}, abilityRowID = 55056}, -- Skirmisher's Mail Sabatons
                    {recipeID = 1254996, skillupLow = 255, skillupHigh = 275, outputItemID = 252577, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [7070] = 6, [249427] = 4}, abilityRowID = 55057}, -- Skycaller's Mail Sabatons
                    {recipeID = 1254997, skillupLow = 255, skillupHigh = 275, outputItemID = 252576, reagentData = {[4304] = 16, [8172] = 2, [249428] = 8, [8343] = 2, [7069] = 6, [249427] = 4}, abilityRowID = 55058}, -- Stalker's Mail Sabatons
                    {recipeID = 1254979, skillupLow = 275, skillupHigh = 295, outputItemID = 252594, reagentData = {[8170] = 6, [15408] = 8, [14341] = 1}, abilityRowID = 55040}, -- Heavy Scorpid Boots
                    {recipeID = 1297134, skillupLow = 295, skillupHigh = 300, outputItemID = 275618, reagentData = {[15408] = 6, [12810] = 3, [7078] = 3, [14341] = 6}, abilityRowID = 58583}, -- Scalegut Treaders
                    {recipeID = 1297137, skillupLow = 295, skillupHigh = 300, outputItemID = 275621, reagentData = {[15408] = 6, [12810] = 3, [7080] = 3, [14341] = 6}, abilityRowID = 58586}, -- Broodwatcher's Treaders
                    {recipeID = 23629, skillupLow = 300, skillupHigh = 320, outputItemID = 19048, reagentData = {[8170] = 20, [7076] = 6, [12803] = 6, [14341] = 1}, abilityRowID = 55348}, -- Heavy Timbermaw Boots
                    {recipeID = 1254971, skillupLow = 300, skillupHigh = 320, outputItemID = 252602, reagentData = {[8170] = 12, [15408] = 14, [14341] = 1, [7069] = 2}, abilityRowID = 55032}, -- Charged Scorpid Boots
                    {recipeID = 1254972, skillupLow = 300, skillupHigh = 320, outputItemID = 252601, reagentData = {[8170] = 20, [15408] = 10, [14341] = 1}, abilityRowID = 55033}, -- Supple Scorpid Sabatons
                    {recipeID = 1292940, skillupLow = 320, skillupHigh = 330, outputItemID = 273903, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58365}, -- Wildstalker's Greaves
                    {recipeID = 1292972, skillupLow = 320, skillupHigh = 330, outputItemID = 273935, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58373}, -- Spiritcaller Boots
                    {recipeID = 1292976, skillupLow = 320, skillupHigh = 330, outputItemID = 273939, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58377}, -- Spiritcaller Greaves
                    {recipeID = 1299917, skillupLow = 320, skillupHigh = 330, outputItemID = 276541, reagentData = {[274030] = 3, [15407] = 2, [248825] = 18, [14341] = 8}, abilityRowID = 58666}, -- Spiritcaller Treads
                    {recipeID = 20855, skillupLow = 320, skillupHigh = 340, outputItemID = 16984, reagentData = {[12810] = 6, [15416] = 30, [17010] = 4, [17011] = 3, [14341] = 2}, abilityRowID = 11860}, -- Black Dragonscale Boots
                },
            },
            [2569] = { -- Armor Kits
                recipes = {
                    {recipeID = 2152, skillupLow = 30, skillupHigh = 60, outputItemID = 2304, reagentData = {[2318] = 1}, abilityRowID = 1356}, -- Light Armor Kit
                    {recipeID = 2165, skillupLow = 90, skillupHigh = 105, outputItemID = 2313, reagentData = {[2319] = 4, [2320] = 1}, abilityRowID = 1367}, -- Medium Armor Kit
                    {recipeID = 1255123, skillupLow = 95, skillupHigh = 110, outputItemID = 252437, reagentData = {[2313] = 1, [10940] = 2, [2454] = 2}, abilityRowID = 55184}, -- Forceful Medium Armor Kit
                    {recipeID = 1255124, skillupLow = 95, skillupHigh = 110, outputItemID = 252436, reagentData = {[2313] = 1, [10940] = 2, [2455] = 2}, abilityRowID = 55185}, -- Mystic Medium Armor Kit
                    {recipeID = 3780, skillupLow = 145, skillupHigh = 165, outputItemID = 4265, reagentData = {[4234] = 5, [2321] = 1}, abilityRowID = 2199}, -- Heavy Armor Kit
                    {recipeID = 1255095, skillupLow = 155, skillupHigh = 175, outputItemID = 252453, reagentData = {[4265] = 1, [11083] = 2, [6662] = 2}, abilityRowID = 55156}, -- Forceful Heavy Armor Kit
                    {recipeID = 1255096, skillupLow = 155, skillupHigh = 175, outputItemID = 252452, reagentData = {[4265] = 1, [11083] = 2, [3385] = 2}, abilityRowID = 55157}, -- Mystic Heavy Armor Kit
                    {recipeID = 10487, skillupLow = 195, skillupHigh = 215, outputItemID = 8173, reagentData = {[4304] = 5, [4291] = 1}, abilityRowID = 5667}, -- Thick Armor Kit
                    {recipeID = 1255073, skillupLow = 205, skillupHigh = 225, outputItemID = 252463, reagentData = {[8173] = 1, [11137] = 2, [3391] = 2}, abilityRowID = 55134}, -- Forceful Thick Armor Kit
                    {recipeID = 1255074, skillupLow = 205, skillupHigh = 225, outputItemID = 252462, reagentData = {[8173] = 1, [11137] = 2, [3827] = 2}, abilityRowID = 55135}, -- Mystic Thick Armor Kit
                    {recipeID = 19058, skillupLow = 225, skillupHigh = 245, outputItemID = 15564, reagentData = {[8170] = 5}, abilityRowID = 10757}, -- Rugged Armor Kit
                    {recipeID = 1254965, skillupLow = 235, skillupHigh = 255, outputItemID = 252488, reagentData = {[15564] = 1, [11176] = 2, [9206] = 2, [249429] = 1, [248824] = 1}, abilityRowID = 55026}, -- Forceful Rugged Armor Kit
                    {recipeID = 1254966, skillupLow = 235, skillupHigh = 255, outputItemID = 252487, reagentData = {[15564] = 1, [11176] = 2, [13444] = 2, [249429] = 1, [248824] = 1}, abilityRowID = 55027}, -- Mystic Rugged Armor Kit
                    {recipeID = 1306532, skillupLow = 310, skillupHigh = 325, outputItemID = 279258, reagentData = {[248825] = 22, [14341] = 3}, abilityRowID = 58889}, -- Wild Leather Armor Kit
                    {recipeID = 22727, skillupLow = 320, skillupHigh = 340, outputItemID = 18251, reagentData = {[17012] = 3, [14341] = 2}, abilityRowID = 12298}, -- Core Armor Kit
                },
            },
            [2570] = { -- Quivers
                recipes = {
                    {recipeID = 9060, skillupLow = 55, skillupHigh = 85, outputItemID = 7278, reagentData = {[2318] = 4, [2320] = 2}, abilityRowID = 4989}, -- Light Leather Quiver
                    {recipeID = 9193, skillupLow = 145, skillupHigh = 165, outputItemID = 7371, reagentData = {[4234] = 8, [2321] = 2}, abilityRowID = 5047}, -- Heavy Quiver
                    {recipeID = 14930, skillupLow = 220, skillupHigh = 240, outputItemID = 8217, reagentData = {[4304] = 12, [8172] = 1, [8949] = 1, [4291] = 4}, abilityRowID = 8056}, -- Quickdraw Quiver
                },
            },
            [2571] = { -- Ammo Pouches
                recipes = {
                    {recipeID = 9062, skillupLow = 55, skillupHigh = 85, outputItemID = 7279, reagentData = {[2318] = 3, [2320] = 4}, abilityRowID = 4990}, -- Small Leather Ammo Pouch
                    {recipeID = 9194, skillupLow = 145, skillupHigh = 165, outputItemID = 7372, reagentData = {[4234] = 8, [2321] = 2}, abilityRowID = 5048}, -- Heavy Leather Ammo Pouch
                    {recipeID = 14932, skillupLow = 220, skillupHigh = 240, outputItemID = 8218, reagentData = {[4304] = 10, [8172] = 1, [8951] = 1, [4291] = 6}, abilityRowID = 8057}, -- Thick Leather Ammo Pouch
                },
            },
            [2574] = { -- Camping
                recipes = {
                    {recipeID = 1229432, skillupLow = 20, skillupHigh = 25, outputItemID = 279978, reagentData = {[2318] = 5}, abilityRowID = 52647}, -- Camp Tent
                    {recipeID = 1263031, skillupLow = 140, skillupHigh = 145, outputItemID = 279941, reagentData = {[2319] = 5, [2321] = 3, [4470] = 2}, abilityRowID = 57015}, -- Tanning Rack
                    {recipeID = 1263079, skillupLow = 300, skillupHigh = 300, outputItemID = 279945, reagentData = {[273130] = 1, [8170] = 5, [14341] = 1}, abilityRowID = 57039}, -- Sewing Machine
                },
            },
            [2599] = { -- Miscellaneous
                recipes = {
                    {recipeID = 23190, skillupLow = 125, skillupHigh = 135, outputItemID = 18662, reagentData = {[4234] = 2, [2321] = 1}, abilityRowID = 12516}, -- Heavy Leather Ball
                    {recipeID = 22815, skillupLow = 285, skillupHigh = 295, outputItemID = 18258, reagentData = {[8170] = 4, [14048] = 2, [18240] = 1, [14341] = 1}, abilityRowID = 12326}, -- Gordok Ogre Suit
                },
            },
        },
    },
    [171] = { -- Alchemy
        skillLineID = 2937,
        categories = {
            [0] = { -- Unresolved category
                recipes = {
                    {recipeID = 1251750, skillupLow = 185, skillupHigh = 190, outputItemID = 250952, reagentData = {[8845] = 3, [3369] = 2, [8925] = 1}, abilityRowID = 54675}, -- Disorienting Smog Potion
                },
            },
            [2448] = { -- Reagents
                recipes = {
                    {recipeID = 1249630, skillupLow = 50, skillupHigh = 90, outputItemID = 249409, reagentData = {[249399] = 2, [3371] = 1}, abilityRowID = 54453}, -- Cerulean Dye
                    {recipeID = 1249633, skillupLow = 50, skillupHigh = 90, outputItemID = 249410, reagentData = {[249391] = 2, [3371] = 1}, abilityRowID = 54456}, -- Sulfuric Acid
                    {recipeID = 7836, skillupLow = 80, skillupHigh = 100, outputItemID = 6370, reagentData = {[6358] = 2, [3371] = 1}, abilityRowID = 4393}, -- Blackmouth Oil
                    {recipeID = 1249631, skillupLow = 130, skillupHigh = 155, outputItemID = 249430, reagentData = {[249424] = 2, [3372] = 1}, abilityRowID = 54454}, -- Magenta Dye
                    {recipeID = 7837, skillupLow = 150, skillupHigh = 170, outputItemID = 6371, outputMin = 2, outputMax = 2, reagentData = {[6359] = 2, [3371] = 1}, abilityRowID = 4394}, -- Fire Oil
                    {recipeID = 11456, skillupLow = 225, skillupHigh = 265, outputItemID = 9061, outputMin = 2, outputMax = 2, reagentData = {[4625] = 1, [9260] = 1, [3372] = 1}, abilityRowID = 6004}, -- Goblin Rocket Fuel
                    {recipeID = 1249632, skillupLow = 230, skillupHigh = 270, outputItemID = 249431, reagentData = {[249274] = 2, [8925] = 1}, abilityRowID = 54455}, -- Viridian Dye
                    {recipeID = 17551, skillupLow = 250, skillupHigh = 260, outputItemID = 13423, outputMin = 2, outputMax = 2, reagentData = {[13422] = 1, [3372] = 1}, abilityRowID = 9936}, -- Stonescale Oil
                    {recipeID = 11473, skillupLow = 260, skillupHigh = 300, outputItemID = 9210, outputMin = 2, outputMax = 2, reagentData = {[8845] = 2, [4342] = 1, [8925] = 1}, abilityRowID = 6016}, -- Ghost Dye
                    {recipeID = 22430, skillupLow = 315, skillupHigh = 330, outputItemID = 17967, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[15410] = 1}, abilityRowID = 12216, cooldown = 7200}, -- Refined Scale of Onyxia
                },
            },
            [2449] = { -- Potions
                recipes = {
                    {recipeID = 1251741, skillupLow = 35, skillupHigh = 40, outputItemID = 250944, reagentData = {[785] = 2, [2453] = 1, [3371] = 1}, abilityRowID = 54667}, -- Minor Mender's Potion
                    {recipeID = 1251729, skillupLow = 40, skillupHigh = 45, outputItemID = 250932, reagentData = {[765] = 1, [2447] = 1, [3371] = 1}, abilityRowID = 54655}, -- Minor Spellblasting Potion
                    {recipeID = 1251735, skillupLow = 45, skillupHigh = 50, outputItemID = 250938, reagentData = {[2449] = 1, [765] = 1, [3371] = 1}, abilityRowID = 54661}, -- Minor Frenzy Potion
                    {recipeID = 1251742, skillupLow = 85, skillupHigh = 90, outputItemID = 250945, reagentData = {[3356] = 2, [3357] = 2, [3372] = 1}, abilityRowID = 54668}, -- Lesser Mender's Potion
                    {recipeID = 1251730, skillupLow = 90, skillupHigh = 95, outputItemID = 250933, reagentData = {[785] = 1, [765] = 2, [3371] = 1}, abilityRowID = 54656}, -- Lesser Spellblasting Potion
                    {recipeID = 2335, skillupLow = 90, skillupHigh = 130, outputItemID = 2459, reagentData = {[2452] = 1, [2450] = 1, [3371] = 1}, abilityRowID = 1383}, -- Swiftness Potion
                    {recipeID = 6617, skillupLow = 90, skillupHigh = 130, outputItemID = 5631, reagentData = {[5635] = 1, [2450] = 1, [3371] = 1}, abilityRowID = 4007}, -- Rage Potion
                    {recipeID = 1251736, skillupLow = 95, skillupHigh = 100, outputItemID = 250939, reagentData = {[2450] = 1, [2449] = 2, [3371] = 1}, abilityRowID = 54662}, -- Lesser Frenzy Potion
                    {recipeID = 7255, skillupLow = 130, skillupHigh = 170, outputItemID = 6051, reagentData = {[2453] = 1, [2452] = 1, [3371] = 1}, abilityRowID = 4211}, -- Holy Protection Potion
                    {recipeID = 7841, skillupLow = 130, skillupHigh = 170, outputItemID = 6372, reagentData = {[2452] = 1, [6370] = 1, [3371] = 1}, abilityRowID = 4395}, -- Swim Speed Potion
                    {recipeID = 1251743, skillupLow = 135, skillupHigh = 140, outputItemID = 250946, reagentData = {[3819] = 2, [4625] = 2, [3372] = 1}, abilityRowID = 54669}, -- Mender's Potion
                    {recipeID = 3172, skillupLow = 135, skillupHigh = 175, outputItemID = 3384, reagentData = {[785] = 3, [3355] = 1, [3371] = 1}, abilityRowID = 1815}, -- Minor Magic Resistance Potion
                    {recipeID = 1251731, skillupLow = 140, skillupHigh = 145, outputItemID = 250934, reagentData = {[3355] = 1, [3369] = 1, [3371] = 1}, abilityRowID = 54657}, -- Spellblasting Potion
                    {recipeID = 1251737, skillupLow = 145, skillupHigh = 150, outputItemID = 250940, reagentData = {[3818] = 2, [2450] = 2, [3372] = 1}, abilityRowID = 54663}, -- Frenzy Potion
                    {recipeID = 7256, skillupLow = 160, skillupHigh = 200, outputItemID = 6048, reagentData = {[3369] = 1, [3356] = 1, [3372] = 1}, abilityRowID = 4213}, -- Shadow Protection Potion
                    {recipeID = 6624, skillupLow = 175, skillupHigh = 215, outputItemID = 5634, reagentData = {[6370] = 2, [3820] = 1, [3372] = 1}, abilityRowID = 4004}, -- Free Action Potion
                    {recipeID = 1251744, skillupLow = 185, skillupHigh = 190, outputItemID = 250947, reagentData = {[8836] = 2, [8831] = 1, [8925] = 1}, abilityRowID = 54670}, -- Greater Mender's Potion
                    {recipeID = 3448, skillupLow = 185, skillupHigh = 225, outputItemID = 3823, reagentData = {[3818] = 1, [3355] = 1, [3372] = 1}, abilityRowID = 1931}, -- Lesser Invisibility Potion
                    {recipeID = 1251732, skillupLow = 190, skillupHigh = 195, outputItemID = 250935, reagentData = {[3356] = 2, [3818] = 1, [3372] = 1}, abilityRowID = 54658}, -- Greater Spellblasting Potion
                    {recipeID = 1251738, skillupLow = 195, skillupHigh = 200, outputItemID = 250941, reagentData = {[4625] = 3, [3818] = 2, [3372] = 1}, abilityRowID = 54664}, -- Greater Frenzy Potion
                    {recipeID = 6618, skillupLow = 195, skillupHigh = 235, outputItemID = 5633, reagentData = {[5637] = 1, [3356] = 1, [3372] = 1}, abilityRowID = 4006}, -- Great Rage Potion
                    {recipeID = 7258, skillupLow = 205, skillupHigh = 245, outputItemID = 6050, reagentData = {[3819] = 1, [3821] = 1, [3372] = 1}, abilityRowID = 4210}, -- Frost Protection Potion
                    {recipeID = 7257, skillupLow = 210, skillupHigh = 250, outputItemID = 6049, reagentData = {[4402] = 1, [6371] = 1, [3372] = 1}, abilityRowID = 4209}, -- Fire Protection Potion
                    {recipeID = 7259, skillupLow = 210, skillupHigh = 250, outputItemID = 6052, reagentData = {[3357] = 1, [3820] = 1, [3372] = 1}, abilityRowID = 4212}, -- Nature Protection Potion
                    {recipeID = 11451, skillupLow = 220, skillupHigh = 260, outputItemID = 8956, reagentData = {[4625] = 1, [3821] = 1, [8925] = 1}, abilityRowID = 5999}, -- Oil of Immolation
                    {recipeID = 11452, skillupLow = 225, skillupHigh = 265, outputItemID = 9030, reagentData = {[7067] = 1, [3821] = 1, [8925] = 1}, abilityRowID = 6001}, -- Restorative Potion
                    {recipeID = 11453, skillupLow = 225, skillupHigh = 265, outputItemID = 9036, reagentData = {[3358] = 1, [8831] = 1, [8925] = 1}, abilityRowID = 6002}, -- Magic Resistance Potion
                    {recipeID = 4942, skillupLow = 230, skillupHigh = 270, outputItemID = 4623, reagentData = {[3858] = 1, [3821] = 1, [3372] = 1}, abilityRowID = 2909}, -- Lesser Stoneshield Potion
                    {recipeID = 1251745, skillupLow = 235, skillupHigh = 240, outputItemID = 250948, reagentData = {[8838] = 2, [8836] = 1, [8925] = 1}, abilityRowID = 54671}, -- Superior Mender's Potion
                    {recipeID = 1251733, skillupLow = 240, skillupHigh = 245, outputItemID = 250936, reagentData = {[3819] = 2, [3358] = 2, [3372] = 1}, abilityRowID = 54659}, -- Superior Spellblasting Potion
                    {recipeID = 1251739, skillupLow = 245, skillupHigh = 250, outputItemID = 250942, reagentData = {[8839] = 3, [4625] = 2, [8925] = 1}, abilityRowID = 54665}, -- Superior Frenzy Potion
                    {recipeID = 1251751, skillupLow = 250, skillupHigh = 255, outputItemID = 250953, reagentData = {[13465] = 2, [4625] = 2, [8925] = 1}, abilityRowID = 54676}, -- Dragonfire Potion
                    {recipeID = 11464, skillupLow = 250, skillupHigh = 290, outputItemID = 9172, reagentData = {[8845] = 1, [8838] = 1, [8925] = 1}, abilityRowID = 6010}, -- Invisibility Potion
                    {recipeID = 1251749, skillupLow = 270, skillupHigh = 275, outputItemID = 250951, reagentData = {[8845] = 2, [3369] = 2, [8925] = 1}, abilityRowID = 54674}, -- Caustic Smog Potion
                    {recipeID = 17552, skillupLow = 270, skillupHigh = 310, outputItemID = 13442, reagentData = {[8846] = 3, [8925] = 1}, abilityRowID = 9937}, -- Mighty Rage Potion
                    {recipeID = 3175, skillupLow = 275, skillupHigh = 315, outputItemID = 3387, reagentData = {[8839] = 2, [8845] = 1, [8925] = 1}, abilityRowID = 11316}, -- Limited Invulnerability Potion
                    {recipeID = 1251748, skillupLow = 280, skillupHigh = 285, outputItemID = 250950, reagentData = {[8846] = 3, [13466] = 2, [8925] = 1}, abilityRowID = 54673}, -- Potion of Venomous Blood
                    {recipeID = 1251747, skillupLow = 285, skillupHigh = 290, outputItemID = 250949, reagentData = {[13463] = 3, [8838] = 1, [18256] = 1}, abilityRowID = 54672}, -- Major Mender's Potion
                    {recipeID = 1251752, skillupLow = 285, skillupHigh = 290, outputItemID = 250954, reagentData = {[4625] = 2, [3819] = 2, [8925] = 1}, abilityRowID = 54677}, -- Potion of Elemental Siphoning
                    {recipeID = 1251753, skillupLow = 285, skillupHigh = 290, outputItemID = 250955, reagentData = {[8846] = 2, [13466] = 2, [18256] = 1}, abilityRowID = 54678}, -- Potion of Beast Culling
                    {recipeID = 1251734, skillupLow = 290, skillupHigh = 295, outputItemID = 250937, reagentData = {[13463] = 2, [13465] = 1, [18256] = 1}, abilityRowID = 54660}, -- Major Spellblasting Potion
                    {recipeID = 1251740, skillupLow = 295, skillupHigh = 300, outputItemID = 250943, reagentData = {[13466] = 3, [8839] = 2, [18256] = 1}, abilityRowID = 54666}, -- Major Frenzy Potion
                    {recipeID = 17570, skillupLow = 295, skillupHigh = 335, outputItemID = 13455, reagentData = {[13423] = 3, [10620] = 1, [8925] = 1}, abilityRowID = 9951}, -- Greater Stoneshield Potion
                    {recipeID = 17572, skillupLow = 300, skillupHigh = 340, outputItemID = 13462, reagentData = {[13467] = 2, [13466] = 2, [8925] = 1}, abilityRowID = 9953}, -- Purification Potion
                    {recipeID = 24367, skillupLow = 300, skillupHigh = 340, outputItemID = 20008, reagentData = {[13467] = 2, [13465] = 2, [10286] = 2, [8925] = 1}, abilityRowID = 12894}, -- Living Action Potion
                    {recipeID = 17574, skillupLow = 305, skillupHigh = 345, outputItemID = 13457, reagentData = {[7068] = 1, [13463] = 1, [8925] = 1}, abilityRowID = 9955}, -- Greater Fire Protection Potion
                    {recipeID = 17575, skillupLow = 305, skillupHigh = 345, outputItemID = 13456, reagentData = {[7070] = 1, [13463] = 1, [8925] = 1}, abilityRowID = 9956}, -- Greater Frost Protection Potion
                    {recipeID = 17576, skillupLow = 305, skillupHigh = 345, outputItemID = 13458, reagentData = {[7067] = 1, [13463] = 1, [8925] = 1}, abilityRowID = 9957}, -- Greater Nature Protection Potion
                    {recipeID = 17577, skillupLow = 305, skillupHigh = 345, outputItemID = 13461, reagentData = {[11176] = 1, [13463] = 1, [8925] = 1}, abilityRowID = 9958}, -- Greater Arcane Protection Potion
                    {recipeID = 17578, skillupLow = 305, skillupHigh = 345, outputItemID = 13459, reagentData = {[3824] = 1, [13463] = 1, [8925] = 1}, abilityRowID = 9959}, -- Greater Shadow Protection Potion
                    {recipeID = 17579, skillupLow = 305, skillupHigh = 345, outputItemID = 13460, reagentData = {[7069] = 1, [13463] = 1, [8925] = 1}, abilityRowID = 9960}, -- Greater Holy Protection Potion
                },
            },
            [2450] = { -- Elixirs
                recipes = {
                    {recipeID = 1245246, skillupLow = 10, skillupHigh = 15, outputItemID = 247754, reagentData = {[2447] = 1, [3371] = 1}, abilityRowID = 54210}, -- Minor Arcane Elixir
                    {recipeID = 1245250, skillupLow = 10, skillupHigh = 15, outputItemID = 247755, reagentData = {[765] = 1, [3371] = 1}, abilityRowID = 54211}, -- Elixir of Minor Force
                    {recipeID = 1250793, skillupLow = 20, skillupHigh = 25, outputItemID = 250344, reagentData = {[2449] = 2, [2447] = 1, [3371] = 1}, abilityRowID = 54551}, -- Elixir of Minor Spirit
                    {recipeID = 1250788, skillupLow = 30, skillupHigh = 35, outputItemID = 250339, reagentData = {[785] = 2, [3371] = 1}, abilityRowID = 54546}, -- Minor Mageblood Elixir
                    {recipeID = 1250779, skillupLow = 50, skillupHigh = 55, outputItemID = 250330, reagentData = {[785] = 2, [2453] = 1, [3371] = 1}, abilityRowID = 54537}, -- Minor Cleric's Elixir
                    {recipeID = 2329, skillupLow = 55, skillupHigh = 95, outputItemID = 2454, reagentData = {[2449] = 1, [765] = 1, [3371] = 1}, abilityRowID = 1378}, -- Elixir of Minor Strength
                    {recipeID = 7183, skillupLow = 55, skillupHigh = 95, outputItemID = 5997, reagentData = {[765] = 1, [2447] = 1, [3371] = 1}, abilityRowID = 4178}, -- Elixir of Minor Defense
                    {recipeID = 3170, skillupLow = 60, skillupHigh = 100, outputItemID = 3382, reagentData = {[2447] = 1, [2449] = 2, [3371] = 1}, abilityRowID = 1832}, -- Minor Troll's Blood Elixir
                    {recipeID = 1250794, skillupLow = 70, skillupHigh = 75, outputItemID = 250345, reagentData = {[3355] = 2, [785] = 1, [3371] = 1}, abilityRowID = 54552}, -- Elixir of Lesser Spirit
                    {recipeID = 1250789, skillupLow = 80, skillupHigh = 85, outputItemID = 250340, reagentData = {[3356] = 3, [3371] = 1}, abilityRowID = 54547}, -- Lesser Mageblood Elixir
                    {recipeID = 2334, skillupLow = 80, skillupHigh = 120, outputItemID = 2458, reagentData = {[2449] = 2, [2447] = 1, [3371] = 1}, abilityRowID = 1382}, -- Elixir of Minor Fortitude
                    {recipeID = 3230, skillupLow = 80, skillupHigh = 120, outputItemID = 2457, reagentData = {[2452] = 1, [765] = 1, [3371] = 1}, abilityRowID = 1833}, -- Elixir of Minor Agility
                    {recipeID = 1250780, skillupLow = 100, skillupHigh = 105, outputItemID = 250331, reagentData = {[3356] = 2, [3357] = 2, [3372] = 1}, abilityRowID = 54538}, -- Lesser Cleric's Elixir
                    {recipeID = 1250801, skillupLow = 100, skillupHigh = 105, outputItemID = 250353, reagentData = {[3356] = 3, [3372] = 1}, abilityRowID = 54559}, -- Elixir of Lesser Intellect
                    {recipeID = 1250795, skillupLow = 120, skillupHigh = 125, outputItemID = 250346, reagentData = {[3358] = 3, [3356] = 1, [3372] = 1}, abilityRowID = 54553}, -- Elixir of Spirit
                    {recipeID = 3171, skillupLow = 120, skillupHigh = 160, outputItemID = 3383, reagentData = {[785] = 1, [2450] = 2, [3371] = 1}, abilityRowID = 1814}, -- Elixir of Wisdom
                    {recipeID = 8240, skillupLow = 120, skillupHigh = 160, outputItemID = 6662, reagentData = {[6522] = 1, [2449] = 1, [3371] = 1}, abilityRowID = 4570}, -- Elixir of Giant Growth
                    {recipeID = 1250791, skillupLow = 125, skillupHigh = 130, outputItemID = 250342, reagentData = {[3356] = 4, [3372] = 1}, abilityRowID = 54549}, -- Lesser Arcane Elixir
                    {recipeID = 1250802, skillupLow = 140, skillupHigh = 145, outputItemID = 250354, reagentData = {[3358] = 3, [3372] = 1}, abilityRowID = 54560}, -- Elixir of Intellect
                    {recipeID = 3174, skillupLow = 145, skillupHigh = 185, outputItemID = 3386, reagentData = {[1288] = 1, [2453] = 1, [3372] = 1}, abilityRowID = 1817}, -- Potion of Poison Cleansing
                    {recipeID = 1250781, skillupLow = 150, skillupHigh = 155, outputItemID = 250332, reagentData = {[3819] = 2, [4625] = 2, [3372] = 1}, abilityRowID = 54539}, -- Cleric's Elixir
                    {recipeID = 3176, skillupLow = 150, skillupHigh = 190, outputItemID = 3388, reagentData = {[2453] = 2, [2450] = 2, [3372] = 1}, abilityRowID = 1819}, -- Lesser Troll's Blood Elixir
                    {recipeID = 1250783, skillupLow = 155, skillupHigh = 160, outputItemID = 250334, reagentData = {[3821] = 4, [3372] = 1}, abilityRowID = 54541}, -- Elixir of Fortitude
                    {recipeID = 1250798, skillupLow = 155, skillupHigh = 160, outputItemID = 250349, reagentData = {[3355] = 3, [3821] = 1, [3372] = 1}, abilityRowID = 54556}, -- Elixir of Strength
                    {recipeID = 3177, skillupLow = 155, skillupHigh = 195, outputItemID = 3389, reagentData = {[3355] = 1, [3820] = 1, [3372] = 1}, abilityRowID = 1820}, -- Elixir of Lesser Defense
                    {recipeID = 2333, skillupLow = 165, skillupHigh = 205, outputItemID = 3390, reagentData = {[3355] = 1, [2452] = 1, [3372] = 1}, abilityRowID = 1821}, -- Elixir of Lesser Agility
                    {recipeID = 7845, skillupLow = 165, skillupHigh = 205, outputItemID = 6373, reagentData = {[6371] = 2, [3356] = 1, [3372] = 1}, abilityRowID = 4396}, -- Elixir of Fire Power
                    {recipeID = 1250796, skillupLow = 170, skillupHigh = 175, outputItemID = 250347, reagentData = {[8836] = 3, [8831] = 2, [8925] = 1}, abilityRowID = 54554}, -- Elixir of Greater Spirit
                    {recipeID = 3188, skillupLow = 175, skillupHigh = 215, outputItemID = 3391, reagentData = {[2449] = 1, [3356] = 1, [3372] = 1}, abilityRowID = 1822}, -- Elixir of Ogre Strength
                    {recipeID = 1250790, skillupLow = 180, skillupHigh = 185, outputItemID = 250341, reagentData = {[8839] = 3, [8836] = 2, [8925] = 1}, abilityRowID = 54548}, -- Greater Mageblood Elixir
                    {recipeID = 3450, skillupLow = 195, skillupHigh = 235, outputItemID = 3825, reagentData = {[3355] = 1, [3821] = 1, [3372] = 1}, abilityRowID = 1933}, -- Elixir of Lesser Fortitude
                    {recipeID = 1250782, skillupLow = 200, skillupHigh = 205, outputItemID = 250333, reagentData = {[8836] = 3, [8831] = 1, [8925] = 1}, abilityRowID = 54540}, -- Greater Cleric's Elixir
                    {recipeID = 3451, skillupLow = 200, skillupHigh = 240, outputItemID = 3826, reagentData = {[3357] = 1, [2453] = 1, [3372] = 1}, abilityRowID = 1934}, -- Troll's Blood Elixir
                    {recipeID = 1250784, skillupLow = 205, skillupHigh = 210, outputItemID = 250335, reagentData = {[8838] = 4, [8925] = 1}, abilityRowID = 54542}, -- Elixir of Greater Fortitude
                    {recipeID = 11449, skillupLow = 205, skillupHigh = 245, outputItemID = 8949, reagentData = {[3820] = 1, [3821] = 1, [3372] = 1}, abilityRowID = 5997}, -- Elixir of Agility
                    {recipeID = 21923, skillupLow = 210, skillupHigh = 250, outputItemID = 17708, reagentData = {[3819] = 2, [3358] = 1, [3372] = 1}, abilityRowID = 12137}, -- Elixir of Frost Power
                    {recipeID = 11450, skillupLow = 215, skillupHigh = 255, outputItemID = 8951, reagentData = {[3355] = 1, [3821] = 1, [3372] = 1}, abilityRowID = 5998}, -- Elixir of Defense
                    {recipeID = 11461, skillupLow = 250, skillupHigh = 290, outputItemID = 9155, reagentData = {[8839] = 1, [3821] = 1, [8925] = 1}, abilityRowID = 6009}, -- Arcane Elixir
                    {recipeID = 11465, skillupLow = 250, skillupHigh = 290, outputItemID = 9179, reagentData = {[8839] = 1, [3358] = 1, [8925] = 1}, abilityRowID = 6011}, -- Elixir of Greater Intellect
                    {recipeID = 1250778, skillupLow = 255, skillupHigh = 260, outputItemID = 250329, reagentData = {[13464] = 2, [8838] = 4, [8925] = 1}, abilityRowID = 54536}, -- Elixir of the Phalanx
                    {recipeID = 11466, skillupLow = 255, skillupHigh = 295, outputItemID = 9088, reagentData = {[8836] = 1, [8839] = 1, [8925] = 1}, abilityRowID = 6012}, -- Gift of Arthas
                    {recipeID = 11467, skillupLow = 255, skillupHigh = 295, outputItemID = 9187, reagentData = {[8838] = 1, [3821] = 1, [8925] = 1}, abilityRowID = 6013}, -- Elixir of Greater Agility
                    {recipeID = 1244421, skillupLow = 260, skillupHigh = 270, outputItemID = 246948, reagentData = {[3819] = 4, [8846] = 2, [3372] = 1}, abilityRowID = 54190}, -- Distilled Firewater
                    {recipeID = 11472, skillupLow = 260, skillupHigh = 300, outputItemID = 9206, reagentData = {[8838] = 1, [8846] = 1, [8925] = 1}, abilityRowID = 6015}, -- Elixir of Greater Strength
                    {recipeID = 11476, skillupLow = 265, skillupHigh = 305, outputItemID = 9264, reagentData = {[8845] = 3, [8925] = 1}, abilityRowID = 6017}, -- Elixir of Shadow Power
                    {recipeID = 11477, skillupLow = 265, skillupHigh = 305, outputItemID = 9224, reagentData = {[8846] = 1, [8845] = 1, [8925] = 1}, abilityRowID = 6018}, -- Potion of Demonslaying
                    {recipeID = 26277, skillupLow = 265, skillupHigh = 305, outputItemID = 21546, reagentData = {[6371] = 3, [4625] = 3, [8925] = 1}, abilityRowID = 13417}, -- Elixir of Holy Power
                    {recipeID = 1250777, skillupLow = 280, skillupHigh = 285, outputItemID = 250328, reagentData = {[13463] = 3, [8846] = 2, [8925] = 1}, abilityRowID = 54535}, -- Elixir of Cunning
                    {recipeID = 1250787, skillupLow = 280, skillupHigh = 285, outputItemID = 250338, reagentData = {[13463] = 4, [13464] = 2, [18256] = 1}, abilityRowID = 54545}, -- Elixir of Sages
                    {recipeID = 1250797, skillupLow = 280, skillupHigh = 285, outputItemID = 250348, reagentData = {[13463] = 3, [8846] = 1, [8925] = 1}, abilityRowID = 54555}, -- Elixir of the Whale
                    {recipeID = 1250799, skillupLow = 280, skillupHigh = 285, outputItemID = 250350, reagentData = {[8846] = 3, [8845] = 1, [8925] = 1}, abilityRowID = 54557}, -- Elixir of Ferocity
                    {recipeID = 17554, skillupLow = 280, skillupHigh = 320, outputItemID = 13445, reagentData = {[13423] = 2, [8838] = 1, [8925] = 1}, abilityRowID = 9939}, -- Elixir of Greater Defense
                    {recipeID = 1250786, skillupLow = 285, skillupHigh = 290, outputItemID = 250337, reagentData = {[13463] = 4, [13465] = 2, [18256] = 1}, abilityRowID = 54544}, -- Elixir of the Owl
                    {recipeID = 17555, skillupLow = 285, skillupHigh = 325, outputItemID = 13447, reagentData = {[13463] = 1, [13466] = 2, [8925] = 1}, abilityRowID = 9940}, -- Elixir of the Sages
                    {recipeID = 1250785, skillupLow = 290, skillupHigh = 295, outputItemID = 250336, reagentData = {[13464] = 3, [13463] = 2, [8925] = 1}, abilityRowID = 54543}, -- Elixir of Wicked Regeneration
                    {recipeID = 1250792, skillupLow = 290, skillupHigh = 295, outputItemID = 250343, reagentData = {[13464] = 4, [8838] = 2, [8925] = 1}, abilityRowID = 54550}, -- Elixir of Nature Power
                    {recipeID = 17557, skillupLow = 290, skillupHigh = 330, outputItemID = 13453, reagentData = {[8846] = 2, [13466] = 2, [8925] = 1}, abilityRowID = 9942}, -- Elixir of Brute Force
                    {recipeID = 24365, skillupLow = 290, skillupHigh = 330, outputItemID = 20007, reagentData = {[13463] = 1, [13466] = 2, [8925] = 1}, abilityRowID = 12892}, -- Mageblood Elixir
                    {recipeID = 17571, skillupLow = 295, skillupHigh = 335, outputItemID = 13452, reagentData = {[13465] = 2, [13466] = 2, [8925] = 1}, abilityRowID = 9952}, -- Elixir of the Mongoose
                    {recipeID = 17573, skillupLow = 300, skillupHigh = 340, outputItemID = 13454, reagentData = {[13463] = 3, [13465] = 1, [8925] = 1}, abilityRowID = 9954}, -- Greater Arcane Elixir
                    {recipeID = 1250800, skillupLow = 305, skillupHigh = 310, outputItemID = 250351, reagentData = {[8846] = 3, [8839] = 1, [8925] = 1}, abilityRowID = 54558}, -- Elixir of the Grizzly
                    {recipeID = 24368, skillupLow = 305, skillupHigh = 345, outputItemID = 20004, reagentData = {[8846] = 1, [13466] = 2, [8925] = 1}, abilityRowID = 12895}, -- Major Troll's Blood Elixir
                },
            },
            [2451] = { -- Flasks
                recipes = {
                    {recipeID = 17634, skillupLow = 315, skillupHigh = 330, outputItemID = 13506, reagentData = {[13423] = 30, [13465] = 10, [13468] = 1, [8925] = 1}, abilityRowID = 9977}, -- Flask of Petrification
                    {recipeID = 17635, skillupLow = 315, skillupHigh = 330, outputItemID = 13510, reagentData = {[8846] = 30, [13423] = 10, [13468] = 1, [8925] = 1}, abilityRowID = 9978}, -- Flask of the Titans
                    {recipeID = 17636, skillupLow = 315, skillupHigh = 330, outputItemID = 13511, reagentData = {[13463] = 30, [13467] = 10, [13468] = 1, [8925] = 1}, abilityRowID = 9979}, -- Flask of Distilled Wisdom
                    {recipeID = 17637, skillupLow = 315, skillupHigh = 330, outputItemID = 13512, reagentData = {[13463] = 30, [13465] = 10, [13468] = 1, [8925] = 1}, abilityRowID = 9980}, -- Flask of Supreme Power
                    {recipeID = 17638, skillupLow = 315, skillupHigh = 330, outputItemID = 13513, reagentData = {[13467] = 30, [13465] = 10, [13468] = 1, [8925] = 1}, abilityRowID = 9981}, -- Flask of Chromatic Resistance
                    {recipeID = 1293559, skillupLow = 320, skillupHigh = 330, outputItemID = 274273, reagentData = {[248822] = 1, [248821] = 12, [13464] = 9, [18256] = 1}, abilityRowID = 58410}, -- Flask of Natural Accuracy
                    {recipeID = 1293560, skillupLow = 320, skillupHigh = 330, outputItemID = 274274, reagentData = {[248822] = 1, [248821] = 18, [13465] = 6, [18256] = 1}, abilityRowID = 58411}, -- Flask of Natural Aggression
                    {recipeID = 1293561, skillupLow = 320, skillupHigh = 330, outputItemID = 274275, reagentData = {[248822] = 1, [248823] = 12, [13463] = 9, [18256] = 1}, abilityRowID = 58412}, -- Flask of Natural Precision
                    {recipeID = 1293562, skillupLow = 320, skillupHigh = 330, outputItemID = 274276, reagentData = {[248822] = 1, [248823] = 18, [13467] = 6, [18256] = 1}, abilityRowID = 58413}, -- Flask of Natural Swiftness
                },
            },
            [2452] = { -- Lesser Transmutations
                recipes = {
                    {recipeID = 11479, skillupLow = 240, skillupHigh = 280, outputItemID = 3577, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[3575] = 1}, abilityRowID = 6020, cooldown = 3600}, -- Transmute: Iron to Gold
                    {recipeID = 11480, skillupLow = 240, skillupHigh = 280, outputItemID = 6037, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[3860] = 1}, abilityRowID = 6021, cooldown = 3600}, -- Transmute: Mithril to Truesilver
                    {recipeID = 17559, skillupLow = 275, skillupHigh = 290, outputItemID = 7078, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7082] = 1}, abilityRowID = 9943, cooldown = 82800}, -- Transmute: Air to Fire
                    {recipeID = 17560, skillupLow = 275, skillupHigh = 290, outputItemID = 7076, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7078] = 1}, abilityRowID = 9946, cooldown = 82800}, -- Transmute: Fire to Earth
                    {recipeID = 17561, skillupLow = 275, skillupHigh = 290, outputItemID = 7080, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7076] = 1}, abilityRowID = 9944, cooldown = 82800}, -- Transmute: Earth to Water
                    {recipeID = 17562, skillupLow = 275, skillupHigh = 290, outputItemID = 7082, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7080] = 1}, abilityRowID = 9948, cooldown = 82800}, -- Transmute: Water to Air
                    {recipeID = 17563, skillupLow = 275, skillupHigh = 290, outputItemID = 7080, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[12808] = 1}, abilityRowID = 9947, cooldown = 82800}, -- Transmute: Undeath to Water
                    {recipeID = 17564, skillupLow = 275, skillupHigh = 290, outputItemID = 12808, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7080] = 1}, abilityRowID = 9949, cooldown = 82800}, -- Transmute: Water to Undeath
                    {recipeID = 17565, skillupLow = 275, skillupHigh = 290, outputItemID = 7076, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[12803] = 1}, abilityRowID = 9950, cooldown = 82800}, -- Transmute: Life to Earth
                    {recipeID = 17566, skillupLow = 275, skillupHigh = 290, outputItemID = 12803, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7076] = 1}, abilityRowID = 9945, cooldown = 82800}, -- Transmute: Earth to Life
                    {recipeID = 25146, skillupLow = 301, skillupHigh = 310, outputItemID = 7068, outputMin = 3, outputMax = 3, reagentData = {[7077] = 1}, abilityRowID = 13146, cooldown = 600}, -- Transmute: Elemental Fire
                },
            },
            [2453] = { -- Miscellaneous
                recipes = {
                    {recipeID = 11459, skillupLow = 240, skillupHigh = 280, outputItemID = 9149, reagentData = {[3575] = 4, [9262] = 1, [8831] = 4, [4625] = 4}, abilityRowID = 6007}, -- Philosopher's Stone
                    {recipeID = 17632, skillupLow = 315, skillupHigh = 330, outputItemID = 13503, reagentData = {[7078] = 8, [7076] = 8, [7082] = 8, [7080] = 8, [12803] = 8, [9262] = 2, [13468] = 4}, abilityRowID = 9976}, -- Alchemist's Stone
                    {recipeID = 24266, skillupLow = 315, skillupHigh = 330, outputItemID = 19931, outputMin = 3, outputMax = 3, reagentData = {[12938] = 1, [19943] = 1, [12804] = 6, [13468] = 1}, abilityRowID = 12876}, -- Gurubashi Mojo Madness
                },
            },
            [2454] = { -- Camping
                recipes = {
                    {recipeID = 1230564, skillupLow = 20, skillupHigh = 25, outputItemID = 279956, reagentData = {[2447] = 1, [3371] = 1}, abilityRowID = 52646}, -- Mana Well
                    {recipeID = 1263005, skillupLow = 140, skillupHigh = 145, outputItemID = 279970, reagentData = {[3372] = 1, [3356] = 1, [2452] = 1}, abilityRowID = 57006}, -- Fermenter
                    {recipeID = 1263078, skillupLow = 300, skillupHigh = 300, outputItemID = 279990, reagentData = {[273125] = 1, [8925] = 1, [13463] = 2}, abilityRowID = 57031}, -- Alchemy Laboratory
                },
            },
            [2455] = { -- Weapon Oils
                recipes = {
                    {recipeID = 3449, skillupLow = 190, skillupHigh = 230, outputItemID = 3824, outputMin = 2, outputMax = 2, reagentData = {[3818] = 4, [3369] = 4, [3372] = 1}, abilityRowID = 1932}, -- Shadow Oil
                    {recipeID = 3454, skillupLow = 220, skillupHigh = 260, outputItemID = 3829, outputMin = 2, outputMax = 2, reagentData = {[3358] = 4, [3819] = 2, [3372] = 1}, abilityRowID = 1937}, -- Frost Oil
                },
            },
            [2620] = { -- Greater Transmutations
                recipes = {
                    {recipeID = 17187, skillupLow = 275, skillupHigh = 290, outputItemID = 12360, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[12359] = 1, [12363] = 1}, abilityRowID = 9840, cooldown = 169200}, -- Transmute: Arcanite
                    {recipeID = 1317279, skillupLow = 275, skillupHigh = 290, outputItemID = 251290, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[251291] = 1, [248819] = 1}, abilityRowID = 59405, cooldown = 169200}, -- Transmute: Legionite
                },
            },
            [2621] = { -- Recovery Potions
                recipes = {
                    {recipeID = 4508, skillupLow = 55, skillupHigh = 95, outputItemID = 4596, reagentData = {[3371] = 1, [2447] = 1, [730] = 1}, abilityRowID = 2907}, -- Minor Discolored Healing Potion
                    {recipeID = 2331, skillupLow = 65, skillupHigh = 105, outputItemID = 2455, reagentData = {[785] = 1, [2447] = 1, [3371] = 1}, abilityRowID = 1379}, -- Minor Mana Potion
                    {recipeID = 2332, skillupLow = 70, skillupHigh = 110, outputItemID = 2456, reagentData = {[785] = 2, [2447] = 1, [3371] = 1}, abilityRowID = 1380}, -- Minor Rejuvenation Potion
                    {recipeID = 1244645, skillupLow = 85, skillupHigh = 125, outputItemID = 247239, reagentData = {[3371] = 1, [2450] = 1, [730] = 1}, abilityRowID = 54197}, -- Lesser Discolored Healing Potion
                    {recipeID = 1244646, skillupLow = 135, skillupHigh = 175, outputItemID = 247240, reagentData = {[3372] = 1, [2453] = 1, [730] = 1}, abilityRowID = 54198}, -- Discolored Healing Potion
                    {recipeID = 3173, skillupLow = 145, skillupHigh = 185, outputItemID = 3385, reagentData = {[785] = 1, [3820] = 1, [3371] = 1}, abilityRowID = 1816}, -- Lesser Mana Potion
                    {recipeID = 1244647, skillupLow = 175, skillupHigh = 215, outputItemID = 247241, reagentData = {[3372] = 1, [3356] = 1, [730] = 1}, abilityRowID = 54199}, -- Greater Discolored Healing Potion
                    {recipeID = 3452, skillupLow = 180, skillupHigh = 220, outputItemID = 3827, reagentData = {[3820] = 1, [3356] = 1, [3372] = 1}, abilityRowID = 1935}, -- Mana Potion
                    {recipeID = 11448, skillupLow = 220, skillupHigh = 260, outputItemID = 6149, reagentData = {[3358] = 1, [3821] = 1, [3372] = 1}, abilityRowID = 6000}, -- Greater Mana Potion
                    {recipeID = 11458, skillupLow = 225, skillupHigh = 250, outputItemID = 9144, reagentData = {[8153] = 1, [8831] = 1, [8925] = 1}, abilityRowID = 6006}, -- Wildvine Potion
                    {recipeID = 1244648, skillupLow = 230, skillupHigh = 270, outputItemID = 247242, reagentData = {[8925] = 1, [8838] = 1, [730] = 1}, abilityRowID = 54200}, -- Superior Discolored Healing Potion
                    {recipeID = 15833, skillupLow = 245, skillupHigh = 285, outputItemID = 12190, reagentData = {[8831] = 3, [8925] = 1}, abilityRowID = 8596}, -- Dreamless Sleep Potion
                    {recipeID = 17553, skillupLow = 275, skillupHigh = 315, outputItemID = 13443, reagentData = {[8838] = 2, [8839] = 2, [8925] = 1}, abilityRowID = 9938}, -- Superior Mana Potion
                    {recipeID = 24366, skillupLow = 290, skillupHigh = 330, outputItemID = 20002, reagentData = {[13463] = 2, [13464] = 1, [8925] = 1}, abilityRowID = 12893}, -- Greater Dreamless Sleep Potion
                    {recipeID = 1231583, skillupLow = 290, skillupHigh = 330, outputItemID = 241650, reagentData = {[8925] = 1, [13466] = 1, [730] = 1}, abilityRowID = 52729}, -- Major Discolored Healing Potion
                    {recipeID = 22732, skillupLow = 310, skillupHigh = 330, outputItemID = 18253, reagentData = {[10286] = 1, [13464] = 4, [13463] = 4, [18256] = 1}, abilityRowID = 12299}, -- Major Rejuvenation Potion
                    {recipeID = 17580, skillupLow = 310, skillupHigh = 350, outputItemID = 13444, reagentData = {[13463] = 3, [13467] = 2, [8925] = 1}, abilityRowID = 9961}, -- Major Mana Potion
                },
            },
            [2651] = { -- Draughts
                recipes = {
                    {recipeID = 2365, skillupLow = 100, skillupHigh = 140, outputItemID = 2460, reagentData = {[2449] = 2, [785] = 2, [3371] = 1}, abilityRowID = 1384}, -- Draught of Tongues
                    {recipeID = 7179, skillupLow = 120, skillupHigh = 160, outputItemID = 5996, reagentData = {[3820] = 1, [6370] = 2, [3371] = 1}, abilityRowID = 4176}, -- Draught of Water Breathing
                    {recipeID = 11447, skillupLow = 190, skillupHigh = 230, outputItemID = 8827, reagentData = {[6370] = 1, [3357] = 1, [3372] = 1}, abilityRowID = 5996}, -- Draught of Water Walking
                    {recipeID = 1250776, skillupLow = 200, skillupHigh = 205, outputItemID = 250327, reagentData = {[3818] = 2, [3821] = 2, [3372] = 1}, abilityRowID = 54534}, -- Draught of Predatory Senses
                    {recipeID = 1250775, skillupLow = 205, skillupHigh = 210, outputItemID = 250326, reagentData = {[3818] = 3, [3358] = 1, [3372] = 1}, abilityRowID = 54533}, -- Revealing Draught
                    {recipeID = 3453, skillupLow = 215, skillupHigh = 255, outputItemID = 3828, reagentData = {[3358] = 1, [3818] = 1, [3372] = 1}, abilityRowID = 1936}, -- Draught of Detect Lesser Invisibility
                    {recipeID = 12609, skillupLow = 220, skillupHigh = 260, outputItemID = 10592, reagentData = {[3821] = 1, [3818] = 1, [3372] = 1}, abilityRowID = 6848}, -- Catseye Draught
                    {recipeID = 22808, skillupLow = 230, skillupHigh = 270, outputItemID = 18294, reagentData = {[7972] = 1, [8831] = 2, [8925] = 1}, abilityRowID = 12322}, -- Draught of Greater Water Breathing
                    {recipeID = 11460, skillupLow = 245, skillupHigh = 285, outputItemID = 9154, reagentData = {[8836] = 1, [8925] = 1}, abilityRowID = 6008}, -- Draught of Detect Undead
                    {recipeID = 11468, skillupLow = 255, skillupHigh = 295, outputItemID = 9197, reagentData = {[8831] = 3, [8925] = 1}, abilityRowID = 6014}, -- Draught of Dream Vision
                    {recipeID = 11478, skillupLow = 265, skillupHigh = 305, outputItemID = 9233, reagentData = {[8846] = 2, [8925] = 1}, abilityRowID = 6019}, -- Draught of Detect Demon
                },
            },
        },
    },
    [182] = { -- Herbalism
        skillLineID = 2944,
        categories = {
            [2716] = { -- Camping
                recipes = {
                    {recipeID = 1229705, skillupLow = 20, skillupHigh = 25, outputItemID = 279962, reagentData = {[2447] = 1, [765] = 1}, abilityRowID = 52642}, -- Incense Candle
                    {recipeID = 1262980, skillupLow = 140, skillupHigh = 145, outputItemID = 279964, reagentData = {[4470] = 2, [8836] = 1, [8831] = 1}, abilityRowID = 57026}, -- Greenhouse
                    {recipeID = 1263070, skillupLow = 300, skillupHigh = 300, outputItemID = 279947, reagentData = {[13465] = 4, [8925] = 1, [14047] = 2}, abilityRowID = 57038}, -- Seed Hybridizer
                },
            },
        },
    },
    [185] = { -- Cooking
        skillLineID = 2939,
        categories = {
            [2632] = { -- Everyday Meals
                recipes = {
                    {recipeID = 1255241, skillupLow = 0, skillupHigh = 0, outputItemID = 252683, reagentData = {[252948] = 1, [5471] = 1, [12207] = 1}, abilityRowID = 55023}, -- Cleansing Stew
                    {recipeID = 2538, skillupLow = 45, skillupHigh = 85, outputItemID = 2679, reagentData = {[2672] = 1}, abilityRowID = 1535}, -- Charred Wolf Meat
                    {recipeID = 6412, skillupLow = 50, skillupHigh = 90, outputItemID = 5472, reagentData = {[5465] = 1}, abilityRowID = 3926}, -- Kaldorei Spider Kabob
                    {recipeID = 6417, skillupLow = 130, skillupHigh = 170, outputItemID = 5478, outputMin = 2, outputMax = 2, reagentData = {[5051] = 1}, abilityRowID = 3931}, -- Dig Rat Stew
                    {recipeID = 3400, skillupLow = 215, skillupHigh = 255, outputItemID = 3729, reagentData = {[3712] = 1, [3713] = 1}, abilityRowID = 1904}, -- Soothing Turtle Bisque
                    {recipeID = 15863, skillupLow = 215, skillupHigh = 255, outputItemID = 12213, reagentData = {[12037] = 1, [2692] = 1}, abilityRowID = 8621}, -- Carrion Surprise
                    {recipeID = 15865, skillupLow = 215, skillupHigh = 255, outputItemID = 12214, reagentData = {[12037] = 1, [2596] = 1}, abilityRowID = 8622}, -- Mystery Stew
                    {recipeID = 15906, skillupLow = 240, skillupHigh = 280, outputItemID = 12217, reagentData = {[12037] = 1, [4402] = 1, [2692] = 1}, abilityRowID = 8623}, -- Dragonbreath Chili
                    {recipeID = 21175, skillupLow = 240, skillupHigh = 280, outputItemID = 17222, reagentData = {[12205] = 2}, abilityRowID = 11997}, -- Spider Sausage
                },
            },
            [2633] = { -- Strength Food
                recipes = {
                    {recipeID = 2540, skillupLow = 45, skillupHigh = 85, outputItemID = 2681, reagentData = {[769] = 1}, abilityRowID = 1537}, -- Roasted Boar Meat
                    {recipeID = 2795, skillupLow = 60, skillupHigh = 100, outputItemID = 2888, reagentData = {[2886] = 1, [2894] = 1}, abilityRowID = 1674}, -- Beer Basted Boar Ribs
                    {recipeID = 8607, skillupLow = 80, skillupHigh = 120, outputItemID = 6890, reagentData = {[3173] = 1}, abilityRowID = 4787}, -- Smoked Bear Meat
                    {recipeID = 2542, skillupLow = 90, skillupHigh = 130, outputItemID = 724, reagentData = {[723] = 1, [2678] = 1}, abilityRowID = 1539}, -- Goretusk Liver Pie
                    {recipeID = 3371, skillupLow = 100, skillupHigh = 140, outputItemID = 3220, outputMin = 2, outputMax = 2, reagentData = {[3173] = 1, [3172] = 1, [3174] = 1}, abilityRowID = 1872}, -- Blood Sausage
                    {recipeID = 2546, skillupLow = 120, skillupHigh = 160, outputItemID = 2687, reagentData = {[2677] = 1, [2678] = 1}, abilityRowID = 1545}, -- Dry Pork Ribs
                    {recipeID = 2548, skillupLow = 130, skillupHigh = 170, outputItemID = 2685, reagentData = {[2677] = 2, [2692] = 1}, abilityRowID = 1547}, -- Succulent Pork Ribs
                    {recipeID = 3397, skillupLow = 150, skillupHigh = 190, outputItemID = 3726, reagentData = {[3730] = 1, [2692] = 1}, abilityRowID = 1901}, -- Big Bear Steak
                    {recipeID = 6419, skillupLow = 150, skillupHigh = 190, outputItemID = 5480, outputMin = 2, outputMax = 2, reagentData = {[5471] = 1, [2678] = 4}, abilityRowID = 3933}, -- Lean Venison
                    {recipeID = 1250151, skillupLow = 200, skillupHigh = 220, outputItemID = 250074, reagentData = {[3730] = 2, [2692] = 3}, abilityRowID = 54499}, -- Bear Brisket
                    {recipeID = 1295834, skillupLow = 200, skillupHigh = 230, outputItemID = 274976, reagentData = {[769] = 2, [2678] = 1}, abilityRowID = 58469}, -- Plain Ol' Paletusk
                    {recipeID = 1250142, skillupLow = 225, skillupHigh = 255, outputItemID = 250065, reagentData = {[5471] = 2, [2692] = 3}, abilityRowID = 54490}, -- Savory Stag Sliders
                    {recipeID = 1250148, skillupLow = 260, skillupHigh = 300, outputItemID = 250071, reagentData = {[5471] = 3, [3713] = 4}, abilityRowID = 54496}, -- Steaming Stag Steak
                    {recipeID = 1250147, skillupLow = 275, skillupHigh = 305, outputItemID = 250070, reagentData = {[3730] = 3, [3713] = 3}, abilityRowID = 54495}, -- Bear Bruscitti
                    {recipeID = 24801, skillupLow = 325, skillupHigh = 365, outputItemID = 20452, reagentData = {[20424] = 1, [3713] = 1}, abilityRowID = 13056}, -- Smoked Desert Dumplings
                },
            },
            [2634] = { -- Agility Food
                recipes = {
                    {recipeID = 2539, skillupLow = 50, skillupHigh = 90, outputItemID = 2680, reagentData = {[2672] = 1, [2678] = 1}, abilityRowID = 1536}, -- Spiced Wolf Meat
                    {recipeID = 2541, skillupLow = 90, skillupHigh = 130, outputItemID = 2684, reagentData = {[2673] = 1}, abilityRowID = 1538}, -- Coyote Steak
                    {recipeID = 3370, skillupLow = 120, skillupHigh = 160, outputItemID = 3662, reagentData = {[2924] = 1, [2678] = 1}, abilityRowID = 1871}, -- Crocolisk Steak
                    {recipeID = 2549, skillupLow = 140, skillupHigh = 180, outputItemID = 1017, outputMin = 3, outputMax = 3, reagentData = {[1015] = 2, [2678] = 1}, abilityRowID = 1548}, -- Seasoned Wolf Kabob
                    {recipeID = 3373, skillupLow = 160, skillupHigh = 200, outputItemID = 3664, reagentData = {[3667] = 1, [2692] = 1}, abilityRowID = 1874}, -- Crocolisk Gumbo
                    {recipeID = 24418, skillupLow = 160, skillupHigh = 200, outputItemID = 20074, reagentData = {[3667] = 2, [3713] = 1}, abilityRowID = 12905}, -- Heavy Crocolisk Stew
                    {recipeID = 15853, skillupLow = 165, skillupHigh = 205, outputItemID = 12209, reagentData = {[1015] = 1, [2678] = 1}, abilityRowID = 8617}, -- Lean Wolf Steak
                    {recipeID = 1250149, skillupLow = 175, skillupHigh = 205, outputItemID = 250072, reagentData = {[12202] = 3, [3713] = 2}, abilityRowID = 54497}, -- Swiftstrike Steak
                    {recipeID = 3398, skillupLow = 175, skillupHigh = 215, outputItemID = 3727, reagentData = {[3731] = 1, [2692] = 1}, abilityRowID = 1902}, -- Hot Lion Chops
                    {recipeID = 3399, skillupLow = 190, skillupHigh = 230, outputItemID = 3728, reagentData = {[3731] = 2, [3713] = 1}, abilityRowID = 1903}, -- Tasty Lion Steak
                    {recipeID = 15856, skillupLow = 215, skillupHigh = 255, outputItemID = 13851, reagentData = {[12203] = 1, [2692] = 1}, abilityRowID = 8619}, -- Hot Wolf Ribs
                    {recipeID = 15861, skillupLow = 215, skillupHigh = 255, outputItemID = 12212, outputMin = 2, outputMax = 2, reagentData = {[12202] = 1, [159] = 1, [4536] = 2}, abilityRowID = 8620}, -- Jungle Stew
                    {recipeID = 22480, skillupLow = 265, skillupHigh = 305, outputItemID = 18045, reagentData = {[12208] = 1, [3713] = 1}, abilityRowID = 12236}, -- Tender Wolf Steak
                    {recipeID = 1250146, skillupLow = 285, skillupHigh = 315, outputItemID = 250069, reagentData = {[12203] = 3, [3713] = 3}, abilityRowID = 54494}, -- Flank au Poivre
                },
            },
            [2635] = { -- Intellect Food
                recipes = {
                    {recipeID = 1250156, skillupLow = 35, skillupHigh = 75, outputItemID = 250079, reagentData = {[3685] = 1, [2678] = 4}, abilityRowID = 54504}, -- Tasty Raptor Bites
                    {recipeID = 15935, skillupLow = 45, skillupHigh = 85, outputItemID = 12224, reagentData = {[12223] = 1, [2678] = 1}, abilityRowID = 8616}, -- Crispy Bat Wing
                    {recipeID = 6416, skillupLow = 90, skillupHigh = 130, outputItemID = 5477, outputMin = 2, outputMax = 2, reagentData = {[5469] = 1, [4536] = 1}, abilityRowID = 3930}, -- Strider Stew
                    {recipeID = 1250154, skillupLow = 115, skillupHigh = 150, outputItemID = 250077, reagentData = {[12184] = 1, [2678] = 2}, abilityRowID = 54502}, -- Twice-Spiced Raptor Slice
                    {recipeID = 2544, skillupLow = 115, skillupHigh = 155, outputItemID = 2683, reagentData = {[2674] = 1, [2678] = 1}, abilityRowID = 1543}, -- Crab Cake
                    {recipeID = 2545, skillupLow = 125, skillupHigh = 165, outputItemID = 2682, reagentData = {[2675] = 1, [2678] = 1}, abilityRowID = 1544}, -- Cooked Crab Claw
                    {recipeID = 2547, skillupLow = 135, skillupHigh = 175, outputItemID = 1082, reagentData = {[1081] = 1, [1080] = 1}, abilityRowID = 1546}, -- Redridge Goulash
                    {recipeID = 1250150, skillupLow = 185, skillupHigh = 215, outputItemID = 250073, reagentData = {[12184] = 2, [2692] = 3}, abilityRowID = 54498}, -- Raging Raptor Ribs
                    {recipeID = 4094, skillupLow = 215, skillupHigh = 255, outputItemID = 4457, reagentData = {[3404] = 1, [2692] = 1}, abilityRowID = 2499}, -- Barbecued Buzzard Wing
                    {recipeID = 15855, skillupLow = 215, skillupHigh = 255, outputItemID = 12210, reagentData = {[12184] = 1, [2692] = 1}, abilityRowID = 8618}, -- Roast Raptor
                    {recipeID = 1250153, skillupLow = 225, skillupHigh = 250, outputItemID = 250076, reagentData = {[12184] = 2, [2692] = 4}, abilityRowID = 54501}, -- Raptor Rouladen
                    {recipeID = 1250152, skillupLow = 260, skillupHigh = 300, outputItemID = 250075, reagentData = {[12184] = 3, [3713] = 4}, abilityRowID = 54500}, -- Prehistoric Pulled Raptor
                    {recipeID = 15915, skillupLow = 265, skillupHigh = 305, outputItemID = 12216, reagentData = {[12206] = 1, [2692] = 2}, abilityRowID = 8625}, -- Spiced Chili Crab
                    {recipeID = 1250143, skillupLow = 275, skillupHigh = 310, outputItemID = 250066, reagentData = {[3404] = 3, [3713] = 3}, abilityRowID = 54491}, -- Soaring Pamplona
                    {recipeID = 1250144, skillupLow = 280, skillupHigh = 310, outputItemID = 250067, reagentData = {[12223] = 3, [3713] = 2}, abilityRowID = 54492}, -- Bat Hachee
                    {recipeID = 22761, skillupLow = 315, skillupHigh = 355, outputItemID = 18254, reagentData = {[18255] = 1, [3713] = 1}, abilityRowID = 12304}, -- Runn Tum Tuber Surprise
                },
            },
            [2636] = { -- Miscellaneous Cuisines
                recipes = {
                    {recipeID = 1270635, skillupLow = 30, skillupHigh = 55, outputItemID = 263512, reagentData = {[2675] = 1, [10284] = 1}, abilityRowID = 56882}, -- Pincer Bites
                    {recipeID = 6413, skillupLow = 60, skillupHigh = 100, outputItemID = 5473, reagentData = {[5466] = 1}, abilityRowID = 3927}, -- Scorpid Surprise
                    {recipeID = 1270632, skillupLow = 80, skillupHigh = 85, outputItemID = 263507, reagentData = {[10284] = 5}, abilityRowID = 56880}, -- Critter Cookie
                    {recipeID = 9513, skillupLow = 100, skillupHigh = 140, outputItemID = 7676, reagentData = {[2452] = 1, [159] = 1}, abilityRowID = 5149}, -- Thistle Tea
                    {recipeID = 2543, skillupLow = 115, skillupHigh = 155, outputItemID = 733, reagentData = {[729] = 1, [730] = 1, [731] = 1}, abilityRowID = 1540}, -- Westfall Stew
                    {recipeID = 8238, skillupLow = 125, skillupHigh = 165, outputItemID = 6657, reagentData = {[6522] = 1, [2678] = 1}, abilityRowID = 4569}, -- Savory Deviate Delight
                    {recipeID = 1252566, skillupLow = 125, skillupHigh = 165, outputItemID = 251525, reagentData = {[251524] = 1, [2678] = 1}, abilityRowID = 58479}, -- Savory Whimsyfin Delight
                    {recipeID = 13028, skillupLow = 215, skillupHigh = 255, outputItemID = 10841, outputMin = 4, outputMax = 4, reagentData = {[3821] = 1, [159] = 1}, abilityRowID = 7181}, -- Goldthorn Tea
                    {recipeID = 1294014, skillupLow = 280, skillupHigh = 285, outputItemID = 267341, reagentData = {[249796] = 3, [3713] = 1}, abilityRowID = 58426}, -- Sweetpaw Jam
                    {recipeID = 25659, skillupLow = 325, skillupHigh = 365, outputItemID = 21023, outputMin = 5, outputMax = 5, reagentData = {[2692] = 1, [9061] = 1, [8150] = 1, [21024] = 1}, abilityRowID = 13343}, -- Dirge's Kickin' Chimaerok Chops
                },
            },
            [2638] = { -- Winter Veil Treats
                recipes = {
                    {recipeID = 21143, skillupLow = 45, skillupHigh = 85, outputItemID = 17197, reagentData = {[6889] = 1, [17194] = 1}, abilityRowID = 11977}, -- Gingerbread Cookie
                    {recipeID = 21144, skillupLow = 75, skillupHigh = 115, outputItemID = 17198, reagentData = {[6889] = 1, [1179] = 1, [17196] = 1, [17194] = 1}, abilityRowID = 11976}, -- Egg Nog
                },
            },
            [2640] = { -- Stamina Food
                recipes = {
                    {recipeID = 1270633, skillupLow = 20, skillupHigh = 45, outputItemID = 263509, reagentData = {[6889] = 2, [10284] = 1}, abilityRowID = 56881}, -- Skywall Souffle
                    {recipeID = 8604, skillupLow = 45, skillupHigh = 85, outputItemID = 6888, reagentData = {[6889] = 1, [2678] = 1}, abilityRowID = 4786}, -- Herb Baked Egg
                    {recipeID = 1250157, skillupLow = 75, skillupHigh = 110, outputItemID = 250080, reagentData = {[6889] = 1, [2678] = 4}, abilityRowID = 54505}, -- Breakfast Omelette
                    {recipeID = 6414, skillupLow = 75, skillupHigh = 115, outputItemID = 5474, outputMin = 2, outputMax = 2, reagentData = {[5467] = 1, [2678] = 1}, abilityRowID = 3928}, -- Roasted Kodo Meat
                    {recipeID = 6499, skillupLow = 90, skillupHigh = 130, outputItemID = 5525, reagentData = {[5503] = 1, [159] = 1}, abilityRowID = 3964}, -- Boiled Clams
                    {recipeID = 3372, skillupLow = 130, skillupHigh = 170, outputItemID = 3663, reagentData = {[1468] = 2, [2692] = 1}, abilityRowID = 1873}, -- Murloc Fin Soup
                    {recipeID = 6501, skillupLow = 130, skillupHigh = 170, outputItemID = 5526, reagentData = {[5503] = 1, [1179] = 1, [2678] = 1}, abilityRowID = 3962}, -- Clam Chowder
                    {recipeID = 6418, skillupLow = 140, skillupHigh = 180, outputItemID = 5479, outputMin = 2, outputMax = 2, reagentData = {[5470] = 1, [2692] = 1}, abilityRowID = 3932}, -- Crispy Lizard Tail
                    {recipeID = 3377, skillupLow = 150, skillupHigh = 190, outputItemID = 3666, reagentData = {[2251] = 2, [2692] = 1}, abilityRowID = 1876}, -- Gooey Spider Cake
                    {recipeID = 6500, skillupLow = 165, skillupHigh = 205, outputItemID = 5527, reagentData = {[5504] = 1, [2692] = 1}, abilityRowID = 3963}, -- Goblin Deviled Clams
                    {recipeID = 3376, skillupLow = 170, skillupHigh = 210, outputItemID = 3665, reagentData = {[3685] = 1, [2692] = 1}, abilityRowID = 1875}, -- Curiously Tasty Omelet
                    {recipeID = 1250155, skillupLow = 195, skillupHigh = 220, outputItemID = 250078, reagentData = {[12207] = 2, [2692] = 4}, abilityRowID = 54503}, -- Giant Scrambled Eggs
                    {recipeID = 1250158, skillupLow = 200, skillupHigh = 240, outputItemID = 250081, reagentData = {[7974] = 3, [3713] = 4}, abilityRowID = 54506}, -- Clam Linguine
                    {recipeID = 7213, skillupLow = 215, skillupHigh = 255, outputItemID = 6038, reagentData = {[4655] = 1, [2692] = 1}, abilityRowID = 4204}, -- Giant Clam Scorcho
                    {recipeID = 15910, skillupLow = 240, skillupHigh = 280, outputItemID = 12215, outputMin = 2, outputMax = 2, reagentData = {[12204] = 2, [3713] = 1, [159] = 1}, abilityRowID = 8624}, -- Heavy Kodo Stew
                    {recipeID = 1250145, skillupLow = 260, skillupHigh = 300, outputItemID = 250068, reagentData = {[3712] = 3, [3713] = 3}, abilityRowID = 54493}, -- Savory Turtle Stew
                    {recipeID = 15933, skillupLow = 265, skillupHigh = 305, outputItemID = 12218, reagentData = {[12207] = 1, [3713] = 2}, abilityRowID = 8626}, -- Monster Omelet
                    {recipeID = 20626, skillupLow = 265, skillupHigh = 305, outputItemID = 16766, outputMin = 2, outputMax = 2, reagentData = {[7974] = 2, [2692] = 1, [1179] = 1}, abilityRowID = 11740}, -- Undermine Clam Chowder
                },
            },
            [2641] = { -- Spell Damage Food
                recipes = {
                    {recipeID = 7827, skillupLow = 90, skillupHigh = 130, outputItemID = 5095, reagentData = {[6361] = 1}, abilityRowID = 4391}, -- Rainbow Fin Albacore
                    {recipeID = 25704, skillupLow = 120, skillupHigh = 160, outputItemID = 21072, reagentData = {[21071] = 1, [2678] = 1}, abilityRowID = 13344}, -- Smoked Sagefish
                    {recipeID = 25954, skillupLow = 215, skillupHigh = 255, outputItemID = 21217, reagentData = {[21153] = 1, [2692] = 1}, abilityRowID = 13375}, -- Sagefish Delight
                    {recipeID = 1295805, skillupLow = 220, skillupHigh = 240, outputItemID = 274971, reagentData = {[730] = 2, [12206] = 1, [2692] = 1}, abilityRowID = 58468}, -- Briny Seafood Stew
                    {recipeID = 18238, skillupLow = 265, skillupHigh = 305, outputItemID = 6887, reagentData = {[4603] = 1}, abilityRowID = 10244}, -- Spotted Yellowtail
                    {recipeID = 18243, skillupLow = 290, skillupHigh = 330, outputItemID = 13931, reagentData = {[13759] = 1, [159] = 1}, abilityRowID = 10248}, -- Nightfin Soup
                    {recipeID = 18245, skillupLow = 315, skillupHigh = 355, outputItemID = 13933, reagentData = {[13888] = 1, [159] = 1}, abilityRowID = 10250}, -- Lobster Stew
                    {recipeID = 18247, skillupLow = 315, skillupHigh = 355, outputItemID = 13935, reagentData = {[13889] = 1, [3713] = 1}, abilityRowID = 10252}, -- Baked Salmon
                },
            },
            [2642] = { -- Combat Prowess Food
                recipes = {
                    {recipeID = 18240, skillupLow = 280, skillupHigh = 320, outputItemID = 13928, reagentData = {[13755] = 1, [3713] = 1}, abilityRowID = 10246}, -- Grilled Squid
                    {recipeID = 18242, skillupLow = 280, skillupHigh = 320, outputItemID = 13929, reagentData = {[13756] = 1, [2692] = 2}, abilityRowID = 10247}, -- Hot Smoked Bass
                },
            },
            [2643] = { -- Attack Power Food
                recipes = {
                    {recipeID = 7751, skillupLow = 45, skillupHigh = 85, outputItemID = 6290, reagentData = {[6291] = 1}, abilityRowID = 4353}, -- Brilliant Smallfish
                    {recipeID = 7752, skillupLow = 45, skillupHigh = 85, outputItemID = 787, reagentData = {[6303] = 1}, abilityRowID = 4354}, -- Slitherskin Mackerel
                    {recipeID = 7753, skillupLow = 90, skillupHigh = 130, outputItemID = 4592, reagentData = {[6289] = 1}, abilityRowID = 4355}, -- Longjaw Mud Snapper
                    {recipeID = 20916, skillupLow = 215, skillupHigh = 255, outputItemID = 8364, reagentData = {[8365] = 1}, abilityRowID = 11873}, -- Mithril Headed Trout
                    {recipeID = 18239, skillupLow = 265, skillupHigh = 305, outputItemID = 13927, reagentData = {[13754] = 1, [3713] = 1}, abilityRowID = 10243}, -- Cooked Glossy Mightfish
                    {recipeID = 18244, skillupLow = 290, skillupHigh = 330, outputItemID = 13932, reagentData = {[13760] = 1}, abilityRowID = 10249}, -- Poached Sunscale Salmon
                    {recipeID = 18246, skillupLow = 315, skillupHigh = 355, outputItemID = 13934, reagentData = {[13893] = 1, [2692] = 1, [3713] = 1}, abilityRowID = 10251}, -- Mightfish Steak
                },
            },
            [2644] = { -- Fisherman's Delights
                recipes = {
                    {recipeID = 6415, skillupLow = 90, skillupHigh = 130, outputItemID = 5476, outputMin = 2, outputMax = 2, reagentData = {[5468] = 1, [2678] = 1}, abilityRowID = 3929}, -- Fillet of Frenzy
                    {recipeID = 7754, skillupLow = 90, skillupHigh = 130, outputItemID = 6316, reagentData = {[6317] = 1, [2678] = 1}, abilityRowID = 4356}, -- Loch Frenzy Delight
                    {recipeID = 7755, skillupLow = 140, skillupHigh = 180, outputItemID = 4593, reagentData = {[6308] = 1}, abilityRowID = 4359}, -- Bristle Whisker Catfish
                    {recipeID = 7828, skillupLow = 190, skillupHigh = 230, outputItemID = 4594, reagentData = {[6362] = 1}, abilityRowID = 4392}, -- Rockscale Cod
                    {recipeID = 1247741, skillupLow = 210, skillupHigh = 220, outputItemID = 8957, reagentData = {[8959] = 1}, abilityRowID = 54336}, -- Spinefin Halibut
                    {recipeID = 18241, skillupLow = 265, skillupHigh = 305, outputItemID = 13930, reagentData = {[13758] = 1}, abilityRowID = 10245}, -- Filet of Redgill
                },
            },
            [2645] = { -- Delightful Drinks
                recipes = {
                    {recipeID = 1249963, skillupLow = 5, skillupHigh = 15, outputItemID = 249871, reagentData = {[159] = 1, [2678] = 1, [1475] = 1}, abilityRowID = 54479}, -- Venomous Smoothie
                    {recipeID = 1249964, skillupLow = 85, skillupHigh = 95, outputItemID = 249872, reagentData = {[1179] = 1, [2678] = 2, [3174] = 1}, abilityRowID = 54480}, -- Slimy Smoothie
                    {recipeID = 1249965, skillupLow = 135, skillupHigh = 145, outputItemID = 249873, reagentData = {[1205] = 1, [2692] = 2, [1468] = 1}, abilityRowID = 54481}, -- Mrrggl Smrrthle
                    {recipeID = 1249966, skillupLow = 185, skillupHigh = 195, outputItemID = 249874, reagentData = {[1708] = 1, [2692] = 3, [5637] = 1}, abilityRowID = 54482}, -- Calcified Smoothie
                    {recipeID = 1249967, skillupLow = 215, skillupHigh = 225, outputItemID = 249875, reagentData = {[1645] = 1, [3713] = 3, [4402] = 1}, abilityRowID = 54483}, -- Spicy Smoothie
                    {recipeID = 1249968, skillupLow = 240, skillupHigh = 250, outputItemID = 249876, reagentData = {[8766] = 1, [3713] = 4, [8146] = 1}, abilityRowID = 54484}, -- Wicked Smoothie
                },
            },
            [2646] = { -- Soothing Drinks
                recipes = {
                    {recipeID = 1249957, skillupLow = 25, skillupHigh = 65, outputItemID = 249865, reagentData = {[159] = 1, [2447] = 2}, abilityRowID = 54473}, -- Peace Tea
                    {recipeID = 1249958, skillupLow = 85, skillupHigh = 125, outputItemID = 249866, reagentData = {[1179] = 1, [785] = 2}, abilityRowID = 54474}, -- Royal Tea
                    {recipeID = 1249959, skillupLow = 155, skillupHigh = 185, outputItemID = 249867, reagentData = {[1205] = 1, [3357] = 2}, abilityRowID = 54475}, -- Root Tea
                    {recipeID = 1249960, skillupLow = 195, skillupHigh = 235, outputItemID = 249868, reagentData = {[1708] = 1, [3818] = 2}, abilityRowID = 54476}, -- Triage Tea
                    {recipeID = 1249961, skillupLow = 220, skillupHigh = 250, outputItemID = 249869, reagentData = {[1645] = 1, [8838] = 2}, abilityRowID = 54477}, -- Sunny Tea
                    {recipeID = 1249962, skillupLow = 260, skillupHigh = 290, outputItemID = 249870, reagentData = {[8766] = 1, [13465] = 2}, abilityRowID = 54478}, -- Sage's Tea
                },
            },
            [2714] = { -- Camping
                recipes = {
                    {recipeID = 1229737, skillupLow = 1, skillupHigh = 5, outputItemID = 279981, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4470] = 1}, abilityRowID = 52640}, -- Basic Campfire
                    {recipeID = 1283400, skillupLow = 90, skillupHigh = 140, outputItemID = 279961, reagentData = {[11291] = 1}, abilityRowID = 57200}, -- Journeyman Campfire
                    {recipeID = 1262978, skillupLow = 140, skillupHigh = 145, outputItemID = 279957, reagentData = {[12037] = 2, [12204] = 1, [3713] = 1}, abilityRowID = 57021}, -- Cookie's Feast
                    {recipeID = 1291341, skillupLow = 200, skillupHigh = 225, outputItemID = 279974, reagentData = {[272941] = 1}, abilityRowID = 58290}, -- Expert Campfire
                    {recipeID = 1263067, skillupLow = 300, skillupHigh = 300, outputItemID = 279982, reagentData = {[10284] = 10, [159] = 5, [3713] = 4}, abilityRowID = 57033}, -- Iron Oven
                },
            },
            [2771] = { -- Armor Food
                recipes = {
                    {recipeID = 1319313, skillupLow = 245, skillupHigh = 255, outputItemID = 286152, reagentData = {[13890] = 1, [3713] = 1}, abilityRowID = 59518}, -- Plated Armorfish
                },
            },
        },
    },
    [186] = { -- Mining
        skillLineID = 2946,
        categories = {
            [0] = { -- Unresolved category
                recipes = {
                    {recipeID = 1213638, skillupLow = 315, skillupHigh = 330, outputItemID = 234003, reagentData = {[12655] = 2, [22203] = 2}, abilityRowID = 51701}, -- Smelt Obsidian-Infused Thorium Bar
                },
            },
            [2575] = { -- Smelted Bars
                recipes = {
                    {recipeID = 2657, skillupLow = 25, skillupHigh = 70, outputItemID = 2840, reagentData = {[2770] = 1}, abilityRowID = 3324}, -- Smelt Copper
                    {recipeID = 3304, skillupLow = 50, skillupHigh = 75, outputItemID = 3576, reagentData = {[2771] = 1}, abilityRowID = 1848}, -- Smelt Tin
                    {recipeID = 2659, skillupLow = 65, skillupHigh = 115, outputItemID = 2841, outputMin = 2, outputMax = 2, reagentData = {[2840] = 1, [3576] = 1}, abilityRowID = 1600}, -- Smelt Bronze
                    {recipeID = 2658, skillupLow = 100, skillupHigh = 125, outputItemID = 2842, reagentData = {[2775] = 1}, abilityRowID = 1599}, -- Smelt Silver
                    {recipeID = 3307, skillupLow = 130, skillupHigh = 140, outputItemID = 3575, reagentData = {[2772] = 1}, abilityRowID = 1847}, -- Smelt Iron
                    {recipeID = 3569, skillupLow = 165, skillupHigh = 165, outputItemID = 3859, reagentData = {[3575] = 1, [3857] = 1}, abilityRowID = 2037}, -- Smelt Steel
                    {recipeID = 3308, skillupLow = 170, skillupHigh = 185, outputItemID = 3577, reagentData = {[2776] = 1}, abilityRowID = 1846}, -- Smelt Gold
                    {recipeID = 10097, skillupLow = 175, skillupHigh = 175, outputItemID = 3860, reagentData = {[3858] = 1}, abilityRowID = 5387}, -- Smelt Mithril
                    {recipeID = 10098, skillupLow = 230, skillupHigh = 230, outputItemID = 6037, reagentData = {[7911] = 1}, abilityRowID = 5386}, -- Smelt Truesilver
                    {recipeID = 14891, skillupLow = 230, skillupHigh = 230, outputItemID = 11371, reagentData = {[11370] = 8}, abilityRowID = 8016}, -- Smelt Dark Iron
                    {recipeID = 16153, skillupLow = 250, skillupHigh = 250, outputItemID = 12359, reagentData = {[10620] = 1}, abilityRowID = 8796}, -- Smelt Thorium
                    {recipeID = 1249637, skillupLow = 275, skillupHigh = 275, outputItemID = 249726, reagentData = {[249426] = 2, [3857] = 1}, abilityRowID = 59104}, -- Smelt Azerothium
                    {recipeID = 1306126, skillupLow = 300, skillupHigh = 315, outputItemID = 251291, reagentData = {[248815] = 1}, abilityRowID = 58875}, -- Smelt Heavy Thorium
                    {recipeID = 22967, skillupLow = 310, skillupHigh = 320, outputItemID = 17771, reagentData = {[18562] = 1, [12360] = 10, [17010] = 1, [18567] = 3}, abilityRowID = 12382}, -- Smelt Elementium
                },
            },
            [2717] = { -- Camping
                recipes = {
                    {recipeID = 1230161, skillupLow = 20, skillupHigh = 25, outputItemID = 279960, reagentData = {[2835] = 1, [2840] = 1}, abilityRowID = 52643}, -- Lodestone
                    {recipeID = 1262975, skillupLow = 140, skillupHigh = 145, outputItemID = 279948, reagentData = {[2838] = 2, [2772] = 1, [2842] = 1}, abilityRowID = 57016}, -- Rock Garden
                    {recipeID = 1263071, skillupLow = 300, skillupHigh = 300, outputItemID = 279952, reagentData = {[12359] = 5, [12365] = 2, [6037] = 1}, abilityRowID = 57040}, -- Molten Foundry
                },
            },
        },
    },
    [197] = { -- Tailoring
        skillLineID = 2948,
        categories = {
            [2576] = { -- Reagents
                recipes = {
                    {recipeID = 2963, skillupLow = 25, skillupHigh = 50, outputItemID = 2996, reagentData = {[2589] = 2}, abilityRowID = 2359}, -- Bolt of Linen Cloth
                    {recipeID = 2964, skillupLow = 70, skillupHigh = 85, outputItemID = 2997, reagentData = {[2592] = 3}, abilityRowID = 2370}, -- Bolt of Woolen Cloth
                    {recipeID = 3839, skillupLow = 110, skillupHigh = 120, outputItemID = 4305, reagentData = {[4306] = 4}, abilityRowID = 2376}, -- Bolt of Silk Cloth
                    {recipeID = 3865, skillupLow = 145, skillupHigh = 150, outputItemID = 4339, reagentData = {[4338] = 5}, abilityRowID = 2377}, -- Bolt of Mageweave
                    {recipeID = 18401, skillupLow = 210, skillupHigh = 215, outputItemID = 14048, reagentData = {[14047] = 5}, abilityRowID = 10396}, -- Bolt of Runecloth
                    {recipeID = 18560, skillupLow = 270, skillupHigh = 300, outputItemID = 14342, reagentData = {[14256] = 2}, abilityRowID = 10487, cooldown = 342000}, -- Mooncloth
                },
            },
            [2578] = { -- Bags
                recipes = {
                    {recipeID = 3755, skillupLow = 30, skillupHigh = 65, outputItemID = 4238, reagentData = {[2996] = 3, [2320] = 3}, abilityRowID = 4001}, -- Linen Bag
                    {recipeID = 3757, skillupLow = 75, skillupHigh = 110, outputItemID = 4240, reagentData = {[2997] = 3, [2321] = 1}, abilityRowID = 4002}, -- Woolen Bag
                    {recipeID = 6686, skillupLow = 75, skillupHigh = 110, outputItemID = 5762, reagentData = {[2996] = 4, [2321] = 1, [2604] = 1}, abilityRowID = 4019}, -- Red Linen Bag
                    {recipeID = 3758, skillupLow = 100, skillupHigh = 135, outputItemID = 4241, reagentData = {[2997] = 4, [2605] = 1, [2321] = 1}, abilityRowID = 4000}, -- Green Woolen Bag
                    {recipeID = 6688, skillupLow = 115, skillupHigh = 150, outputItemID = 5763, reagentData = {[2997] = 4, [2604] = 1, [2321] = 1}, abilityRowID = 4020}, -- Red Woolen Bag
                    {recipeID = 3813, skillupLow = 145, skillupHigh = 175, outputItemID = 4245, reagentData = {[4305] = 3, [4234] = 2, [2321] = 3}, abilityRowID = 4003}, -- Small Silk Pack
                    {recipeID = 6693, skillupLow = 160, skillupHigh = 190, outputItemID = 5764, reagentData = {[4305] = 4, [4234] = 3, [2321] = 3, [2605] = 1}, abilityRowID = 4023}, -- Green Silk Pack
                    {recipeID = 6695, skillupLow = 170, skillupHigh = 200, outputItemID = 5765, reagentData = {[4305] = 5, [2325] = 1, [2321] = 4}, abilityRowID = 4024}, -- Black Silk Pack
                    {recipeID = 12065, skillupLow = 205, skillupHigh = 235, outputItemID = 10050, reagentData = {[4339] = 4, [4291] = 2}, abilityRowID = 6596}, -- Mageweave Bag
                    {recipeID = 12079, skillupLow = 210, skillupHigh = 240, outputItemID = 10051, reagentData = {[4339] = 4, [2604] = 2, [8343] = 2}, abilityRowID = 6610}, -- Red Mageweave Bag
                    {recipeID = 18405, skillupLow = 230, skillupHigh = 260, outputItemID = 14046, reagentData = {[14048] = 5, [8170] = 2, [14341] = 1, [249430] = 4, [249409] = 2}, abilityRowID = 10401}, -- Runecloth Bag
                    {recipeID = 18445, skillupLow = 270, skillupHigh = 300, outputItemID = 14155, reagentData = {[14048] = 4, [14342] = 1, [14341] = 1, [249431] = 10, [249430] = 2, [249409] = 4}, abilityRowID = 10431}, -- Mooncloth Bag
                    {recipeID = 18455, skillupLow = 315, skillupHigh = 345, outputItemID = 14156, reagentData = {[14048] = 8, [14342] = 12, [14344] = 2, [249429] = 5, [249428] = 5, [249431] = 8, [14341] = 2}, abilityRowID = 10441}, -- Bottomless Bag
                },
            },
            [2579] = { -- Specialty Bags
                recipes = {
                    {recipeID = 1257013, skillupLow = 30, skillupHigh = 65, outputItemID = 253664, reagentData = {[2996] = 6, [2320] = 6}, abilityRowID = 55366}, -- Linen Reagent Bag
                    {recipeID = 1257017, skillupLow = 75, skillupHigh = 110, outputItemID = 253667, reagentData = {[2997] = 3, [2321] = 1, [249409] = 1}, abilityRowID = 55367}, -- Woolen Reagent Bag
                    {recipeID = 1257412, skillupLow = 135, skillupHigh = 140, outputItemID = 253973, reagentData = {[4305] = 3, [4234] = 2, [2321] = 3, [249409] = 3}, abilityRowID = 55467}, -- Silk Reagent Bag
                    {recipeID = 1257443, skillupLow = 205, skillupHigh = 215, outputItemID = 254035, reagentData = {[4339] = 4, [8343] = 2, [249430] = 1, [249409] = 1}, abilityRowID = 55498}, -- Mageweave Reagent Bag
                    {recipeID = 27658, skillupLow = 205, skillupHigh = 235, outputItemID = 22246, reagentData = {[4339] = 4, [11137] = 4, [8343] = 2}, abilityRowID = 13811}, -- Enchanted Mageweave Pouch
                    {recipeID = 26085, skillupLow = 230, skillupHigh = 260, outputItemID = 21340, reagentData = {[14048] = 6, [8170] = 4, [7972] = 2, [14341] = 1}, abilityRowID = 13397}, -- Soul Pouch
                    {recipeID = 1257465, skillupLow = 230, skillupHigh = 260, outputItemID = 254079, reagentData = {[14048] = 5, [8170] = 2, [14341] = 1, [249431] = 1}, abilityRowID = 55520}, -- Runecloth Reagent Bag
                    {recipeID = 27659, skillupLow = 245, skillupHigh = 275, outputItemID = 22248, reagentData = {[14048] = 5, [16203] = 2, [14341] = 2}, abilityRowID = 13812}, -- Enchanted Runecloth Bag
                    {recipeID = 27724, skillupLow = 245, skillupHigh = 275, outputItemID = 22251, reagentData = {[14048] = 5, [8831] = 10, [11040] = 8, [14341] = 2}, abilityRowID = 13814}, -- Cenarion Herb Bag
                    {recipeID = 26086, skillupLow = 260, skillupHigh = 290, outputItemID = 21341, reagentData = {[14256] = 12, [12810] = 6, [20520] = 2, [14227] = 4}, abilityRowID = 13398}, -- Felcloth Bag
                    {recipeID = 27660, skillupLow = 270, skillupHigh = 300, outputItemID = 22249, reagentData = {[14048] = 6, [14344] = 4, [12810] = 4, [14227] = 4}, abilityRowID = 13813}, -- Big Bag of Enchantment
                    {recipeID = 27725, skillupLow = 270, skillupHigh = 300, outputItemID = 22252, reagentData = {[14048] = 6, [14342] = 2, [13468] = 1, [14227] = 4}, abilityRowID = 13815}, -- Satchel of Cenarius
                    {recipeID = 1257492, skillupLow = 270, skillupHigh = 300, outputItemID = 254133, reagentData = {[14048] = 4, [14342] = 1, [14341] = 1, [249431] = 10, [249430] = 1, [249409] = 1}, abilityRowID = 55547}, -- Mooncloth Reagent Bag
                    {recipeID = 1306545, skillupLow = 310, skillupHigh = 325, outputItemID = 279271, reagentData = {[14256] = 8, [14048] = 6}, abilityRowID = 58902}, -- Felblood Soul Bag
                    {recipeID = 26087, skillupLow = 315, skillupHigh = 345, outputItemID = 21342, reagentData = {[14256] = 20, [17012] = 16, [19726] = 8, [7078] = 4, [14227] = 4}, abilityRowID = 13399}, -- Core Felcloth Bag
                    {recipeID = 1257495, skillupLow = 315, skillupHigh = 345, outputItemID = 254139, reagentData = {[14048] = 8, [14342] = 12, [14344] = 2, [249427] = 5, [14341] = 2, [249428] = 5, [249429] = 5}, abilityRowID = 55550}, -- Bottomless Reagent Bag
                },
            },
            [2580] = { -- Cloaks
                recipes = {
                    {recipeID = 2387, skillupLow = 35, skillupHigh = 60, outputItemID = 2570, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 2360}, -- Linen Cloak
                    {recipeID = 2397, skillupLow = 60, skillupHigh = 95, outputItemID = 2580, reagentData = {[2996] = 2, [2320] = 3}, abilityRowID = 2367}, -- Reinforced Linen Cape
                    {recipeID = 2402, skillupLow = 80, skillupHigh = 115, outputItemID = 2584, reagentData = {[2997] = 1, [2321] = 1}, abilityRowID = 2371}, -- Woolen Cape
                    {recipeID = 6521, skillupLow = 95, skillupHigh = 130, outputItemID = 5542, reagentData = {[2997] = 3, [2321] = 2, [5498] = 1}, abilityRowID = 3973}, -- Pearl-clasped Cloak
                    {recipeID = 3844, skillupLow = 105, skillupHigh = 140, outputItemID = 4311, reagentData = {[2997] = 3, [2321] = 2, [5498] = 2}, abilityRowID = 2382}, -- Heavy Woolen Cloak
                    {recipeID = 8786, skillupLow = 160, skillupHigh = 190, outputItemID = 7053, reagentData = {[4305] = 3, [6260] = 2, [2321] = 2}, abilityRowID = 4870}, -- Azure Silk Cloak
                    {recipeID = 8789, skillupLow = 165, skillupHigh = 195, outputItemID = 7056, reagentData = {[4305] = 5, [2604] = 2, [6371] = 2, [4291] = 1}, abilityRowID = 4871}, -- Crimson Silk Cloak
                    {recipeID = 3861, skillupLow = 170, skillupHigh = 200, outputItemID = 4326, reagentData = {[4305] = 4, [3827] = 1, [4291] = 1}, abilityRowID = 2397}, -- Long Silken Cloak
                    {recipeID = 3862, skillupLow = 185, skillupHigh = 215, outputItemID = 4327, reagentData = {[4339] = 3, [4291] = 2, [3829] = 1, [4337] = 2}, abilityRowID = 2398}, -- Icy Cloak
                    {recipeID = 18409, skillupLow = 240, skillupHigh = 270, outputItemID = 13860, reagentData = {[14048] = 4, [14227] = 1, [14341] = 1}, abilityRowID = 10404}, -- Runecloth Cloak
                    {recipeID = 18418, skillupLow = 245, skillupHigh = 275, outputItemID = 14044, reagentData = {[14048] = 5, [7078] = 1, [14341] = 1}, abilityRowID = 10413}, -- Cindercloth Cloak
                    {recipeID = 18420, skillupLow = 245, skillupHigh = 275, outputItemID = 14103, reagentData = {[14048] = 4, [3577] = 2, [14341] = 1}, abilityRowID = 10417}, -- Brightcloth Cloak
                    {recipeID = 18422, skillupLow = 250, skillupHigh = 280, outputItemID = 14134, reagentData = {[14048] = 6, [7078] = 4, [7077] = 4, [7068] = 4, [14341] = 1}, abilityRowID = 10419}, -- Cloak of Fire
                    {recipeID = 22870, skillupLow = 295, skillupHigh = 325, outputItemID = 18413, reagentData = {[14048] = 12, [12809] = 4, [12360] = 1, [14341] = 2}, abilityRowID = 12344}, -- Cloak of Warding
                    {recipeID = 1306543, skillupLow = 310, skillupHigh = 325, outputItemID = 279269, reagentData = {[274030] = 1, [14342] = 1, [14048] = 5}, abilityRowID = 58900}, -- Fel Cape
                    {recipeID = 1306544, skillupLow = 310, skillupHigh = 325, outputItemID = 279270, reagentData = {[274030] = 1, [14342] = 1, [14048] = 5}, abilityRowID = 58901}, -- Cloak of Earth and Sky
                    {recipeID = 28208, skillupLow = 315, skillupHigh = 345, outputItemID = 22658, reagentData = {[22682] = 5, [14048] = 4, [7080] = 2, [14227] = 4}, abilityRowID = 13910}, -- Glacial Cloak
                    {recipeID = 28210, skillupLow = 315, skillupHigh = 345, outputItemID = 22660, reagentData = {[19726] = 1, [14342] = 2, [12803] = 4, [14227] = 4}, abilityRowID = 13909}, -- Gaea's Embrace
                },
            },
            [2581] = { -- Hoods
                recipes = {
                    {recipeID = 1257400, skillupLow = 125, skillupHigh = 160, outputItemID = 253949, reagentData = {[4305] = 10, [4291] = 2, [249409] = 4, [249427] = 4, [2842] = 1, [11082] = 2}, abilityRowID = 55455}, -- Pristine Circlet
                    {recipeID = 1257401, skillupLow = 125, skillupHigh = 160, outputItemID = 253951, reagentData = {[4305] = 10, [4291] = 2, [249409] = 4, [3182] = 4, [2842] = 1, [11082] = 2}, abilityRowID = 55456}, -- Silky Circlet
                    {recipeID = 1257402, skillupLow = 125, skillupHigh = 160, outputItemID = 253953, reagentData = {[4305] = 10, [4291] = 2, [249409] = 4, [6371] = 4, [2842] = 1, [11082] = 2}, abilityRowID = 55457}, -- Flame Circlet
                    {recipeID = 1257403, skillupLow = 125, skillupHigh = 160, outputItemID = 253955, reagentData = {[4305] = 10, [4291] = 2, [249409] = 4, [1210] = 4, [2842] = 1, [11082] = 2}, abilityRowID = 55458}, -- Shadow Circlet
                    {recipeID = 1257404, skillupLow = 125, skillupHigh = 160, outputItemID = 253957, reagentData = {[4305] = 10, [4291] = 2, [249409] = 4, [5498] = 4, [2842] = 1, [11082] = 2}, abilityRowID = 55459}, -- Pearly Circlet
                    {recipeID = 1257405, skillupLow = 125, skillupHigh = 160, outputItemID = 253959, reagentData = {[4305] = 10, [4291] = 2, [249409] = 4, [249391] = 4, [2842] = 1, [11082] = 2}, abilityRowID = 55460}, -- Shining Circlet
                    {recipeID = 1257413, skillupLow = 130, skillupHigh = 130, outputItemID = 253975, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [249427] = 6}, abilityRowID = 55468}, -- Filigreed Pristine Circlet
                    {recipeID = 1257414, skillupLow = 130, skillupHigh = 130, outputItemID = 253977, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [3182] = 6}, abilityRowID = 55469}, -- Filigreed Silky Circlet
                    {recipeID = 1257415, skillupLow = 130, skillupHigh = 130, outputItemID = 253979, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [6371] = 6}, abilityRowID = 55470}, -- Filigreed Flame Circlet
                    {recipeID = 1257416, skillupLow = 130, skillupHigh = 130, outputItemID = 253981, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [1210] = 6}, abilityRowID = 55471}, -- Filigreed Shadow Circlet
                    {recipeID = 1257417, skillupLow = 130, skillupHigh = 130, outputItemID = 253983, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [5498] = 6}, abilityRowID = 55472}, -- Filigreed Pearly Circlet
                    {recipeID = 1257418, skillupLow = 130, skillupHigh = 130, outputItemID = 253985, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [249391] = 6}, abilityRowID = 55473}, -- Filigreed Shining Circlet
                    {recipeID = 8760, skillupLow = 130, skillupHigh = 140, outputItemID = 7048, reagentData = {[4305] = 2, [6260] = 2, [2321] = 1}, abilityRowID = 4850}, -- Azure Silk Hood
                    {recipeID = 8762, skillupLow = 135, skillupHigh = 145, outputItemID = 7050, reagentData = {[4305] = 3, [2321] = 2}, abilityRowID = 4851}, -- Silk Headband
                    {recipeID = 3857, skillupLow = 150, skillupHigh = 180, outputItemID = 4322, reagentData = {[4305] = 3, [2321] = 2, [4337] = 2}, abilityRowID = 2393}, -- Enchanter's Cowl
                    {recipeID = 3858, skillupLow = 155, skillupHigh = 185, outputItemID = 4323, reagentData = {[4305] = 4, [4291] = 1, [3824] = 1}, abilityRowID = 2394}, -- Shadow Hood
                    {recipeID = 1257433, skillupLow = 170, skillupHigh = 200, outputItemID = 254015, reagentData = {[4305] = 4, [7067] = 2, [2321] = 2}, abilityRowID = 55488}, -- Earthen Silk Hood
                    {recipeID = 1301532, skillupLow = 185, skillupHigh = 190, outputItemID = 277046, reagentData = {[4305] = 7, [11134] = 2, [8343] = 1, [2324] = 8}, abilityRowID = 58763}, -- Cloudy Stormsewn Cowl
                    {recipeID = 1301540, skillupLow = 185, skillupHigh = 190, outputItemID = 277054, reagentData = {[4305] = 7, [11134] = 2, [8343] = 1, [6260] = 4}, abilityRowID = 58765}, -- Azure Stormsewn Cowl
                    {recipeID = 12059, skillupLow = 185, skillupHigh = 195, outputItemID = 10008, reagentData = {[4339] = 1, [2324] = 1, [8343] = 1}, abilityRowID = 6587}, -- White Bandit Mask
                    {recipeID = 12072, skillupLow = 205, skillupHigh = 235, outputItemID = 10024, reagentData = {[4339] = 3, [8343] = 2}, abilityRowID = 6603}, -- Black Mageweave Headband
                    {recipeID = 12081, skillupLow = 215, skillupHigh = 245, outputItemID = 10030, reagentData = {[4339] = 3, [4589] = 6, [8343] = 2}, abilityRowID = 6612}, -- Admiral's Hat
                    {recipeID = 12083, skillupLow = 215, skillupHigh = 245, outputItemID = 10032, reagentData = {[4339] = 4, [7079] = 4, [8343] = 2}, abilityRowID = 6614}, -- Stormcloth Headband
                    {recipeID = 12084, skillupLow = 215, skillupHigh = 245, outputItemID = 10033, reagentData = {[4339] = 4, [2604] = 2, [8343] = 2}, abilityRowID = 6615}, -- Red Mageweave Headband
                    {recipeID = 12086, skillupLow = 215, skillupHigh = 245, outputItemID = 10025, reagentData = {[4339] = 2, [10285] = 8, [8343] = 2}, abilityRowID = 6617}, -- Shadoweave Mask
                    {recipeID = 12092, skillupLow = 220, skillupHigh = 250, outputItemID = 10041, reagentData = {[4339] = 8, [8153] = 4, [10286] = 2, [8343] = 3, [6037] = 1, [1529] = 1}, abilityRowID = 6623}, -- Dreamweave Circlet
                    {recipeID = 18442, skillupLow = 260, skillupHigh = 290, outputItemID = 14111, reagentData = {[14048] = 5, [14256] = 4, [14341] = 1}, abilityRowID = 10429}, -- Felcloth Hood
                    {recipeID = 18444, skillupLow = 265, skillupHigh = 295, outputItemID = 13866, reagentData = {[14048] = 4, [14227] = 2, [14341] = 1}, abilityRowID = 10430}, -- Runecloth Headband
                    {recipeID = 18450, skillupLow = 275, skillupHigh = 305, outputItemID = 14130, reagentData = {[14048] = 6, [11176] = 4, [7910] = 1, [14341] = 1}, abilityRowID = 10436}, -- Wizardweave Turban
                    {recipeID = 1257493, skillupLow = 275, skillupHigh = 305, outputItemID = 254135, reagentData = {[14048] = 6, [9210] = 3, [14227] = 2, [14341] = 1}, abilityRowID = 55548}, -- Ghostweave Hood
                    {recipeID = 1257494, skillupLow = 275, skillupHigh = 305, outputItemID = 254137, reagentData = {[14048] = 6, [7076] = 3, [14341] = 1}, abilityRowID = 55549}, -- Earthenweave Crown
                    {recipeID = 18452, skillupLow = 295, skillupHigh = 325, outputItemID = 14140, reagentData = {[14048] = 4, [14342] = 6, [12800] = 1, [12810] = 2, [14341] = 2}, abilityRowID = 10438}, -- Mooncloth Circlet
                    {recipeID = 28481, skillupLow = 315, skillupHigh = 345, outputItemID = 22757, reagentData = {[14048] = 4, [14342] = 2, [12803] = 2, [14227] = 2}, abilityRowID = 13950}, -- Sylvan Crown
                },
            },
            [2582] = { -- Spaulders
                recipes = {
                    {recipeID = 3848, skillupLow = 110, skillupHigh = 145, outputItemID = 4314, reagentData = {[2997] = 3, [2321] = 2}, abilityRowID = 2385}, -- Double-stitched Woolen Shoulders
                    {recipeID = 3849, skillupLow = 120, skillupHigh = 155, outputItemID = 4315, reagentData = {[2997] = 6, [2319] = 2, [2321] = 2}, abilityRowID = 2386}, -- Reinforced Woolen Shoulders
                    {recipeID = 8774, skillupLow = 165, skillupHigh = 195, outputItemID = 7057, reagentData = {[4305] = 5, [4291] = 2}, abilityRowID = 4856}, -- Green Silken Shoulders
                    {recipeID = 435848, skillupLow = 170, skillupHigh = 200, outputItemID = 215365, reagentData = {[4305] = 4, [4340] = 4, [2321] = 1, [6260] = 4}, abilityRowID = 49818}, -- Invoker's Mantle
                    {recipeID = 8793, skillupLow = 175, skillupHigh = 205, outputItemID = 7059, reagentData = {[4305] = 5, [6371] = 2, [2604] = 2, [4291] = 2}, abilityRowID = 4873}, -- Crimson Silk Shoulders
                    {recipeID = 8795, skillupLow = 175, skillupHigh = 205, outputItemID = 7060, reagentData = {[4305] = 6, [7072] = 2, [6260] = 2, [4291] = 2}, abilityRowID = 4874}, -- Azure Shoulders
                    {recipeID = 1301533, skillupLow = 185, skillupHigh = 190, outputItemID = 277047, reagentData = {[4305] = 5, [11134] = 1, [8343] = 1, [2324] = 6}, abilityRowID = 58764}, -- Cloudy Stormsewn Epaulets
                    {recipeID = 1301541, skillupLow = 185, skillupHigh = 190, outputItemID = 277055, reagentData = {[4305] = 5, [11134] = 1, [8343] = 1, [6260] = 3}, abilityRowID = 58766}, -- Azure Stormsewn Epaulets
                    {recipeID = 1257442, skillupLow = 185, skillupHigh = 215, outputItemID = 254033, reagentData = {[4305] = 6, [7067] = 2, [4291] = 3}, abilityRowID = 55497}, -- Earthen Silk Shoulders
                    {recipeID = 12074, skillupLow = 205, skillupHigh = 235, outputItemID = 10027, reagentData = {[4339] = 3, [8343] = 2}, abilityRowID = 6605}, -- Black Mageweave Shoulders
                    {recipeID = 12076, skillupLow = 210, skillupHigh = 240, outputItemID = 10028, reagentData = {[4339] = 5, [10285] = 4, [8343] = 2}, abilityRowID = 6607}, -- Shadoweave Shoulders
                    {recipeID = 12078, skillupLow = 210, skillupHigh = 240, outputItemID = 10029, reagentData = {[4339] = 4, [2604] = 2, [8343] = 3}, abilityRowID = 6609}, -- Red Mageweave Shoulders
                    {recipeID = 1257450, skillupLow = 210, skillupHigh = 240, outputItemID = 254049, reagentData = {[4339] = 16, [8343] = 3, [249430] = 4, [249409] = 3, [3577] = 8, [11175] = 2}, abilityRowID = 55505}, -- Nethergeld Shoulders
                    {recipeID = 1257451, skillupLow = 210, skillupHigh = 240, outputItemID = 254051, reagentData = {[4339] = 16, [8343] = 3, [249430] = 4, [249409] = 3, [7079] = 8, [11175] = 2}, abilityRowID = 55506}, -- Netherfroth Shoulders
                    {recipeID = 1257452, skillupLow = 210, skillupHigh = 240, outputItemID = 254053, reagentData = {[4339] = 16, [8343] = 3, [249430] = 4, [249409] = 3, [7077] = 8, [11175] = 2}, abilityRowID = 55507}, -- Netherflame Shoulders
                    {recipeID = 1257453, skillupLow = 210, skillupHigh = 240, outputItemID = 254055, reagentData = {[4339] = 16, [8343] = 3, [249430] = 4, [249409] = 3, [7971] = 8, [11175] = 2}, abilityRowID = 55508}, -- Netherpearl Shoulders
                    {recipeID = 1257454, skillupLow = 210, skillupHigh = 240, outputItemID = 254057, reagentData = {[4339] = 16, [8343] = 3, [249430] = 4, [249409] = 3, [13926] = 8, [11175] = 2}, abilityRowID = 55509}, -- Nethershine Shoulders
                    {recipeID = 1257455, skillupLow = 210, skillupHigh = 240, outputItemID = 254059, reagentData = {[4339] = 16, [8343] = 3, [249430] = 4, [249409] = 3, [11178] = 8, [11175] = 2}, abilityRowID = 55510}, -- Netherlight Shoulders
                    {recipeID = 12087, skillupLow = 215, skillupHigh = 245, outputItemID = 10038, reagentData = {[4339] = 5, [7079] = 6, [8343] = 3}, abilityRowID = 6618}, -- Stormcloth Shoulders
                    {recipeID = 1257485, skillupLow = 255, skillupHigh = 285, outputItemID = 254119, reagentData = {[14048] = 6, [7076] = 1, [14341] = 1}, abilityRowID = 55540}, -- Earthenweave Mantle
                    {recipeID = 1257489, skillupLow = 265, skillupHigh = 295, outputItemID = 254127, reagentData = {[14048] = 5, [9210] = 3, [14227] = 1, [14341] = 1}, abilityRowID = 55544}, -- Ghostweave Mantle
                    {recipeID = 18449, skillupLow = 275, skillupHigh = 305, outputItemID = 13867, reagentData = {[14048] = 7, [14227] = 2, [8170] = 4, [14341] = 1}, abilityRowID = 10435}, -- Runecloth Shoulders
                    {recipeID = 18453, skillupLow = 280, skillupHigh = 310, outputItemID = 14112, reagentData = {[14048] = 7, [14256] = 6, [12662] = 4, [8170] = 4, [14341] = 2}, abilityRowID = 10439}, -- Felcloth Shoulders
                    {recipeID = 18448, skillupLow = 290, skillupHigh = 320, outputItemID = 14139, reagentData = {[14048] = 5, [14342] = 5, [14341] = 1}, abilityRowID = 10434}, -- Mooncloth Shoulders
                    {recipeID = 23663, skillupLow = 305, skillupHigh = 334, outputItemID = 19050, reagentData = {[14342] = 5, [7076] = 5, [12803] = 5, [14227] = 2}, abilityRowID = 12690}, -- Mantle of the Timbermaw
                    {recipeID = 23665, skillupLow = 305, skillupHigh = 335, outputItemID = 19059, reagentData = {[14342] = 5, [12809] = 2, [14227] = 2}, abilityRowID = 12691}, -- Argent Shoulders
                    {recipeID = 20848, skillupLow = 315, skillupHigh = 345, outputItemID = 16980, reagentData = {[14048] = 12, [17010] = 4, [17011] = 4, [12810] = 6, [14341] = 2}, abilityRowID = 11856}, -- Flarecore Mantle
                    {recipeID = 28482, skillupLow = 315, skillupHigh = 345, outputItemID = 22758, reagentData = {[14048] = 2, [12803] = 4, [14227] = 2}, abilityRowID = 13951}, -- Sylvan Shoulders
                    {recipeID = 1292943, skillupLow = 320, skillupHigh = 330, outputItemID = 273906, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58383}, -- Manaflare Mantle
                    {recipeID = 1292959, skillupLow = 320, skillupHigh = 330, outputItemID = 273922, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58387}, -- Mantle of Conviction
                    {recipeID = 1292963, skillupLow = 320, skillupHigh = 330, outputItemID = 273926, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58391}, -- Pauldrons of Conviction
                    {recipeID = 1292979, skillupLow = 320, skillupHigh = 330, outputItemID = 273942, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58395}, -- Demonheart Spaulders
                },
            },
            [2583] = { -- Robes and Vests
                recipes = {
                    {recipeID = 1252979, skillupLow = 0, skillupHigh = 0, outputItemID = 251692, reagentData = {[251650] = 6, [14048] = 12, [7080] = 2}, abilityRowID = 54840}, -- Slimeslayer's Adaptive Robes
                    {recipeID = 1252991, skillupLow = 0, skillupHigh = 0, outputItemID = 251704, reagentData = {[251650] = 6, [14048] = 12, [7080] = 2}, abilityRowID = 54843}, -- Slimetender's Adaptive Tunic
                    {recipeID = 2385, skillupLow = 45, skillupHigh = 70, outputItemID = 2568, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 2361}, -- Brown Linen Vest
                    {recipeID = 2389, skillupLow = 50, skillupHigh = 85, outputItemID = 2572, reagentData = {[2996] = 3, [2320] = 2, [2604] = 2}, abilityRowID = 2362}, -- Red Linen Robe
                    {recipeID = 7623, skillupLow = 50, skillupHigh = 85, outputItemID = 6238, reagentData = {[2996] = 3, [2320] = 1}, abilityRowID = 4302}, -- Brown Linen Robe
                    {recipeID = 7624, skillupLow = 50, skillupHigh = 85, outputItemID = 6241, reagentData = {[2996] = 3, [2320] = 1, [2324] = 1}, abilityRowID = 4303}, -- White Linen Robe
                    {recipeID = 7629, skillupLow = 60, skillupHigh = 95, outputItemID = 6239, reagentData = {[2996] = 3, [2320] = 1, [2604] = 1}, abilityRowID = 4305}, -- Red Linen Vest
                    {recipeID = 7630, skillupLow = 60, skillupHigh = 95, outputItemID = 6240, reagentData = {[2996] = 3, [2320] = 1, [6260] = 1}, abilityRowID = 4304}, -- Blue Linen Vest
                    {recipeID = 1301439, skillupLow = 65, skillupHigh = 70, outputItemID = 277010, reagentData = {[2996] = 5, [2320] = 2}, abilityRowID = 58751}, -- Cloudy Stormsewn Vest
                    {recipeID = 1301463, skillupLow = 65, skillupHigh = 70, outputItemID = 277034, reagentData = {[2996] = 5, [2320] = 2}, abilityRowID = 58757}, -- Azure Stormsewn Vest
                    {recipeID = 2395, skillupLow = 65, skillupHigh = 100, outputItemID = 2578, reagentData = {[2996] = 4, [2318] = 1, [2321] = 1}, abilityRowID = 2368}, -- Barbaric Linen Vest
                    {recipeID = 7633, skillupLow = 70, skillupHigh = 105, outputItemID = 6242, reagentData = {[2996] = 4, [2320] = 2, [6260] = 2}, abilityRowID = 4306}, -- Blue Linen Robe
                    {recipeID = 1257376, skillupLow = 80, skillupHigh = 80, outputItemID = 253901, reagentData = {[2997] = 8, [2321] = 4, [249409] = 2, [249427] = 2}, abilityRowID = 55431}, -- Filigreed Pristine Gown
                    {recipeID = 1257377, skillupLow = 80, skillupHigh = 80, outputItemID = 253903, reagentData = {[2997] = 8, [2321] = 4, [249409] = 2, [3182] = 2}, abilityRowID = 55432}, -- Filigreed Silky Gown
                    {recipeID = 1257378, skillupLow = 80, skillupHigh = 80, outputItemID = 253905, reagentData = {[2997] = 8, [2321] = 4, [249409] = 2, [6371] = 2}, abilityRowID = 55433}, -- Filigreed Flame Gown
                    {recipeID = 1257379, skillupLow = 80, skillupHigh = 80, outputItemID = 253907, reagentData = {[2997] = 8, [2321] = 4, [249409] = 2, [1210] = 2}, abilityRowID = 55434}, -- Filigreed Shadow Gown
                    {recipeID = 1257380, skillupLow = 80, skillupHigh = 80, outputItemID = 253909, reagentData = {[2997] = 8, [2321] = 4, [249409] = 2, [5498] = 2}, abilityRowID = 55435}, -- Filigreed Pearly Gown
                    {recipeID = 1257381, skillupLow = 80, skillupHigh = 80, outputItemID = 253911, reagentData = {[2997] = 8, [2321] = 4, [249409] = 2, [249391] = 2}, abilityRowID = 55436}, -- Filigreed Shining Gown
                    {recipeID = 2399, skillupLow = 85, skillupHigh = 120, outputItemID = 2582, reagentData = {[2997] = 2, [2321] = 2, [2605] = 1}, abilityRowID = 2372}, -- Green Woolen Vest
                    {recipeID = 7636, skillupLow = 90, skillupHigh = 125, outputItemID = 6243, reagentData = {[2997] = 3, [2321] = 2, [2605] = 1}, abilityRowID = 4307}, -- Green Woolen Robe
                    {recipeID = 7639, skillupLow = 100, skillupHigh = 135, outputItemID = 6263, reagentData = {[2997] = 4, [2321] = 2, [6260] = 2}, abilityRowID = 4308}, -- Blue Overalls
                    {recipeID = 2403, skillupLow = 105, skillupHigh = 140, outputItemID = 2585, reagentData = {[2997] = 4, [2321] = 3, [4340] = 1}, abilityRowID = 2374}, -- Gray Woolen Robe
                    {recipeID = 7643, skillupLow = 115, skillupHigh = 150, outputItemID = 6264, reagentData = {[2997] = 5, [2321] = 3, [2604] = 3}, abilityRowID = 4311}, -- Greater Adept's Robe
                    {recipeID = 6690, skillupLow = 130, skillupHigh = 160, outputItemID = 5766, reagentData = {[4305] = 2, [2321] = 2, [3182] = 2}, abilityRowID = 4021}, -- Lesser Wizard's Robe
                    {recipeID = 1257406, skillupLow = 130, skillupHigh = 160, outputItemID = 253961, reagentData = {[4305] = 12, [4291] = 2, [249409] = 6, [249427] = 6, [2842] = 2, [11082] = 2}, abilityRowID = 55461}, -- Pristine Gown
                    {recipeID = 1257407, skillupLow = 130, skillupHigh = 160, outputItemID = 253963, reagentData = {[4305] = 12, [4291] = 2, [249409] = 6, [3182] = 6, [2842] = 2, [11082] = 2}, abilityRowID = 55462}, -- Silky Gown
                    {recipeID = 1257408, skillupLow = 130, skillupHigh = 160, outputItemID = 253965, reagentData = {[4305] = 12, [4291] = 2, [249409] = 6, [6371] = 6, [2842] = 2, [11082] = 2}, abilityRowID = 55463}, -- Flame Gown
                    {recipeID = 1257409, skillupLow = 130, skillupHigh = 160, outputItemID = 253967, reagentData = {[4305] = 12, [4291] = 2, [249409] = 6, [1210] = 6, [2842] = 2, [11082] = 2}, abilityRowID = 55464}, -- Shadow Gown
                    {recipeID = 1257410, skillupLow = 130, skillupHigh = 160, outputItemID = 253969, reagentData = {[4305] = 12, [4291] = 2, [249409] = 6, [5498] = 6, [2842] = 2, [11082] = 2}, abilityRowID = 55465}, -- Pearly Gown
                    {recipeID = 1257411, skillupLow = 130, skillupHigh = 160, outputItemID = 253971, reagentData = {[4305] = 12, [4291] = 2, [249409] = 6, [249391] = 6, [2842] = 2, [11082] = 2}, abilityRowID = 55466}, -- Shining Gown
                    {recipeID = 3859, skillupLow = 145, skillupHigh = 175, outputItemID = 4324, reagentData = {[4305] = 5, [6260] = 4}, abilityRowID = 2395}, -- Azure Silk Vest
                    {recipeID = 6692, skillupLow = 145, skillupHigh = 175, outputItemID = 5770, reagentData = {[4305] = 4, [2321] = 2, [3182] = 2}, abilityRowID = 4022}, -- Robes of Arcana
                    {recipeID = 8784, skillupLow = 150, skillupHigh = 180, outputItemID = 7065, reagentData = {[4305] = 5, [2605] = 2, [4291] = 1}, abilityRowID = 4869}, -- Green Silk Armor
                    {recipeID = 8764, skillupLow = 155, skillupHigh = 185, outputItemID = 7051, reagentData = {[4305] = 3, [7067] = 1, [2321] = 2}, abilityRowID = 4852}, -- Earthen Vest
                    {recipeID = 8791, skillupLow = 170, skillupHigh = 190, outputItemID = 7058, reagentData = {[4305] = 4, [2604] = 2, [2321] = 2}, abilityRowID = 4872}, -- Crimson Silk Vest
                    {recipeID = 8770, skillupLow = 175, skillupHigh = 205, outputItemID = 7054, reagentData = {[4339] = 2, [7067] = 2, [7070] = 2, [7068] = 2, [7069] = 2, [4291] = 2}, abilityRowID = 4854}, -- Robe of Power
                    {recipeID = 8802, skillupLow = 185, skillupHigh = 215, outputItemID = 7063, reagentData = {[4305] = 8, [7068] = 4, [3827] = 2, [2604] = 4, [4291] = 1}, abilityRowID = 4877}, -- Crimson Silk Robe
                    {recipeID = 12048, skillupLow = 185, skillupHigh = 215, outputItemID = 9998, reagentData = {[4339] = 2, [4291] = 3}, abilityRowID = 6580}, -- Black Mageweave Vest
                    {recipeID = 12050, skillupLow = 190, skillupHigh = 220, outputItemID = 10001, reagentData = {[4339] = 3, [8343] = 1}, abilityRowID = 6582}, -- Black Mageweave Robe
                    {recipeID = 12055, skillupLow = 195, skillupHigh = 225, outputItemID = 10004, reagentData = {[4339] = 3, [10285] = 2, [8343] = 1}, abilityRowID = 6585}, -- Shadoweave Robe
                    {recipeID = 12056, skillupLow = 195, skillupHigh = 225, outputItemID = 10007, reagentData = {[4339] = 3, [2604] = 2, [8343] = 1}, abilityRowID = 6586}, -- Red Mageweave Vest
                    {recipeID = 12068, skillupLow = 205, skillupHigh = 235, outputItemID = 10020, reagentData = {[4339] = 5, [7079] = 3, [8343] = 2}, abilityRowID = 6599}, -- Stormcloth Vest
                    {recipeID = 12069, skillupLow = 205, skillupHigh = 235, outputItemID = 10042, reagentData = {[4339] = 5, [7077] = 2, [8343] = 2}, abilityRowID = 6600}, -- Cindercloth Robe
                    {recipeID = 12070, skillupLow = 205, skillupHigh = 235, outputItemID = 10021, reagentData = {[4339] = 6, [8153] = 6, [10286] = 2, [8343] = 2}, abilityRowID = 6601}, -- Dreamweave Vest
                    {recipeID = 18403, skillupLow = 225, skillupHigh = 255, outputItemID = 13869, reagentData = {[14048] = 5, [7079] = 2, [14341] = 1}, abilityRowID = 10398}, -- Frostweave Tunic
                    {recipeID = 18404, skillupLow = 225, skillupHigh = 255, outputItemID = 13868, reagentData = {[14048] = 5, [7079] = 2, [14341] = 1}, abilityRowID = 10399}, -- Frostweave Robe
                    {recipeID = 18406, skillupLow = 230, skillupHigh = 260, outputItemID = 13858, reagentData = {[14048] = 5, [14227] = 1, [14341] = 1}, abilityRowID = 10400}, -- Runecloth Robe
                    {recipeID = 18407, skillupLow = 230, skillupHigh = 260, outputItemID = 13857, reagentData = {[14048] = 5, [14227] = 1, [14341] = 1}, abilityRowID = 10402}, -- Runecloth Tunic
                    {recipeID = 18408, skillupLow = 230, skillupHigh = 260, outputItemID = 14042, reagentData = {[14048] = 5, [7077] = 3, [14341] = 1}, abilityRowID = 10403}, -- Cindercloth Vest
                    {recipeID = 18414, skillupLow = 240, skillupHigh = 270, outputItemID = 14100, reagentData = {[14048] = 5, [3577] = 2, [14341] = 1}, abilityRowID = 10410}, -- Brightcloth Robe
                    {recipeID = 18416, skillupLow = 240, skillupHigh = 270, outputItemID = 14141, reagentData = {[14048] = 6, [9210] = 4, [14227] = 1, [14341] = 1}, abilityRowID = 10411}, -- Ghostweave Vest
                    {recipeID = 44950, skillupLow = 250, skillupHigh = 255, outputItemID = 34087, reagentData = {[14048] = 4, [2997] = 1, [2605] = 2, [14341] = 1}, abilityRowID = 59524}, -- Green Winter Clothes
                    {recipeID = 44958, skillupLow = 250, skillupHigh = 255, outputItemID = 34085, reagentData = {[14048] = 4, [2997] = 1, [2604] = 2, [14341] = 1}, abilityRowID = 59525}, -- Red Winter Clothes
                    {recipeID = 18436, skillupLow = 260, skillupHigh = 290, outputItemID = 14136, reagentData = {[14048] = 10, [14256] = 12, [12808] = 4, [7080] = 4, [14341] = 1}, abilityRowID = 10423}, -- Robe of Winter Night
                    {recipeID = 1257486, skillupLow = 265, skillupHigh = 295, outputItemID = 254121, reagentData = {[14048] = 8, [7076] = 1, [14341] = 1}, abilityRowID = 55541}, -- Earthenweave Vest
                    {recipeID = 18446, skillupLow = 270, skillupHigh = 300, outputItemID = 14128, reagentData = {[14048] = 8, [11176] = 2, [14341] = 1}, abilityRowID = 10432}, -- Wizardweave Robe
                    {recipeID = 18451, skillupLow = 275, skillupHigh = 305, outputItemID = 14106, reagentData = {[14048] = 8, [14256] = 8, [12662] = 4, [14341] = 2}, abilityRowID = 10437}, -- Felcloth Robe
                    {recipeID = 18447, skillupLow = 285, skillupHigh = 315, outputItemID = 14138, reagentData = {[14048] = 6, [14342] = 4, [14341] = 1}, abilityRowID = 10433}, -- Mooncloth Vest
                    {recipeID = 22902, skillupLow = 290, skillupHigh = 320, outputItemID = 18486, reagentData = {[14048] = 6, [14342] = 4, [13926] = 2, [14341] = 2}, abilityRowID = 12349}, -- Mooncloth Robe
                    {recipeID = 1306540, skillupLow = 310, skillupHigh = 325, outputItemID = 279266, reagentData = {[274030] = 3, [14342] = 3, [14048] = 9}, abilityRowID = 58897}, -- Robes of Fiery Devastation
                    {recipeID = 18456, skillupLow = 310, skillupHigh = 340, outputItemID = 14154, reagentData = {[14048] = 12, [14342] = 8, [12811] = 2, [13926] = 2, [9210] = 8, [14341] = 2, [249431] = 10}, abilityRowID = 10442}, -- Truefaith Vestments
                    {recipeID = 18457, skillupLow = 310, skillupHigh = 340, outputItemID = 14152, reagentData = {[14048] = 12, [7078] = 8, [7082] = 8, [7076] = 8, [7080] = 8, [14341] = 2, [249431] = 10}, abilityRowID = 10443}, -- Robe of the Archmage
                    {recipeID = 18458, skillupLow = 310, skillupHigh = 340, outputItemID = 14153, reagentData = {[14048] = 12, [12662] = 20, [14256] = 40, [7078] = 8, [12808] = 8, [14341] = 2, [249431] = 10}, abilityRowID = 10444}, -- Robe of the Void
                    {recipeID = 23666, skillupLow = 315, skillupHigh = 345, outputItemID = 19156, reagentData = {[14342] = 10, [17010] = 2, [17011] = 3, [7078] = 6, [14227] = 4}, abilityRowID = 12692}, -- Flarecore Robe
                    {recipeID = 24091, skillupLow = 315, skillupHigh = 345, outputItemID = 19682, reagentData = {[14342] = 3, [19726] = 5, [12804] = 4, [14048] = 4, [14227] = 2}, abilityRowID = 12818}, -- Bloodvine Vest
                    {recipeID = 28207, skillupLow = 315, skillupHigh = 345, outputItemID = 22652, reagentData = {[22682] = 7, [14048] = 8, [7080] = 6, [14227] = 8}, abilityRowID = 13912}, -- Glacial Vest
                    {recipeID = 28480, skillupLow = 315, skillupHigh = 345, outputItemID = 22756, reagentData = {[14048] = 4, [19726] = 2, [12803] = 2, [14227] = 2}, abilityRowID = 13952}, -- Sylvan Vest
                },
            },
            [2584] = { -- Bracers
                recipes = {
                    {recipeID = 1252980, skillupLow = 0, skillupHigh = 0, outputItemID = 251693, reagentData = {[251650] = 2, [14048] = 5, [7070] = 2}, abilityRowID = 54841}, -- Slimeslayer's Adaptive Cuffs
                    {recipeID = 1252992, skillupLow = 0, skillupHigh = 0, outputItemID = 251705, reagentData = {[251650] = 2, [14048] = 5, [7070] = 2}, abilityRowID = 54844}, -- Slimetender's Adaptive Bracers
                    {recipeID = 1301440, skillupLow = 55, skillupHigh = 60, outputItemID = 277011, reagentData = {[2996] = 3, [2320] = 3}, abilityRowID = 58752}, -- Cloudy Stormsewn Cuffs
                    {recipeID = 1301464, skillupLow = 55, skillupHigh = 60, outputItemID = 277035, reagentData = {[2996] = 3, [2320] = 3}, abilityRowID = 58758}, -- Azure Stormsewn Cuffs
                    {recipeID = 3841, skillupLow = 60, skillupHigh = 95, outputItemID = 4308, reagentData = {[2996] = 3, [2320] = 2, [2605] = 1}, abilityRowID = 2379}, -- Green Linen Bracers
                    {recipeID = 428424, skillupLow = 125, skillupHigh = 150, outputItemID = 210781, reagentData = {[2997] = 6, [814] = 2, [2321] = 2}, abilityRowID = 49305}, -- Phoenix Bindings
                    {recipeID = 1257435, skillupLow = 185, skillupHigh = 215, outputItemID = 254019, reagentData = {[4305] = 4, [7067] = 1, [4291] = 1}, abilityRowID = 55490}, -- Earthen Silk Cuffs
                    {recipeID = 1257456, skillupLow = 220, skillupHigh = 250, outputItemID = 254061, reagentData = {[4339] = 18, [8343] = 3, [249430] = 6, [249409] = 4, [3577] = 10, [11175] = 4}, abilityRowID = 55511}, -- Nethergeld Cuffs
                    {recipeID = 1257457, skillupLow = 220, skillupHigh = 250, outputItemID = 254063, reagentData = {[4339] = 18, [8343] = 3, [249430] = 6, [249409] = 4, [7079] = 10, [11175] = 4}, abilityRowID = 55512}, -- Netherfroth Cuffs
                    {recipeID = 1257458, skillupLow = 220, skillupHigh = 250, outputItemID = 254065, reagentData = {[4339] = 18, [8343] = 3, [249430] = 6, [249409] = 4, [7077] = 10, [11175] = 4}, abilityRowID = 55513}, -- Netherflame Cuffs
                    {recipeID = 1257459, skillupLow = 220, skillupHigh = 250, outputItemID = 254067, reagentData = {[4339] = 18, [8343] = 3, [249430] = 6, [249409] = 4, [7971] = 10, [11175] = 4}, abilityRowID = 55514}, -- Netherpearl Cuffs
                    {recipeID = 1257460, skillupLow = 220, skillupHigh = 250, outputItemID = 254069, reagentData = {[4339] = 18, [8343] = 3, [249430] = 6, [249409] = 4, [13926] = 10, [11175] = 4}, abilityRowID = 55515}, -- Nethershine Cuffs
                    {recipeID = 1257461, skillupLow = 220, skillupHigh = 250, outputItemID = 254071, reagentData = {[4339] = 18, [8343] = 3, [249430] = 6, [249409] = 4, [11178] = 10, [11175] = 4}, abilityRowID = 55516}, -- Netherlight Cuffs
                    {recipeID = 1257487, skillupLow = 265, skillupHigh = 295, outputItemID = 254123, reagentData = {[14048] = 5, [14227] = 1, [14341] = 1}, abilityRowID = 55542}, -- Runecloth Cuffs
                    {recipeID = 1257491, skillupLow = 270, skillupHigh = 300, outputItemID = 254131, reagentData = {[14048] = 5, [7076] = 1, [14341] = 1}, abilityRowID = 55546}, -- Earthenweave Cuffs
                    {recipeID = 28209, skillupLow = 315, skillupHigh = 345, outputItemID = 22655, reagentData = {[22682] = 4, [14048] = 2, [7080] = 2, [14227] = 4}, abilityRowID = 13913}, -- Glacial Wrists
                    {recipeID = 22759, skillupLow = 320, skillupHigh = 350, outputItemID = 18263, reagentData = {[14342] = 6, [17010] = 8, [7078] = 2, [12810] = 6, [14341] = 4}, abilityRowID = 12303}, -- Flarecore Wraps
                },
            },
            [2585] = { -- Gloves
                recipes = {
                    {recipeID = 3840, skillupLow = 50, skillupHigh = 85, outputItemID = 4307, reagentData = {[2996] = 2, [2320] = 1}, abilityRowID = 2378}, -- Heavy Linen Gloves
                    {recipeID = 1301441, skillupLow = 60, skillupHigh = 65, outputItemID = 277012, reagentData = {[2996] = 4, [2320] = 4}, abilityRowID = 58753}, -- Cloudy Stormsewn Handwraps
                    {recipeID = 1301465, skillupLow = 60, skillupHigh = 65, outputItemID = 277036, reagentData = {[2996] = 4, [2320] = 4}, abilityRowID = 58759}, -- Azure Stormsewn Handwraps
                    {recipeID = 3843, skillupLow = 85, skillupHigh = 120, outputItemID = 4310, reagentData = {[2997] = 3, [2321] = 1}, abilityRowID = 2381}, -- Heavy Woolen Gloves
                    {recipeID = 1257382, skillupLow = 100, skillupHigh = 135, outputItemID = 253913, reagentData = {[2997] = 6, [2321] = 4, [249409] = 3, [249427] = 2}, abilityRowID = 55437}, -- Pristine Gloves
                    {recipeID = 1257383, skillupLow = 100, skillupHigh = 135, outputItemID = 253915, reagentData = {[2997] = 6, [2321] = 4, [249409] = 3, [3182] = 2}, abilityRowID = 55438}, -- Silky Gloves
                    {recipeID = 1257384, skillupLow = 100, skillupHigh = 135, outputItemID = 253917, reagentData = {[2997] = 6, [2321] = 4, [249409] = 3, [6371] = 2}, abilityRowID = 55439}, -- Flame Gloves
                    {recipeID = 1257385, skillupLow = 100, skillupHigh = 135, outputItemID = 253919, reagentData = {[2997] = 6, [2321] = 4, [249409] = 3, [1210] = 2}, abilityRowID = 55440}, -- Shadow Gloves
                    {recipeID = 1257386, skillupLow = 100, skillupHigh = 135, outputItemID = 253921, reagentData = {[2997] = 6, [2321] = 4, [249409] = 3, [5498] = 2}, abilityRowID = 55441}, -- Pearly Gloves
                    {recipeID = 1257387, skillupLow = 100, skillupHigh = 135, outputItemID = 253923, reagentData = {[2997] = 6, [2321] = 4, [249409] = 3, [249391] = 2}, abilityRowID = 55442}, -- Shining Gloves
                    {recipeID = 3852, skillupLow = 125, skillupHigh = 155, outputItemID = 4318, reagentData = {[2997] = 4, [2321] = 3, [3383] = 1}, abilityRowID = 2389}, -- Gloves of Meditation
                    {recipeID = 3868, skillupLow = 125, skillupHigh = 160, outputItemID = 4331, reagentData = {[2997] = 4, [5500] = 1, [2321] = 4, [2324] = 2}, abilityRowID = 2402}, -- Phoenix Gloves
                    {recipeID = 3854, skillupLow = 140, skillupHigh = 170, outputItemID = 4319, reagentData = {[4305] = 3, [4234] = 2, [6260] = 2, [2321] = 2}, abilityRowID = 2390}, -- Azure Silk Gloves
                    {recipeID = 8780, skillupLow = 140, skillupHigh = 170, outputItemID = 7047, reagentData = {[4305] = 3, [4234] = 2, [6048] = 2, [2321] = 2}, abilityRowID = 4867}, -- Hands of Darkness
                    {recipeID = 8782, skillupLow = 145, skillupHigh = 175, outputItemID = 7049, reagentData = {[4305] = 3, [4234] = 2, [929] = 4, [2321] = 1}, abilityRowID = 4868}, -- Truefaith Gloves
                    {recipeID = 1257434, skillupLow = 180, skillupHigh = 210, outputItemID = 254017, reagentData = {[4305] = 5, [7067] = 2, [4291] = 2}, abilityRowID = 55489}, -- Earthen Silk Gloves
                    {recipeID = 1257436, skillupLow = 185, skillupHigh = 215, outputItemID = 254021, reagentData = {[4339] = 12, [8343] = 4, [249430] = 2, [249409] = 1, [3577] = 4}, abilityRowID = 55491}, -- Gilded Handwraps
                    {recipeID = 1257437, skillupLow = 185, skillupHigh = 215, outputItemID = 254023, reagentData = {[4339] = 12, [8343] = 4, [249430] = 2, [249409] = 1, [7079] = 4}, abilityRowID = 55492}, -- Frothing Handwraps
                    {recipeID = 1257438, skillupLow = 185, skillupHigh = 215, outputItemID = 254025, reagentData = {[4339] = 12, [8343] = 4, [249430] = 2, [249409] = 1, [7077] = 4}, abilityRowID = 55493}, -- Fiery Handwraps
                    {recipeID = 1257439, skillupLow = 185, skillupHigh = 215, outputItemID = 254027, reagentData = {[4339] = 12, [8343] = 4, [249430] = 2, [249409] = 1, [7971] = 4}, abilityRowID = 55494}, -- Black Handwraps
                    {recipeID = 1257440, skillupLow = 185, skillupHigh = 215, outputItemID = 254029, reagentData = {[4339] = 12, [8343] = 4, [249430] = 2, [249409] = 1, [13926] = 4}, abilityRowID = 55495}, -- Golden Handwraps
                    {recipeID = 1257441, skillupLow = 185, skillupHigh = 215, outputItemID = 254031, reagentData = {[4339] = 12, [8343] = 4, [249430] = 2, [249409] = 1, [11178] = 4}, abilityRowID = 55496}, -- Radiant Handwraps
                    {recipeID = 8804, skillupLow = 190, skillupHigh = 220, outputItemID = 7064, reagentData = {[4305] = 6, [7068] = 2, [6371] = 2, [4304] = 2, [2604] = 4, [4291] = 2}, abilityRowID = 4878}, -- Crimson Silk Gloves
                    {recipeID = 12053, skillupLow = 195, skillupHigh = 225, outputItemID = 10003, reagentData = {[4339] = 2, [8343] = 2}, abilityRowID = 6584}, -- Black Mageweave Gloves
                    {recipeID = 12063, skillupLow = 200, skillupHigh = 230, outputItemID = 10011, reagentData = {[4339] = 3, [7079] = 2, [8343] = 2}, abilityRowID = 6591}, -- Stormcloth Gloves
                    {recipeID = 12066, skillupLow = 205, skillupHigh = 235, outputItemID = 10018, reagentData = {[4339] = 3, [2604] = 2, [8343] = 2}, abilityRowID = 6597}, -- Red Mageweave Gloves
                    {recipeID = 12067, skillupLow = 205, skillupHigh = 235, outputItemID = 10019, reagentData = {[4339] = 4, [8153] = 4, [10286] = 2, [8343] = 2}, abilityRowID = 6598}, -- Dreamweave Gloves
                    {recipeID = 12071, skillupLow = 205, skillupHigh = 235, outputItemID = 10023, reagentData = {[4339] = 5, [10285] = 5, [8343] = 2}, abilityRowID = 6602}, -- Shadoweave Gloves
                    {recipeID = 18411, skillupLow = 230, skillupHigh = 260, outputItemID = 13870, reagentData = {[14048] = 3, [7080] = 1, [14341] = 1}, abilityRowID = 10406}, -- Frostweave Gloves
                    {recipeID = 1257463, skillupLow = 230, skillupHigh = 260, outputItemID = 254075, reagentData = {[14048] = 6, [7076] = 1, [14341] = 1}, abilityRowID = 55518}, -- Earthenweave Gloves
                    {recipeID = 1257473, skillupLow = 240, skillupHigh = 240, outputItemID = 254095, reagentData = {[14048] = 8, [8343] = 4, [249430] = 4, [249409] = 4, [3577] = 4}, abilityRowID = 55528}, -- Gilded Gloves
                    {recipeID = 1257474, skillupLow = 240, skillupHigh = 240, outputItemID = 254097, reagentData = {[14048] = 8, [8343] = 4, [249430] = 4, [249409] = 4, [7079] = 4}, abilityRowID = 55529}, -- Frothing Gloves
                    {recipeID = 1257475, skillupLow = 240, skillupHigh = 240, outputItemID = 254099, reagentData = {[14048] = 8, [8343] = 4, [249430] = 4, [249409] = 4, [7077] = 4}, abilityRowID = 55530}, -- Fiery Gloves
                    {recipeID = 1257476, skillupLow = 240, skillupHigh = 240, outputItemID = 254101, reagentData = {[14048] = 8, [8343] = 4, [249430] = 4, [249409] = 4, [7971] = 4}, abilityRowID = 55531}, -- Black Gloves
                    {recipeID = 1257477, skillupLow = 240, skillupHigh = 240, outputItemID = 254103, reagentData = {[14048] = 8, [8343] = 4, [249430] = 4, [249409] = 4, [13926] = 4}, abilityRowID = 55532}, -- Golden Gloves
                    {recipeID = 1257478, skillupLow = 240, skillupHigh = 240, outputItemID = 254105, reagentData = {[14048] = 8, [8343] = 4, [249430] = 4, [249409] = 4, [11178] = 4}, abilityRowID = 55533}, -- Radiant Gloves
                    {recipeID = 18412, skillupLow = 240, skillupHigh = 270, outputItemID = 14043, reagentData = {[14048] = 4, [7077] = 3, [14341] = 1}, abilityRowID = 10407}, -- Cindercloth Gloves
                    {recipeID = 18413, skillupLow = 240, skillupHigh = 270, outputItemID = 14142, reagentData = {[14048] = 4, [9210] = 2, [14227] = 1, [14341] = 1}, abilityRowID = 10409}, -- Ghostweave Gloves
                    {recipeID = 18415, skillupLow = 240, skillupHigh = 270, outputItemID = 14101, reagentData = {[14048] = 4, [3577] = 2, [14341] = 1}, abilityRowID = 10408}, -- Brightcloth Gloves
                    {recipeID = 18417, skillupLow = 245, skillupHigh = 275, outputItemID = 13863, reagentData = {[14048] = 4, [8170] = 4, [14341] = 1}, abilityRowID = 10412}, -- Runecloth Gloves
                    {recipeID = 1297120, skillupLow = 290, skillupHigh = 295, outputItemID = 275604, reagentData = {[14048] = 4, [14343] = 1, [7082] = 3, [14341] = 6}, abilityRowID = 58569}, -- Venomspew Gloves
                    {recipeID = 1297123, skillupLow = 290, skillupHigh = 295, outputItemID = 275607, reagentData = {[14048] = 4, [14343] = 1, [7080] = 3, [14341] = 6}, abilityRowID = 58572}, -- Swarmtender's Gloves
                    {recipeID = 22867, skillupLow = 295, skillupHigh = 325, outputItemID = 18407, reagentData = {[14048] = 12, [14256] = 20, [12662] = 6, [12808] = 8, [14341] = 2}, abilityRowID = 12341}, -- Felcloth Gloves
                    {recipeID = 22868, skillupLow = 295, skillupHigh = 325, outputItemID = 18408, reagentData = {[14048] = 12, [7078] = 10, [7910] = 2, [14341] = 2}, abilityRowID = 12342}, -- Inferno Gloves
                    {recipeID = 22869, skillupLow = 295, skillupHigh = 325, outputItemID = 18409, reagentData = {[14048] = 12, [14342] = 6, [13926] = 2, [14341] = 2}, abilityRowID = 12343}, -- Mooncloth Gloves
                    {recipeID = 18454, skillupLow = 310, skillupHigh = 340, outputItemID = 14146, reagentData = {[14048] = 10, [14342] = 8, [9210] = 8, [13926] = 4, [12364] = 4, [12810] = 6, [14341] = 2, [249431] = 10}, abilityRowID = 10440}, -- Gloves of Spell Mastery
                    {recipeID = 20849, skillupLow = 315, skillupHigh = 345, outputItemID = 16979, reagentData = {[14048] = 8, [17010] = 6, [7078] = 4, [12810] = 2, [14341] = 2}, abilityRowID = 11857}, -- Flarecore Gloves
                    {recipeID = 28205, skillupLow = 315, skillupHigh = 345, outputItemID = 22654, reagentData = {[22682] = 5, [14048] = 4, [7080] = 4, [14227] = 4}, abilityRowID = 13911}, -- Glacial Gloves
                    {recipeID = 1292942, skillupLow = 320, skillupHigh = 330, outputItemID = 273905, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58382}, -- Manaflare Gloves
                    {recipeID = 1292958, skillupLow = 320, skillupHigh = 330, outputItemID = 273921, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58386}, -- Gloves of Conviction
                    {recipeID = 1292962, skillupLow = 320, skillupHigh = 330, outputItemID = 273925, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58390}, -- Handguards of Conviction
                    {recipeID = 1292978, skillupLow = 320, skillupHigh = 330, outputItemID = 273941, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58394}, -- Demonheart Gloves
                },
            },
            [2586] = { -- Belts
                recipes = {
                    {recipeID = 1252981, skillupLow = 0, skillupHigh = 0, outputItemID = 251694, reagentData = {[251650] = 3, [14048] = 9, [7079] = 2}, abilityRowID = 54842}, -- Slimeslayer's Adaptive Cord
                    {recipeID = 1252993, skillupLow = 0, skillupHigh = 0, outputItemID = 251706, reagentData = {[251650] = 3, [14048] = 9, [7079] = 2}, abilityRowID = 54845}, -- Slimetender's Adaptive Belt
                    {recipeID = 8776, skillupLow = 50, skillupHigh = 85, outputItemID = 7026, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 4848}, -- Linen Belt
                    {recipeID = 1257368, skillupLow = 55, skillupHigh = 55, outputItemID = 253885, reagentData = {[2996] = 8, [2321] = 2, [2455] = 2}, abilityRowID = 55423}, -- Novice Arcanist's Sash
                    {recipeID = 1257369, skillupLow = 55, skillupHigh = 55, outputItemID = 253887, reagentData = {[2996] = 12, [2321] = 2, [118] = 2}, abilityRowID = 55424}, -- Novice Ardent's Sash
                    {recipeID = 1301442, skillupLow = 55, skillupHigh = 60, outputItemID = 277013, reagentData = {[2996] = 3, [2320] = 3}, abilityRowID = 58754}, -- Cloudy Stormsewn Cord
                    {recipeID = 1301466, skillupLow = 55, skillupHigh = 60, outputItemID = 277037, reagentData = {[2996] = 3, [2320] = 3}, abilityRowID = 58760}, -- Azure Stormsewn Cord
                    {recipeID = 1257388, skillupLow = 110, skillupHigh = 145, outputItemID = 253925, reagentData = {[4305] = 8, [2321] = 4, [249409] = 3, [249427] = 3}, abilityRowID = 55443}, -- Pristine Sash
                    {recipeID = 1257389, skillupLow = 110, skillupHigh = 145, outputItemID = 253927, reagentData = {[4305] = 8, [2321] = 4, [249409] = 3, [3182] = 3}, abilityRowID = 55444}, -- Silky Sash
                    {recipeID = 1257390, skillupLow = 110, skillupHigh = 145, outputItemID = 253929, reagentData = {[4305] = 8, [2321] = 4, [249409] = 3, [6371] = 3}, abilityRowID = 55445}, -- Flame Sash
                    {recipeID = 1257391, skillupLow = 110, skillupHigh = 145, outputItemID = 253931, reagentData = {[4305] = 8, [2321] = 4, [249409] = 3, [1210] = 3}, abilityRowID = 55446}, -- Shadow Sash
                    {recipeID = 1257392, skillupLow = 110, skillupHigh = 145, outputItemID = 253933, reagentData = {[4305] = 8, [2321] = 4, [249409] = 3, [5498] = 3}, abilityRowID = 55447}, -- Pearly Sash
                    {recipeID = 1257393, skillupLow = 110, skillupHigh = 145, outputItemID = 253935, reagentData = {[4305] = 8, [2321] = 4, [249409] = 3, [249391] = 3}, abilityRowID = 55448}, -- Shining Sash
                    {recipeID = 8766, skillupLow = 160, skillupHigh = 190, outputItemID = 7052, reagentData = {[4305] = 4, [7070] = 1, [6260] = 2, [2321] = 2, [7071] = 1}, abilityRowID = 4853}, -- Azure Silk Belt
                    {recipeID = 8772, skillupLow = 160, skillupHigh = 190, outputItemID = 7055, reagentData = {[4305] = 4, [7071] = 1, [2604] = 2, [4291] = 1}, abilityRowID = 4855}, -- Crimson Silk Belt
                    {recipeID = 3863, skillupLow = 165, skillupHigh = 195, outputItemID = 4328, reagentData = {[4305] = 4, [4337] = 2, [7071] = 1}, abilityRowID = 2399}, -- Spider Belt
                    {recipeID = 435841, skillupLow = 170, skillupHigh = 200, outputItemID = 215366, reagentData = {[4305] = 3, [1210] = 1, [2321] = 1, [4340] = 1}, abilityRowID = 49819}, -- Invoker's Cord
                    {recipeID = 8797, skillupLow = 180, skillupHigh = 210, outputItemID = 7061, reagentData = {[4305] = 5, [7067] = 4, [4234] = 4, [7071] = 1, [4291] = 2}, abilityRowID = 4875}, -- Earthen Silk Belt
                    {recipeID = 3864, skillupLow = 185, skillupHigh = 215, outputItemID = 4329, reagentData = {[4339] = 4, [4234] = 4, [3864] = 1, [7071] = 1, [4291] = 1}, abilityRowID = 2400}, -- Star Belt
                    {recipeID = 1257444, skillupLow = 195, skillupHigh = 195, outputItemID = 254037, reagentData = {[4339] = 28, [8343] = 4, [249430] = 6, [249409] = 4, [3577] = 12}, abilityRowID = 55499}, -- Gilded Cord
                    {recipeID = 1257445, skillupLow = 195, skillupHigh = 195, outputItemID = 254039, reagentData = {[4339] = 28, [8343] = 4, [249430] = 6, [249409] = 4, [7079] = 12}, abilityRowID = 55500}, -- Frothing Cord
                    {recipeID = 1257446, skillupLow = 195, skillupHigh = 195, outputItemID = 254041, reagentData = {[4339] = 28, [8343] = 4, [249430] = 6, [249409] = 4, [7077] = 12}, abilityRowID = 55501}, -- Fiery Cord
                    {recipeID = 1257447, skillupLow = 195, skillupHigh = 195, outputItemID = 254043, reagentData = {[4339] = 28, [8343] = 4, [249430] = 6, [249409] = 4, [7971] = 12}, abilityRowID = 55502}, -- Black Cord
                    {recipeID = 1257448, skillupLow = 195, skillupHigh = 195, outputItemID = 254045, reagentData = {[4339] = 28, [8343] = 4, [249430] = 6, [249409] = 4, [13926] = 12}, abilityRowID = 55503}, -- Golden Cord
                    {recipeID = 1257449, skillupLow = 195, skillupHigh = 195, outputItemID = 254047, reagentData = {[4339] = 28, [8343] = 4, [249430] = 6, [249409] = 4, [11178] = 12}, abilityRowID = 55504}, -- Radiant Cord
                    {recipeID = 18402, skillupLow = 225, skillupHigh = 255, outputItemID = 13856, reagentData = {[14048] = 3, [14341] = 1}, abilityRowID = 10397}, -- Runecloth Belt
                    {recipeID = 1257462, skillupLow = 230, skillupHigh = 260, outputItemID = 254073, reagentData = {[14048] = 4, [9210] = 1, [14227] = 1, [14341] = 1}, abilityRowID = 55517}, -- Ghostweave Cord
                    {recipeID = 1257464, skillupLow = 230, skillupHigh = 260, outputItemID = 254077, reagentData = {[14048] = 4, [7076] = 2, [14341] = 1}, abilityRowID = 55519}, -- Earthenweave Cord
                    {recipeID = 1257466, skillupLow = 230, skillupHigh = 260, outputItemID = 254081, reagentData = {[14048] = 8, [8343] = 4, [249430] = 8, [249409] = 5, [3577] = 12}, abilityRowID = 55521}, -- Gilded Waistcord
                    {recipeID = 1257467, skillupLow = 230, skillupHigh = 260, outputItemID = 254083, reagentData = {[14048] = 8, [8343] = 4, [249430] = 8, [249409] = 5, [7079] = 12}, abilityRowID = 55522}, -- Frothing Waistcord
                    {recipeID = 1257468, skillupLow = 230, skillupHigh = 260, outputItemID = 254085, reagentData = {[14048] = 8, [8343] = 4, [249430] = 8, [249409] = 5, [7077] = 12}, abilityRowID = 55523}, -- Fiery Waistcord
                    {recipeID = 1257469, skillupLow = 230, skillupHigh = 260, outputItemID = 254087, reagentData = {[14048] = 8, [8343] = 4, [249430] = 8, [249409] = 5, [7971] = 12}, abilityRowID = 55524}, -- Black Waistcord
                    {recipeID = 1257470, skillupLow = 230, skillupHigh = 260, outputItemID = 254089, reagentData = {[14048] = 8, [8343] = 4, [249430] = 8, [249409] = 5, [13926] = 12}, abilityRowID = 55525}, -- Golden Waistcord
                    {recipeID = 1257471, skillupLow = 230, skillupHigh = 260, outputItemID = 254091, reagentData = {[14048] = 8, [8343] = 4, [249430] = 8, [249409] = 5, [11178] = 12}, abilityRowID = 55526}, -- Radiant Waistcord
                    {recipeID = 18410, skillupLow = 235, skillupHigh = 265, outputItemID = 14143, reagentData = {[14048] = 3, [9210] = 2, [14227] = 1, [14341] = 1}, abilityRowID = 10405}, -- Ghostweave Belt
                    {recipeID = 23662, skillupLow = 270, skillupHigh = 300, outputItemID = 19047, reagentData = {[14048] = 8, [7076] = 3, [12803] = 3, [14227] = 2}, abilityRowID = 12688}, -- Wisdom of the Timbermaw
                    {recipeID = 1297121, skillupLow = 295, skillupHigh = 300, outputItemID = 275605, reagentData = {[14048] = 6, [14343] = 1, [7082] = 3, [14341] = 6}, abilityRowID = 58570}, -- Venomspew Cord
                    {recipeID = 1297124, skillupLow = 295, skillupHigh = 300, outputItemID = 275608, reagentData = {[14048] = 6, [14343] = 1, [7080] = 3, [14341] = 6}, abilityRowID = 58573}, -- Swarmtender's Cord
                    {recipeID = 24902, skillupLow = 300, skillupHigh = 330, outputItemID = 20539, reagentData = {[14048] = 2, [20520] = 6, [14256] = 2, [12810] = 2, [14227] = 2}, abilityRowID = 13073}, -- Runed Stygian Belt
                    {recipeID = 1306541, skillupLow = 310, skillupHigh = 325, outputItemID = 279267, reagentData = {[274030] = 2, [14342] = 2, [14048] = 7}, abilityRowID = 58898}, -- Mana-infused Cord
                    {recipeID = 22866, skillupLow = 310, skillupHigh = 340, outputItemID = 18405, reagentData = {[14048] = 16, [9210] = 8, [14342] = 8, [7080] = 10, [7078] = 10, [14344] = 4, [14341] = 6, [249431] = 10}, abilityRowID = 12340}, -- Belt of the Archmage
                },
            },
            [2587] = { -- Leggings
                recipes = {
                    {recipeID = 12044, skillupLow = 40, skillupHigh = 60, outputItemID = 10045, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 6576}, -- Simple Linen Pants
                    {recipeID = 3914, skillupLow = 50, skillupHigh = 85, outputItemID = 4343, reagentData = {[2996] = 2, [2320] = 1}, abilityRowID = 2408}, -- Brown Linen Pants
                    {recipeID = 1301443, skillupLow = 65, skillupHigh = 70, outputItemID = 277014, reagentData = {[2996] = 5, [2320] = 2}, abilityRowID = 58755}, -- Cloudy Stormsewn Leggings
                    {recipeID = 1301468, skillupLow = 65, skillupHigh = 70, outputItemID = 277038, reagentData = {[2996] = 5, [2320] = 2}, abilityRowID = 58761}, -- Azure Stormsewn Leggings
                    {recipeID = 3842, skillupLow = 70, skillupHigh = 105, outputItemID = 4309, reagentData = {[2996] = 4, [2321] = 2}, abilityRowID = 2380}, -- Handstitched Linen Britches
                    {recipeID = 12046, skillupLow = 75, skillupHigh = 110, outputItemID = 10047, reagentData = {[2996] = 4, [2321] = 1}, abilityRowID = 6578}, -- Simple Kilt
                    {recipeID = 12047, skillupLow = 95, skillupHigh = 130, outputItemID = 10048, reagentData = {[2997] = 5, [2604] = 3, [2321] = 1}, abilityRowID = 6579}, -- Colorful Kilt
                    {recipeID = 1257394, skillupLow = 105, skillupHigh = 105, outputItemID = 253937, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [249427] = 4}, abilityRowID = 55449}, -- Filigreed Pristine Leggings
                    {recipeID = 1257395, skillupLow = 105, skillupHigh = 105, outputItemID = 253939, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [3182] = 4}, abilityRowID = 55450}, -- Filigreed Silky Leggings
                    {recipeID = 1257396, skillupLow = 105, skillupHigh = 105, outputItemID = 253941, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [6371] = 4}, abilityRowID = 55451}, -- Filigreed Flame Leggings
                    {recipeID = 1257397, skillupLow = 105, skillupHigh = 105, outputItemID = 253943, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [1210] = 4}, abilityRowID = 55452}, -- Filigreed Shadow Leggings
                    {recipeID = 1257398, skillupLow = 105, skillupHigh = 105, outputItemID = 253945, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [5498] = 4}, abilityRowID = 55453}, -- Filigreed Pearly Leggings
                    {recipeID = 1257399, skillupLow = 105, skillupHigh = 105, outputItemID = 253947, reagentData = {[4305] = 8, [2321] = 4, [249409] = 2, [249391] = 4}, abilityRowID = 55454}, -- Filigreed Shining Leggings
                    {recipeID = 3850, skillupLow = 110, skillupHigh = 145, outputItemID = 4316, reagentData = {[2997] = 5, [2321] = 4}, abilityRowID = 2387}, -- Heavy Woolen Pants
                    {recipeID = 3851, skillupLow = 125, skillupHigh = 160, outputItemID = 4317, reagentData = {[2997] = 6, [5500] = 1, [2321] = 3}, abilityRowID = 2388}, -- Phoenix Pants
                    {recipeID = 8758, skillupLow = 135, skillupHigh = 165, outputItemID = 7046, reagentData = {[4305] = 4, [6260] = 2, [2321] = 3}, abilityRowID = 4849}, -- Azure Silk Pants
                    {recipeID = 1257419, skillupLow = 145, skillupHigh = 175, outputItemID = 253987, reagentData = {[4305] = 14, [2321] = 3, [249409] = 8, [249427] = 8, [2842] = 2, [11082] = 3}, abilityRowID = 55474}, -- Pristine Leggings
                    {recipeID = 1257420, skillupLow = 145, skillupHigh = 175, outputItemID = 253989, reagentData = {[4305] = 14, [2321] = 3, [249409] = 8, [3182] = 8, [2842] = 2, [11082] = 3}, abilityRowID = 55475}, -- Silky Leggings
                    {recipeID = 1257421, skillupLow = 145, skillupHigh = 175, outputItemID = 253991, reagentData = {[4305] = 14, [2321] = 3, [249409] = 8, [6371] = 8, [2842] = 2, [11082] = 3}, abilityRowID = 55476}, -- Flame Leggings
                    {recipeID = 1257422, skillupLow = 145, skillupHigh = 175, outputItemID = 253993, reagentData = {[4305] = 14, [2321] = 3, [249409] = 8, [1210] = 8, [2842] = 2, [11082] = 3}, abilityRowID = 55477}, -- Shadow Leggings
                    {recipeID = 1257423, skillupLow = 145, skillupHigh = 175, outputItemID = 253995, reagentData = {[4305] = 14, [2321] = 3, [249409] = 8, [5498] = 8, [2842] = 2, [11082] = 3}, abilityRowID = 55478}, -- Pearly Leggings
                    {recipeID = 1257424, skillupLow = 145, skillupHigh = 175, outputItemID = 253997, reagentData = {[4305] = 14, [2321] = 3, [249409] = 8, [249391] = 8, [2842] = 2, [11082] = 3}, abilityRowID = 55479}, -- Shining Leggings
                    {recipeID = 1257425, skillupLow = 160, skillupHigh = 190, outputItemID = 253999, reagentData = {[4305] = 4, [7067] = 1, [2321] = 2}, abilityRowID = 55480}, -- Earthen Leggings
                    {recipeID = 8799, skillupLow = 180, skillupHigh = 200, outputItemID = 7062, reagentData = {[4305] = 4, [2604] = 2, [4291] = 2}, abilityRowID = 4876}, -- Crimson Silk Pantaloons
                    {recipeID = 12049, skillupLow = 185, skillupHigh = 215, outputItemID = 9999, reagentData = {[4339] = 2, [4291] = 3}, abilityRowID = 6581}, -- Black Mageweave Leggings
                    {recipeID = 12052, skillupLow = 190, skillupHigh = 220, outputItemID = 10002, reagentData = {[4339] = 3, [10285] = 2, [8343] = 1}, abilityRowID = 6583}, -- Shadoweave Pants
                    {recipeID = 12060, skillupLow = 195, skillupHigh = 225, outputItemID = 10009, reagentData = {[4339] = 3, [2604] = 2, [8343] = 1}, abilityRowID = 6588}, -- Red Mageweave Pants
                    {recipeID = 12062, skillupLow = 200, skillupHigh = 230, outputItemID = 10010, reagentData = {[4339] = 4, [7079] = 2, [8343] = 2}, abilityRowID = 6590}, -- Stormcloth Pants
                    {recipeID = 18419, skillupLow = 245, skillupHigh = 275, outputItemID = 14107, reagentData = {[14048] = 5, [14256] = 4, [14341] = 1}, abilityRowID = 10416}, -- Felcloth Pants
                    {recipeID = 18421, skillupLow = 245, skillupHigh = 275, outputItemID = 14132, reagentData = {[14048] = 6, [11176] = 1, [14341] = 1}, abilityRowID = 10418}, -- Wizardweave Leggings
                    {recipeID = 18424, skillupLow = 250, skillupHigh = 280, outputItemID = 13871, reagentData = {[14048] = 6, [7080] = 1, [14341] = 1}, abilityRowID = 10421}, -- Frostweave Pants
                    {recipeID = 18434, skillupLow = 250, skillupHigh = 280, outputItemID = 14045, reagentData = {[14048] = 6, [7078] = 1, [14341] = 1}, abilityRowID = 10422}, -- Cindercloth Pants
                    {recipeID = 18438, skillupLow = 255, skillupHigh = 285, outputItemID = 13865, reagentData = {[14048] = 6, [14227] = 2, [14341] = 1}, abilityRowID = 10425}, -- Runecloth Pants
                    {recipeID = 18439, skillupLow = 260, skillupHigh = 290, outputItemID = 14104, reagentData = {[14048] = 6, [3577] = 4, [14227] = 1, [14341] = 1}, abilityRowID = 10426}, -- Brightcloth Pants
                    {recipeID = 18441, skillupLow = 260, skillupHigh = 290, outputItemID = 14144, reagentData = {[14048] = 6, [9210] = 4, [14341] = 1}, abilityRowID = 10428}, -- Ghostweave Pants
                    {recipeID = 1257488, skillupLow = 260, skillupHigh = 290, outputItemID = 254125, reagentData = {[14048] = 6, [7076] = 2, [14341] = 1}, abilityRowID = 55543}, -- Earthenweave Leggings
                    {recipeID = 18440, skillupLow = 270, skillupHigh = 300, outputItemID = 14137, reagentData = {[14048] = 6, [14342] = 4, [14341] = 1}, abilityRowID = 10427}, -- Mooncloth Leggings
                    {recipeID = 24901, skillupLow = 300, skillupHigh = 330, outputItemID = 20538, reagentData = {[14048] = 6, [20520] = 8, [14256] = 6, [14227] = 2}, abilityRowID = 13075}, -- Runed Stygian Leggings
                    {recipeID = 23667, skillupLow = 315, skillupHigh = 345, outputItemID = 19165, reagentData = {[14342] = 8, [17010] = 5, [17011] = 3, [7078] = 10, [14227] = 4}, abilityRowID = 12693}, -- Flarecore Leggings
                    {recipeID = 24092, skillupLow = 315, skillupHigh = 345, outputItemID = 19683, reagentData = {[14342] = 4, [19726] = 4, [12804] = 4, [14048] = 4, [14227] = 2}, abilityRowID = 12817}, -- Bloodvine Leggings
                    {recipeID = 1292941, skillupLow = 320, skillupHigh = 330, outputItemID = 273904, reagentData = {[274030] = 5, [14342] = 3, [14048] = 22, [14341] = 8}, abilityRowID = 58384}, -- Manaflare Pants
                    {recipeID = 1292957, skillupLow = 320, skillupHigh = 330, outputItemID = 273920, reagentData = {[274030] = 5, [14342] = 3, [14048] = 22, [14341] = 8}, abilityRowID = 58388}, -- Pants of Conviction
                    {recipeID = 1292961, skillupLow = 320, skillupHigh = 330, outputItemID = 273924, reagentData = {[274030] = 5, [14342] = 3, [14048] = 22, [14341] = 8}, abilityRowID = 58392}, -- Leggings of Conviction
                    {recipeID = 1292977, skillupLow = 320, skillupHigh = 330, outputItemID = 273940, reagentData = {[274030] = 5, [14342] = 3, [14048] = 22, [14341] = 8}, abilityRowID = 58396}, -- Demonheart Leggings
                },
            },
            [2588] = { -- Shoes
                recipes = {
                    {recipeID = 12045, skillupLow = 50, skillupHigh = 85, outputItemID = 10046, reagentData = {[2996] = 2, [2318] = 1, [2320] = 1}, abilityRowID = 6577}, -- Simple Linen Boots
                    {recipeID = 1301444, skillupLow = 60, skillupHigh = 65, outputItemID = 277015, reagentData = {[2996] = 4, [2320] = 3}, abilityRowID = 58756}, -- Cloudy Stormsewn Shoes
                    {recipeID = 1301469, skillupLow = 60, skillupHigh = 65, outputItemID = 277039, reagentData = {[2996] = 4, [2320] = 3}, abilityRowID = 58762}, -- Azure Stormsewn Shoes
                    {recipeID = 2386, skillupLow = 65, skillupHigh = 100, outputItemID = 2569, reagentData = {[2996] = 3, [2320] = 1, [2318] = 1}, abilityRowID = 2363}, -- Linen Boots
                    {recipeID = 3845, skillupLow = 80, skillupHigh = 115, outputItemID = 4312, reagentData = {[2996] = 5, [2318] = 2, [2321] = 1}, abilityRowID = 2383}, -- Soft-soled Linen Boots
                    {recipeID = 3847, skillupLow = 80, skillupHigh = 115, outputItemID = 4313, reagentData = {[2997] = 4, [2318] = 2, [2321] = 1, [2604] = 2}, abilityRowID = 2384}, -- Red Woolen Boots
                    {recipeID = 1257370, skillupLow = 85, skillupHigh = 120, outputItemID = 253889, reagentData = {[2997] = 8, [2321] = 2, [249409] = 2, [249427] = 1}, abilityRowID = 55425}, -- Pristine Boots
                    {recipeID = 1257371, skillupLow = 85, skillupHigh = 120, outputItemID = 253891, reagentData = {[2997] = 8, [2321] = 2, [249409] = 2, [3182] = 1}, abilityRowID = 55426}, -- Silky Boots
                    {recipeID = 1257372, skillupLow = 85, skillupHigh = 120, outputItemID = 253893, reagentData = {[2997] = 8, [2321] = 2, [249409] = 2, [6371] = 1}, abilityRowID = 55427}, -- Flame Boots
                    {recipeID = 1257373, skillupLow = 85, skillupHigh = 120, outputItemID = 253895, reagentData = {[2997] = 8, [2321] = 2, [249409] = 2, [1210] = 1}, abilityRowID = 55428}, -- Shadow Boots
                    {recipeID = 1257374, skillupLow = 85, skillupHigh = 120, outputItemID = 253897, reagentData = {[2997] = 8, [2321] = 2, [249409] = 2, [5498] = 1}, abilityRowID = 55429}, -- Pearly Boots
                    {recipeID = 1257375, skillupLow = 85, skillupHigh = 120, outputItemID = 253899, reagentData = {[2997] = 8, [2321] = 2, [249409] = 2, [249391] = 1}, abilityRowID = 55430}, -- Shining Boots
                    {recipeID = 2401, skillupLow = 95, skillupHigh = 130, outputItemID = 2583, reagentData = {[2997] = 4, [2321] = 2, [2318] = 2}, abilityRowID = 2373}, -- Woolen Boots
                    {recipeID = 3855, skillupLow = 125, skillupHigh = 160, outputItemID = 4320, reagentData = {[4305] = 2, [2319] = 4, [3182] = 4, [5500] = 1}, abilityRowID = 2391}, -- Spidersilk Boots
                    {recipeID = 3856, skillupLow = 135, skillupHigh = 160, outputItemID = 4321, reagentData = {[4305] = 3, [3182] = 1, [2321] = 2}, abilityRowID = 2392}, -- Spider Silk Slippers
                    {recipeID = 8778, skillupLow = 135, skillupHigh = 165, outputItemID = 7027, reagentData = {[4305] = 3, [2319] = 2, [6048] = 1, [2321] = 2}, abilityRowID = 4857}, -- Boots of Darkness
                    {recipeID = 1257426, skillupLow = 145, skillupHigh = 145, outputItemID = 254001, reagentData = {[4339] = 8, [8343] = 4, [249430] = 2, [249409] = 2, [3577] = 2}, abilityRowID = 55481}, -- Gilded Slippers
                    {recipeID = 1257427, skillupLow = 145, skillupHigh = 145, outputItemID = 254003, reagentData = {[4339] = 8, [8343] = 4, [249430] = 2, [249409] = 2, [7079] = 2}, abilityRowID = 55482}, -- Frothing Slippers
                    {recipeID = 1257428, skillupLow = 145, skillupHigh = 145, outputItemID = 254005, reagentData = {[4339] = 8, [8343] = 4, [249430] = 2, [249409] = 2, [7077] = 2}, abilityRowID = 55483}, -- Fiery Slippers
                    {recipeID = 1257429, skillupLow = 145, skillupHigh = 145, outputItemID = 254007, reagentData = {[4339] = 8, [8343] = 4, [249430] = 2, [249409] = 2, [7971] = 2}, abilityRowID = 55484}, -- Black Slippers
                    {recipeID = 1257430, skillupLow = 145, skillupHigh = 145, outputItemID = 254009, reagentData = {[4339] = 8, [8343] = 4, [249430] = 2, [249409] = 2, [13926] = 2}, abilityRowID = 55485}, -- Golden Slippers
                    {recipeID = 1257431, skillupLow = 145, skillupHigh = 145, outputItemID = 254011, reagentData = {[4339] = 8, [8343] = 4, [249430] = 2, [249409] = 2, [11178] = 2}, abilityRowID = 55486}, -- Radiant Slippers
                    {recipeID = 3860, skillupLow = 160, skillupHigh = 190, outputItemID = 4325, reagentData = {[4305] = 4, [4291] = 1, [4337] = 2}, abilityRowID = 2396}, -- Boots of the Enchanter
                    {recipeID = 1257432, skillupLow = 165, skillupHigh = 195, outputItemID = 254013, reagentData = {[4305] = 4, [7067] = 1, [2321] = 2, [4234] = 2}, abilityRowID = 55487}, -- Earthen Silk Slippers
                    {recipeID = 12073, skillupLow = 205, skillupHigh = 235, outputItemID = 10026, reagentData = {[4339] = 3, [8343] = 2, [4304] = 2}, abilityRowID = 6604}, -- Black Mageweave Boots
                    {recipeID = 12082, skillupLow = 215, skillupHigh = 245, outputItemID = 10031, reagentData = {[4339] = 6, [10285] = 6, [8343] = 3, [4304] = 2}, abilityRowID = 6613}, -- Shadoweave Boots
                    {recipeID = 12088, skillupLow = 215, skillupHigh = 245, outputItemID = 10044, reagentData = {[4339] = 5, [7077] = 1, [8343] = 3, [4304] = 2}, abilityRowID = 6619}, -- Cindercloth Boots
                    {recipeID = 12090, skillupLow = 220, skillupHigh = 250, outputItemID = 10039, reagentData = {[4339] = 6, [7079] = 6, [8343] = 3, [4304] = 2}, abilityRowID = 6621}, -- Stormcloth Boots
                    {recipeID = 1257472, skillupLow = 240, skillupHigh = 270, outputItemID = 254093, reagentData = {[14048] = 4, [7076] = 2, [8170] = 2, [14341] = 1}, abilityRowID = 55527}, -- Earthenweave Boots
                    {recipeID = 18423, skillupLow = 250, skillupHigh = 280, outputItemID = 13864, reagentData = {[14048] = 4, [14227] = 2, [8170] = 4, [14341] = 1}, abilityRowID = 10420}, -- Runecloth Boots
                    {recipeID = 1257479, skillupLow = 250, skillupHigh = 280, outputItemID = 254107, reagentData = {[14048] = 10, [8343] = 4, [249430] = 10, [249409] = 6, [3577] = 14, [249427] = 4}, abilityRowID = 55534}, -- Gilded Sandals
                    {recipeID = 1257480, skillupLow = 250, skillupHigh = 280, outputItemID = 254109, reagentData = {[14048] = 10, [8343] = 4, [249430] = 10, [249409] = 6, [7079] = 14, [249427] = 4}, abilityRowID = 55535}, -- Frothing Sandals
                    {recipeID = 1257481, skillupLow = 250, skillupHigh = 280, outputItemID = 254111, reagentData = {[14048] = 10, [8343] = 4, [249430] = 10, [249409] = 6, [7077] = 14, [249427] = 4}, abilityRowID = 55536}, -- Fiery Sandals
                    {recipeID = 1257482, skillupLow = 250, skillupHigh = 280, outputItemID = 254113, reagentData = {[14048] = 10, [8343] = 4, [249430] = 10, [249409] = 6, [7971] = 14, [249427] = 4}, abilityRowID = 55537}, -- Black Sandals
                    {recipeID = 1257483, skillupLow = 250, skillupHigh = 280, outputItemID = 254115, reagentData = {[14048] = 10, [8343] = 4, [249430] = 10, [249409] = 6, [13926] = 14, [249427] = 4}, abilityRowID = 55538}, -- Golden Sandals
                    {recipeID = 1257484, skillupLow = 250, skillupHigh = 280, outputItemID = 254117, reagentData = {[14048] = 10, [8343] = 4, [249430] = 10, [249409] = 6, [11178] = 14, [249427] = 4}, abilityRowID = 55539}, -- Radiant Sandals
                    {recipeID = 18437, skillupLow = 255, skillupHigh = 285, outputItemID = 14108, reagentData = {[14048] = 6, [14256] = 4, [8170] = 4, [14341] = 1}, abilityRowID = 10424}, -- Felcloth Boots
                    {recipeID = 1257490, skillupLow = 265, skillupHigh = 295, outputItemID = 254129, reagentData = {[14048] = 4, [9210] = 2, [14227] = 1, [8170] = 2, [14341] = 1}, abilityRowID = 55545}, -- Ghostweave Boots
                    {recipeID = 23664, skillupLow = 270, skillupHigh = 300, outputItemID = 19056, reagentData = {[14048] = 6, [12810] = 4, [13926] = 2, [12809] = 2, [14227] = 2}, abilityRowID = 12689}, -- Argent Boots
                    {recipeID = 19435, skillupLow = 285, skillupHigh = 315, outputItemID = 15802, reagentData = {[14048] = 6, [14342] = 4, [7971] = 2, [14341] = 1}, abilityRowID = 10957}, -- Mooncloth Boots
                    {recipeID = 1297122, skillupLow = 295, skillupHigh = 300, outputItemID = 275606, reagentData = {[14048] = 5, [14343] = 1, [7082] = 3, [14341] = 6}, abilityRowID = 58571}, -- Venomspew Footpads
                    {recipeID = 1297125, skillupLow = 295, skillupHigh = 300, outputItemID = 275609, reagentData = {[14048] = 5, [14343] = 1, [7080] = 3, [14341] = 6}, abilityRowID = 58574}, -- Swarmtender's Footpads
                    {recipeID = 24903, skillupLow = 300, skillupHigh = 330, outputItemID = 20537, reagentData = {[14048] = 4, [20520] = 6, [14256] = 4, [12810] = 2, [14227] = 2}, abilityRowID = 13074}, -- Runed Stygian Boots
                    {recipeID = 1306542, skillupLow = 310, skillupHigh = 325, outputItemID = 279268, reagentData = {[274030] = 2, [14342] = 2, [14048] = 7}, abilityRowID = 58899}, -- Rime-encrusted Boots
                    {recipeID = 24093, skillupLow = 315, skillupHigh = 345, outputItemID = 19684, reagentData = {[14342] = 3, [19726] = 3, [12810] = 4, [14048] = 4, [14227] = 4}, abilityRowID = 12816}, -- Bloodvine Boots
                    {recipeID = 1292944, skillupLow = 320, skillupHigh = 330, outputItemID = 273907, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58381}, -- Manaflare Boots
                    {recipeID = 1292960, skillupLow = 320, skillupHigh = 330, outputItemID = 273923, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58385}, -- Treads of Conviction
                    {recipeID = 1292964, skillupLow = 320, skillupHigh = 330, outputItemID = 273927, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58389}, -- Boots of Conviction
                    {recipeID = 1292980, skillupLow = 320, skillupHigh = 330, outputItemID = 273943, reagentData = {[274030] = 3, [14342] = 2, [14048] = 16, [14341] = 8}, abilityRowID = 58393}, -- Demonheart Boots
                },
            },
            [2589] = { -- Shirts
                recipes = {
                    {recipeID = 2393, skillupLow = 35, skillupHigh = 60, outputItemID = 2576, reagentData = {[2996] = 1, [2320] = 1, [2324] = 1}, abilityRowID = 2365}, -- White Linen Shirt
                    {recipeID = 3915, skillupLow = 35, skillupHigh = 60, outputItemID = 4344, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 2409}, -- Brown Linen Shirt
                    {recipeID = 2392, skillupLow = 50, skillupHigh = 85, outputItemID = 2575, reagentData = {[2996] = 2, [2320] = 1, [2604] = 1}, abilityRowID = 2364}, -- Red Linen Shirt
                    {recipeID = 2394, skillupLow = 50, skillupHigh = 85, outputItemID = 2577, reagentData = {[2996] = 2, [2320] = 1, [6260] = 1}, abilityRowID = 2366}, -- Blue Linen Shirt
                    {recipeID = 2396, skillupLow = 65, skillupHigh = 100, outputItemID = 2579, reagentData = {[2996] = 3, [2321] = 1, [2605] = 1}, abilityRowID = 2369}, -- Green Linen Shirt
                    {recipeID = 2406, skillupLow = 90, skillupHigh = 110, outputItemID = 2587, reagentData = {[2997] = 2, [2321] = 1, [4340] = 1}, abilityRowID = 2375}, -- Gray Woolen Shirt
                    {recipeID = 3866, skillupLow = 110, skillupHigh = 145, outputItemID = 4330, reagentData = {[2997] = 3, [2604] = 2, [2321] = 1}, abilityRowID = 2401}, -- Stylish Red Shirt
                    {recipeID = 3869, skillupLow = 120, skillupHigh = 130, outputItemID = 4332, reagentData = {[4305] = 1, [4341] = 1, [2321] = 1}, abilityRowID = 2403}, -- Bright Yellow Shirt
                    {recipeID = 7892, skillupLow = 120, skillupHigh = 155, outputItemID = 6384, reagentData = {[2997] = 4, [6260] = 2, [4340] = 1, [2321] = 1}, abilityRowID = 4408}, -- Stylish Blue Shirt
                    {recipeID = 7893, skillupLow = 120, skillupHigh = 155, outputItemID = 6385, reagentData = {[2997] = 4, [2605] = 2, [4340] = 1, [2321] = 1}, abilityRowID = 4409}, -- Stylish Green Shirt
                    {recipeID = 3870, skillupLow = 130, skillupHigh = 140, outputItemID = 4333, reagentData = {[4305] = 2, [4340] = 2, [2321] = 1}, abilityRowID = 2404}, -- Dark Silk Shirt
                    {recipeID = 8483, skillupLow = 135, skillupHigh = 145, outputItemID = 6795, reagentData = {[4305] = 3, [2324] = 2, [4291] = 1}, abilityRowID = 4715}, -- White Swashbuckler's Shirt
                    {recipeID = 3871, skillupLow = 145, skillupHigh = 155, outputItemID = 4334, reagentData = {[4305] = 3, [2324] = 2, [2321] = 1}, abilityRowID = 2405}, -- Formal White Shirt
                    {recipeID = 8489, skillupLow = 150, skillupHigh = 160, outputItemID = 6796, reagentData = {[4305] = 3, [2604] = 2, [4291] = 1}, abilityRowID = 4714}, -- Red Swashbuckler's Shirt
                    {recipeID = 3872, skillupLow = 160, skillupHigh = 170, outputItemID = 4335, reagentData = {[4305] = 4, [4342] = 1, [4291] = 1}, abilityRowID = 2406}, -- Rich Purple Silk Shirt
                    {recipeID = 21945, skillupLow = 165, skillupHigh = 175, outputItemID = 17723, reagentData = {[4305] = 5, [2605] = 4, [4291] = 1}, abilityRowID = 12141}, -- Green Holiday Shirt
                    {recipeID = 3873, skillupLow = 175, skillupHigh = 185, outputItemID = 4336, reagentData = {[4305] = 5, [2325] = 1, [4291] = 1}, abilityRowID = 2407}, -- Black Swashbuckler's Shirt
                    {recipeID = 12061, skillupLow = 185, skillupHigh = 195, outputItemID = 10056, reagentData = {[4339] = 1, [6261] = 1, [8343] = 1}, abilityRowID = 6589}, -- Orange Mageweave Shirt
                    {recipeID = 12064, skillupLow = 190, skillupHigh = 200, outputItemID = 10052, reagentData = {[4339] = 2, [6261] = 2, [8343] = 1}, abilityRowID = 6592}, -- Orange Martial Shirt
                    {recipeID = 12075, skillupLow = 195, skillupHigh = 205, outputItemID = 10054, reagentData = {[4339] = 2, [4342] = 2, [8343] = 2}, abilityRowID = 6606}, -- Lavender Mageweave Shirt
                    {recipeID = 12080, skillupLow = 200, skillupHigh = 210, outputItemID = 10055, reagentData = {[4339] = 3, [10290] = 1, [8343] = 1}, abilityRowID = 6611}, -- Pink Mageweave Shirt
                },
            },
            [2590] = { -- Dressed for the Occasion
                recipes = {
                    {recipeID = 8465, skillupLow = 50, skillupHigh = 85, outputItemID = 6786, reagentData = {[2996] = 2, [2320] = 1, [6260] = 1, [2324] = 1}, abilityRowID = 4708}, -- Simple Dress
                    {recipeID = 8467, skillupLow = 110, skillupHigh = 145, outputItemID = 6787, reagentData = {[2997] = 3, [2324] = 4, [2321] = 1}, abilityRowID = 4709}, -- White Woolen Dress
                    {recipeID = 12091, skillupLow = 145, skillupHigh = 155, outputItemID = 10040, reagentData = {[4339] = 5, [8343] = 3, [2324] = 1}, abilityRowID = 6622}, -- White Wedding Dress
                    {recipeID = 12093, skillupLow = 155, skillupHigh = 185, outputItemID = 10036, reagentData = {[4339] = 5, [8343] = 3}, abilityRowID = 6624}, -- Tuxedo Jacket
                    {recipeID = 12077, skillupLow = 200, skillupHigh = 210, outputItemID = 10053, reagentData = {[4339] = 3, [2325] = 1, [8343] = 1, [2324] = 1}, abilityRowID = 6608}, -- Simple Black Dress
                    {recipeID = 12085, skillupLow = 205, skillupHigh = 215, outputItemID = 10034, reagentData = {[4339] = 4, [8343] = 2}, abilityRowID = 6616}, -- Tuxedo Shirt
                    {recipeID = 12089, skillupLow = 205, skillupHigh = 215, outputItemID = 10035, reagentData = {[4339] = 4, [8343] = 3}, abilityRowID = 6620}, -- Tuxedo Pants
                    {recipeID = 26403, skillupLow = 220, skillupHigh = 250, outputItemID = 21154, reagentData = {[14048] = 4, [4625] = 2, [2604] = 2, [14341] = 1}, abilityRowID = 13422}, -- Festival Dress
                    {recipeID = 26407, skillupLow = 220, skillupHigh = 250, outputItemID = 21542, reagentData = {[14048] = 4, [4625] = 2, [2604] = 2, [14341] = 1}, abilityRowID = 13423}, -- Festival Suit
                },
            },
            [2591] = { -- Camping
                recipes = {
                    {recipeID = 1229504, skillupLow = 20, skillupHigh = 25, outputItemID = 279972, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 52648}, -- Faction Banner
                    {recipeID = 1263425, skillupLow = 20, skillupHigh = 25, outputItemID = 279973, reagentData = {[2996] = 1, [2320] = 1}, abilityRowID = 56361}, -- Faction Banner
                    {recipeID = 1263032, skillupLow = 140, skillupHigh = 145, outputItemID = 279943, reagentData = {[4470] = 2, [4305] = 5, [2321] = 3}, abilityRowID = 57018}, -- Spinning Wheel
                    {recipeID = 1263080, skillupLow = 300, skillupHigh = 300, outputItemID = 279959, reagentData = {[273131] = 1, [14048] = 4, [4470] = 4}, abilityRowID = 57042}, -- Loom
                },
            },
            [2600] = { -- Miscellaneous
                recipes = {
                    {recipeID = 22813, skillupLow = 285, skillupHigh = 295, outputItemID = 18258, reagentData = {[14048] = 2, [8170] = 4, [18240] = 1, [14341] = 1}, abilityRowID = 12325}, -- Gordok Ogre Suit
                },
            },
        },
    },
    [202] = { -- Engineering
        skillLineID = 2941,
        categories = {
            [2515] = { -- Parts
                recipes = {
                    {recipeID = 3918, skillupLow = 20, skillupHigh = 40, outputItemID = 4357, reagentData = {[2835] = 1}, abilityRowID = 2413}, -- Rough Blasting Powder
                    {recipeID = 1266893, skillupLow = 25, skillupHigh = 30, outputItemID = 260784, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[2570] = 1, [249409] = 1}, abilityRowID = 56756}, -- SAF-T Tabs
                    {recipeID = 3922, skillupLow = 45, skillupHigh = 60, outputItemID = 4359, reagentData = {[2840] = 1}, abilityRowID = 2417}, -- Handful of Copper Bolts
                    {recipeID = 7430, skillupLow = 70, skillupHigh = 90, outputItemID = 6219, reagentData = {[2840] = 6}, abilityRowID = 4294}, -- Arclight Spanner
                    {recipeID = 3924, skillupLow = 80, skillupHigh = 110, outputItemID = 4361, reagentData = {[2840] = 2, [2880] = 1}, abilityRowID = 2419}, -- Copper Tube
                    {recipeID = 3929, skillupLow = 85, skillupHigh = 95, outputItemID = 4364, reagentData = {[2836] = 1}, abilityRowID = 2425}, -- Coarse Blasting Powder
                    {recipeID = 3926, skillupLow = 95, skillupHigh = 125, outputItemID = 4363, reagentData = {[4359] = 2, [2840] = 1, [2589] = 2}, abilityRowID = 2423}, -- Copper Modulator
                    {recipeID = 1266907, skillupLow = 100, skillupHigh = 105, outputItemID = 260794, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[2592] = 1, [249410] = 1}, abilityRowID = 56759}, -- EZ-Thro Wrap
                    {recipeID = 3938, skillupLow = 105, skillupHigh = 155, outputItemID = 4371, reagentData = {[2841] = 2, [2880] = 1}, abilityRowID = 2433}, -- Bronze Tube
                    {recipeID = 3973, skillupLow = 110, skillupHigh = 140, outputItemID = 4404, outputMin = 5, outputMax = 5, reagentData = {[2842] = 1}, abilityRowID = 2422}, -- Silver Contact
                    {recipeID = 3945, skillupLow = 125, skillupHigh = 145, outputItemID = 4377, reagentData = {[2838] = 1}, abilityRowID = 2441}, -- Heavy Blasting Powder
                    {recipeID = 3942, skillupLow = 125, skillupHigh = 175, outputItemID = 4375, reagentData = {[2841] = 2, [2592] = 1}, abilityRowID = 2439}, -- Whirring Bronze Gizmo
                    {recipeID = 1249634, skillupLow = 130, skillupHigh = 155, outputItemID = 249432, reagentData = {[249425] = 2, [2996] = 1}, abilityRowID = 54457}, -- Sandpaper
                    {recipeID = 1266909, skillupLow = 145, skillupHigh = 150, outputItemID = 260796, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4234] = 1, [249430] = 1}, abilityRowID = 56761}, -- No Slip SAF-T Padding
                    {recipeID = 3953, skillupLow = 145, skillupHigh = 195, outputItemID = 4382, reagentData = {[2841] = 2, [2319] = 1, [2592] = 1}, abilityRowID = 2447}, -- Bronze Framework
                    {recipeID = 12584, skillupLow = 150, skillupHigh = 190, outputItemID = 10558, outputMin = 3, outputMax = 3, reagentData = {[3577] = 1}, abilityRowID = 6857}, -- Gold Power Core
                    {recipeID = 3958, skillupLow = 160, skillupHigh = 180, outputItemID = 4387, reagentData = {[3575] = 2}, abilityRowID = 2452}, -- Iron Strut
                    {recipeID = 3961, skillupLow = 170, skillupHigh = 210, outputItemID = 4389, reagentData = {[3575] = 1, [10558] = 1}, abilityRowID = 2455}, -- Gyrochronatom
                    {recipeID = 1266912, skillupLow = 175, skillupHigh = 180, outputItemID = 260799, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[2841] = 2, [249432] = 1}, abilityRowID = 56764}, -- SAF-T Bell
                    {recipeID = 12585, skillupLow = 175, skillupHigh = 195, outputItemID = 10505, reagentData = {[7912] = 2}, abilityRowID = 6858}, -- Solid Blasting Powder
                    {recipeID = 12590, skillupLow = 175, skillupHigh = 215, outputItemID = 10498, reagentData = {[3859] = 4}, abilityRowID = 6861}, -- Gyromatic Micro-Adjustor
                    {recipeID = 1266914, skillupLow = 190, skillupHigh = 195, outputItemID = 260801, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4404] = 1, [249428] = 1}, abilityRowID = 56766}, -- EZ-Thro Fireproof Fuse
                    {recipeID = 12589, skillupLow = 195, skillupHigh = 235, outputItemID = 10559, reagentData = {[3860] = 3}, abilityRowID = 6862}, -- Mithril Tube
                    {recipeID = 12591, skillupLow = 200, skillupHigh = 240, outputItemID = 10560, reagentData = {[3860] = 1, [4338] = 1, [10505] = 1}, abilityRowID = 6863}, -- Unstable Trigger
                    {recipeID = 12715, skillupLow = 205, skillupHigh = 205, outputItemID = 10644, reagentData = {[10648] = 1, [10647] = 1}, abilityRowID = 6938}, -- Goblin Rocket Fuel Recipe
                    {recipeID = 12895, skillupLow = 205, skillupHigh = 205, outputItemID = 10713, reagentData = {[10648] = 1, [10647] = 1}, abilityRowID = 7063}, -- Inlaid Mithril Cylinder Plans
                    {recipeID = 1266917, skillupLow = 215, skillupHigh = 220, outputItemID = 260804, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10561] = 1, [4234] = 1}, abilityRowID = 56769}, -- SAF-T Casing
                    {recipeID = 12599, skillupLow = 215, skillupHigh = 255, outputItemID = 10561, reagentData = {[3860] = 3}, abilityRowID = 6868}, -- Mithril Casing
                    {recipeID = 1266921, skillupLow = 240, skillupHigh = 245, outputItemID = 260808, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[6037] = 1, [249431] = 1}, abilityRowID = 56773}, -- EZ-Thro Tru-Trigger
                    {recipeID = 19788, skillupLow = 250, skillupHigh = 260, outputItemID = 15992, reagentData = {[12365] = 2}, abilityRowID = 11228}, -- Dense Blasting Powder
                    {recipeID = 23071, skillupLow = 270, skillupHigh = 280, outputItemID = 18631, reagentData = {[6037] = 2, [7067] = 2, [7069] = 1}, abilityRowID = 12425}, -- Truesilver Transformer
                    {recipeID = 1266926, skillupLow = 275, skillupHigh = 280, outputItemID = 260813, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[12359] = 1, [249726] = 1}, abilityRowID = 56778}, -- SAF-T Tube
                    {recipeID = 19791, skillupLow = 280, skillupHigh = 300, outputItemID = 15994, reagentData = {[12359] = 3, [14047] = 1}, abilityRowID = 11231}, -- Thorium Widget
                    {recipeID = 1266928, skillupLow = 285, skillupHigh = 290, outputItemID = 260815, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[12359] = 2, [249429] = 1}, abilityRowID = 56780}, -- EZ-Thro Shell
                    {recipeID = 19795, skillupLow = 295, skillupHigh = 315, outputItemID = 16000, reagentData = {[12359] = 6}, abilityRowID = 11236}, -- Thorium Tube
                    {recipeID = 19815, skillupLow = 305, skillupHigh = 325, outputItemID = 16006, reagentData = {[12360] = 1, [14227] = 1}, abilityRowID = 11237}, -- Delicate Arcanite Converter
                },
            },
            [2516] = { -- Explosives
                recipes = {
                    {recipeID = 13240, skillupLow = 0, skillupHigh = 0, outputItemID = 10577, reagentData = {[10577] = 1, [3860] = 1, [10505] = 3}, abilityRowID = 7296}, -- The Mortar: Reloaded
                    {recipeID = 1266905, skillupLow = 25, skillupHigh = 35, outputItemID = 260792, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4357] = 2, [2589] = 1}, abilityRowID = 56757}, -- SAF-T Dynamite
                    {recipeID = 3919, skillupLow = 30, skillupHigh = 60, outputItemID = 4358, outputMin = 2, outputMax = 2, reagentData = {[4357] = 1, [2589] = 1}, abilityRowID = 2414}, -- Rough Dynamite
                    {recipeID = 1266906, skillupLow = 55, skillupHigh = 65, outputItemID = 260793, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[2840] = 1, [4359] = 1, [4357] = 2, [2570] = 1, [260784] = 2}, abilityRowID = 56758}, -- SAF-T Copper Bomb
                    {recipeID = 3923, skillupLow = 60, skillupHigh = 90, outputItemID = 4360, outputMin = 2, outputMax = 2, reagentData = {[2840] = 1, [4359] = 1, [4357] = 2, [2589] = 1}, abilityRowID = 2418}, -- Rough Copper Bomb
                    {recipeID = 3931, skillupLow = 90, skillupHigh = 105, outputItemID = 4365, outputMin = 1, outputMax = 3, reagentData = {[4364] = 3, [2589] = 1}, abilityRowID = 2427}, -- Coarse Dynamite
                    {recipeID = 3937, skillupLow = 105, skillupHigh = 155, outputItemID = 4370, outputMin = 2, outputMax = 4, reagentData = {[2840] = 3, [4364] = 4, [4404] = 1}, abilityRowID = 2432}, -- Large Copper Bomb
                    {recipeID = 8339, skillupLow = 115, skillupHigh = 130, outputItemID = 6714, outputMin = 1, outputMax = 3, reagentData = {[4364] = 3, [2589] = 1, [260794] = 1}, abilityRowID = 4607}, -- EZ-Thro Dynamite
                    {recipeID = 3941, skillupLow = 120, skillupHigh = 170, outputItemID = 4374, outputMin = 1, outputMax = 3, reagentData = {[4364] = 4, [2841] = 2, [4404] = 1, [2592] = 1}, abilityRowID = 2438}, -- Small Bronze Bomb
                    {recipeID = 3946, skillupLow = 125, skillupHigh = 145, outputItemID = 4378, outputMin = 1, outputMax = 5, reagentData = {[4377] = 2, [2592] = 1}, abilityRowID = 2442}, -- Heavy Dynamite
                    {recipeID = 3933, skillupLow = 130, skillupHigh = 160, outputItemID = 4367, reagentData = {[4364] = 2, [4363] = 1, [2318] = 1, [159] = 1}, abilityRowID = 2429}, -- Small Seaforium Charge
                    {recipeID = 1266908, skillupLow = 130, skillupHigh = 180, outputItemID = 260795, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[2840] = 3, [4364] = 4, [4404] = 1, [260794] = 1}, abilityRowID = 56760}, -- EZ-Thro Copper Bomb XL
                    {recipeID = 3950, skillupLow = 140, skillupHigh = 190, outputItemID = 4380, outputMin = 2, outputMax = 4, reagentData = {[4377] = 2, [2841] = 3, [4404] = 1}, abilityRowID = 2445}, -- Big Bronze Bomb
                    {recipeID = 1266910, skillupLow = 145, skillupHigh = 195, outputItemID = 260797, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4364] = 4, [2841] = 2, [4404] = 1, [2592] = 1, [260796] = 1}, abilityRowID = 56762}, -- SAF-T Bronze Bomb
                    {recipeID = 1266911, skillupLow = 150, skillupHigh = 170, outputItemID = 260798, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4377] = 2, [2592] = 1, [260796] = 1}, abilityRowID = 56763}, -- SAF-T Jumbo Dynamite
                    {recipeID = 12586, skillupLow = 175, skillupHigh = 195, outputItemID = 10507, outputMin = 2, outputMax = 2, reagentData = {[10505] = 1, [4306] = 1}, abilityRowID = 6859}, -- Solid Dynamite
                    {recipeID = 3955, skillupLow = 175, skillupHigh = 200, outputItemID = 4384, reagentData = {[4382] = 1, [4375] = 1, [4377] = 2, [2592] = 2}, abilityRowID = 2449}, -- Explosive Sheep
                    {recipeID = 3962, skillupLow = 175, skillupHigh = 215, outputItemID = 4390, outputMin = 2, outputMax = 4, reagentData = {[3575] = 1, [4377] = 1, [4306] = 1}, abilityRowID = 2456}, -- Iron Grenade
                    {recipeID = 3960, skillupLow = 185, skillupHigh = 205, outputItemID = 4403, reagentData = {[4371] = 4, [4387] = 1, [4377] = 4, [2319] = 4}, abilityRowID = 2454}, -- Portable Bronze Mortar
                    {recipeID = 8243, skillupLow = 185, skillupHigh = 225, outputItemID = 4852, reagentData = {[4611] = 1, [4377] = 1, [4306] = 1}, abilityRowID = 4571}, -- Flash Bomb
                    {recipeID = 3967, skillupLow = 190, skillupHigh = 230, outputItemID = 4394, outputMin = 2, outputMax = 2, reagentData = {[3575] = 3, [4377] = 3, [4404] = 1}, abilityRowID = 2462}, -- Big Iron Bomb
                    {recipeID = 23069, skillupLow = 200, skillupHigh = 220, outputItemID = 18588, reagentData = {[10505] = 1, [4306] = 1, [260801] = 1}, abilityRowID = 12423}, -- EZ-Thro Dynamite II
                    {recipeID = 1266913, skillupLow = 200, skillupHigh = 225, outputItemID = 260800, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4382] = 1, [4375] = 1, [4377] = 2, [2592] = 2, [260799] = 1}, abilityRowID = 56765}, -- Shafety Sheep
                    {recipeID = 3972, skillupLow = 200, skillupHigh = 240, outputItemID = 4398, reagentData = {[10505] = 2, [4234] = 2, [159] = 1}, abilityRowID = 2466}, -- Large Seaforium Charge
                    {recipeID = 1266916, skillupLow = 200, skillupHigh = 240, outputItemID = 260803, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[3575] = 1, [4377] = 1, [4306] = 1, [260801] = 1}, abilityRowID = 56768}, -- EZ-Thro Grenade
                    {recipeID = 12760, skillupLow = 205, skillupHigh = 245, outputItemID = 10646, reagentData = {[4338] = 1, [10505] = 3, [10560] = 1}, abilityRowID = 6944}, -- Goblin Sapper Charge
                    {recipeID = 1266915, skillupLow = 210, skillupHigh = 230, outputItemID = 260802, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4371] = 4, [4387] = 1, [4377] = 4, [2319] = 4, [260801] = 1}, abilityRowID = 56767}, -- EZ-Thro Bronze Mortar
                    {recipeID = 3968, skillupLow = 215, skillupHigh = 235, outputItemID = 4395, reagentData = {[4377] = 3, [3575] = 2, [4389] = 1}, abilityRowID = 2463}, -- Goblin Land Mine
                    {recipeID = 1266918, skillupLow = 215, skillupHigh = 245, outputItemID = 260805, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[3575] = 3, [4377] = 3, [4404] = 1, [260804] = 1}, abilityRowID = 56770}, -- SAF-T Bomb
                    {recipeID = 12603, skillupLow = 215, skillupHigh = 255, outputItemID = 10514, outputMin = 3, outputMax = 3, reagentData = {[10561] = 1, [10560] = 1, [10505] = 1}, abilityRowID = 6869}, -- Mithril Frag Bomb
                    {recipeID = 12716, skillupLow = 225, skillupHigh = 245, outputItemID = 10577, reagentData = {[10559] = 2, [3860] = 4, [10505] = 5, [10558] = 1, [7068] = 1}, abilityRowID = 6939}, -- Goblin Mortar
                    {recipeID = 12755, skillupLow = 230, skillupHigh = 270, outputItemID = 10587, reagentData = {[10561] = 2, [10505] = 4, [6037] = 6, [10560] = 1, [4407] = 2}, abilityRowID = 6948}, -- Goblin Bomb Dispenser
                    {recipeID = 12619, skillupLow = 235, skillupHigh = 275, outputItemID = 10562, outputMin = 4, outputMax = 4, reagentData = {[10561] = 2, [10560] = 1, [10505] = 2}, abilityRowID = 6876}, -- Hi-Explosive Bomb
                    {recipeID = 12754, skillupLow = 235, skillupHigh = 275, outputItemID = 10586, outputMin = 2, outputMax = 2, reagentData = {[10561] = 1, [9061] = 1, [10507] = 6, [10560] = 1}, abilityRowID = 6949}, -- The Big One
                    {recipeID = 1266922, skillupLow = 240, skillupHigh = 280, outputItemID = 260809, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10561] = 1, [10560] = 1, [10505] = 1, [260808] = 1}, abilityRowID = 56774}, -- Tru-Trigger Frag Bomb
                    {recipeID = 23070, skillupLow = 250, skillupHigh = 270, outputItemID = 18641, outputMin = 2, outputMax = 2, reagentData = {[15992] = 2, [14047] = 3}, abilityRowID = 12424}, -- Dense Dynamite
                    {recipeID = 23080, skillupLow = 275, skillupHigh = 295, outputItemID = 18594, reagentData = {[15994] = 2, [15992] = 3, [8170] = 2, [159] = 1}, abilityRowID = 12429}, -- Powerful Seaforium Charge
                    {recipeID = 1266927, skillupLow = 275, skillupHigh = 295, outputItemID = 260814, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[15992] = 2, [14047] = 3, [260813] = 1}, abilityRowID = 56779}, -- SAF-T Clever Dynamite
                    {recipeID = 19790, skillupLow = 280, skillupHigh = 300, outputItemID = 15993, outputMin = 3, outputMax = 3, reagentData = {[15994] = 1, [12359] = 3, [15992] = 3, [14047] = 3}, abilityRowID = 11229}, -- Thorium Grenade
                    {recipeID = 1317270, skillupLow = 280, skillupHigh = 300, outputItemID = 284869, outputMin = 3, outputMax = 3, reagentData = {[18631] = 1, [12655] = 2, [15992] = 3, [14047] = 2}, abilityRowID = 59404}, -- Unsanctified Grenade
                    {recipeID = 1266929, skillupLow = 285, skillupHigh = 305, outputItemID = 260816, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[15994] = 1, [12359] = 3, [15992] = 3, [14047] = 3, [260815] = 1}, abilityRowID = 56781}, -- EZ-Thro Thorium Grenade
                    {recipeID = 19799, skillupLow = 305, skillupHigh = 325, outputItemID = 16005, outputMin = 3, outputMax = 3, reagentData = {[15994] = 2, [11371] = 1, [15992] = 3, [14047] = 3}, abilityRowID = 11238}, -- Dark Iron Bomb
                    {recipeID = 19831, skillupLow = 320, skillupHigh = 340, outputItemID = 16040, outputMin = 3, outputMax = 3, reagentData = {[16006] = 1, [12359] = 3, [14047] = 1}, abilityRowID = 11241}, -- Arcane Bomb
                    {recipeID = 1266930, skillupLow = 320, skillupHigh = 340, outputItemID = 260817, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[15994] = 2, [11371] = 1, [15992] = 3, [14047] = 3, [260815] = 1}, abilityRowID = 56782}, -- EZ-Thro Dark Bomb
                    {recipeID = 1266931, skillupLow = 320, skillupHigh = 340, outputItemID = 260818, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[16006] = 1, [12359] = 3, [14047] = 1, [260815] = 1}, abilityRowID = 56783}, -- EZ-Thro Mana Bomb
                },
            },
            [2517] = { -- Fireworks
                recipes = {
                    {recipeID = 26416, skillupLow = 125, skillupHigh = 150, outputItemID = 21558, outputMin = 5, outputMax = 5, reagentData = {[4364] = 1, [2319] = 1}, abilityRowID = 13424}, -- Small Blue Rocket
                    {recipeID = 26417, skillupLow = 125, skillupHigh = 150, outputItemID = 21559, outputMin = 5, outputMax = 5, reagentData = {[4364] = 1, [2319] = 1}, abilityRowID = 13425}, -- Small Green Rocket
                    {recipeID = 26418, skillupLow = 125, skillupHigh = 150, outputItemID = 21557, outputMin = 5, outputMax = 5, reagentData = {[4364] = 1, [2319] = 1}, abilityRowID = 13426}, -- Small Red Rocket
                    {recipeID = 1319154, skillupLow = 125, skillupHigh = 150, outputItemID = 21560, outputMin = 5, outputMax = 5, reagentData = {[4364] = 1, [2319] = 1}, abilityRowID = 59502}, -- Small Purple Rocket
                    {recipeID = 1319155, skillupLow = 125, skillupHigh = 150, outputItemID = 21561, outputMin = 5, outputMax = 5, reagentData = {[4364] = 1, [2319] = 1}, abilityRowID = 59503}, -- Small White Rocket
                    {recipeID = 1319156, skillupLow = 125, skillupHigh = 150, outputItemID = 21562, outputMin = 5, outputMax = 5, reagentData = {[4364] = 1, [2319] = 1}, abilityRowID = 59504}, -- Small Yellow Rocket
                    {recipeID = 23066, skillupLow = 150, skillupHigh = 175, outputItemID = 9318, outputMin = 3, outputMax = 3, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 12420}, -- Red Firework
                    {recipeID = 23067, skillupLow = 150, skillupHigh = 175, outputItemID = 9312, outputMin = 3, outputMax = 3, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 12422}, -- Blue Firework
                    {recipeID = 23068, skillupLow = 150, skillupHigh = 175, outputItemID = 9313, outputMin = 3, outputMax = 3, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 12421}, -- Green Firework
                    {recipeID = 26420, skillupLow = 175, skillupHigh = 200, outputItemID = 21589, outputMin = 5, outputMax = 5, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 13427}, -- Large Blue Rocket
                    {recipeID = 26421, skillupLow = 175, skillupHigh = 200, outputItemID = 21590, outputMin = 5, outputMax = 5, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 13428}, -- Large Green Rocket
                    {recipeID = 26422, skillupLow = 175, skillupHigh = 200, outputItemID = 21592, outputMin = 5, outputMax = 5, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 13429}, -- Large Red Rocket
                    {recipeID = 1319157, skillupLow = 175, skillupHigh = 200, outputItemID = 21591, outputMin = 5, outputMax = 5, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 59505}, -- Large Purple Rocket
                    {recipeID = 1319158, skillupLow = 175, skillupHigh = 200, outputItemID = 21593, outputMin = 5, outputMax = 5, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 59506}, -- Large White Rocket
                    {recipeID = 1319159, skillupLow = 175, skillupHigh = 200, outputItemID = 21595, outputMin = 5, outputMax = 5, reagentData = {[4377] = 1, [4234] = 1}, abilityRowID = 59507}, -- Large Yellow Rocket
                    {recipeID = 26423, skillupLow = 225, skillupHigh = 250, outputItemID = 21571, outputMin = 5, outputMax = 5, reagentData = {[10505] = 1, [4304] = 1}, abilityRowID = 13430}, -- Blue Rocket Cluster
                    {recipeID = 26424, skillupLow = 225, skillupHigh = 250, outputItemID = 21574, outputMin = 5, outputMax = 5, reagentData = {[10505] = 1, [4304] = 1}, abilityRowID = 13431}, -- Green Rocket Cluster
                    {recipeID = 26425, skillupLow = 225, skillupHigh = 250, outputItemID = 21576, outputMin = 5, outputMax = 5, reagentData = {[10505] = 1, [4304] = 1}, abilityRowID = 13432}, -- Red Rocket Cluster
                    {recipeID = 1319160, skillupLow = 225, skillupHigh = 250, outputItemID = 21575, outputMin = 5, outputMax = 5, reagentData = {[10505] = 1, [4304] = 1}, abilityRowID = 59508}, -- Purple Rocket Cluster
                    {recipeID = 1319161, skillupLow = 225, skillupHigh = 250, outputItemID = 21577, outputMin = 5, outputMax = 5, reagentData = {[10505] = 1, [4304] = 1}, abilityRowID = 59509}, -- White Rocket Cluster
                    {recipeID = 1319162, skillupLow = 225, skillupHigh = 250, outputItemID = 21578, outputMin = 5, outputMax = 5, reagentData = {[10505] = 1, [4304] = 1}, abilityRowID = 59510}, -- Yellow Rocket Cluster
                    {recipeID = 26442, skillupLow = 245, skillupHigh = 265, outputItemID = 21569, reagentData = {[9060] = 2, [9061] = 2, [10560] = 2, [10561] = 1}, abilityRowID = 13436}, -- Firework Launcher
                    {recipeID = 23507, skillupLow = 250, skillupHigh = 270, outputItemID = 19026, outputMin = 4, outputMax = 4, reagentData = {[15992] = 2, [14047] = 2, [8150] = 1}, abilityRowID = 12636}, -- Snake Burst Firework
                    {recipeID = 26426, skillupLow = 275, skillupHigh = 285, outputItemID = 21714, outputMin = 5, outputMax = 5, reagentData = {[15992] = 1, [8170] = 1}, abilityRowID = 13433}, -- Large Blue Rocket Cluster
                    {recipeID = 26427, skillupLow = 275, skillupHigh = 285, outputItemID = 21716, outputMin = 5, outputMax = 5, reagentData = {[15992] = 1, [8170] = 1}, abilityRowID = 13434}, -- Large Green Rocket Cluster
                    {recipeID = 26428, skillupLow = 275, skillupHigh = 285, outputItemID = 21718, outputMin = 5, outputMax = 5, reagentData = {[15992] = 1, [8170] = 1}, abilityRowID = 13435}, -- Large Red Rocket Cluster
                    {recipeID = 1319163, skillupLow = 275, skillupHigh = 285, outputItemID = 21717, outputMin = 5, outputMax = 5, reagentData = {[15992] = 1, [8170] = 1}, abilityRowID = 59511}, -- Large Purple Rocket Cluster
                    {recipeID = 1319164, skillupLow = 275, skillupHigh = 285, outputItemID = 21719, outputMin = 5, outputMax = 5, reagentData = {[15992] = 1, [8170] = 1}, abilityRowID = 59512}, -- Large White Rocket Cluster
                    {recipeID = 1319165, skillupLow = 275, skillupHigh = 285, outputItemID = 21720, outputMin = 5, outputMax = 5, reagentData = {[15992] = 1, [8170] = 1}, abilityRowID = 59513}, -- Large Yellow Rocket Cluster
                    {recipeID = 26443, skillupLow = 295, skillupHigh = 315, outputItemID = 21570, reagentData = {[9060] = 3, [9061] = 3, [18631] = 1, [10561] = 1}, abilityRowID = 13437}, -- Firework Cluster Launcher
                },
            },
            [2518] = { -- Consumable Devices
                recipes = {
                    {recipeID = 1253004, skillupLow = 0, skillupHigh = 0, outputItemID = 251716, reagentData = {[238780] = 1, [251652] = 1}, abilityRowID = 54864}, -- Sludge Suppressor
                    {recipeID = 1253005, skillupLow = 0, skillupHigh = 0, outputItemID = 251717, reagentData = {[238780] = 1, [251650] = 1}, abilityRowID = 54865}, -- Enormous Tranquilizer Dart
                    {recipeID = 1253006, skillupLow = 0, skillupHigh = 0, outputItemID = 251718, reagentData = {[238780] = 1, [251651] = 1}, abilityRowID = 54866}, -- G.R.R.-Nade
                    {recipeID = 1302161, skillupLow = 65, skillupHigh = 80, outputItemID = 277132, reagentData = {[255007] = 4, [4363] = 2, [4405] = 1}, abilityRowID = 58794}, -- Harvester Override Signalcaster
                    {recipeID = 8334, skillupLow = 115, skillupHigh = 130, outputItemID = 6712, reagentData = {[2841] = 1, [4359] = 2, [2880] = 1}, abilityRowID = 4606}, -- Practice Lock
                    {recipeID = 1293088, skillupLow = 125, skillupHigh = 145, outputItemID = 274048, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[249409] = 1, [249391] = 1, [3575] = 1}, abilityRowID = 58398}, -- 9-60 Battery Pack
                    {recipeID = 1286796, skillupLow = 150, skillupHigh = 160, outputItemID = 269902, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4387] = 3, [4382] = 2, [4389] = 1, [10558] = 1, [4234] = 4}, abilityRowID = 57280}, -- Hoof-Shaped Foot Pedal
                    {recipeID = 9271, skillupLow = 150, skillupHigh = 170, outputItemID = 6533, outputMin = 3, outputMax = 3, reagentData = {[2841] = 2, [6530] = 1, [4364] = 1}, abilityRowID = 5067}, -- Aquadynamic Fish Attractor
                    {recipeID = 3963, skillupLow = 175, skillupHigh = 215, outputItemID = 4391, reagentData = {[4387] = 2, [4382] = 1, [4389] = 2, [4234] = 4}, abilityRowID = 2457}, -- Compact Harvest Reaper Kit
                    {recipeID = 15255, skillupLow = 200, skillupHigh = 240, outputItemID = 11590, reagentData = {[3860] = 1, [4338] = 1, [10505] = 1}, abilityRowID = 8196}, -- Mechanical Repair Kit
                    {recipeID = 22704, skillupLow = 320, skillupHigh = 340, outputItemID = 18232, reagentData = {[12359] = 12, [8170] = 4, [7191] = 1, [7067] = 2, [7068] = 1}, abilityRowID = 12296}, -- Field Repair Bot 74A
                    {recipeID = 1266932, skillupLow = 320, skillupHigh = 340, outputItemID = 260819, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[18986] = 1, [260815] = 1}, abilityRowID = 56784}, -- EZ-Thro Field Transporter: Gadgetzan
                    {recipeID = 1266933, skillupLow = 320, skillupHigh = 340, outputItemID = 260820, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[18984] = 1, [260813] = 2}, abilityRowID = 56785}, -- SAF-T Emergency Ripper: Everlook
                    {recipeID = 1266934, skillupLow = 320, skillupHigh = 340, outputItemID = 260821, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[260823] = 1, [260815] = 1, [260813] = 1}, abilityRowID = 56786}, -- EZ and SAF Field Transporter: Mt. Hyjal
                    {recipeID = 1266935, skillupLow = 320, skillupHigh = 340, outputItemID = 260822, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[249410] = 2, [249426] = 1, [249431] = 1, [12359] = 3, [3860] = 1, [248822] = 1}, abilityRowID = 56787}, -- Ultrasafe Rechargeable Battery
                    {recipeID = 1266941, skillupLow = 320, skillupHigh = 340, outputItemID = 260828, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[238787] = 1, [260813] = 2}, abilityRowID = 56793}, -- SAF-T Nitro Boosts
                    {recipeID = 1266942, skillupLow = 320, skillupHigh = 340, outputItemID = 260829, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[238788] = 1, [260815] = 1}, abilityRowID = 56794}, -- EZ-Thro Magnetic Displacer
                    {recipeID = 1266943, skillupLow = 320, skillupHigh = 340, outputItemID = 260830, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[238786] = 1, [260813] = 2}, abilityRowID = 56795}, -- SAF-T Teleport
                },
            },
            [2519] = { -- Devices
                recipes = {
                    {recipeID = 424641, skillupLow = 135, skillupHigh = 145, outputItemID = 210147, reagentData = {[4382] = 1, [4375] = 2, [4234] = 1}, abilityRowID = 49329}, -- Shredder Autosalvage Unit
                    {recipeID = 9273, skillupLow = 160, skillupHigh = 200, outputItemID = 7148, reagentData = {[3575] = 6, [4375] = 2, [814] = 2, [4306] = 2, [1210] = 2, [7191] = 1}, abilityRowID = 5068}, -- Goblin Jumper Cables
                    {recipeID = 1286792, skillupLow = 190, skillupHigh = 205, outputItemID = 269900, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4387] = 6, [4389] = 2, [10558] = 4, [4234] = 30}, abilityRowID = 57281}, -- Centaur Banner Deployment Device
                    {recipeID = 21940, skillupLow = 190, skillupHigh = 230, outputItemID = 17716, reagentData = {[3860] = 8, [4389] = 4, [17202] = 4, [3829] = 1}, abilityRowID = 12139}, -- Snowmaster 9000
                    {recipeID = 1266920, skillupLow = 230, skillupHigh = 235, outputItemID = 260807, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4234] = 10, [10559] = 10, [11175] = 2, [10558] = 1}, abilityRowID = 56772}, -- Compact Critter Carrier
                    {recipeID = 12720, skillupLow = 235, skillupHigh = 255, outputItemID = 10580, reagentData = {[10561] = 1, [10505] = 2, [10558] = 1, [3860] = 2}, abilityRowID = 6946}, -- Goblin "Boom" Box
                    {recipeID = 12722, skillupLow = 240, skillupHigh = 260, outputItemID = 10585, reagentData = {[10561] = 1, [3860] = 2, [4389] = 1, [10560] = 1}, abilityRowID = 6947}, -- Goblin Radio
                    {recipeID = 1266924, skillupLow = 250, skillupHigh = 255, outputItemID = 260811, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10561] = 1, [10558] = 1, [15994] = 2}, abilityRowID = 56776}, -- Gnomish Army Knife
                    {recipeID = 23129, skillupLow = 260, skillupHigh = 270, outputItemID = 18660, reagentData = {[10561] = 1, [15994] = 2, [10558] = 1, [10560] = 1, [3864] = 1}, abilityRowID = 12451}, -- World Enlarger
                    {recipeID = 19567, skillupLow = 270, skillupHigh = 290, outputItemID = 15846, reagentData = {[10561] = 1, [12359] = 6, [10558] = 1, [10560] = 4}, abilityRowID = 11031}, -- Salt Shaker
                    {recipeID = 1266925, skillupLow = 275, skillupHigh = 280, outputItemID = 260812, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[12359] = 5, [16203] = 5}, abilityRowID = 56777}, -- Loot-A-Rang
                    {recipeID = 23077, skillupLow = 280, skillupHigh = 300, outputItemID = 18634, reagentData = {[15994] = 6, [18631] = 2, [12361] = 2, [7078] = 4, [3829] = 2, [13467] = 4}, abilityRowID = 12426}, -- Gyrofreeze Ice Reflector
                    {recipeID = 23079, skillupLow = 285, skillupHigh = 295, outputItemID = 18637, reagentData = {[16000] = 2, [18631] = 1, [14047] = 2}, abilityRowID = 12428}, -- Major Recombobulator
                    {recipeID = 23078, skillupLow = 285, skillupHigh = 305, outputItemID = 18587, reagentData = {[15994] = 2, [18631] = 2, [7191] = 2, [14227] = 2, [7910] = 2}, abilityRowID = 12427}, -- Goblin Jumper Cables XL
                    {recipeID = 23486, skillupLow = 285, skillupHigh = 305, outputItemID = 18984, reagentData = {[3860] = 10, [18631] = 1, [7077] = 4, [7910] = 2, [10586] = 1}, abilityRowID = 12618}, -- Dimensional Ripper - Everlook
                    {recipeID = 23489, skillupLow = 285, skillupHigh = 305, outputItemID = 18986, reagentData = {[3860] = 12, [18631] = 2, [7075] = 4, [7079] = 2, [7909] = 4, [9060] = 1}, abilityRowID = 12617}, -- Ultrasafe Transporter - Gadgetzan
                    {recipeID = 28327, skillupLow = 295, skillupHigh = 315, outputItemID = 22728, reagentData = {[15994] = 2, [10561] = 1, [10558] = 1}, abilityRowID = 13930}, -- Steam Tonk Controller
                    {recipeID = 19819, skillupLow = 310, skillupHigh = 330, outputItemID = 16009, reagentData = {[16006] = 2, [10558] = 1, [15994] = 1, [12799] = 1}, abilityRowID = 11240}, -- Voice Amplification Modulator
                    {recipeID = 23081, skillupLow = 310, skillupHigh = 330, outputItemID = 18638, reagentData = {[11371] = 4, [18631] = 3, [7080] = 6, [7910] = 4, [12800] = 2}, abilityRowID = 12430}, -- Hyper-Radiant Flame Reflector
                    {recipeID = 23082, skillupLow = 320, skillupHigh = 340, outputItemID = 18639, reagentData = {[11371] = 8, [18631] = 4, [12803] = 6, [12808] = 4, [12800] = 2, [12799] = 2}, abilityRowID = 12431}, -- Ultra-Flash Shadow Reflector
                    {recipeID = 1266936, skillupLow = 320, skillupHigh = 340, outputItemID = 260823, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[3860] = 10, [18631] = 1, [7075] = 4, [7082] = 4, [251290] = 2}, abilityRowID = 56788}, -- Dimensional Transporter - Mt. Hyjal
                    {recipeID = 1266939, skillupLow = 320, skillupHigh = 340, outputItemID = 260826, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7076] = 2, [7078] = 2, [7082] = 2, [7080] = 2, [248822] = 2}, abilityRowID = 56791}, -- Gnomish Weather Machine
                },
            },
            [2520] = { -- Gadgets
                recipes = {
                    {recipeID = 3944, skillupLow = 125, skillupHigh = 175, outputItemID = 4376, reagentData = {[4375] = 1, [4402] = 1}, abilityRowID = 2440}, -- Flame Deflector
                    {recipeID = 9269, skillupLow = 150, skillupHigh = 175, outputItemID = 7506, reagentData = {[2841] = 6, [4375] = 1, [814] = 2, [818] = 1, [774] = 1}, abilityRowID = 5066}, -- Gnomish Universal Remote
                    {recipeID = 3952, skillupLow = 165, skillupHigh = 190, outputItemID = 4381, reagentData = {[4371] = 1, [4375] = 2, [2319] = 2, [1206] = 1}, abilityRowID = 2446}, -- Minor Recombobulator
                    {recipeID = 3957, skillupLow = 175, skillupHigh = 195, outputItemID = 4386, reagentData = {[4375] = 1, [3829] = 1}, abilityRowID = 2451}, -- Ice Deflector
                    {recipeID = 1308178, skillupLow = 180, skillupHigh = 185, outputItemID = 280306, reagentData = {[4382] = 2, [4375] = 1, [4305] = 2}, abilityRowID = 59086}, -- Whimsical Waistwrap
                    {recipeID = 1308179, skillupLow = 180, skillupHigh = 185, outputItemID = 280307, reagentData = {[4375] = 2, [4382] = 1, [2319] = 4}, abilityRowID = 59087}, -- Gizmo Girdle
                    {recipeID = 1308180, skillupLow = 180, skillupHigh = 185, outputItemID = 280308, reagentData = {[4371] = 2, [4363] = 1, [2319] = 4}, abilityRowID = 59088}, -- Clanking Cord
                    {recipeID = 1308182, skillupLow = 180, skillupHigh = 185, outputItemID = 280309, reagentData = {[4363] = 2, [4371] = 1, [3575] = 1}, abilityRowID = 59089}, -- Serrated Strap
                    {recipeID = 3959, skillupLow = 180, skillupHigh = 200, outputItemID = 4388, reagentData = {[4375] = 3, [4306] = 2, [1529] = 1, [4371] = 1}, abilityRowID = 2453}, -- Discombobulator Ray
                    {recipeID = 3971, skillupLow = 220, skillupHigh = 240, outputItemID = 4397, reagentData = {[4389] = 4, [1529] = 2, [1705] = 2, [3864] = 2, [7191] = 1}, abilityRowID = 2465}, -- Gnomish Cloaking Device
                    {recipeID = 12899, skillupLow = 225, skillupHigh = 245, outputItemID = 10716, reagentData = {[10559] = 1, [10560] = 1, [3860] = 4, [8151] = 4, [1529] = 2}, abilityRowID = 7065}, -- Gnomish Shrink Ray
                    {recipeID = 12902, skillupLow = 230, skillupHigh = 250, outputItemID = 10720, reagentData = {[10559] = 1, [10285] = 2, [4337] = 4, [10505] = 2, [3860] = 4}, abilityRowID = 7067}, -- Gnomish Net-o-Matic Projector
                    {recipeID = 12903, skillupLow = 235, skillupHigh = 255, outputItemID = 10721, reagentData = {[7387] = 1, [3860] = 4, [6037] = 2, [10560] = 1, [7909] = 2}, abilityRowID = 7068}, -- Gnomish Harm Prevention Belt
                    {recipeID = 12904, skillupLow = 240, skillupHigh = 260, outputItemID = 10723, reagentData = {[10561] = 1, [3860] = 2, [4389] = 1, [10560] = 1}, abilityRowID = 7069}, -- Gnomish Ham Radio
                    {recipeID = 8895, skillupLow = 245, skillupHigh = 265, outputItemID = 7189, reagentData = {[10026] = 1, [10559] = 2, [4234] = 4, [9061] = 2, [10560] = 1}, abilityRowID = 4927}, -- Goblin Rocket Boots
                    {recipeID = 12616, skillupLow = 245, skillupHigh = 265, outputItemID = 10518, reagentData = {[4339] = 4, [10285] = 2, [10560] = 1, [10505] = 4}, abilityRowID = 6873}, -- Parachute Cloak
                    {recipeID = 12905, skillupLow = 245, skillupHigh = 265, outputItemID = 10724, reagentData = {[10026] = 1, [10559] = 2, [4234] = 4, [10505] = 8, [4389] = 4}, abilityRowID = 7070}, -- Gnomish Rocket Boots
                    {recipeID = 1266919, skillupLow = 245, skillupHigh = 265, outputItemID = 260806, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[4397] = 1, [260804] = 1}, abilityRowID = 56771}, -- Emergency Field Cloak
                    {recipeID = 12906, skillupLow = 250, skillupHigh = 270, outputItemID = 10725, reagentData = {[10561] = 1, [6037] = 6, [3860] = 6, [9060] = 2, [10558] = 1, [1529] = 2}, abilityRowID = 7071}, -- Gnomish Battle Chicken
                    {recipeID = 12759, skillupLow = 260, skillupHigh = 280, outputItemID = 10645, reagentData = {[10559] = 2, [10560] = 1, [12808] = 1, [7972] = 4, [9060] = 1}, abilityRowID = 6950}, -- Gnomish Death Ray
                    {recipeID = 12908, skillupLow = 260, skillupHigh = 280, outputItemID = 10727, reagentData = {[10559] = 2, [9061] = 4, [3860] = 6, [6037] = 6, [10560] = 1}, abilityRowID = 7073}, -- Goblin Dragon Gun
                    {recipeID = 1266923, skillupLow = 270, skillupHigh = 290, outputItemID = 260810, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10518] = 1, [260804] = 1}, abilityRowID = 56775}, -- SAF-T Disposable Parachute
                    {recipeID = 22797, skillupLow = 320, skillupHigh = 340, outputItemID = 18168, reagentData = {[12360] = 6, [16006] = 2, [7082] = 8, [12803] = 12, [7076] = 8}, abilityRowID = 12321}, -- Force Reactive Disk
                    {recipeID = 1266937, skillupLow = 320, skillupHigh = 340, outputItemID = 260824, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[16204] = 10, [14344] = 2, [249726] = 2, [251290] = 2}, abilityRowID = 56789}, -- Gnomish Poultryizer
                    {recipeID = 1266938, skillupLow = 320, skillupHigh = 340, outputItemID = 260825, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[249431] = 2, [249726] = 2, [249429] = 8, [12359] = 8}, abilityRowID = 56790}, -- Ultralight Goblin Glider
                    {recipeID = 1266940, skillupLow = 320, skillupHigh = 340, outputItemID = 260827, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[7082] = 6, [16204] = 6, [248820] = 2, [251290] = 2, [248823] = 4}, abilityRowID = 56792}, -- Stealthman 52
                },
            },
            [2521] = { -- Pets and Guardians
                recipes = {
                    {recipeID = 3928, skillupLow = 105, skillupHigh = 135, outputItemID = 4401, reagentData = {[4363] = 1, [4359] = 1, [2840] = 1, [774] = 2}, abilityRowID = 2424}, -- Mechanical Squirrel
                    {recipeID = 3932, skillupLow = 115, skillupHigh = 145, outputItemID = 4366, reagentData = {[4363] = 1, [4359] = 2, [2841] = 1, [2592] = 1}, abilityRowID = 2428}, -- Target Dummy
                    {recipeID = 3965, skillupLow = 185, skillupHigh = 225, outputItemID = 4392, reagentData = {[4387] = 1, [4382] = 1, [4389] = 1, [4234] = 4}, abilityRowID = 2460}, -- Advanced Target Dummy
                    {recipeID = 15628, skillupLow = 205, skillupHigh = 205, outputItemID = 11825, reagentData = {[4394] = 1, [7077] = 1, [7191] = 1, [3860] = 6}, abilityRowID = 8465}, -- Pet Bombling
                    {recipeID = 15633, skillupLow = 205, skillupHigh = 205, outputItemID = 11826, reagentData = {[7075] = 1, [4389] = 2, [7191] = 1, [3860] = 2, [6037] = 1}, abilityRowID = 8464}, -- Lil' Smoky
                    {recipeID = 12900, skillupLow = 205, skillupHigh = 245, outputItemID = 10719, reagentData = {[10559] = 1, [10560] = 1, [3860] = 4}, abilityRowID = 7066}, -- Mobile Alarm
                    {recipeID = 3969, skillupLow = 220, skillupHigh = 240, outputItemID = 4396, reagentData = {[4382] = 1, [4387] = 4, [4389] = 4, [3864] = 2, [7191] = 1}, abilityRowID = 2464}, -- Mechanical Dragonling
                    {recipeID = 12624, skillupLow = 270, skillupHigh = 290, outputItemID = 10576, reagentData = {[3860] = 14, [7077] = 4, [6037] = 4, [9060] = 2, [9061] = 2, [7910] = 2}, abilityRowID = 6880}, -- Mithril Mechanical Dragonling
                    {recipeID = 23096, skillupLow = 275, skillupHigh = 285, outputItemID = 18645, reagentData = {[12359] = 4, [15994] = 2, [8170] = 4, [7910] = 1, [7191] = 1}, abilityRowID = 12432}, -- Alarm-O-Bot
                    {recipeID = 19793, skillupLow = 285, skillupHigh = 305, outputItemID = 15996, reagentData = {[12803] = 1, [15994] = 4, [10558] = 1, [8170] = 1}, abilityRowID = 11232}, -- Lifelike Mechanical Toad
                    {recipeID = 19814, skillupLow = 295, skillupHigh = 315, outputItemID = 16023, reagentData = {[10561] = 1, [16000] = 1, [15994] = 2, [6037] = 1, [8170] = 2, [14047] = 4}, abilityRowID = 11235}, -- Masterwork Target Dummy
                    {recipeID = 19830, skillupLow = 320, skillupHigh = 340, outputItemID = 16022, reagentData = {[10576] = 1, [16006] = 8, [12655] = 10, [15994] = 6, [10558] = 4, [12810] = 6}, abilityRowID = 11242}, -- Arcanite Dragonling
                    {recipeID = 26011, skillupLow = 320, skillupHigh = 340, outputItemID = 21277, reagentData = {[15407] = 1, [15994] = 4, [7079] = 2, [18631] = 2, [10558] = 1}, abilityRowID = 13381}, -- Tranquil Mechanical Yeti
                },
            },
            [2522] = { -- Cloth Headgear
                recipes = {
                    {recipeID = 3934, skillupLow = 130, skillupHigh = 160, outputItemID = 4368, reagentData = {[2318] = 6, [818] = 2}, abilityRowID = 2430}, -- Flying Tiger Goggles
                    {recipeID = 3940, skillupLow = 145, skillupHigh = 170, outputItemID = 4373, reagentData = {[2319] = 4, [1210] = 2}, abilityRowID = 2437}, -- Shadow Goggles
                    {recipeID = 3956, skillupLow = 175, skillupHigh = 200, outputItemID = 4385, reagentData = {[2319] = 4, [1206] = 2, [4368] = 1}, abilityRowID = 2450}, -- Green Tinted Goggles
                    {recipeID = 12587, skillupLow = 195, skillupHigh = 215, outputItemID = 10499, reagentData = {[4234] = 6, [3864] = 2}, abilityRowID = 6860}, -- Bright-Eye Goggles
                    {recipeID = 1308183, skillupLow = 205, skillupHigh = 210, outputItemID = 280310, reagentData = {[5507] = 1, [4389] = 1, [4339] = 4}, abilityRowID = 59090}, -- Floppy Goggles
                    {recipeID = 3966, skillupLow = 205, skillupHigh = 225, outputItemID = 4393, reagentData = {[4234] = 6, [3864] = 2}, abilityRowID = 2461}, -- Craftsman's Monocle
                    {recipeID = 12594, skillupLow = 225, skillupHigh = 245, outputItemID = 10500, reagentData = {[4385] = 1, [3864] = 2, [7068] = 2, [4234] = 4}, abilityRowID = 6864}, -- Fire Goggles
                    {recipeID = 12718, skillupLow = 225, skillupHigh = 245, outputItemID = 10543, reagentData = {[3860] = 8, [3864] = 1, [7068] = 4}, abilityRowID = 6943}, -- Goblin Construction Helmet
                    {recipeID = 12897, skillupLow = 230, skillupHigh = 250, outputItemID = 10545, reagentData = {[10500] = 1, [10559] = 1, [10558] = 2, [8151] = 2, [4234] = 2}, abilityRowID = 7064}, -- Gnomish Goggles
                    {recipeID = 12607, skillupLow = 240, skillupHigh = 260, outputItemID = 10501, reagentData = {[4304] = 4, [7909] = 2, [10592] = 1}, abilityRowID = 6870}, -- Catseye Ultra Goggles
                    {recipeID = 12615, skillupLow = 245, skillupHigh = 265, outputItemID = 10502, reagentData = {[4304] = 4, [7910] = 2}, abilityRowID = 6872}, -- Spellpower Goggles Xtreme
                    {recipeID = 12617, skillupLow = 250, skillupHigh = 270, outputItemID = 10506, reagentData = {[3860] = 8, [10561] = 1, [6037] = 1, [818] = 4, [774] = 4}, abilityRowID = 6874}, -- Deepdive Helmet
                    {recipeID = 12618, skillupLow = 250, skillupHigh = 270, outputItemID = 10503, reagentData = {[4304] = 6, [7910] = 2}, abilityRowID = 6875}, -- Rose Colored Goggles
                    {recipeID = 12907, skillupLow = 255, skillupHigh = 275, outputItemID = 10726, reagentData = {[3860] = 10, [6037] = 4, [10558] = 1, [7910] = 2, [4338] = 4}, abilityRowID = 7072}, -- Gnomish Mind Control Cap
                    {recipeID = 12622, skillupLow = 265, skillupHigh = 285, outputItemID = 10504, reagentData = {[4304] = 8, [1529] = 3, [7909] = 3, [10286] = 2, [8153] = 2}, abilityRowID = 6879}, -- Green Lens
                    {recipeID = 12758, skillupLow = 265, skillupHigh = 285, outputItemID = 10588, reagentData = {[10543] = 1, [9061] = 4, [3860] = 4, [10560] = 1}, abilityRowID = 6951}, -- Goblin Rocket Helmet
                    {recipeID = 19794, skillupLow = 290, skillupHigh = 310, outputItemID = 15999, reagentData = {[10502] = 1, [7910] = 4, [12810] = 2, [14047] = 8}, abilityRowID = 11233}, -- Spellpower Goggles Xtreme Plus
                    {recipeID = 19825, skillupLow = 310, skillupHigh = 330, outputItemID = 16008, reagentData = {[10500] = 1, [12364] = 2, [12810] = 4}, abilityRowID = 11243}, -- Master Engineer's Goggles
                    {recipeID = 24356, skillupLow = 320, skillupHigh = 340, outputItemID = 19999, reagentData = {[19726] = 4, [19774] = 5, [16006] = 2, [12804] = 8, [12810] = 4}, abilityRowID = 12890}, -- Bloodvine Goggles
                },
            },
            [2523] = { -- Leather Headgear
                recipes = {
                    { recipeID = 1308184, skillupLow = 205, skillupHigh = 210, outputItemID = 280311, reagentData = { [5507] = 1, [4389] = 1, [4234] = 8 }, abilityRowID = 59091 }, -- Bent Goggles
                    {recipeID = 24357, skillupLow = 320, skillupHigh = 340, outputItemID = 19998, reagentData = {[19726] = 5, [19774] = 5, [16006] = 1, [12804] = 8, [12810] = 4}, abilityRowID = 12891}, -- Bloodvine Lens
                },
            },
            [2524] = { -- Mail Headgear
                recipes = {
                    { recipeID = 1308185, skillupLow = 205, skillupHigh = 210, outputItemID = 280312, reagentData = { [5507] = 1, [4389] = 1, [4234] = 8 }, abilityRowID = 59092 }, -- Stuckbutton Goggles
                    {recipeID = 12717, skillupLow = 225, skillupHigh = 245, outputItemID = 10542, reagentData = {[3860] = 8, [3864] = 1, [7067] = 4}, abilityRowID = 6940}, -- Goblin Mining Helmet
                },
            },
            [2525] = { -- Plate Headgear
                recipes = {
                    {recipeID = 1308186, skillupLow = 205, skillupHigh = 210, outputItemID = 280313, reagentData = {[5507] = 1, [4389] = 1, [3860] = 2}, abilityRowID = 59093}, -- Dented Goggles
                },
            },
            [2526] = { -- Ranged Weapons
                recipes = {
                    {recipeID = 3925, skillupLow = 80, skillupHigh = 110, outputItemID = 4362, reagentData = {[4361] = 1, [4359] = 1, [4399] = 1}, abilityRowID = 2420}, -- Rough Boomstick
                    {recipeID = 1317958, skillupLow = 90, skillupHigh = 95, outputItemID = 285275, reagentData = {[4360] = 20, [2318] = 6, [4359] = 4}, abilityRowID = 59485}, -- Satchel of Copper Bombs
                    {recipeID = 3936, skillupLow = 130, skillupHigh = 155, outputItemID = 4369, reagentData = {[4361] = 2, [4359] = 4, [4399] = 1, [2319] = 2}, abilityRowID = 2431}, -- Deadly Blunderbuss
                    {recipeID = 3939, skillupLow = 145, skillupHigh = 170, outputItemID = 4372, reagentData = {[4371] = 2, [4359] = 2, [4400] = 1, [1206] = 3}, abilityRowID = 2436}, -- Lovingly Crafted Boomstick
                    {recipeID = 3949, skillupLow = 155, skillupHigh = 180, outputItemID = 4379, reagentData = {[4371] = 2, [4375] = 2, [4400] = 1, [2842] = 3}, abilityRowID = 2444}, -- Silver-plated Shotgun
                    {recipeID = 1317959, skillupLow = 170, skillupHigh = 175, outputItemID = 285276, reagentData = {[4380] = 20, [2319] = 6, [4375] = 1}, abilityRowID = 59486}, -- Satchel of Bronze Bombs
                    {recipeID = 3954, skillupLow = 170, skillupHigh = 195, outputItemID = 4383, reagentData = {[4371] = 3, [4375] = 3, [4400] = 1, [1705] = 2}, abilityRowID = 2448}, -- Moonsight Rifle
                    {recipeID = 12595, skillupLow = 225, skillupHigh = 245, outputItemID = 10508, reagentData = {[10559] = 1, [10560] = 1, [4400] = 1, [3860] = 4, [7068] = 2}, abilityRowID = 6865}, -- Mithril Blunderbuss
                    {recipeID = 1317960, skillupLow = 235, skillupHigh = 240, outputItemID = 285277, reagentData = {[4394] = 20, [4304] = 6, [4389] = 1}, abilityRowID = 59487}, -- Satchel of Iron Bombs
                    {recipeID = 12614, skillupLow = 240, skillupHigh = 260, outputItemID = 10510, reagentData = {[10559] = 2, [10560] = 1, [4400] = 1, [3860] = 6, [3864] = 2}, abilityRowID = 6871}, -- Mithril Heavy-bore Rifle
                    {recipeID = 19792, skillupLow = 280, skillupHigh = 300, outputItemID = 15995, reagentData = {[10559] = 2, [10561] = 2, [15994] = 2, [12359] = 4, [10546] = 1}, abilityRowID = 11230}, -- Thorium Rifle
                    {recipeID = 1317961, skillupLow = 290, skillupHigh = 295, outputItemID = 285278, reagentData = {[16005] = 20, [8170] = 6, [10560] = 1}, abilityRowID = 59488}, -- Satchel of Dark Iron Bombs
                    {recipeID = 19796, skillupLow = 295, skillupHigh = 315, outputItemID = 16004, reagentData = {[16000] = 2, [11371] = 6, [10546] = 2, [12361] = 2, [12799] = 2, [8170] = 4}, abilityRowID = 11234}, -- Dark Iron Rifle
                    {recipeID = 1306547, skillupLow = 310, skillupHigh = 325, outputItemID = 279273, reagentData = {[274030] = 4, [251290] = 2, [251291] = 10, [12800] = 1}, abilityRowID = 58904}, -- Hyper Deluxe Sniper Rifle Mk XVII
                    {recipeID = 19833, skillupLow = 320, skillupHigh = 340, outputItemID = 16007, reagentData = {[12360] = 10, [16000] = 2, [7078] = 2, [7076] = 2, [12800] = 2, [12810] = 2}, abilityRowID = 11244}, -- Flawless Arcanite Rifle
                    {recipeID = 22795, skillupLow = 320, skillupHigh = 340, outputItemID = 18282, reagentData = {[17010] = 4, [17011] = 2, [12360] = 6, [16006] = 2, [16000] = 2}, abilityRowID = 12320}, -- Core Marksman Rifle
                },
            },
            [2527] = { -- Scopes
                recipes = {
                    {recipeID = 3977, skillupLow = 90, skillupHigh = 120, outputItemID = 4405, reagentData = {[4361] = 1, [774] = 1, [4359] = 1}, abilityRowID = 2421}, -- Crude Scope
                    {recipeID = 3978, skillupLow = 135, skillupHigh = 160, outputItemID = 4406, reagentData = {[4371] = 1, [1206] = 1}, abilityRowID = 2435}, -- Standard Scope
                    {recipeID = 6458, skillupLow = 160, skillupHigh = 185, outputItemID = 5507, reagentData = {[4371] = 2, [4375] = 2, [4363] = 1, [1206] = 1}, abilityRowID = 3945}, -- Ornate Spyglass
                    {recipeID = 3979, skillupLow = 200, skillupHigh = 220, outputItemID = 4407, reagentData = {[4371] = 1, [1529] = 1, [3864] = 1}, abilityRowID = 2459}, -- Accurate Scope
                    {recipeID = 12597, skillupLow = 230, skillupHigh = 250, outputItemID = 10546, reagentData = {[10559] = 1, [7909] = 2, [4304] = 2}, abilityRowID = 6867}, -- Deadly Scope
                    {recipeID = 12620, skillupLow = 260, skillupHigh = 280, outputItemID = 10548, reagentData = {[10559] = 1, [7910] = 1, [6037] = 2}, abilityRowID = 6877}, -- Sniper Scope
                    {recipeID = 1306546, skillupLow = 310, skillupHigh = 325, outputItemID = 279272, reagentData = {[251290] = 1, [251291] = 12}, abilityRowID = 58903}, -- SAF-T Ultra Precision Scope
                    {recipeID = 22793, skillupLow = 320, skillupHigh = 340, outputItemID = 18283, reagentData = {[17011] = 2, [7076] = 2, [16006] = 4, [11371] = 6, [16000] = 1}, abilityRowID = 12319}, -- Biznicks 247x128 Accurascope
                },
            },
            [2528] = { -- Ammunition
                recipes = {
                    {recipeID = 3920, skillupLow = 30, skillupHigh = 60, outputItemID = 8067, outputMin = 200, outputMax = 200, reagentData = {[4357] = 1, [2840] = 1}, abilityRowID = 2415}, -- Crafted Light Shot
                    {recipeID = 3930, skillupLow = 85, skillupHigh = 95, outputItemID = 8068, outputMin = 200, outputMax = 200, reagentData = {[4364] = 1, [2840] = 1}, abilityRowID = 2426}, -- Crafted Heavy Shot
                    {recipeID = 3947, skillupLow = 125, skillupHigh = 145, outputItemID = 8069, outputMin = 200, outputMax = 200, reagentData = {[4377] = 1, [2841] = 1}, abilityRowID = 2443}, -- Crafted Solid Shot
                    {recipeID = 12596, skillupLow = 210, skillupHigh = 250, outputItemID = 10512, outputMin = 200, outputMax = 200, reagentData = {[3860] = 1, [10505] = 1}, abilityRowID = 6866}, -- Hi-Impact Mithril Slugs
                    {recipeID = 12719, skillupLow = 210, skillupHigh = 250, outputItemID = 10579, outputMin = 100, outputMax = 100, reagentData = {[3030] = 100, [10505] = 2, [3860] = 2}, abilityRowID = 6945}, -- Explosive Arrow
                    {recipeID = 12621, skillupLow = 245, skillupHigh = 285, outputItemID = 10513, outputMin = 200, outputMax = 200, reagentData = {[3860] = 2, [10505] = 2}, abilityRowID = 6878}, -- Mithril Gyro-Shot
                    {recipeID = 19800, skillupLow = 305, skillupHigh = 325, outputItemID = 15997, outputMin = 200, outputMax = 200, reagentData = {[12359] = 2, [15992] = 1}, abilityRowID = 11239}, -- Thorium Shells
                    {recipeID = 1293849, skillupLow = 310, skillupHigh = 320, outputItemID = 274387, outputMin = 200, outputMax = 200, reagentData = {[251291] = 8, [17056] = 5, [7069] = 1}, abilityRowID = 58424}, -- Swiftfeather Arrow
                    {recipeID = 1293850, skillupLow = 310, skillupHigh = 320, outputItemID = 274388, outputMin = 200, outputMax = 200, reagentData = {[251291] = 8, [12365] = 8, [7067] = 1}, abilityRowID = 58425}, -- Swiftstrike Shot
                },
            },
            [2529] = { -- Camping
                recipes = {
                    {recipeID = 1230656, skillupLow = 20, skillupHigh = 25, outputItemID = 279950, reagentData = {[4359] = 1, [4361] = 1}, abilityRowID = 52650}, -- Reagent Bot
                    {recipeID = 1263034, skillupLow = 140, skillupHigh = 145, outputItemID = 279949, reagentData = {[4375] = 2, [4371] = 1, [4234] = 1}, abilityRowID = 57011}, -- Repair Bot
                    {recipeID = 1263083, skillupLow = 300, skillupHigh = 300, outputItemID = 279989, reagentData = {[273129] = 1, [15994] = 2}, abilityRowID = 57035}, -- Anarchist's Workbench
                },
            },
        },
    },
    [333] = { -- Enchanting
        skillLineID = 2940,
        categories = {
            [2490] = { -- Reagents
                recipes = {
                    {recipeID = 1245320, skillupLow = 10, skillupHigh = 15, outputItemID = 247786, outputMin = 3, outputMax = 3, reagentData = {[10940] = 1}, abilityRowID = 54213}, -- Dust to Motes
                    {recipeID = 17180, skillupLow = 250, skillupHigh = 260, outputItemID = 12655, reagentData = {[12359] = 1, [11176] = 3}, abilityRowID = 9598}, -- Enchanted Thorium
                    {recipeID = 17181, skillupLow = 250, skillupHigh = 260, outputItemID = 12810, reagentData = {[8170] = 1, [16202] = 1}, abilityRowID = 9597}, -- Enchanted Leather
                },
            },
            [2491] = { -- Runed Enchanting Rods
                recipes = {
                    {recipeID = 7421, skillupLow = 5, skillupHigh = 10, outputItemID = 6218, reagentData = {[6217] = 1, [247786] = 1}, abilityRowID = 4291}, -- Runed Copper Rod
                    {recipeID = 7795, skillupLow = 130, skillupHigh = 170, outputItemID = 6339, reagentData = {[6338] = 1, [10940] = 3, [10938] = 4, [1210] = 1}, abilityRowID = 4370}, -- Runed Silver Rod
                    {recipeID = 13628, skillupLow = 175, skillupHigh = 215, outputItemID = 11130, reagentData = {[11128] = 1, [5500] = 1, [11082] = 1, [11083] = 1}, abilityRowID = 7502}, -- Runed Golden Rod
                    {recipeID = 13702, skillupLow = 220, skillupHigh = 260, outputItemID = 11145, reagentData = {[11144] = 1, [7971] = 1, [11135] = 1, [11137] = 1}, abilityRowID = 7533}, -- Runed Truesilver Rod
                    {recipeID = 20051, skillupLow = 310, skillupHigh = 350, outputItemID = 16207, reagentData = {[16206] = 1, [13926] = 1, [16204] = 10, [16203] = 4, [14343] = 4, [14344] = 2}, abilityRowID = 11385}, -- Runed Arcanite Rod
                },
            },
            [2492] = { -- Wizard Oils
                recipes = {
                    {recipeID = 25124, skillupLow = 30, skillupHigh = 65, outputItemID = 20744, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10940] = 1, [17034] = 1, [3371] = 1}, abilityRowID = 13137}, -- Minor Wizard Oil
                    {recipeID = 25125, skillupLow = 160, skillupHigh = 180, outputItemID = 20745, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11083] = 1, [17034] = 2, [3372] = 1}, abilityRowID = 13138}, -- Minor Mana Oil
                    {recipeID = 25126, skillupLow = 210, skillupHigh = 230, outputItemID = 20746, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11137] = 1, [17035] = 2, [3372] = 1}, abilityRowID = 13139}, -- Lesser Wizard Oil
                    {recipeID = 25127, skillupLow = 260, skillupHigh = 280, outputItemID = 20747, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11176] = 1, [8831] = 1, [8925] = 1}, abilityRowID = 13140}, -- Lesser Mana Oil
                    {recipeID = 25128, skillupLow = 285, skillupHigh = 305, outputItemID = 20750, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[16204] = 3, [4625] = 2, [8925] = 1}, abilityRowID = 13141}, -- Wizard Oil
                    {recipeID = 25129, skillupLow = 310, skillupHigh = 330, outputItemID = 20749, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[14344] = 2, [4625] = 3, [18256] = 1}, abilityRowID = 13142}, -- Brilliant Wizard Oil
                    {recipeID = 25130, skillupLow = 310, skillupHigh = 330, outputItemID = 20748, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[14344] = 2, [8831] = 3, [18256] = 1}, abilityRowID = 13143}, -- Brilliant Mana Oil
                },
            },
            [2495] = { -- Chest Enchants
                recipes = {
                    {recipeID = 7420, skillupLow = 70, skillupHigh = 110, reagentData = {[10940] = 1}, abilityRowID = 4290}, -- Enchant Chest - Inferior Stamina
                    {recipeID = 7443, skillupLow = 80, skillupHigh = 120, reagentData = {[10938] = 1}, abilityRowID = 4297}, -- Enchant Chest - Minor Intellect
                    {recipeID = 7426, skillupLow = 90, skillupHigh = 130, reagentData = {[10938] = 1}, abilityRowID = 4292}, -- Enchant Chest - Minor Absorption
                    {recipeID = 7748, skillupLow = 105, skillupHigh = 145, reagentData = {[10940] = 1, [10938] = 1}, abilityRowID = 4352}, -- Enchant Chest - Lesser Stamina
                    {recipeID = 7776, skillupLow = 115, skillupHigh = 155, reagentData = {[10938] = 2}, abilityRowID = 4363}, -- Enchant Chest - Lesser Intellect
                    {recipeID = 7857, skillupLow = 145, skillupHigh = 185, reagentData = {[10940] = 2, [10998] = 1}, abilityRowID = 4399}, -- Enchant Chest - Stamina
                    {recipeID = 13538, skillupLow = 165, skillupHigh = 205, reagentData = {[10940] = 1, [10998] = 1, [11084] = 1}, abilityRowID = 7457}, -- Enchant Chest - Lesser Absorption
                    {recipeID = 13607, skillupLow = 170, skillupHigh = 210, reagentData = {[11082] = 1}, abilityRowID = 7496}, -- Enchant Chest - Intellect
                    {recipeID = 13626, skillupLow = 175, skillupHigh = 215, reagentData = {[10998] = 1, [11083] = 1, [11084] = 1}, abilityRowID = 7501}, -- Enchant Chest - Minor Stats
                    {recipeID = 13640, skillupLow = 180, skillupHigh = 220, reagentData = {[11083] = 2}, abilityRowID = 7506}, -- Enchant Chest - Greater Stamina
                    {recipeID = 13663, skillupLow = 205, skillupHigh = 245, reagentData = {[11134] = 1}, abilityRowID = 7523}, -- Enchant Chest - Greater Intellect
                    {recipeID = 13700, skillupLow = 220, skillupHigh = 260, reagentData = {[11135] = 1, [11137] = 1, [11139] = 1}, abilityRowID = 7532}, -- Enchant Chest - Lesser Stats
                    {recipeID = 1249071, skillupLow = 225, skillupHigh = 265, reagentData = {[11176] = 10, [11175] = 4, [11178] = 2}, abilityRowID = 54428}, -- Enchant Chest - Absorption
                    {recipeID = 13858, skillupLow = 240, skillupHigh = 280, reagentData = {[11137] = 3}, abilityRowID = 7665}, -- Enchant Chest - Superior Stamina
                    {recipeID = 13917, skillupLow = 250, skillupHigh = 290, reagentData = {[11175] = 1}, abilityRowID = 7673}, -- Enchant Chest - Superior Intellect
                    {recipeID = 13941, skillupLow = 265, skillupHigh = 305, reagentData = {[11178] = 1, [11176] = 1, [11175] = 1}, abilityRowID = 7681}, -- Enchant Chest - Stats
                    {recipeID = 20026, skillupLow = 295, skillupHigh = 335, reagentData = {[16204] = 6, [14343] = 1}, abilityRowID = 11380}, -- Enchant Chest - Major Stamina
                    {recipeID = 20028, skillupLow = 310, skillupHigh = 350, reagentData = {[16203] = 3, [14343] = 1}, abilityRowID = 11384}, -- Enchant Chest - Major Intellect
                    {recipeID = 20025, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 4, [16204] = 15, [16203] = 10}, abilityRowID = 11395}, -- Enchant Chest - Greater Stats
                },
            },
            [2496] = { -- Bracer Enchants
                recipes = {
                    {recipeID = 7418, skillupLow = 20, skillupHigh = 25, reagentData = {[247786] = 1}, abilityRowID = 4289}, -- Enchant Bracer - Inferior Stamina
                    {recipeID = 7428, skillupLow = 80, skillupHigh = 120, reagentData = {[10938] = 1}, abilityRowID = 4293}, -- Enchant Bracer - Minor Deflect
                    {recipeID = 7457, skillupLow = 100, skillupHigh = 140, reagentData = {[10940] = 2}, abilityRowID = 4301}, -- Enchant Bracer - Minor Stamina
                    {recipeID = 7766, skillupLow = 105, skillupHigh = 145, reagentData = {[10938] = 1}, abilityRowID = 4360}, -- Enchant Bracer - Minor Spirit
                    {recipeID = 1248458, skillupLow = 110, skillupHigh = 150, reagentData = {[10938] = 1}, abilityRowID = 54401}, -- Enchant Bracer - Minor Intellect
                    {recipeID = 7779, skillupLow = 115, skillupHigh = 155, reagentData = {[10940] = 1, [10938] = 2}, abilityRowID = 4364}, -- Enchant Bracer - Minor Agility
                    {recipeID = 7782, skillupLow = 115, skillupHigh = 155, reagentData = {[10940] = 3}, abilityRowID = 4365}, -- Enchant Bracer - Minor Strength
                    {recipeID = 1248459, skillupLow = 120, skillupHigh = 160, reagentData = {[10938] = 2}, abilityRowID = 54402}, -- Enchant Bracer - Minor Healing Power
                    {recipeID = 7859, skillupLow = 145, skillupHigh = 185, reagentData = {[10998] = 1}, abilityRowID = 4400}, -- Enchant Bracer - Lesser Spirit
                    {recipeID = 13501, skillupLow = 155, skillupHigh = 195, reagentData = {[11083] = 1}, abilityRowID = 7425}, -- Enchant Bracer - Lesser Stamina
                    {recipeID = 13536, skillupLow = 165, skillupHigh = 205, reagentData = {[11083] = 1}, abilityRowID = 7456}, -- Enchant Bracer - Lesser Strength
                    {recipeID = 1248460, skillupLow = 165, skillupHigh = 205, reagentData = {[11134] = 1}, abilityRowID = 54450}, -- Enchant Bracer - Lesser Agility
                    {recipeID = 13622, skillupLow = 175, skillupHigh = 215, reagentData = {[11082] = 1}, abilityRowID = 7500}, -- Enchant Bracer - Lesser Intellect
                    {recipeID = 13642, skillupLow = 185, skillupHigh = 225, reagentData = {[11134] = 1}, abilityRowID = 7507}, -- Enchant Bracer - Spirit
                    {recipeID = 13646, skillupLow = 190, skillupHigh = 230, reagentData = {[11134] = 1, [11083] = 1}, abilityRowID = 7509}, -- Enchant Bracer - Lesser Deflection
                    {recipeID = 13648, skillupLow = 190, skillupHigh = 230, reagentData = {[11083] = 3}, abilityRowID = 7510}, -- Enchant Bracer - Stamina
                    {recipeID = 13661, skillupLow = 200, skillupHigh = 240, reagentData = {[11137] = 1}, abilityRowID = 7522}, -- Enchant Bracer - Strength
                    {recipeID = 1248497, skillupLow = 225, skillupHigh = 265, reagentData = {[11137] = 1}, abilityRowID = 54414}, -- Enchant Bracer - Agility
                    {recipeID = 1248498, skillupLow = 225, skillupHigh = 265, reagentData = {[11134] = 2}, abilityRowID = 54451}, -- Enchant Bracer - Lesser Healing Power
                    {recipeID = 13822, skillupLow = 230, skillupHigh = 270, reagentData = {[11174] = 1}, abilityRowID = 7661}, -- Enchant Bracer - Intellect
                    {recipeID = 13846, skillupLow = 240, skillupHigh = 280, reagentData = {[11174] = 1, [11137] = 1}, abilityRowID = 7664}, -- Enchant Bracer - Greater Spirit
                    {recipeID = 13931, skillupLow = 255, skillupHigh = 295, reagentData = {[11174] = 2, [11176] = 1}, abilityRowID = 7676}, -- Enchant Bracer - Deflection
                    {recipeID = 13939, skillupLow = 260, skillupHigh = 300, reagentData = {[11176] = 1, [11174] = 2}, abilityRowID = 7680}, -- Enchant Bracer - Greater Strength
                    {recipeID = 1248500, skillupLow = 260, skillupHigh = 300, reagentData = {[11176] = 3, [11174] = 1}, abilityRowID = 54432}, -- Enchant Bracer - Greater Agility
                    {recipeID = 13945, skillupLow = 265, skillupHigh = 305, reagentData = {[11176] = 3}, abilityRowID = 7683}, -- Enchant Bracer - Greater Stamina
                    {recipeID = 20008, skillupLow = 275, skillupHigh = 315, reagentData = {[16202] = 2}, abilityRowID = 11373}, -- Enchant Bracer - Greater Intellect
                    {recipeID = 20009, skillupLow = 290, skillupHigh = 330, reagentData = {[16202] = 2, [11176] = 7}, abilityRowID = 11377}, -- Enchant Bracer - Superior Spirit
                    {recipeID = 23801, skillupLow = 310, skillupHigh = 350, reagentData = {[16204] = 16, [16203] = 4, [7080] = 2}, abilityRowID = 12719}, -- Enchant Bracer - Mana Regeneration
                    {recipeID = 20010, skillupLow = 315, skillupHigh = 355, reagentData = {[16204] = 6, [16203] = 6}, abilityRowID = 11388}, -- Enchant Bracer - Superior Strength
                    {recipeID = 1248599, skillupLow = 315, skillupHigh = 355, reagentData = {[16204] = 3, [16203] = 3, [14344] = 1}, abilityRowID = 54440}, -- Enchant Bracer - Superior Agility
                    {recipeID = 20011, skillupLow = 320, skillupHigh = 360, reagentData = {[16204] = 15}, abilityRowID = 11393}, -- Enchant Bracer - Superior Stamina
                    {recipeID = 23802, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 2, [16204] = 20, [16203] = 4, [12803] = 6}, abilityRowID = 12720}, -- Enchant Bracer - Healing Power
                    {recipeID = 1220624, skillupLow = 320, skillupHigh = 360, reagentData = {[16203] = 3, [16204] = 9, [12808] = 12, [8831] = 2}, abilityRowID = 51807}, -- Enchant Bracer - Greater Spellpower
                    {recipeID = 1248661, skillupLow = 320, skillupHigh = 360, reagentData = {[16203] = 10}, abilityRowID = 54448}, -- Enchant Bracer - Superior Intellect
                    {recipeID = 1248665, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 3}, abilityRowID = 54449}, -- Enchant Bracer - Superior Deflection
                },
            },
            [2497] = { -- Glove Enchants
                recipes = {
                    {recipeID = 13612, skillupLow = 170, skillupHigh = 210, reagentData = {[11083] = 1, [2772] = 1}, abilityRowID = 7497}, -- Enchant Gloves - Mining
                    {recipeID = 13617, skillupLow = 170, skillupHigh = 210, reagentData = {[11083] = 1, [3356] = 1}, abilityRowID = 7498}, -- Enchant Gloves - Herbalism
                    {recipeID = 13620, skillupLow = 170, skillupHigh = 210, reagentData = {[11083] = 1, [6370] = 1}, abilityRowID = 7499}, -- Enchant Gloves - Fishing
                    {recipeID = 13698, skillupLow = 220, skillupHigh = 260, reagentData = {[11137] = 1, [7392] = 1}, abilityRowID = 7531}, -- Enchant Gloves - Skinning
                    {recipeID = 13815, skillupLow = 230, skillupHigh = 270, reagentData = {[11137] = 1}, abilityRowID = 7659}, -- Enchant Gloves - Agility
                    {recipeID = 13841, skillupLow = 235, skillupHigh = 275, reagentData = {[11137] = 2, [6037] = 1}, abilityRowID = 7663}, -- Enchant Gloves - Advanced Mining
                    {recipeID = 13868, skillupLow = 245, skillupHigh = 285, reagentData = {[11137] = 2, [8838] = 1}, abilityRowID = 7666}, -- Enchant Gloves - Advanced Herbalism
                    {recipeID = 13887, skillupLow = 245, skillupHigh = 285, reagentData = {[11174] = 1, [11137] = 2}, abilityRowID = 7668}, -- Enchant Gloves - Strength
                    {recipeID = 13947, skillupLow = 270, skillupHigh = 310, reagentData = {[11178] = 1, [11176] = 2}, abilityRowID = 7684}, -- Enchant Gloves - Riding Skill
                    {recipeID = 13948, skillupLow = 270, skillupHigh = 310, reagentData = {[11178] = 1, [8153] = 1}, abilityRowID = 7685}, -- Enchant Gloves - Minor Haste
                    {recipeID = 1248528, skillupLow = 270, skillupHigh = 310, reagentData = {[11176] = 2, [15407] = 1}, abilityRowID = 54434}, -- Enchant Gloves - Advanced Skinning
                    {recipeID = 1294054, skillupLow = 285, skillupHigh = 290, reagentData = {[248822] = 1, [14343] = 2, [16204] = 12, [16202] = 4}, abilityRowID = 58428}, -- Enchant Gloves - Lotus Claw
                    {recipeID = 20012, skillupLow = 290, skillupHigh = 330, reagentData = {[16202] = 2, [16204] = 2}, abilityRowID = 11378}, -- Enchant Gloves - Greater Agility
                    {recipeID = 20013, skillupLow = 315, skillupHigh = 355, reagentData = {[16203] = 4, [16204] = 4}, abilityRowID = 11386}, -- Enchant Gloves - Greater Strength
                    {recipeID = 25072, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 4, [14344] = 6, [18512] = 8}, abilityRowID = 13121}, -- Enchant Gloves - Threat
                    {recipeID = 25073, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 10, [12808] = 6}, abilityRowID = 13122}, -- Enchant Gloves - Shadow Power
                    {recipeID = 25074, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 10, [7080] = 4}, abilityRowID = 13123}, -- Enchant Gloves - Frost Power
                    {recipeID = 25078, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 2, [14344] = 10, [7078] = 4}, abilityRowID = 13124}, -- Enchant Gloves - Fire Power
                    {recipeID = 25079, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 8, [12811] = 1}, abilityRowID = 13125}, -- Enchant Gloves - Healing Power
                    {recipeID = 25080, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 8, [7082] = 4}, abilityRowID = 13126}, -- Enchant Gloves - Superior Agility
                    {recipeID = 1248640, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 4, [16203] = 8, [7076] = 4}, abilityRowID = 54452}, -- Enchant Gloves - Superior Strength
                    {recipeID = 1248645, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 2, [14344] = 5, [248822] = 4}, abilityRowID = 54446}, -- Enchant Gloves - Natural Power
                },
            },
            [2500] = { -- Boots Enchants
                recipes = {
                    {recipeID = 7863, skillupLow = 150, skillupHigh = 190, reagentData = {[10940] = 4}, abilityRowID = 4402}, -- Enchant Boots - Minor Stamina
                    {recipeID = 7867, skillupLow = 150, skillupHigh = 190, reagentData = {[10940] = 3, [10998] = 1}, abilityRowID = 4404}, -- Enchant Boots - Minor Agility
                    {recipeID = 13637, skillupLow = 180, skillupHigh = 220, reagentData = {[11083] = 1}, abilityRowID = 7505}, -- Enchant Boots - Lesser Agility
                    {recipeID = 13644, skillupLow = 190, skillupHigh = 230, reagentData = {[11083] = 2}, abilityRowID = 7508}, -- Enchant Boots - Lesser Stamina
                    {recipeID = 13687, skillupLow = 210, skillupHigh = 250, reagentData = {[11134] = 2}, abilityRowID = 7524}, -- Enchant Boots - Lesser Spirit
                    {recipeID = 13836, skillupLow = 235, skillupHigh = 275, reagentData = {[11137] = 2}, abilityRowID = 7662}, -- Enchant Boots - Stamina
                    {recipeID = 13890, skillupLow = 245, skillupHigh = 285, reagentData = {[11177] = 1, [7909] = 1, [11174] = 1}, abilityRowID = 7669}, -- Enchant Boots - Minor Speed
                    {recipeID = 13935, skillupLow = 255, skillupHigh = 295, reagentData = {[11175] = 1}, abilityRowID = 7678}, -- Enchant Boots - Agility
                    {recipeID = 20020, skillupLow = 280, skillupHigh = 320, reagentData = {[11176] = 6}, abilityRowID = 11374}, -- Enchant Boots - Greater Stamina
                    {recipeID = 20024, skillupLow = 295, skillupHigh = 335, reagentData = {[16203] = 2, [16202] = 1}, abilityRowID = 11379}, -- Enchant Boots - Spirit
                    {recipeID = 20023, skillupLow = 315, skillupHigh = 355, reagentData = {[16203] = 8}, abilityRowID = 11387}, -- Enchant Boots - Greater Agility
                },
            },
            [2501] = { -- Two-Handed Weapon Enchants
                recipes = {
                    {recipeID = 7745, skillupLow = 130, skillupHigh = 170, reagentData = {[10940] = 1, [10978] = 1}, abilityRowID = 4368}, -- Enchant 2H Weapon - Minor Impact
                    {recipeID = 7793, skillupLow = 130, skillupHigh = 170, reagentData = {[10938] = 4}, abilityRowID = 4369}, -- Enchant 2H Weapon - Lesser Intellect
                    {recipeID = 13380, skillupLow = 135, skillupHigh = 175, reagentData = {[10998] = 1, [10940] = 3}, abilityRowID = 7357}, -- Enchant 2H Weapon - Lesser Spirit
                    {recipeID = 13529, skillupLow = 170, skillupHigh = 210, reagentData = {[11083] = 1, [11084] = 1}, abilityRowID = 7437}, -- Enchant 2H Weapon - Lesser Impact
                    {recipeID = 13695, skillupLow = 220, skillupHigh = 260, reagentData = {[11137] = 2, [11139] = 1}, abilityRowID = 7530}, -- Enchant 2H Weapon - Impact
                    {recipeID = 1248510, skillupLow = 230, skillupHigh = 270, reagentData = {[11137] = 2, [11139] = 1, [11174] = 1}, abilityRowID = 54429}, -- Enchant 2H Weapon - Lesser Agility
                    {recipeID = 1248511, skillupLow = 240, skillupHigh = 280, reagentData = {[11137] = 1, [11139] = 1, [11174] = 2}, abilityRowID = 54431}, -- Enchant 2H Weapon - Lesser Strength
                    {recipeID = 13937, skillupLow = 260, skillupHigh = 300, reagentData = {[11178] = 1, [11176] = 1}, abilityRowID = 7679}, -- Enchant 2H Weapon - Greater Impact
                    {recipeID = 1248668, skillupLow = 290, skillupHigh = 300, reagentData = {[14344] = 8, [16203] = 10, [16204] = 8, [12363] = 4}, abilityRowID = 59138}, -- Enchant 2H Weapon - Strength
                    {recipeID = 27837, skillupLow = 310, skillupHigh = 350, reagentData = {[14344] = 10, [16203] = 6, [16204] = 14, [7082] = 4}, abilityRowID = 13845}, -- Enchant 2H Weapon - Agility
                    {recipeID = 20030, skillupLow = 315, skillupHigh = 355, reagentData = {[14344] = 4, [16204] = 10}, abilityRowID = 11389}, -- Enchant 2H Weapon - Superior Impact
                    {recipeID = 20035, skillupLow = 320, skillupHigh = 360, reagentData = {[16203] = 12, [14344] = 2}, abilityRowID = 11397}, -- Enchant 2H Weapon - Major Spirit
                    {recipeID = 20036, skillupLow = 320, skillupHigh = 360, reagentData = {[16203] = 12, [14344] = 2}, abilityRowID = 11391}, -- Enchant 2H Weapon - Major Intellect
                    {recipeID = 1219580, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [16204] = 24, [12938] = 1, [8831] = 6}, abilityRowID = 51804}, -- Enchant 2H Weapon - Spellblasting
                    {recipeID = 1248607, skillupLow = 320, skillupHigh = 360, reagentData = {[248819] = 4, [16203] = 6, [7076] = 4, [12808] = 4, [20725] = 4, [248820] = 2}, abilityRowID = 54441}, -- Enchant 2H Weapon - Mighty Spell Power
                    {recipeID = 1248636, skillupLow = 320, skillupHigh = 360, reagentData = {[248819] = 4, [16203] = 6, [249726] = 4, [249274] = 4, [20725] = 4, [248820] = 4}, abilityRowID = 54442}, -- Enchant 2H Weapon - Mighty Healing Power
                },
            },
            [2502] = { -- Weapon Enchants
                recipes = {
                    {recipeID = 7786, skillupLow = 120, skillupHigh = 160, reagentData = {[10940] = 2, [10939] = 1}, abilityRowID = 4366}, -- Enchant Weapon - Minor Beastslayer
                    {recipeID = 7788, skillupLow = 120, skillupHigh = 160, reagentData = {[10940] = 1, [10938] = 1, [10978] = 1}, abilityRowID = 4367}, -- Enchant Weapon - Minor Striking
                    {recipeID = 1248757, skillupLow = 140, skillupHigh = 180, reagentData = {[10940] = 10, [11084] = 4, [11082] = 4, [249391] = 4, [249399] = 4}, abilityRowID = 54406}, -- Enchant Weapon - Insight
                    {recipeID = 1248760, skillupLow = 140, skillupHigh = 180, reagentData = {[11083] = 6, [11084] = 4, [11082] = 6, [249391] = 4, [2775] = 4}, abilityRowID = 54407}, -- Enchant Weapon - Recovery
                    {recipeID = 1248805, skillupLow = 140, skillupHigh = 180, reagentData = {[11083] = 8, [11084] = 6, [11082] = 2, [249409] = 4, [249410] = 4}, abilityRowID = 54408}, -- Enchant Weapon - Revelation
                    {recipeID = 13503, skillupLow = 165, skillupHigh = 205, reagentData = {[11083] = 1, [11084] = 1}, abilityRowID = 7426}, -- Enchant Weapon - Lesser Striking
                    {recipeID = 13653, skillupLow = 195, skillupHigh = 235, reagentData = {[5637] = 1, [11138] = 1}, abilityRowID = 7511}, -- Enchant Weapon - Lesser Beastslayer
                    {recipeID = 13655, skillupLow = 195, skillupHigh = 235, reagentData = {[7067] = 1, [11138] = 1}, abilityRowID = 7512}, -- Enchant Weapon - Lesser Elemental Slayer
                    {recipeID = 21931, skillupLow = 210, skillupHigh = 250, reagentData = {[11135] = 1, [11137] = 1, [11139] = 1, [3819] = 1}, abilityRowID = 12138}, -- Enchant Weapon - Winter's Might
                    {recipeID = 13693, skillupLow = 215, skillupHigh = 255, reagentData = {[11135] = 1, [11139] = 1}, abilityRowID = 7529}, -- Enchant Weapon - Striking
                    {recipeID = 13915, skillupLow = 250, skillupHigh = 290, reagentData = {[11177] = 1, [11176] = 1, [9224] = 1}, abilityRowID = 7672}, -- Enchant Weapon - Demonslaying
                    {recipeID = 13943, skillupLow = 265, skillupHigh = 305, reagentData = {[11178] = 1, [11175] = 1}, abilityRowID = 7682}, -- Enchant Weapon - Greater Striking
                    {recipeID = 13898, skillupLow = 285, skillupHigh = 325, reagentData = {[11177] = 2, [7078] = 1}, abilityRowID = 7670}, -- Enchant Weapon - Fiery Weapon
                    {recipeID = 20029, skillupLow = 305, skillupHigh = 345, reagentData = {[14343] = 4, [7080] = 1, [7082] = 1, [13467] = 1}, abilityRowID = 11382}, -- Enchant Weapon - Icy Chill
                    {recipeID = 23799, skillupLow = 310, skillupHigh = 350, reagentData = {[14344] = 6, [16203] = 6, [16204] = 4, [7076] = 2}, abilityRowID = 12717}, -- Enchant Weapon - Strength
                    {recipeID = 23800, skillupLow = 310, skillupHigh = 350, reagentData = {[14344] = 6, [16203] = 6, [16204] = 4, [7082] = 2}, abilityRowID = 12718}, -- Enchant Weapon - Agility
                    {recipeID = 20033, skillupLow = 315, skillupHigh = 355, reagentData = {[14344] = 4, [12808] = 4}, abilityRowID = 11390}, -- Enchant Weapon - Unholy Weapon
                    {recipeID = 20031, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 2, [16203] = 10}, abilityRowID = 11392}, -- Enchant Weapon - Superior Striking
                    {recipeID = 20032, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 6, [12808] = 6, [12803] = 6}, abilityRowID = 11396}, -- Enchant Weapon - Lifestealing
                    {recipeID = 20034, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 4, [12811] = 2}, abilityRowID = 11394}, -- Enchant Weapon - Crusader
                    {recipeID = 22749, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 4, [16203] = 12, [7078] = 4, [7080] = 4, [7082] = 4, [13926] = 2}, abilityRowID = 12300}, -- Enchant Weapon - Spell Power
                    {recipeID = 22750, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 4, [16203] = 8, [12803] = 6, [7080] = 6, [12811] = 1}, abilityRowID = 12301}, -- Enchant Weapon - Healing Power
                    {recipeID = 23803, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 10, [16203] = 8, [16204] = 15}, abilityRowID = 12721}, -- Enchant Weapon - Mighty Spirit
                    {recipeID = 23804, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 15, [16203] = 12, [16204] = 20}, abilityRowID = 12722}, -- Enchant Weapon - Mighty Intellect
                },
            },
            [2503] = { -- Shield Enchants
                recipes = {
                    {recipeID = 13378, skillupLow = 130, skillupHigh = 170, reagentData = {[10998] = 1, [10940] = 1}, abilityRowID = 7356}, -- Enchant Shield - Minor Stamina
                    {recipeID = 13464, skillupLow = 140, skillupHigh = 180, reagentData = {[10940] = 1, [10978] = 1}, abilityRowID = 7416}, -- Enchant Shield - Lesser Protection
                    {recipeID = 13485, skillupLow = 155, skillupHigh = 195, reagentData = {[10998] = 1, [10940] = 2}, abilityRowID = 7422}, -- Enchant Shield - Lesser Spirit
                    {recipeID = 13631, skillupLow = 175, skillupHigh = 215, reagentData = {[11134] = 1}, abilityRowID = 7503}, -- Enchant Shield - Lesser Stamina
                    {recipeID = 13659, skillupLow = 200, skillupHigh = 240, reagentData = {[11134] = 1, [11137] = 1}, abilityRowID = 7521}, -- Enchant Shield - Spirit
                    {recipeID = 13689, skillupLow = 215, skillupHigh = 255, reagentData = {[11135] = 1, [11137] = 1, [11139] = 1}, abilityRowID = 7528}, -- Enchant Shield - Lesser Block
                    {recipeID = 13817, skillupLow = 230, skillupHigh = 270, reagentData = {[11137] = 2}, abilityRowID = 7660}, -- Enchant Shield - Stamina
                    {recipeID = 13905, skillupLow = 250, skillupHigh = 290, reagentData = {[11174] = 2, [11176] = 1}, abilityRowID = 7671}, -- Enchant Shield - Greater Spirit
                    {recipeID = 13933, skillupLow = 255, skillupHigh = 295, reagentData = {[11178] = 1, [3829] = 1}, abilityRowID = 7677}, -- Enchant Shield - Frost Resistance
                    {recipeID = 20017, skillupLow = 285, skillupHigh = 325, reagentData = {[11176] = 6}, abilityRowID = 11376}, -- Enchant Shield - Greater Stamina
                    {recipeID = 20016, skillupLow = 300, skillupHigh = 340, reagentData = {[16203] = 2, [16204] = 4}, abilityRowID = 11381}, -- Enchant Shield - Superior Spirit
                    {recipeID = 1219581, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 6, [16204] = 18, [7076] = 2}, abilityRowID = 51805}, -- Enchant Shield - Excellent Stamina
                    {recipeID = 1220623, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 5, [16204] = 15, [12938] = 1}, abilityRowID = 51806}, -- Enchant Shield - Critical Strike
                },
            },
            [2504] = { -- Off-Hand Enchants
                recipes = {
                    {recipeID = 1219577, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 2, [16204] = 18, [7082] = 2}, abilityRowID = 51801}, -- Enchant Off-Hand - Superior Intellect
                    {recipeID = 1219578, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 2, [16204] = 18, [7080] = 2}, abilityRowID = 51802}, -- Enchant Off-Hand - Excellent Spirit
                    {recipeID = 1219579, skillupLow = 320, skillupHigh = 360, reagentData = {[14344] = 6, [16204] = 18, [7082] = 1, [7080] = 1}, abilityRowID = 51803}, -- Enchant Off-Hand - Wisdom
                },
            },
            [2505] = { -- Amulet Enchants
                recipes = {
                    {recipeID = 1249019, skillupLow = 225, skillupHigh = 265, reagentData = {[11175] = 4, [11178] = 4, [11176] = 10, [249410] = 4, [249425] = 4}, abilityRowID = 54418}, -- Enchant Necklace - Strength
                    {recipeID = 1249057, skillupLow = 225, skillupHigh = 265, reagentData = {[11175] = 5, [11178] = 3, [11176] = 8, [249409] = 4, [249430] = 4}, abilityRowID = 54419}, -- Enchant Necklace - Spell Power
                    {recipeID = 1249058, skillupLow = 225, skillupHigh = 265, reagentData = {[11175] = 3, [11178] = 5, [11176] = 4, [249391] = 4, [249424] = 4}, abilityRowID = 54420}, -- Enchant Necklace - Healing Power
                    {recipeID = 1249059, skillupLow = 225, skillupHigh = 265, reagentData = {[11175] = 2, [11178] = 8, [11176] = 6, [249410] = 4, [249430] = 4}, abilityRowID = 54422}, -- Enchant Necklace - Agility
                    {recipeID = 1249060, skillupLow = 225, skillupHigh = 265, reagentData = {[11175] = 8, [11178] = 2, [11176] = 2, [249409] = 4, [249430] = 4}, abilityRowID = 54423}, -- Enchant Necklace - Deflection
                },
            },
            [2506] = { -- Cloak Enchants
                recipes = {
                    {recipeID = 7454, skillupLow = 95, skillupHigh = 135, reagentData = {[10940] = 1, [10938] = 1}, abilityRowID = 4300}, -- Enchant Cloak - Minor Resistance
                    {recipeID = 7771, skillupLow = 110, skillupHigh = 150, reagentData = {[10940] = 2}, abilityRowID = 4362}, -- Enchant Cloak - Minor Protection
                    {recipeID = 13419, skillupLow = 135, skillupHigh = 175, reagentData = {[10998] = 1}, abilityRowID = 7376}, -- Enchant Cloak - Minor Agility
                    {recipeID = 13421, skillupLow = 140, skillupHigh = 180, reagentData = {[10940] = 3, [10978] = 1}, abilityRowID = 7377}, -- Enchant Cloak - Lesser Protection
                    {recipeID = 7861, skillupLow = 150, skillupHigh = 190, reagentData = {[6371] = 1, [10998] = 1}, abilityRowID = 4401}, -- Enchant Cloak - Lesser Fire Resistance
                    {recipeID = 13522, skillupLow = 160, skillupHigh = 200, reagentData = {[10998] = 1, [6048] = 1}, abilityRowID = 7436}, -- Enchant Cloak - Lesser Shadow Resistance
                    {recipeID = 13635, skillupLow = 175, skillupHigh = 215, reagentData = {[11138] = 1, [11083] = 1}, abilityRowID = 7504}, -- Enchant Cloak - Defense
                    {recipeID = 13657, skillupLow = 195, skillupHigh = 235, reagentData = {[11134] = 1, [7068] = 1}, abilityRowID = 7513}, -- Enchant Cloak - Fire Resistance
                    {recipeID = 13746, skillupLow = 225, skillupHigh = 265, reagentData = {[11137] = 1}, abilityRowID = 7657}, -- Enchant Cloak - Greater Defense
                    {recipeID = 13794, skillupLow = 225, skillupHigh = 265, reagentData = {[11174] = 1}, abilityRowID = 7658}, -- Enchant Cloak - Resistance
                    {recipeID = 13882, skillupLow = 245, skillupHigh = 285, reagentData = {[11174] = 1}, abilityRowID = 7667}, -- Enchant Cloak - Lesser Agility
                    {recipeID = 20014, skillupLow = 285, skillupHigh = 325, reagentData = {[16202] = 1, [7077] = 1, [7075] = 1, [7079] = 1, [7081] = 1, [7972] = 1}, abilityRowID = 11375}, -- Enchant Cloak - Greater Resistance
                    {recipeID = 20015, skillupLow = 305, skillupHigh = 345, reagentData = {[16204] = 8}, abilityRowID = 11383}, -- Enchant Cloak - Superior Defense
                    {recipeID = 25081, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 8, [7078] = 4}, abilityRowID = 13127}, -- Enchant Cloak - Greater Fire Resistance
                    {recipeID = 25082, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 2, [14344] = 8, [12803] = 4}, abilityRowID = 13128}, -- Enchant Cloak - Greater Nature Resistance
                    {recipeID = 25083, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 8, [13468] = 2}, abilityRowID = 13129}, -- Enchant Cloak - Stealth
                    {recipeID = 25084, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 4, [14344] = 6, [11754] = 2}, abilityRowID = 13130}, -- Enchant Cloak - Subtlety
                    {recipeID = 25086, skillupLow = 320, skillupHigh = 360, reagentData = {[20725] = 3, [14344] = 8, [12809] = 8}, abilityRowID = 13131}, -- Enchant Cloak - Dodge
                    {recipeID = 1219587, skillupLow = 320, skillupHigh = 360, reagentData = {[16203] = 3, [16204] = 9, [7078] = 1}, abilityRowID = 51809}, -- Enchant Cloak - Agility
                },
            },
            [2509] = { -- Relics
                recipes = {
                    {recipeID = 1248752, skillupLow = 140, skillupHigh = 180, outputItemID = 249396, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10978] = 1, [10939] = 2, [10940] = 5, [4605] = 1}, abilityRowID = 54403}, -- Mystic Mushroom
                    {recipeID = 1248754, skillupLow = 140, skillupHigh = 180, outputItemID = 249397, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11084] = 1, [10939] = 1, [10940] = 2, [3013] = 5}, abilityRowID = 54404}, -- Tenets of the Silver Hand
                    {recipeID = 1248755, skillupLow = 140, skillupHigh = 180, outputItemID = 249398, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11084] = 1, [10939] = 2, [10940] = 3, [4470] = 1}, abilityRowID = 54405}, -- Polished Driftwood Icon
                    {recipeID = 1248974, skillupLow = 225, skillupHigh = 265, outputItemID = 249441, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11178] = 2, [11175] = 4, [11176] = 6, [249430] = 2, [249409] = 1, [11291] = 1}, abilityRowID = 54415}, -- Talons of Wrath
                    {recipeID = 1249006, skillupLow = 225, skillupHigh = 265, outputItemID = 249442, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11178] = 3, [11175] = 3, [11176] = 4, [249430] = 2, [249409] = 1, [2289] = 4}, abilityRowID = 54416}, -- Libram of Invocation
                    {recipeID = 1249015, skillupLow = 225, skillupHigh = 265, outputItemID = 249443, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11178] = 4, [11175] = 2, [11176] = 2, [249432] = 4, [249410] = 2, [11291] = 2}, abilityRowID = 54417}, -- Totem of Ancestral Protection
                    {recipeID = 1306521, skillupLow = 310, skillupHigh = 325, outputItemID = 279247, reagentData = {[274030] = 1, [20725] = 1, [16203] = 2, [16204] = 12}, abilityRowID = 58878}, -- Steadfast Libram
                    {recipeID = 1306522, skillupLow = 310, skillupHigh = 325, outputItemID = 279248, reagentData = {[274030] = 1, [20725] = 1, [16203] = 2, [16204] = 12}, abilityRowID = 58879}, -- Libram of Infusion
                    {recipeID = 1306523, skillupLow = 310, skillupHigh = 325, outputItemID = 279249, reagentData = {[274030] = 1, [20725] = 1, [16203] = 2, [16204] = 12}, abilityRowID = 58880}, -- Totem of Urgency
                    {recipeID = 1306524, skillupLow = 310, skillupHigh = 325, outputItemID = 279250, reagentData = {[274030] = 1, [20725] = 1, [16203] = 2, [16204] = 12}, abilityRowID = 58881}, -- Idol of Swiftness
                    {recipeID = 1306525, skillupLow = 310, skillupHigh = 325, outputItemID = 279251, reagentData = {[274030] = 1, [20725] = 1, [16203] = 2, [16204] = 12}, abilityRowID = 58882}, -- Idol of the Ursine Twins
                    {recipeID = 1249128, skillupLow = 320, skillupHigh = 360, outputItemID = 220606, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[14344] = 2, [16203] = 4, [16204] = 6, [249431] = 8, [249430] = 4, [249409] = 2, [11291] = 4}, abilityRowID = 54443}, -- Idol of the Dream
                    {recipeID = 1249152, skillupLow = 320, skillupHigh = 360, outputItemID = 228175, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[14344] = 4, [16203] = 3, [16204] = 4, [249431] = 8, [249430] = 4, [249409] = 2, [10308] = 4}, abilityRowID = 54444}, -- Libram of Holy Alacrity
                    {recipeID = 1249154, skillupLow = 320, skillupHigh = 360, outputItemID = 228176, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[14344] = 1, [16203] = 8, [16204] = 10, [249431] = 8, [249430] = 4, [249409] = 2, [11291] = 4}, abilityRowID = 54445}, -- Totem of Thunder
                },
            },
            [2510] = { -- Curios
                recipes = {
                    {recipeID = 15596, skillupLow = 285, skillupHigh = 325, outputItemID = 11811, reagentData = {[11382] = 1, [7078] = 1, [14343] = 3}, abilityRowID = 8440}, -- Smoking Heart of the Mountain
                    {recipeID = 1249107, skillupLow = 285, skillupHigh = 325, outputItemID = 249469, reagentData = {[11382] = 1, [12808] = 1, [14343] = 3}, abilityRowID = 54435}, -- Frozen Heart of the Mountain
                    {recipeID = 1249112, skillupLow = 285, skillupHigh = 325, outputItemID = 249470, reagentData = {[11382] = 1, [7076] = 1, [14343] = 3}, abilityRowID = 54436}, -- Molten Heart of the Mountain
                    {recipeID = 1249114, skillupLow = 285, skillupHigh = 325, outputItemID = 249473, reagentData = {[11382] = 1, [7080] = 1, [14343] = 3}, abilityRowID = 54437}, -- Dormant  Heart of the Mountain
                },
            },
            [2511] = { -- Staves
                recipes = {
                    {recipeID = 1248703, skillupLow = 140, skillupHigh = 180, outputItemID = 249392, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11084] = 4, [10978] = 2, [11291] = 4, [11082] = 1, [10940] = 5, [249391] = 3}, abilityRowID = 54409}, -- Glimmering Staff
                    {recipeID = 1248739, skillupLow = 140, skillupHigh = 180, outputItemID = 249393, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11084] = 2, [10978] = 1, [11291] = 4, [11082] = 1, [11083] = 6, [1210] = 2}, abilityRowID = 54410}, -- Soulstaff
                    {recipeID = 1249061, skillupLow = 225, skillupHigh = 265, outputItemID = 249453, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11178] = 6, [11177] = 2, [11291] = 4, [11175] = 4, [11176] = 6, [249409] = 2, [249430] = 4}, abilityRowID = 54424}, -- Radiant Staff
                    {recipeID = 1249064, skillupLow = 225, skillupHigh = 265, outputItemID = 249454, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11178] = 4, [11177] = 4, [11291] = 4, [11175] = 6, [11176] = 8, [249409] = 2, [249430] = 4}, abilityRowID = 54425}, -- Dreamstaff
                },
            },
            [2512] = { -- Wands
                recipes = {
                    {recipeID = 1245321, skillupLow = 10, skillupHigh = 15, outputItemID = 247789, reagentData = {[4470] = 1, [247786] = 1}, abilityRowID = 54214}, -- Novice's Practice Wand
                    {recipeID = 14293, skillupLow = 75, skillupHigh = 115, outputItemID = 11287, reagentData = {[4470] = 1, [10938] = 1}, abilityRowID = 7999}, -- Lesser Magic Wand
                    {recipeID = 14807, skillupLow = 110, skillupHigh = 150, outputItemID = 11288, reagentData = {[4470] = 1, [10938] = 2}, abilityRowID = 8000}, -- Greater Magic Wand
                    {recipeID = 14809, skillupLow = 175, skillupHigh = 215, outputItemID = 11289, reagentData = {[11291] = 1, [11134] = 1}, abilityRowID = 8001}, -- Lesser Mystic Wand
                    {recipeID = 14810, skillupLow = 195, skillupHigh = 235, outputItemID = 217287, reagentData = {[11291] = 1, [11134] = 1, [11137] = 1}, abilityRowID = 8002}, -- Greater Mystic Wand
                    {recipeID = 1248461, skillupLow = 205, skillupHigh = 245, outputItemID = 249144, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11174] = 1, [11176] = 1, [11291] = 1}, abilityRowID = 54413}, -- Twisted Nether Wand
                    {recipeID = 1248509, skillupLow = 235, skillupHigh = 275, outputItemID = 249234, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11174] = 2, [11137] = 1, [11291] = 1}, abilityRowID = 54430}, -- Dreambough Wand
                    {recipeID = 1248505, skillupLow = 265, skillupHigh = 305, outputItemID = 249232, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[16202] = 1, [11176] = 1, [11291] = 1}, abilityRowID = 54433}, -- Lesser Eternal Wand
                    {recipeID = 1248515, skillupLow = 285, skillupHigh = 305, outputItemID = 249237, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[16203] = 2, [16204] = 1, [11291] = 1}, abilityRowID = 54438}, -- Greater Eternal Wand
                    {recipeID = 1306520, skillupLow = 310, skillupHigh = 325, outputItemID = 279246, reagentData = {[274030] = 2, [20725] = 1, [14344] = 6, [16202] = 5}, abilityRowID = 58877}, -- Torch of Light
                    {recipeID = 1248650, skillupLow = 320, skillupHigh = 360, outputItemID = 249385, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[16203] = 1, [16204] = 3, [14344] = 2, [11291] = 1}, abilityRowID = 54447}, -- Brilliant Wand
                },
            },
            [2513] = { -- Off-Hands
                recipes = {
                    {recipeID = 1248745, skillupLow = 140, skillupHigh = 180, outputItemID = 249394, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10978] = 2, [11082] = 2, [10940] = 5}, abilityRowID = 54411}, -- Orb of Mystic Insight
                    {recipeID = 1248748, skillupLow = 140, skillupHigh = 180, outputItemID = 249395, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[10978] = 2, [11082] = 2, [11083] = 2}, abilityRowID = 54412}, -- Orb of Souls
                    {recipeID = 1249069, skillupLow = 225, skillupHigh = 265, outputItemID = 249455, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[11178] = 3, [11177] = 1, [11291] = 2, [11175] = 2, [11176] = 3, [249409] = 1, [249430] = 2}, abilityRowID = 54426}, -- Truesilver Conduit
                    {recipeID = 1249070, skillupLow = 225, skillupHigh = 265, outputItemID = 249456, outputMinUnknown = true, outputMaxUnknown = true, reagentData = {[6037] = 4, [11175] = 12, [11135] = 12, [249409] = 1, [249430] = 2}, abilityRowID = 54427}, -- Twisting Essence Jar
                },
            },
            [2514] = { -- Camping
                recipes = {
                    {recipeID = 1230643, skillupLow = 20, skillupHigh = 25, outputItemID = 279976, reagentData = {[4470] = 1, [10940] = 1}, abilityRowID = 52649}, -- Enchanted Lute
                    {recipeID = 1263056, skillupLow = 140, skillupHigh = 145, outputItemID = 279985, reagentData = {[11137] = 2, [11174] = 1}, abilityRowID = 57022}, -- Arcane Salvager
                    {recipeID = 1263082, skillupLow = 300, skillupHigh = 300, outputItemID = 279987, reagentData = {[273128] = 1, [14344] = 2, [16203] = 4}, abilityRowID = 57034}, -- Arcane Forge
                },
            },
        },
    },
    [356] = { -- Fishing
        skillLineID = 2943,
        categories = {
            [2715] = { -- Camping
                recipes = {
                    {recipeID = 1229745, skillupLow = 20, skillupHigh = 25, outputItemID = 279967, reagentData = {[6291] = 1, [3371] = 1}, abilityRowID = 52639}, -- Fish Bowl
                    {recipeID = 1262990, skillupLow = 140, skillupHigh = 145, outputItemID = 279965, reagentData = {[4470] = 2, [8925] = 1, [8365] = 2}, abilityRowID = 57025}, -- Fishing Rack
                    {recipeID = 1262998, skillupLow = 300, skillupHigh = 300, outputItemID = 279966, reagentData = {[4470] = 5, [14048] = 2, [273295] = 1}, abilityRowID = 57037}, -- Fishing Hut
                },
            },
        },
    },
    [393] = { -- Skinning
        skillLineID = 2947,
        categories = {
            [2718] = { -- Camping
                recipes = {
                    {recipeID = 1229517, skillupLow = 20, skillupHigh = 25, outputItemID = 279979, reagentData = {[2318] = 3, [4470] = 2}, abilityRowID = 52644}, -- Camp Chair
                    {recipeID = 1262985, skillupLow = 140, skillupHigh = 145, outputItemID = 279969, reagentData = {[2319] = 3, [5784] = 2, [2321] = 1}, abilityRowID = 57017}, -- Field Guide
                    {recipeID = 1262982, skillupLow = 300, skillupHigh = 300, outputItemID = 279938, reagentData = {[4470] = 2, [4234] = 4, [3575] = 1}, abilityRowID = 57029}, -- Trapper's Workbench
                },
            },
        },
    },
}