local _, addon = ...;
local GetItemCount = C_Item.GetItemCount;
local unpack = unpack;

--[[
        Inventory slots         https://www.townlong-yak.com/framexml/ptr/Constants.lua
    INVSLOT_AMMO		= 0;
    INVSLOT_HEAD 		= 1;
    INVSLOT_NECK		= 2;
    INVSLOT_SHOULDER	= 3;
    INVSLOT_BODY		= 4;
    INVSLOT_CHEST		= 5;
    INVSLOT_WAIST		= 6;
    INVSLOT_LEGS		= 7;
    INVSLOT_FEET		= 8;
    INVSLOT_WRIST		= 9;
    INVSLOT_HAND		= 10;
    INVSLOT_FINGER1		= 11;
    INVSLOT_FINGER2		= 12;
    INVSLOT_TRINKET1	= 13;
    INVSLOT_TRINKET2	= 14;
    INVSLOT_BACK		= 15;
    INVSLOT_MAINHAND	= 16;
    INVSLOT_OFFHAND		= 17;
    INVSLOT_RANGED		= 18;
    INVSLOT_TABARD		= 19;
--]]

---@type NarciEnchantData
local enchantData = {
    --[slotID] = { {spellID, itemID, enchantID, [requirementID]} }     --requirementID: 1(Bladed), 2(Blunt), 3(Hunter Ranged Weapon)
    --Shadowlands and on


    [16] = {    --Weapon
        -- MID
        {1224328, 237371, 7905, 1},    --T2 Refulgent Whetstone
        {1224331, 237370, 7906, 1},    --T1 Refulgent Whetstone

        {1224333, 237369, 7908, 2},    --T2 Refulgent Weightstone
        {1224332, 237367, 7907, 2},    --T1 Refulgent Weightstone

        {1237006, 243734, 8052},    --T2 Thalassian Phoenix Oil
        {1237008, 243733, 8051},    --T1 Thalassian Phoenix Oil

        {1237003, 243738, 8056},    --T2 Smuggler's Enchanted Edge
        {1237004, 243737, 8055},    --T1 Smuggler's Enchanted Edge

        {1237001, 243736, 8054},    --T2 Oil of Dawn
        {1237002, 243735, 8053},    --T1 Oil of Dawn

        {1262123, 257752, 8611, 3},    --T2 Weighted Boomshots
        {1262121, 257751, 8610, 3},    --T1 Weighted Boomshots

        {1262110, 257750, 8609, 3},    --T2 Laced Zoomshots
        {1262057, 257749, 8608, 3},    --T1 Laced Zoomshots


        -- TWW
        {451874, 224107, 7495},        --T3 Algari Mana Oil (Crit, Haste)
        {451873, 224106, 7494},        --T2 Algari Mana Oil
        {451869, 224105, 7493},        --T1 Algari Mana Oil

        {451902, 224113, 7498},        --T3 Oil of Deep Toxins (DMG)
        {451901, 224112, 7497},        --T2 Oil of Deep Toxins
        {451882, 224111, 7496},        --T1 Oil of Deep Toxins

        {451927, 224110, 7502},        --T3 Oil of Beledar's Grace (Heal)
        {451925, 224109, 7501},        --T2 Oil of Beledar's Grace
        {451926, 224108, 7500},        --T1 Oil of Beledar's Grace

        {458934, 222504, 7545, 1},     --T3 Ironclaw Whetstone (Bladed)
        {458933, 222503, 7544, 1},     --T2 Ironclaw Whetstone
        {458932, 222502, 7543, 1},     --T1 Ironclaw Whetstone

        {458937, 222510, 7551, 2},     --T3 Ironclaw Weightstone (Blunt)
        {458936, 222509, 7550, 2},     --T3 Ironclaw Weightstone
        {458935, 222508, 7549, 2},     --T3 Ironclaw Weightstone

        {444755, 220156, 7467},        --Bubbling Wax (Rogue)
    },
};

if addon.IS_FOREVER then
    ---@type NarciEnchantData
    enchantData = {
        [16] = {
            -- Sharpening Stones
            {22756, 18262, 2506},   -- Elemental Sharpening Stone
            {16138, 12404, 1643, 1},    -- Dense Sharpening Stone
            {16622, 12643, 1703, 2},    -- Dense Weightstone
            {9900, 7964, 483, 1},       -- Solid Sharpening Stone
            {9903, 7965, 484, 2},       -- Solid Weightstone
            {2830, 2871, 14, 1},        -- Heavy Sharpening Stone
            {3114, 3241, 21, 2},        -- Heavy Weightstone
            {2828, 2862, 40, 1},        -- Rough Sharpening Stone
            {3112, 3239, 19, 2},        -- Rough Weightstone

            -- Oil
            {25123, 20748, 2629},   -- Brilliant Mana Oil
            {25122, 20749, 2628},   -- Brilliant Wizard Oil
            {25121, 20750, 2627},   -- Wizard Oil (No Mana Oil?)
            {25120, 20747, 2625},   -- Lesser Mana Oil
            {25119, 20746, 2626},   -- Lesser Wizard Oil
            {25118, 20745, 2624},   -- Minor Mana Oil
            {25117, 20744, 2623},   -- Minor Wizard Oil
            {3594, 3824, 25},       -- Shadow Oil

            -- Mage: Scroll of Imbue...
            {1302310, 277502, 8718, 2},    -- Precision
            {1302312, 277501, 8717, 2},    -- Greater Frost
            {1302311, 277500, 8716, 2},    -- Greater Flame
            --{1295720, 277503, 8700, 2},    -- Spellbreak (Seems to be an outlier)
            {1302308, 277498, 8715, 2},    -- Manablade
            {1302306, 277494, 8711, 2},    -- Accuracy
            {1302304, 277497, 8713, 2},    -- Flame
            {1302307, 277495, 8712, 2},    -- Quickening
            {1302305, 277496, 8714, 2},    -- Balefrost
            {1302217, 277486, 8708, 2},    -- Striking
            {1302283, 277485, 8709, 2},    -- Frost
            {1302227, 277489, 8707, 2},    -- Spark
            {1302284, 277488, 8710, 2},    -- Iceknife
            {1302219, 277487, 8706, 2},    -- Baleflame
            {1296225, 275067, 8698, 2},    -- Chillknife
            {1295720, 274947, 8700, 2},    -- Lesser Flame
        },
    };
end

local DataProvider = {};
addon.TempDataProvider = DataProvider;

DataProvider.filteredData = {};

local subset = enchantData[5];

function DataProvider:SetSubset(slotID)
    if slotID == 12 then
        slotID = 11;
    elseif slotID == 14 then
        slotID = 13;
    elseif slotID == 17 then
        slotID = 16;
    end
    subset = enchantData[slotID] or {};
end

function DataProvider:ApplyFilter(ownedOnly)
    self.filteredData = {};
    local numData = 0;
    if ownedOnly then
        for i = 1, #subset do
            if GetItemCount(subset[i][2]) > 0 then
                numData = numData + 1;
                self.filteredData[numData] = subset[i];
            end
        end
        return numData
    else
        DataProvider.filteredData = subset;
        return #self.filteredData
    end
end

function DataProvider:GetDataByIndex(index)
    local data = self.filteredData[index];
    if data then
        return unpack(data);
    end
end


local TooltipLines = {
    Generic = {3, 4, 5},
};

function DataProvider:GetItemTooltipLines(itemID)
    return TooltipLines.Generic
end
