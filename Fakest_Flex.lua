--========================================================
-- FAKEST FLEX
-- JIGGY GANG FOREVER 💎
--========================================================

--========================================================
-- CONFIGURATION
--========================================================

local MEXICAN_FLAG_HASH = 2563986711 -- Kept for the existing prop library entry.
-- Keep hashes and display names in the same alphabetical order.
local SELECTABLE_FLAG_HASHES = {
    4182205267, -- Canada
    541248010,  -- European Union
    3628567820, -- France
    1603975478, -- Germany
    1155186447, -- Japan
    2563986711, -- Mexico (prop_flag_s; Mexican flag texture)
    1357789167, -- Scotland
    4185217004, -- United Kingdom
    2262033332  -- United States
}

local FLAG_DROPDOWN_NAMES = {
    "Canada",
    "European Union",
    "France",
    "Germany",
    "Japan",
    "Mexico",
    "Scotland",
    "United Kingdom",
    "United States"
}
local selectedVehicleFlagHash = SELECTABLE_FLAG_HASHES[1]
local selectedSpawnFlagHash = SELECTABLE_FLAG_HASHES[1]
local selectedFollowFlagHash = SELECTABLE_FLAG_HASHES[1]

local FLAG_DISTANCE = 2.5
local FOLLOW_UPDATE_DELAY = 100

local WEAPON_TINT_DELAY = 1000
local WEAPON_TINT_MIN_DELAY = 100
local WEAPON_TINT_MAX_DELAY = 5000

local VEHICLE_NEON_DELAY = 1000
local VEHICLE_NEON_MIN_DELAY = 100
local VEHICLE_NEON_MAX_DELAY = 5000

local VEHICLE_HEADLIGHT_DELAY = 1000
local VEHICLE_HEADLIGHT_MIN_DELAY = 100
local VEHICLE_HEADLIGHT_MAX_DELAY = 5000

local PASSENGER_PED_MODEL = Utils.Joaat("a_f_y_topless_01")
local PASSENGER_NPC_UPDATE_DELAY = 500

--========================================================
-- CATEGORIZED OBJECT LIBRARY
--========================================================

local OBJECT_MODELS = {
    { name = "Luxury Chair", hash = Utils.Joaat("apa_mp_h_stn_chairarm_01"), category = "Luxury" },
    { name = "Luxury Dining Chair", hash = Utils.Joaat("apa_mp_h_din_chair_04"), category = "Luxury" },
    { name = "Luxury Phone", hash = Utils.Joaat("apa_mp_h_acc_phone_01"), category = "Luxury" },
    { name = "Champagne Flute", hash = Utils.Joaat("apa_p_apa_champ_flute_s"), category = "Luxury" },
    { name = "Luxury AV Unit", hash = Utils.Joaat("apa_mp_h_str_avunitm_01"), category = "Luxury" },
    { name = "Luxury AV Unit 2", hash = Utils.Joaat("apa_mp_h_str_avunitm_03"), category = "Luxury" },
    { name = "Luxury AV Unit 3", hash = Utils.Joaat("apa_mp_h_str_avunits_01"), category = "Luxury" },
    { name = "Luxury AV Unit 4", hash = Utils.Joaat("apa_mp_h_str_avunits_04"), category = "Luxury" },

    { name = "Dildo", hash = Utils.Joaat("prop_cs_dildo_01"), category = "Adult Props" },
    { name = "Diaphragm", hash = Utils.Joaat("prop_cs_diaphram"), category = "Adult Props" },
    { name = "Cat Tail", hash = Utils.Joaat("prop_cat_tail_01"), category = "Adult Props" },
    { name = "Arcade Penetrator Cabinet", hash = Utils.Joaat("ch_prop_arcade_penetrator_01a"), category = "Adult Props" },
    { name = "Interior Dildo E", hash = Utils.Joaat("v_res_d_dildo_e"), category = "Adult Props" },
    { name = "Interior Dildo F", hash = Utils.Joaat("v_res_d_dildo_f"), category = "Adult Props" },
    { name = "Lubricant Bottle", hash = Utils.Joaat("v_res_d_lube"), category = "Adult Props" },
    { name = "Whips", hash = Utils.Joaat("v_res_d_whips"), category = "Adult Props" },
    { name = "Tissues", hash = Utils.Joaat("v_res_tissues"), category = "Adult Props" },
    { name = "Tissues Variant", hash = Utils.Joaat("v_res_tt_tissues"), category = "Adult Props" },
    { name = "Panties", hash = Utils.Joaat("prop_cs_panties"), category = "Adult Props" },
    { name = "Panties 2", hash = Utils.Joaat("prop_cs_panties_02"), category = "Adult Props" },
    { name = "Panties 3", hash = Utils.Joaat("prop_cs_panties_03"), category = "Adult Props" },

    { name = "Gun Case", hash = Utils.Joaat("ch_prop_ch_guncase_01a"), category = "Weapons & Tactical" },
    { name = "Handcuffs", hash = Utils.Joaat("ba_prop_battle_cuffs"), category = "Weapons & Tactical" },
    { name = "Grenades", hash = Utils.Joaat("bkr_prop_grenades_02"), category = "Weapons & Tactical" },
    { name = "Explosive Prop", hash = Utils.Joaat("ch_prop_ch_explosive_01a"), category = "Weapons & Tactical" },
    { name = "EMP Device", hash = Utils.Joaat("ch_prop_emp_01a"), category = "Weapons & Tactical" },
    { name = "EMP Device 2", hash = Utils.Joaat("ch_prop_emp_01b"), category = "Weapons & Tactical" },
    { name = "Bomb Prop", hash = Utils.Joaat("ch_prop_ch_ld_bomb_01a"), category = "Weapons & Tactical" },
    { name = "Bloody Machete", hash = Utils.Joaat("ch_prop_ch_bloodymachete_01a"), category = "Weapons & Tactical" },
    { name = "Rope Tie", hash = Utils.Joaat("ch_p_ch_rope_tie_01a"), category = "Weapons & Tactical" },

    { name = "Covered Vehicle 1", hash = Utils.Joaat("imp_prop_covered_vehicle_01a"), category = "Vehicles & Parts" },
    { name = "Covered Vehicle 2", hash = Utils.Joaat("imp_prop_covered_vehicle_02a"), category = "Vehicles & Parts" },
    { name = "Covered Vehicle 3", hash = Utils.Joaat("imp_prop_covered_vehicle_03a"), category = "Vehicles & Parts" },
    { name = "Covered Vehicle 4", hash = Utils.Joaat("imp_prop_covered_vehicle_04a"), category = "Vehicles & Parts" },
    { name = "Covered Vehicle 5", hash = Utils.Joaat("imp_prop_covered_vehicle_05a"), category = "Vehicles & Parts" },
    { name = "Covered Vehicle 6", hash = Utils.Joaat("imp_prop_covered_vehicle_06a"), category = "Vehicles & Parts" },
    { name = "Covered Vehicle 7", hash = Utils.Joaat("imp_prop_covered_vehicle_07a"), category = "Vehicles & Parts" },
    { name = "Engine Hoist", hash = Utils.Joaat("imp_prop_engine_hoist_02a"), category = "Vehicles & Parts" },
    { name = "Wheel Bolt", hash = Utils.Joaat("gr_prop_gr_wheel_bolt_01a"), category = "Vehicles & Parts" },
    { name = "Submarine", hash = Utils.Joaat("h4_prop_x17_sub"), category = "Vehicles & Parts" },
    { name = "Rowboat", hash = Utils.Joaat("h4_prop_h4_rowboat_01a"), category = "Vehicles & Parts" },

    { name = "Bar Fridge", hash = Utils.Joaat("ba_prop_battle_bar_fridge_01"), category = "Interiors & Lighting" },
    { name = "Kitchen Fridge", hash = Utils.Joaat("ba_prop_battle_bar_beerfridge_01"), category = "Interiors & Lighting" },
    { name = "Ceiling Light", hash = Utils.Joaat("apa_mp_h_ceiling_light_01"), category = "Interiors & Lighting" },
    { name = "Ceiling Light Day", hash = Utils.Joaat("apa_mp_h_ceiling_light_01_day"), category = "Interiors & Lighting" },
    { name = "Ceiling Light 2", hash = Utils.Joaat("apa_mp_h_ceiling_light_02"), category = "Interiors & Lighting" },
    { name = "Ceiling Light 2 Day", hash = Utils.Joaat("apa_mp_h_ceiling_light_02_day"), category = "Interiors & Lighting" },
    { name = "Candles", hash = Utils.Joaat("apa_mp_h_acc_candles_01"), category = "Interiors & Lighting" },
    { name = "Candles 2", hash = Utils.Joaat("apa_mp_h_acc_candles_02"), category = "Interiors & Lighting" },
    { name = "Candles 4", hash = Utils.Joaat("apa_mp_h_acc_candles_04"), category = "Interiors & Lighting" },
    { name = "Candles 5", hash = Utils.Joaat("apa_mp_h_acc_candles_05"), category = "Interiors & Lighting" },
    { name = "Candles 6", hash = Utils.Joaat("apa_mp_h_acc_candles_06"), category = "Interiors & Lighting" },

    { name = "Fake ID Embosser", hash = Utils.Joaat("bkr_prop_fakeid_embosser"), category = "Gang Props & Money" },
    { name = "Fake ID Laminator", hash = Utils.Joaat("bkr_prop_fakeid_laminator"), category = "Gang Props & Money" },
    { name = "Fake ID Foil Tipper", hash = Utils.Joaat("bkr_prop_fakeid_foiltipper"), category = "Gang Props & Money" },
    { name = "Fake ID Magnifying Glass", hash = Utils.Joaat("bkr_prop_fakeid_magnifyingglass"), category = "Gang Props & Money" },
    { name = "Fake ID Scalpel 1", hash = Utils.Joaat("bkr_prop_fakeid_scalpel_01a"), category = "Gang Props & Money" },
    { name = "Fake ID Scalpel 2", hash = Utils.Joaat("bkr_prop_fakeid_scalpel_02a"), category = "Gang Props & Money" },
    { name = "Fake ID Scalpel 3", hash = Utils.Joaat("bkr_prop_fakeid_scalpel_03a"), category = "Gang Props & Money" },
    { name = "Money Bag", hash = Utils.Joaat("prop_money_bag_01"), category = "Gang Props & Money" },
    { name = "Briefcase", hash = Utils.Joaat("prop_ld_case_01"), category = "Gang Props & Money" },

    { name = "Wooden Chair", hash = Utils.Joaat("prop_chair_01a"), category = "Furniture" },
    { name = "Lawn Chair", hash = Utils.Joaat("prop_skid_chair_02"), category = "Furniture" },
    { name = "Office Chair", hash = Utils.Joaat("prop_off_chair_01"), category = "Furniture" },
    { name = "Wooden Table", hash = Utils.Joaat("prop_table_02"), category = "Furniture" },
    { name = "Round Table", hash = Utils.Joaat("prop_table_03"), category = "Furniture" },
    { name = "Cafe Table", hash = Utils.Joaat("prop_table_04"), category = "Furniture" },
    { name = "Square Table", hash = Utils.Joaat("prop_table_05"), category = "Furniture" },
    { name = "Folding Table", hash = Utils.Joaat("prop_table_06"), category = "Furniture" },
    { name = "Long Table", hash = Utils.Joaat("prop_table_07"), category = "Furniture" },
    { name = "Plastic Table", hash = Utils.Joaat("prop_table_08"), category = "Furniture" },
    { name = "Wooden Crate", hash = Utils.Joaat("prop_box_wood02a_pu"), category = "Furniture" },

    { name = "Barrel", hash = Utils.Joaat("prop_barrel_02a"), category = "Construction" },
    { name = "Traffic Cone", hash = Utils.Joaat("prop_roadcone02a"), category = "Construction" },
    { name = "Construction Tower", hash = Utils.Joaat("ar_prop_ar_cp_tower_01a"), category = "Construction" },
    { name = "Construction Tower 2", hash = Utils.Joaat("ar_prop_ar_cp_tower4x_01a"), category = "Construction" },
    { name = "Construction Tower 3", hash = Utils.Joaat("ar_prop_ar_cp_tower8x_01a"), category = "Construction" },
    { name = "Tube Obstacle", hash = Utils.Joaat("as_prop_as_tube_gap_02"), category = "Construction" },
    { name = "Battle Rig 1", hash = Utils.Joaat("ba_prop_battle_emis_rig_01"), category = "Construction" },
    { name = "Battle Rig 2", hash = Utils.Joaat("ba_prop_battle_emis_rig_02"), category = "Construction" },
    { name = "Battle Rig 3", hash = Utils.Joaat("ba_prop_battle_emis_rig_03"), category = "Construction" },
    { name = "Fertilizer Pallet", hash = Utils.Joaat("bkr_prop_fertiliser_pallet_01a"), category = "Construction" },

    { name = "Beach Ball", hash = Utils.Joaat("prop_beachball_02"), category = "Sports & Leisure" },
    { name = "Beach Umbrella", hash = Utils.Joaat("prop_beach_parasol_01"), category = "Sports & Leisure" },
    { name = "Bike Chock", hash = Utils.Joaat("ba_prop_battle_bikechock"), category = "Sports & Leisure" },

    { name = "Biker Broom", hash = Utils.Joaat("bkr_prop_biker_tool_broom"), category = "Tools" },
    { name = "Jailer Keys", hash = Utils.Joaat("bkr_prop_jailer_keys_01a"), category = "Tools" },

    { name = "Campfire", hash = Utils.Joaat("prop_beach_fire"), category = "Funny & Entertainment" },
    { name = "Barbecue", hash = Utils.Joaat("prop_bbq_4"), category = "Funny & Entertainment" },

    { name = "Mexican Flag", hash = MEXICAN_FLAG_HASH, category = "Miscellaneous" }
}

local PROP_CATEGORIES = {
    "Luxury",
    "Adult Props",
    "Weapons & Tactical",
    "Vehicles & Parts",
    "Interiors & Lighting",
    "Gang Props & Money",
    "Furniture",
    "Construction",
    "Sports & Leisure",
    "Tools",
    "Funny & Entertainment",
    "Miscellaneous"
}

local selectedCategory = "Luxury"
local selectedObject = nil
local objectFeature = nil

--========================================================
-- VEHICLE LIBRARY
--========================================================

local VEHICLE_MODELS = {
    { name = "Adder", hash = Utils.Joaat("adder") },
    { name = "Sultan", hash = Utils.Joaat("sultan") },
    { name = "Elegy RH8", hash = Utils.Joaat("elegy") },
    { name = "Zentorno", hash = Utils.Joaat("zentorno") },
    { name = "Kuruma", hash = Utils.Joaat("kuruma") }
}

--========================================================
-- PROP HELPERS
--========================================================

local function GetObjectsInCategory(category)
    local objects = {}

    for _, object in ipairs(OBJECT_MODELS) do
        if object.category == category then
            table.insert(objects, object)
        end
    end

    return objects
end

local function GetObjectNames(category)
    local names = {}

    for _, object in ipairs(GetObjectsInCategory(category)) do
        table.insert(names, object.name)
    end

    if #names == 0 then
        table.insert(names, "No props in this category")
    end

    return names
end

local function RefreshObjectList()
    local objects = GetObjectsInCategory(selectedCategory)
    selectedObject = objects[1]

    if objectFeature then
        objectFeature:SetList(GetObjectNames(selectedCategory))
        objectFeature:SetListIndex(0)
    end
end

--========================================================
-- NATIVE HASHES
--========================================================

local GET_ENTITY_COORDS = 0x3FEF770D40960D5A
local GET_ENTITY_HEADING = 0xE83D4F9BA2A38914
local SET_ENTITY_HEADING = 0x8E2530AA8ADA980E
local DOES_ENTITY_EXIST = 0x7239B21A38F536BA
local SET_ENTITY_AS_MISSION_ENTITY = 0xAD738C3085FE7E11
local DELETE_ENTITY = 0xAE3CBE5BF394C9C9
local GET_ENTITY_MODEL = 0x9F47B058362C84B5
local GET_ENTITY_SPEED = 0xD5037BA82E12416F
local SET_ENTITY_INVINCIBLE = 0x3882114BDE571AD4


local GET_FIRST_BLIP_INFO_ID = 0x1BEDE233E6CD2A1F
local DOES_BLIP_EXIST = 0xA5E41FD83AD6CEF0
local GET_BLIP_INFO_ID_COORD = 0xFA7C7F0AADF25D09
local SET_ENTITY_COORDS = 0x06843DA7060A026B

local GET_PLAYER_NAME = 0x6D0DE6A7B5DA71F8
local IS_PED_MALE = 0x6D9F5FAA7488BA46
local PLAY_AMBIENT_SPEECH_FROM_POSITION_NATIVE = 0xED640017ED337E45

-- Network control for player-entity operations
local NETWORK_REQUEST_CONTROL_OF_ENTITY = 0xB69317BF5E782347
local NETWORK_HAS_CONTROL_OF_ENTITY = 0x01BF60A500E28887

-- Player stalker clone natives
local CLONE_PED = 0xEF29A16337FACADB
local TASK_FOLLOW_TO_OFFSET_OF_ENTITY = 0x304AE42E357B8C7E
local SET_PED_KEEP_TASK = 0x971D38760FBC02EF
local REQUEST_ANIM_DICT = 0xD3BD40951412FEF6
local HAS_ANIM_DICT_LOADED = 0xD031A9162D01088C
local TASK_PLAY_ANIM = 0xEA47FE3719165B94
local CLEAR_PED_TASKS = 0xE1EF3C1216AFF2CD
local SET_ENTITY_AS_MISSION_ENTITY = 0xAD738C3085FE7E11
local NETWORK_REQUEST_CONTROL_OF_ENTITY = 0xB69317BF5E782347
local NETWORK_HAS_CONTROL_OF_ENTITY = 0x01BF60A500E28887

local ADD_EXPLOSION = 0xE3AD2BDBAEE269AC

--========================================================
-- TROLLING | VISUAL EXPLOSION SETTINGS
--========================================================

local EXPLOSION_LOOP_DELAY = 1000

local EXPLOSION_TYPES = {
    { name = "Grenade",        hash = 0 },
    { name = "Rocket",         hash = 4 },
    { name = "Molotov",        hash = 3 },
    { name = "Tank Shell",     hash = 5 },
    { name = "Railgun",        hash = 36 },
    { name = "Firework",       hash = 38 },
    { name = "Orbital Cannon", hash = 59 }
}

local selectedExplosionType = 1
local activeExplosionPlayers = {}
local SET_VEHICLE_FIXED = 0x115722B1B9C14C1C
local SET_VEHICLE_ON_GROUND = 0x49733E92263139D1

local GET_CURRENT_PED_WEAPON = 0x3A87E44BB9A01D54
local GET_PED_WEAPON_TINT_INDEX = 0x2B9EEDC07BD06B9F
local SET_PED_WEAPON_TINT_INDEX = 0x50969B9B89ED5738

local GET_VEHICLE_PED_IS_IN = 0x9A9112A0FE9A4713
local ATTACH_ENTITY_TO_ENTITY = 0x6B9BBD38AB0796DF

local SET_VEHICLE_NEON_ENABLED = 0x2AA720E4287BF269
local SET_VEHICLE_NEON_COLOUR = 0x8E0A582209A62695
local SET_VEHICLE_MOD_KIT = 0x1F2AA07F00B3217A
local TOGGLE_VEHICLE_MOD = 0x2A1F4F37F95BAD08
local SET_VEHICLE_XENON_LIGHTS_COLOUR_INDEX = 0xE41033B25D003A07

local REQUEST_MODEL = 0x963D27A58DF860AC
local HAS_MODEL_LOADED = 0x98A4EB5D89A0C952
local IS_MODEL_IN_CDIMAGE = 0x35B9E0803292B641
local IS_MODEL_VALID = 0xC0296A2EDF545E92
local IS_MODEL_A_VEHICLE = 0x19AAC8F07BFEC53E
local TASK_WARP_PED_INTO_VEHICLE = 0x9A7D091411C5F684
local IS_VEHICLE_SEAT_FREE = 0x22AC59A870E6A669
local SET_MODEL_AS_NO_LONGER_NEEDED = 0xE532F5D78798DAAB
local CREATE_VEHICLE = 0xAF35D0D2583051B0
local GIVE_WEAPON_TO_PED = 0xBF0FD6E56C964FCB
-- Passenger NPC behavior natives
local SET_BLOCKING_OF_NON_TEMPORARY_EVENTS = 0x9F8AA94D6D97DBF4
local SET_PED_FLEE_ATTRIBUTES = 0x70A2D1137C8ED7C9
local SET_PED_CAN_RAGDOLL = 0xB128377056A54E2A
local SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT = 0xDF993EE5E90ABA25
local SET_PED_CAN_BE_DRAGGED_OUT = 0xC1670E958EEE24E5
local SET_PED_STAY_IN_VEHICLE_WHEN_JACKED = 0xEDF4079F9D54C9A1
local IS_PED_IN_VEHICLE = 0xA3EE4A07279BB9DB

-- GTA V FEED NOTIFICATION NATIVES
local BEGIN_TEXT_COMMAND_THEFEED_POST = 0x202709F4C58A0424
local ADD_TEXT_COMPONENT_SUBSTRING_PLAYER_NAME = 0x6C188BE134E074AA
local END_TEXT_COMMAND_THEFEED_POST_TICKER = 0x2ED7843F8F801023

-- GTA V PHONE NOTIFICATION SOUND
local PLAY_SOUND_FRONTEND = 0x67C540AA08E4A6F5

--========================================================
-- VEHICLE COLOR CYCLE DATA
--========================================================

local VEHICLE_NEON_COLORS = {
    { r = 0, g = 255, b = 0 },
    { r = 255, g = 255, b = 255 },
    { r = 255, g = 0, b = 0 }
}

local VEHICLE_HEADLIGHT_COLORS = { 4, 0, 8 }

local vehicleNeonColorIndex = 1
local vehicleHeadlightColorIndex = 1

-- Neon flash animation state (kept outside the main chunk's local-variable budget).
FF_VEHICLE_NEON_FLASH = {
    enabled = false,
    style = 1,
    speed = 250,
    phase = 0,
    lastVehicle = 0,
    colorIndex = 1
}

-- Side indices are from the supplied GTA native reference:
-- 0 = Left, 1 = Right, 2 = Front, 3 = Back.
-- Each step selects the side(s) to illuminate and a color from the flash-loop palette.
FF_VEHICLE_NEON_SIDE_PATTERNS = {
    [11] = { -- clockwise: front -> right -> back -> left
        { sides = {2}, color = 5 }, { sides = {1}, color = 5 },
        { sides = {3}, color = 5 }, { sides = {0}, color = 5 }
    },
    [12] = { -- counter-clockwise: front -> left -> back -> right
        { sides = {2}, color = 6 }, { sides = {0}, color = 6 },
        { sides = {3}, color = 6 }, { sides = {1}, color = 6 }
    },
    [13] = { -- front-to-back sweep
        { sides = {2}, color = 1 }, { sides = {0, 1}, color = 2 },
        { sides = {3}, color = 1 }, { sides = {0, 1}, color = 2 }
    },
    [14] = { -- left/right alternating
        { sides = {0}, color = 7 }, { sides = {1}, color = 8 }
    },
    [15] = { -- front/rear alternating
        { sides = {2}, color = 5 }, { sides = {3}, color = 6 }
    },
    [16] = { -- opposite sides cross-flash
        { sides = {0, 1}, color = 1 }, { sides = {2, 3}, color = 2 }
    },
    [17] = { -- teal/gold signature circle
        { sides = {2}, color = 7 }, { sides = {1}, color = 8 },
        { sides = {3}, color = 7 }, { sides = {0}, color = 8 }
    },
    [18] = { -- rainbow circle
        { sides = {2}, color = 5 }, { sides = {1}, color = 6 },
        { sides = {3}, color = 7 }, { sides = {0}, color = 10 }
    },
    [19] = { -- four-side emergency sweep
        { sides = {2}, color = 1 }, { sides = {1}, color = 2 },
        { sides = {3}, color = 1 }, { sides = {0}, color = 2 },
        { sides = {0, 1, 2, 3}, color = 3 }
    },
    [20] = { -- alternating double-side party pulse
        { sides = {2, 3}, color = 9 }, { sides = {}, color = 9 },
        { sides = {0, 1}, color = 10 }, { sides = {}, color = 10 }
    }
}

--========================================================
-- OBJECT TRACKING
--========================================================

local spawnedObjects = {}
local spawnedFlagObjects = {}
local followTargets = {}
local vehicleFlagTargets = {}
local spawnedPassengerNPCs = {}
local activeStalkerClones = {}
local STALKER_CLONE_UPDATE_DELAY = 750
local STALKER_CLONE_FOLLOW_SPEED = 3.0
local STALKER_CLONE_FOLLOW_DISTANCE = 1.25
local STALKER_CLONE_COUNT = 1
local STALKER_CLONE_MIN_COUNT = 1
local STALKER_CLONE_MAX_COUNT = 10
local STALKER_CLONE_ANIMATIONS = {
    { label = "Nightclub Dance A", dict = "anim@amb@nightclub@mini@dance@dance_solo@male@var_a@", name = "high_center" },
    { label = "Nightclub Dance B", dict = "anim@amb@nightclub@mini@dance@dance_solo@male@var_b@", name = "high_center" },
    { label = "Nightclub Dance C", dict = "anim@amb@nightclub@mini@dance@dance_solo@female@var_a@", name = "high_center" },
    { label = "Nightclub Dance D", dict = "anim@amb@nightclub@mini@dance@dance_solo@female@var_b@", name = "high_center" },
    { label = "Shuffle Dance", dict = "anim@amb@nightclub@mini@dance@dance_solo@shuffle@", name = "high_center" },
    { label = "Slow Dance", dict = "anim@amb@nightclub@mini@dance@dance_solo@male@var_b@", name = "low_center" },
    { label = "Silly Dance", dict = "special_ped@mountain_dancer@monologue_3@monologue_3a", name = "mnt_dnc_buttwag" },
    { label = "Clown Dance A", dict = "move_clown@p_m_zero_idles@", name = "fidget_short_dance" },
    { label = "Clown Dance B", dict = "move_clown@p_m_two_idles@", name = "fidget_short_dance" },
    { label = "Monkey Dance A", dict = "anim@amb@nightclub@mini@dance@dance_solo@techno_monkey@", name = "high_center" },
    { label = "Monkey Dance B", dict = "anim@amb@nightclub@mini@dance@dance_solo@techno_monkey@", name = "high_center_down" },
    { label = "Monkey Dance C", dict = "anim@amb@nightclub@mini@dance@dance_solo@techno_monkey@", name = "med_center_down" },
    { label = "Party / Clubbing", scenario = "WORLD_HUMAN_PARTYING" },
    { label = "Drinking", scenario = "WORLD_HUMAN_DRINKING" },
    { label = "Smoking", scenario = "WORLD_HUMAN_SMOKING" },
    { label = "Sit on Floor", scenario = "WORLD_HUMAN_SIT_GROUND" },
    { label = "Sit on Floor (Cross Legs)", scenario = "WORLD_HUMAN_SIT_GROUND_CROSS_LEGS" },

    -- Full-body ambient scenarios. These take over the ped's task until another
    -- animation is selected or the animation toggle is disabled.
    { label = "Coffee Break", scenario = "WORLD_HUMAN_AA_COFFEE" },
    { label = "Using Binoculars", scenario = "WORLD_HUMAN_BINOCULARS" },
    { label = "Freeway Bum", scenario = "WORLD_HUMAN_BUM_FREEWAY" },
    { label = "Slumped Over", scenario = "WORLD_HUMAN_BUM_SLUMPED" },
    { label = "Standing Around", scenario = "WORLD_HUMAN_BUM_STANDING" },
    { label = "Washing Up", scenario = "WORLD_HUMAN_BUM_WASH" },
    { label = "Valet Attendant", scenario = "WORLD_HUMAN_CAR_PARK_ATTENDANT" },
    { label = "Cheering", scenario = "WORLD_HUMAN_CHEERING" },
    { label = "Clipboard Worker", scenario = "WORLD_HUMAN_CLIPBOARD" },
    { label = "Construction Drilling", scenario = "WORLD_HUMAN_CONST_DRILL" },
    { label = "Cop Idle", scenario = "WORLD_HUMAN_COP_IDLES" },
    { label = "Drug Dealer", scenario = "WORLD_HUMAN_DRUG_DEALER" },
    { label = "Leaf Blowing", scenario = "WORLD_HUMAN_GARDENER_LEAF_BLOWER" },
    { label = "Gardening", scenario = "WORLD_HUMAN_GARDENER_PLANT" },
    { label = "Golf Swing", scenario = "WORLD_HUMAN_GOLF_PLAYER" },
    { label = "Guard Patrol", scenario = "WORLD_HUMAN_GUARD_PATROL" },
    { label = "Guard Standing", scenario = "WORLD_HUMAN_GUARD_STAND" },
    { label = "Hammering", scenario = "WORLD_HUMAN_HAMMERING" },
    { label = "Street Hangout", scenario = "WORLD_HUMAN_HANG_OUT_STREET" },
    { label = "Hiking", scenario = "WORLD_HUMAN_HIKER" },
    { label = "Human Statue", scenario = "WORLD_HUMAN_HUMAN_STATUE" },
    { label = "Janitor Cleaning", scenario = "WORLD_HUMAN_JANITOR" },
    { label = "Jogging in Place", scenario = "WORLD_HUMAN_JOG_STANDING" },
    { label = "Leaning", scenario = "WORLD_HUMAN_LEANING" },
    { label = "Maid Cleaning", scenario = "WORLD_HUMAN_MAID_CLEAN" },
    { label = "Muscle Flexing", scenario = "WORLD_HUMAN_MUSCLE_FLEX" },
    { label = "Lifting Weights", scenario = "WORLD_HUMAN_MUSCLE_FREE_WEIGHTS" },
    { label = "Street Musician", scenario = "WORLD_HUMAN_MUSICIAN" },
    { label = "Paparazzi", scenario = "WORLD_HUMAN_PAPARAZZI" },
    { label = "Picnic", scenario = "WORLD_HUMAN_PICNIC" },
    { label = "Push-Ups", scenario = "WORLD_HUMAN_PUSH_UPS" },
    { label = "Sitting on Ledge", scenario = "WORLD_HUMAN_SEAT_LEDGE" },
    { label = "Sitting on Steps", scenario = "WORLD_HUMAN_SEAT_STEPS" },
    { label = "Sitting Against Wall", scenario = "WORLD_HUMAN_SEAT_WALL" },
    { label = "Sit-Ups", scenario = "WORLD_HUMAN_SIT_UPS" },
    { label = "Fishing", scenario = "WORLD_HUMAN_STAND_FISHING" },
    { label = "Totally Wasted", scenario = "WORLD_HUMAN_STUPOR" },
    { label = "Sunbathing", scenario = "WORLD_HUMAN_SUNBATHE" },
    { label = "Superhero Pose", scenario = "WORLD_HUMAN_SUPERHERO" },
    { label = "Tourist with Map", scenario = "WORLD_HUMAN_TOURIST_MAP" },
    { label = "Tourist Taking Photos", scenario = "WORLD_HUMAN_TOURIST_MOBILE" },
    { label = "Vehicle Mechanic", scenario = "WORLD_HUMAN_VEHICLE_MECHANIC" },
    { label = "Welding", scenario = "WORLD_HUMAN_WELDING" },
    { label = "Window Shopping", scenario = "WORLD_HUMAN_WINDOW_SHOP_BROWSE" },
    { label = "Yoga", scenario = "WORLD_HUMAN_YOGA" },

    -- Extra goofy celebration emotes (vanilla GTA V animation dictionaries).
    { label = "Chicken Taunt", dict = "anim@mp_player_intcelebrationmale@chicken_taunt", name = "chicken_taunt" },
    { label = "Full Freakout", dict = "anim@mp_player_intcelebrationmale@freakout", name = "freakout" },
    { label = "Mind Blown", dict = "anim@mp_player_intcelebrationmale@mind_blown", name = "mind_blown" },
    { label = "Picking Nose", dict = "anim@mp_player_intcelebrationmale@nose_pick", name = "nose_pick" },
    { label = "No Way!", dict = "anim@mp_player_intcelebrationmale@no_way", name = "no_way" },
    { label = "Oh Snap", dict = "anim@mp_player_intcelebrationmale@oh_snap", name = "oh_snap" },
    { label = "Slow Clap", dict = "anim@mp_player_intcelebrationmale@slow_clap", name = "slow_clap" },
    { label = "Stinker", dict = "anim@mp_player_intcelebrationmale@stinker", name = "stinker" },
    { label = "Suck It Taunt", dict = "anim@mp_player_intcelebrationmale@suck_it", name = "suck_it" },
    { label = "Jazz Hands", dict = "anim@mp_player_intcelebrationmale@jazz_hands", name = "jazz_hands" },
    { label = "Air Guitar", dict = "anim@mp_player_intcelebrationmale@air_guitar", name = "air_guitar" },
    { label = "Air Drums", dict = "anim@mp_player_intcelebrationmale@air_drums", name = "air_drums" },
    { label = "Cry Baby", dict = "anim@mp_player_intcelebrationmale@cry_baby", name = "cry_baby" },
    { label = "Finger Wag", dict = "anim@mp_player_intcelebrationmale@finger", name = "finger" },
    { label = "Raining Cash", dict = "anim@mp_player_intcelebrationmale@raining_cash", name = "raining_cash" },
    { label = "Shush", dict = "anim@mp_player_intcelebrationmale@shush", name = "shush" },
    { label = "Shadow Boxing", dict = "anim@mp_player_intcelebrationmale@shadow_boxing", name = "shadow_boxing" },
    { label = "Fake Salute", dict = "anim@mp_player_intcelebrationmale@salute", name = "salute" },
    { label = "Finger Kiss", dict = "anim@mp_player_intcelebrationmale@finger_kiss", name = "finger_kiss" },
    { label = "Rock On", dict = "anim@mp_player_intcelebrationmale@rock", name = "rock" }
}
local STALKER_CLONE_ANIMATION_INDEX = 1
local stalkerCloneSettings = {}
stalkerCloneSettings.taskStandStillHash = 0x919BE13EED931959
stalkerCloneSettings.taskStartScenarioHash = 0x142A02425FF02BD9
stalkerCloneSettings.hasBeenDamagedByEntityHash = 0xC86D67D52A707CF8
stalkerCloneSettings.clearLastDamageEntityHash = 0xA72CD9CA74A5ECBA
stalkerCloneSettings.taskCombatPedHash = 0xF166E48407BAC484
stalkerCloneSettings.setPedAsEnemyHash = 0x02A0C9720B854BFA
stalkerCloneSettings.setPedCombatAbilityHash = 0xC7622C0D36B2FDA8
stalkerCloneSettings.setPedCombatRangeHash = 0x3C606747B23E497B
stalkerCloneSettings.isPedInCombatHash = 0x4859F1FC66A6278E
-- Attack-intent checks: detect aimed gunfire and melee targeting even when clone God Mode is enabled.
stalkerCloneSettings.isPlayerFreeAimingAtEntityHash = 0x3C06B5C839B38F7B
stalkerCloneSettings.isPlayerTargettingEntityHash = 0x7912F7FC4F6264B6
stalkerCloneSettings.isPedShootingHash = 0x34616828CD07F1A1
stalkerCloneSettings.isPedInMeleeCombatHash = 0x4E209B2C1EAD5159
stalkerCloneSettings.isPedPerformingMeleeActionHash = 0xDCCA191DF9980FD7
-- Animated vehicle license plate settings and native.
stalkerCloneSettings.vehiclePlate = {
    setPlateTextHash = 0x95A88F0B409CDA47,
    textFeatureHash = Utils.Joaat("FFVehiclePlateText"),
    applyFeatureHash = Utils.Joaat("FFApplyVehiclePlateText"),
    animationFeatureHash = Utils.Joaat("FFAnimatedVehiclePlate"),
    speedFeatureHash = Utils.Joaat("FFVehiclePlateScrollSpeed"),
    styleFeatureHash = Utils.Joaat("FFVehiclePlateAnimationStyle"),
    plateStyleCycleToggleHash = Utils.Joaat("FFBennysPlateStyleCycle"),
    plateStyleCycleSpeedHash = Utils.Joaat("FFBennysPlateCycleSpeed"),
    setPlateStyleHash = 0x9088EB5A43FFB0A1,
    getPlateStyleCountHash = 0x4C4D6B2644F458CB,
    plateStyleCycleIndex = 0,
    plateStyleCycleDelay = 1500,
    plateStyleCycleLastVehicle = 0,
    desiredText = "JIGGY GANG",
    scrollIndex = 1,
    scrollDirection = 1,
    revealCount = 0,
    blinkVisible = true,
    flickerStep = 0,
    animationStyle = 1,
    scrollDelay = 350,
    lastVehicle = 0
}

local passengerNPCGodModeEnabled = false
local passengerNPCBehaviorEnabled = false
local passengerNPCSeatData = {}

local function TrackObject(object)
    if object and object ~= 0 then
        table.insert(spawnedObjects, object)
        return true
    end

    return false
end

--========================================================
-- LOCAL PLAYER POSITION
--========================================================

local function GetPlayerPosition()
    local ped = GTA.GetLocalPed()

    if not ped then
        return nil
    end

    local handle = GTA.PointerToHandle(ped)
    local x, y, z = Natives.InvokeV3(GET_ENTITY_COORDS, handle, false)

    return handle, x, y, z
end

local function GetPlayerHeading()
    local ped = GTA.GetLocalPed()

    if not ped then
        return nil
    end

    return Natives.InvokeFloat(GET_ENTITY_HEADING, GTA.PointerToHandle(ped))
end

--========================================================
-- PLAYER-SPECIFIC POSITION
--========================================================

local function GetTargetPlayerPosition(playerId)
    if playerId == nil then
        Logger.LogError("No target player selected")
        return nil
    end

    local ped = Players.GetCPed(playerId)

    if not ped then
        return nil
    end

    local success, position = pcall(function()
        return ped.Position
    end)

    if not success or not position then
        return nil
    end

    local x = position.x
    local y = position.y
    local z = position.z

    if x == nil or y == nil or z == nil then
        return nil
    end

    local heading = 0.0

    local headingSuccess, targetHeading = pcall(function()
        local handle = GTA.PointerToHandle(ped)

        if handle and handle ~= 0 then
            return Natives.InvokeFloat(GET_ENTITY_HEADING, handle)
        end

        return 0.0
    end)

    if headingSuccess and targetHeading ~= nil then
        heading = targetHeading
    end

    return ped, x, y, z, heading
end

--========================================================
-- OBJECT DELETION HELPER
--========================================================


--========================================================
-- OBJECT DELETION HELPER
--========================================================

local function DeleteTrackedObject(object)
    if not object or object == 0 then
        return false
    end

    if not Natives.InvokeBool(DOES_ENTITY_EXIST, object) then
        return true
    end

    Natives.InvokeVoid(SET_ENTITY_AS_MISSION_ENTITY, object, true, true)

    local ptr = Memory.AllocInt()

    if not ptr or ptr == 0 then
        return false
    end

    local success = pcall(function()
        Memory.WriteInt(ptr, object)
        Natives.InvokeVoid(DELETE_ENTITY, ptr)
    end)

    Memory.Free(ptr)

    return success and not Natives.InvokeBool(DOES_ENTITY_EXIST, object)
end


--========================================================
-- TROLLING | PASSENGER NPC MANAGEMENT
--========================================================

local function RemovePassengerNPCFromTracking(handle)
    for i = #spawnedPassengerNPCs, 1, -1 do
        if spawnedPassengerNPCs[i] == handle then
            table.remove(spawnedPassengerNPCs, i)
            passengerNPCSeatData[handle] = nil
            return true
        end
    end

    return false
end

local function ApplyPassengerNPCBehavior(npc, enabled)
    if not npc or npc == 0 then
        return false
    end

    if not Natives.InvokeBool(DOES_ENTITY_EXIST, npc) then
        return false
    end

    local success, err = pcall(function()
        Natives.InvokeVoid(SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, npc, enabled)
        Natives.InvokeVoid(SET_PED_FLEE_ATTRIBUTES, npc, 0, enabled and 0 or 1)
        Natives.InvokeVoid(SET_PED_CAN_RAGDOLL, npc, not enabled)
        Natives.InvokeVoid(SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, npc, not enabled)
        Natives.InvokeVoid(SET_PED_CAN_BE_DRAGGED_OUT, npc, not enabled)
        Natives.InvokeVoid(SET_PED_STAY_IN_VEHICLE_WHEN_JACKED, npc, enabled)
    end)

    if not success then
        Logger.LogError("[FAKEST FLEX] Passenger behavior error: " .. tostring(err))
        return false
    end

    return true
end

local function SetPassengerNPCBehavior(enabled)
    passengerNPCBehaviorEnabled = enabled

    local updated = 0
    local remaining = {}

    for _, npc in ipairs(spawnedPassengerNPCs) do
        local success, exists = pcall(function()
            return Natives.InvokeBool(DOES_ENTITY_EXIST, npc)
        end)

        if success and exists then
            if ApplyPassengerNPCBehavior(npc, enabled) then
                updated = updated + 1
            end

            table.insert(remaining, npc)
        else
            passengerNPCSeatData[npc] = nil
        end
    end

    spawnedPassengerNPCs = remaining

    Logger.LogInfo(
        "[FAKEST FLEX] Passenger NPC behavior " ..
        (enabled and "enabled" or "disabled") ..
        " | NPCs updated: " .. tostring(updated)
    )
end

local function SetPassengerNPCGodMode(enabled)
    passengerNPCGodModeEnabled = enabled

    local updated = 0
    local remaining = {}

    for _, npc in ipairs(spawnedPassengerNPCs) do
        local success, exists = pcall(function()
            return Natives.InvokeBool(DOES_ENTITY_EXIST, npc)
        end)

        if success and exists then
            local applySuccess = pcall(function()
                Natives.InvokeVoid(SET_ENTITY_INVINCIBLE, npc, enabled)
            end)

            if applySuccess then
                updated = updated + 1
            end

            table.insert(remaining, npc)
        else
            passengerNPCSeatData[npc] = nil
        end
    end

    spawnedPassengerNPCs = remaining

    Logger.LogInfo(
        "[FAKEST FLEX] Passenger NPC God Mode " ..
        (enabled and "enabled" or "disabled") ..
        " | NPCs updated: " .. tostring(updated)
    )
end

local function ClearPassengerNPCs()
    local deleted = 0
    local failed = 0
    local remaining = {}

    for _, npc in ipairs(spawnedPassengerNPCs) do
        if DeleteTrackedObject(npc) then
            deleted = deleted + 1
            passengerNPCSeatData[npc] = nil
        else
            failed = failed + 1
            table.insert(remaining, npc)
        end
    end

    spawnedPassengerNPCs = remaining

    Logger.LogInfo(
        "[FAKEST FLEX] Passenger NPCs deleted: " ..
        tostring(deleted)
    )

    if failed > 0 then
        Logger.LogError(
            "[FAKEST FLEX] Passenger NPCs that could not be deleted: " ..
            tostring(failed)
        )
    end
end

local function SpawnPassengerNPCForPlayer(playerId)
    if playerId == nil then
        Logger.LogError("No target player selected")
        return
    end

    local success, err = pcall(function()
        local targetPed = Players.GetCPed(playerId)

        if not targetPed then
            Logger.LogError("Unable to find selected player's ped")
            return
        end

        local targetHandle = GTA.PointerToHandle(targetPed)

        if not targetHandle or targetHandle == 0 then
            Logger.LogError("Unable to get selected player's ped handle")
            return
        end

        local vehicle = Natives.InvokeInt(
            GET_VEHICLE_PED_IS_IN,
            targetHandle,
            false
        )

        if not vehicle or vehicle == 0 then
            Logger.LogError("Selected player is not inside a vehicle")
            return
        end

        if not Natives.InvokeBool(DOES_ENTITY_EXIST, vehicle) then
            Logger.LogError("Selected player's vehicle does not exist")
            return
        end

        local availableSeat = nil

        for seat = 0, 7 do
            if Natives.InvokeBool(
                IS_VEHICLE_SEAT_FREE,
                vehicle,
                seat,
                false
            ) then
                availableSeat = seat
                break
            end
        end

        if availableSeat == nil then
            Logger.LogError("No available passenger seats in that vehicle")
            return
        end

        local x, y, z = Natives.InvokeV3(GET_ENTITY_COORDS, vehicle, false)
        local heading = Natives.InvokeFloat(GET_ENTITY_HEADING, vehicle) or 0.0

        if x == nil or y == nil or z == nil then
            Logger.LogError("Unable to get vehicle coordinates")
            return
        end

        Natives.InvokeVoid(REQUEST_MODEL, PASSENGER_PED_MODEL)

        local loaded = false

        for attempt = 1, 100 do
            if Natives.InvokeBool(HAS_MODEL_LOADED, PASSENGER_PED_MODEL) then
                loaded = true
                break
            end

            Script.Yield(50)
        end

        if not loaded then
            Logger.LogError("Passenger NPC model failed to load")
            return
        end

        local npc = GTA.CreatePed(
            PASSENGER_PED_MODEL,
            4,
            x,
            y,
            z,
            heading,
            true,
            false
        )

        if not npc or npc == 0 then
            Natives.InvokeVoid(SET_MODEL_AS_NO_LONGER_NEEDED, PASSENGER_PED_MODEL)
            Logger.LogError("Failed to create passenger NPC")
            return
        end

        Natives.InvokeVoid(
            TASK_WARP_PED_INTO_VEHICLE,
            npc,
            vehicle,
            availableSeat
        )

        Natives.InvokeVoid(SET_MODEL_AS_NO_LONGER_NEEDED, PASSENGER_PED_MODEL)

        table.insert(spawnedPassengerNPCs, npc)

        passengerNPCSeatData[npc] = {
            vehicle = vehicle,
            seat = availableSeat
        }

        if passengerNPCGodModeEnabled then
            Natives.InvokeVoid(SET_ENTITY_INVINCIBLE, npc, true)
        end

        if passengerNPCBehaviorEnabled then
            ApplyPassengerNPCBehavior(npc, true)
        end

        local playerName = Players.GetName(playerId)

        Logger.LogInfo(
            "[FAKEST FLEX] Passenger NPC spawned for " ..
            tostring(playerName) ..
            " in seat " ..
            tostring(availableSeat)
        )
    end)

    if not success then
        Logger.LogError(
            "[FAKEST FLEX] Passenger NPC error: " .. tostring(err)
        )
    end
end

--========================================================
-- PASSENGER NPC SEAT ENFORCEMENT LOOP
--========================================================

Script.RegisterLooped(function()
    if passengerNPCBehaviorEnabled then
        local remaining = {}

        for _, npc in ipairs(spawnedPassengerNPCs) do
            local success, exists = pcall(function()
                return Natives.InvokeBool(DOES_ENTITY_EXIST, npc)
            end)

            if success and exists then
                table.insert(remaining, npc)

                local seatData = passengerNPCSeatData[npc]

                if seatData then
                    local vehicle = seatData.vehicle
                    local seat = seatData.seat

                    local vehicleSuccess, vehicleExists = pcall(function()
                        return Natives.InvokeBool(DOES_ENTITY_EXIST, vehicle)
                    end)

                    if vehicleSuccess and vehicleExists then
                        local checkSuccess, isInside = pcall(function()
                            return Natives.InvokeBool(
                                IS_PED_IN_VEHICLE,
                                npc,
                                vehicle,
                                false
                            )
                        end)

                        if checkSuccess and not isInside then
                            local seatFree = false

                            local seatSuccess, result = pcall(function()
                                return Natives.InvokeBool(
                                    IS_VEHICLE_SEAT_FREE,
                                    vehicle,
                                    seat,
                                    false
                                )
                            end)

                            seatFree = seatSuccess and result == true

                            if seatFree then
                                pcall(function()
                                    Natives.InvokeVoid(
                                        TASK_WARP_PED_INTO_VEHICLE,
                                        npc,
                                        vehicle,
                                        seat
                                    )

                                    ApplyPassengerNPCBehavior(npc, true)
                                end)
                            end
                        end
                    else
                        passengerNPCSeatData[npc] = nil
                    end
                end
            else
                passengerNPCSeatData[npc] = nil
            end
        end

        spawnedPassengerNPCs = remaining
    end

    Script.Yield(PASSENGER_NPC_UPDATE_DELAY)
end)

--========================================================
-- CLEAR SPAWNED OBJECTS
--========================================================

local function ClearSpawnedObjects()
    local deleted = 0
    local failed = 0
    local remaining = {}

    for _, target in pairs(followTargets) do
        target.active = false
    end

    followTargets = {}
    vehicleFlagTargets = {}

    for _, object in ipairs(spawnedObjects) do
        if object and object ~= 0 then
            if DeleteTrackedObject(object) then
                deleted = deleted + 1
            else
                failed = failed + 1
                table.insert(remaining, object)
            end
        end
    end

    spawnedObjects = remaining
    spawnedFlagObjects = {}

    Logger.LogInfo("Objects deleted: " .. deleted)
    Logger.LogInfo("Objects remaining: " .. failed)
end

--========================================================
-- SPAWN OBJECT
--========================================================

local function SpawnObject(hash, x, y, z, heading)
    local object = GTA.CreateObject(hash, x, y, z, false, true)

    if object and object ~= 0 then
        if heading then
            Natives.InvokeVoid(SET_ENTITY_HEADING, object, heading)
        end

        TrackObject(object)
        return object
    end

    return nil
end

--========================================================
-- FLAG OBJECT TRACKING / CLEAR FLAGS
--========================================================

local function SpawnFlagObject(hash, x, y, z, heading)
    local object = SpawnObject(hash, x, y, z, heading)

    if object then
        table.insert(spawnedFlagObjects, object)
    end

    return object
end

local function RemoveFlagFromObjectTracking(object)
    for index = #spawnedObjects, 1, -1 do
        if spawnedObjects[index] == object then
            table.remove(spawnedObjects, index)
        end
    end

    for index = #spawnedFlagObjects, 1, -1 do
        if spawnedFlagObjects[index] == object then
            table.remove(spawnedFlagObjects, index)
        end
    end
end

local function ClearFlags()
    local deleted = 0
    local failed = 0
    local remaining = {}

    for _, target in pairs(followTargets) do
        target.active = false
    end

    followTargets = {}
    vehicleFlagTargets = {}

    for index = #spawnedFlagObjects, 1, -1 do
        local object = spawnedFlagObjects[index]

        if object and object ~= 0 then
            if DeleteTrackedObject(object) then
                deleted = deleted + 1
                RemoveFlagFromObjectTracking(object)
            else
                failed = failed + 1
                table.insert(remaining, object)
            end
        end
    end

    spawnedFlagObjects = remaining

    Logger.LogInfo("Flags cleared: " .. tostring(deleted) .. " | failed: " .. tostring(failed))
end

--========================================================
-- VEHICLE TAIL-LIGHT FLAG HELPERS
--========================================================

local function RemovePlayerVehicleFlags(playerId)
    local flags = vehicleFlagTargets[playerId]

    if not flags then
        return
    end

    for _, object in ipairs(flags) do
        local deleted = DeleteTrackedObject(object)

        if deleted then
            RemoveFlagFromObjectTracking(object)
        end
    end

    vehicleFlagTargets[playerId] = nil
end

local function AttachFlagsToPlayerVehicle(playerId, flagHash)
    if playerId == nil then
        Logger.LogError("No target player selected")
        return false
    end

    local ped = Players.GetCPed(playerId)

    if not ped then
        Logger.LogError("Unable to find selected player's ped")
        return false
    end

    local pedHandle = GTA.PointerToHandle(ped)

    if not pedHandle or pedHandle == 0 then
        Logger.LogError("Unable to get selected player's ped handle")
        return false
    end

    local vehicle = Natives.InvokeInt(GET_VEHICLE_PED_IS_IN, pedHandle, false)

    if not vehicle or vehicle == 0 then
        Logger.LogError("Selected player is not inside a vehicle")
        return false
    end

    if not Natives.InvokeBool(DOES_ENTITY_EXIST, vehicle) then
        Logger.LogError("Selected player's vehicle does not exist")
        return false
    end

    RemovePlayerVehicleFlags(playerId)

    local x, y, z = Natives.InvokeV3(GET_ENTITY_COORDS, vehicle, false)

    if x == nil or y == nil or z == nil then
        Logger.LogError("Unable to get vehicle coordinates")
        return false
    end

    local offsets = {
        { x = -0.75, y = -2.0, z = 0.65 },
        { x = 0.75, y = -2.0, z = 0.65 }
    }

    local attachedFlags = {}

    for _, offset in ipairs(offsets) do
        local object = SpawnFlagObject(flagHash, x, y, z, 0.0)

        if not object then
            Logger.LogError("Unable to create vehicle flag")

            for _, spawned in ipairs(attachedFlags) do
                DeleteTrackedObject(spawned)
                RemoveFlagFromObjectTracking(spawned)
            end

            return false
        end

        local success, err = pcall(function()
            Natives.InvokeVoid(
                ATTACH_ENTITY_TO_ENTITY,
                object,
                vehicle,
                0,
                offset.x,
                offset.y,
                offset.z,
                0.0,
                0.0,
                180.0,
                false,
                false,
                true,
                false,
                2,
                true
            )
        end)

        if not success then
            Logger.LogError("Unable to attach vehicle flag: " .. tostring(err))

            DeleteTrackedObject(object)
            RemoveFlagFromObjectTracking(object)

            for _, spawned in ipairs(attachedFlags) do
                DeleteTrackedObject(spawned)
                RemoveFlagFromObjectTracking(spawned)
            end

            return false
        end

        table.insert(attachedFlags, object)
    end

    vehicleFlagTargets[playerId] = attachedFlags

    Logger.LogInfo(
        "Attached 2 selected flags to " ..
        tostring(Players.GetName(playerId)) ..
        "'s vehicle tail lights"
    )

    return true
end

--========================================================
-- FLAG FOLLOW FORMATION
--========================================================

local function GetFlagFormationPositions(x, y, z, heading)
    local radians = math.rad(heading)

    local forwardX = -math.sin(radians)
    local forwardY = math.cos(radians)
    local rightX = math.cos(radians)
    local rightY = math.sin(radians)

    return {
        { x = x + forwardX * FLAG_DISTANCE, y = y + forwardY * FLAG_DISTANCE, z = z + 0.5, h = heading },
        { x = x - forwardX * FLAG_DISTANCE, y = y - forwardY * FLAG_DISTANCE, z = z + 0.5, h = heading + 180.0 },
        { x = x - rightX * FLAG_DISTANCE, y = y - rightY * FLAG_DISTANCE, z = z + 0.5, h = heading - 90.0 },
        { x = x + rightX * FLAG_DISTANCE, y = y + rightY * FLAG_DISTANCE, z = z + 0.5, h = heading + 90.0 }
    }
end

--========================================================
-- CLEAR ONE PLAYER'S FOLLOWING FLAGS
--========================================================

local function ClearPlayerFlagFollow(playerId)
    local target = followTargets[playerId]

    if not target then
        return
    end

    target.active = false

    for _, object in ipairs(target.handles) do
        DeleteTrackedObject(object)

        RemoveFlagFromObjectTracking(object)
    end

    followTargets[playerId] = nil
end

--========================================================
-- STOP PLAYER FLAG FOLLOWING
--========================================================

local function StopPlayerFlagFollow(playerId)
    if not followTargets[playerId] then
        Logger.LogInfo("No active flag follow session for this player")
        return
    end

    ClearPlayerFlagFollow(playerId)

    Logger.LogInfo("Stopped flag following for " .. tostring(Players.GetName(playerId)))
end

--========================================================
-- SPAWN FOLLOWING FLAGS
--========================================================

local function SpawnFollowingFlags(playerId, flagHash)
    local ped, x, y, z, heading = GetTargetPlayerPosition(playerId)

    if not ped then
        Logger.LogError("Unable to get target player's position")
        return false
    end

    ClearPlayerFlagFollow(playerId)

    local positions = GetFlagFormationPositions(x, y, z, heading)
    local handles = {}

    for _, position in ipairs(positions) do
        local object = SpawnFlagObject(flagHash, position.x, position.y, position.z, position.h)

        if object then
            table.insert(handles, object)
        else
            for _, spawned in ipairs(handles) do
                DeleteTrackedObject(spawned)

                RemoveFlagFromObjectTracking(spawned)
            end

            Logger.LogError("Flag formation failed. Partial flags cleaned up.")
            return false
        end
    end

    followTargets[playerId] = {
        handles = handles,
        hash = flagHash,
        active = true
    }

    Logger.LogInfo(
        "Selected-flag following enabled for " ..
        tostring(Players.GetName(playerId)) ..
        " (4/4 flags; hash: " .. tostring(flagHash) .. ")"
    )

    return true
end

--========================================================
-- UPDATE FOLLOWING FLAGS
--========================================================

local function UpdateFollowingFlags(playerId, target)
    local ped, x, y, z, heading = GetTargetPlayerPosition(playerId)

    if not ped then
        return false
    end

    local positions = GetFlagFormationPositions(x, y, z, heading)

    if #target.handles ~= 4 then
        return false
    end

    for index, object in ipairs(target.handles) do
        local position = positions[index]

        if not position then
            return false
        end

        if not Natives.InvokeBool(DOES_ENTITY_EXIST, object) then
            return false
        end

        Natives.InvokeVoid(
            SET_ENTITY_COORDS,
            object,
            position.x,
            position.y,
            position.z,
            false,
            false,
            false,
            false
        )

        Natives.InvokeVoid(SET_ENTITY_HEADING, object, position.h)
    end

    return true
end

--========================================================
-- MEXICAN FLAG FORMATION HELPER
--========================================================

local function SpawnSelectedFlagsAtPosition(hash, x, y, z, heading)
    local positions = GetFlagFormationPositions(x, y, z, heading)
    local spawned = 0

    for _, position in ipairs(positions) do
        if SpawnFlagObject(hash, position.x, position.y, position.z, position.h) then
            spawned = spawned + 1
        end
    end

    return spawned
end

--========================================================
-- LOCAL PLAYER MEXICAN FLAG FORMATION
--========================================================

local function SpawnSelectedFlags()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    local heading = GetPlayerHeading() or 0.0

    local spawned = SpawnSelectedFlagsAtPosition(selectedSpawnFlagHash, x, y, z, heading)

    Logger.LogInfo("Selected flags spawned around you: " .. spawned .. "/4")
end

--========================================================
-- TARGET PLAYER MEXICAN FLAG FORMATION
--========================================================

local function SpawnSelectedFlagsForPlayer(playerId)
    local ped, x, y, z, heading = GetTargetPlayerPosition(playerId)

    if not ped then
        Logger.LogError("Unable to get selected player's position")
        return
    end

    local spawned = SpawnSelectedFlagsAtPosition(selectedSpawnFlagHash, x, y, z, heading)
    local playerName = Players.GetName(playerId)

    Logger.LogInfo(
        "Selected flags spawned at " ..
        tostring(playerName) ..
        "'s position: " ..
        spawned ..
        "/4"
    )
end

--========================================================
-- FLAG CIRCLE
--========================================================

local function SpawnFlagCircle()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    local heading = GetPlayerHeading() or 0.0
    local radius = 4.0
    local count = 8
    local spawned = 0

    for i = 1, count do
        local angle = math.rad((360 / count) * (i - 1))
        local flagX = x + math.cos(angle) * radius
        local flagY = y + math.sin(angle) * radius

        if SpawnFlagObject(selectedSpawnFlagHash, flagX, flagY, z + 0.5, heading) then
            spawned = spawned + 1
        end
    end

    Logger.LogInfo("Selected-flag circle created: " .. spawned .. "/8")
end

--========================================================
-- FLAG WALL
--========================================================

local function SpawnFlagWall()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    local heading = GetPlayerHeading() or 0.0
    local radians = math.rad(heading)

    local forwardX = -math.sin(radians)
    local forwardY = math.cos(radians)
    local rightX = math.cos(radians)
    local rightY = math.sin(radians)

    local count = 7
    local spacing = 2.0
    local distance = 4.0
    local spawned = 0

    for i = 1, count do
        local offset = (i - 1) - ((count - 1) / 2)

        local flagX = x + forwardX * distance + rightX * offset * spacing
        local flagY = y + forwardY * distance + rightY * offset * spacing

        if SpawnFlagObject(selectedSpawnFlagHash, flagX, flagY, z + 0.5, heading) then
            spawned = spawned + 1
        end
    end

    Logger.LogInfo("Selected-flag wall created: " .. spawned .. "/7")
end

--========================================================
-- OBJECT SELECTION
--========================================================

local function SpawnSelectedObject()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    if not selectedObject then
        Logger.LogError("No prop selected")
        return
    end

    local heading = GetPlayerHeading() or 0.0
    local radians = math.rad(heading)

    local forwardX = -math.sin(radians)
    local forwardY = math.cos(radians)

    local object = SpawnObject(
        selectedObject.hash,
        x + forwardX * 2.5,
        y + forwardY * 2.5,
        z,
        heading
    )

    if object then
        Logger.LogInfo("Spawned object: " .. selectedObject.name)
    else
        Logger.LogError("Unable to spawn: " .. selectedObject.name)
    end
end

local function PlaceObjectAtPlayer()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    if not selectedObject then
        Logger.LogError("No prop selected")
        return
    end

    local heading = GetPlayerHeading() or 0.0

    if SpawnObject(selectedObject.hash, x, y, z - 1.0, heading) then
        Logger.LogInfo("Placed object: " .. selectedObject.name)
    else
        Logger.LogError("Object placement failed")
    end
end

--========================================================
-- TROLLING | PLAYER STALKER CLONE MANAGEMENT
--========================================================

local function RemoveStalkerClone(playerId)
    local stalker = activeStalkerClones[playerId]

    if not stalker then
        return
    end

    stalker.active = false

    if stalker.clones then
        for _, clone in ipairs(stalker.clones) do
            if clone and clone ~= 0 then
                DeleteTrackedObject(clone)
            end
        end
    end

    activeStalkerClones[playerId] = nil

    Logger.LogInfo(
        "[FAKEST FLEX] Stalker clones removed for " ..
        tostring(stalker.playerName)
    )
end

local function GetStalkerCloneSettings(playerId)
    if not stalkerCloneSettings[playerId] then
        stalkerCloneSettings[playerId] = {
            animations = false,
            godMode = false,
            stopFollowing = false,
            hostileWhenAttacked = false
        }
    end

    return stalkerCloneSettings[playerId]
end

local function ApplyStalkerCloneAnimation(clone, animationIndex)
    local animation = STALKER_CLONE_ANIMATIONS[animationIndex]

    if not animation or not clone or clone == 0 or
       not Natives.InvokeBool(DOES_ENTITY_EXIST, clone) then
        return false
    end

    -- Scenario animations (party, drink, smoke, floor sitting) are full-body
    -- activities. They temporarily take priority over following until changed.
    if animation.scenario then
        Natives.InvokeVoid(
            stalkerCloneSettings.taskStartScenarioHash,
            clone,
            animation.scenario,
            0,
            true
        )
        return true
    end

    Natives.InvokeVoid(REQUEST_ANIM_DICT, animation.dict)

    if not Natives.InvokeBool(HAS_ANIM_DICT_LOADED, animation.dict) then
        return false
    end

    -- Looping secondary-task flag keeps ordinary dance clips compatible with follow AI.
    Natives.InvokeVoid(
        TASK_PLAY_ANIM,
        clone,
        animation.dict,
        animation.name,
        8.0,
        -8.0,
        -1,
        49,
        0.0,
        false,
        false,
        false
    )

    return true
end

local function ApplyStalkerCloneGodMode(clone, enabled)
    if not clone or clone == 0 or not Natives.InvokeBool(DOES_ENTITY_EXIST, clone) then
        return false
    end

    Natives.InvokeVoid(SET_ENTITY_INVINCIBLE, clone, enabled)
    return true
end

local function ApplyStalkerFollowTask(clone, targetHandle, cloneIndex)
    if not clone or clone == 0 or not targetHandle or targetHandle == 0 then
        return false
    end

    if not Natives.InvokeBool(DOES_ENTITY_EXIST, clone) or
       not Natives.InvokeBool(DOES_ENTITY_EXIST, targetHandle) then
        return false
    end

    -- The clone is a networked ped. Request authority before issuing its AI task.
    Natives.InvokeBool(NETWORK_REQUEST_CONTROL_OF_ENTITY, clone)

    if not Natives.InvokeBool(NETWORK_HAS_CONTROL_OF_ENTITY, clone) then
        return false
    end

    Natives.InvokeVoid(SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, clone, true)
    Natives.InvokeVoid(
        TASK_FOLLOW_TO_OFFSET_OF_ENTITY,
        clone,
        targetHandle,
        0.0,
        -(STALKER_CLONE_FOLLOW_DISTANCE + ((cloneIndex - 1) * 1.5)),
        0.0,
        STALKER_CLONE_FOLLOW_SPEED,
        -1,
        1.0,
        true
    )
    Natives.InvokeVoid(SET_PED_KEEP_TASK, clone, true)
    return true
end

local function SpawnStalkerCloneForPlayer(playerId, cloneIndex)
    local stalker = activeStalkerClones[playerId]

    if not stalker or not stalker.active then
        return false
    end

    local targetPed = Players.GetCPed(playerId)

    if not targetPed then
        Logger.LogError("[FAKEST FLEX] Unable to find target player's ped for stalker clone")
        return false
    end

    local targetHandle = GTA.PointerToHandle(targetPed)

    if not targetHandle or targetHandle == 0 or not Natives.InvokeBool(DOES_ENTITY_EXIST, targetHandle) then
        Logger.LogError("[FAKEST FLEX] Invalid target ped handle for stalker clone")
        return false
    end

    -- Make the spawned networked ped script-host-owned so its follow task can be driven locally.
    local clone = Natives.InvokeInt(CLONE_PED, targetHandle, true, true, true)

    if not clone or clone == 0 or not Natives.InvokeBool(DOES_ENTITY_EXIST, clone) then
        Logger.LogError(
            "[FAKEST FLEX] Failed to create stalker clone #" .. tostring(cloneIndex) ..
            " for " .. tostring(stalker.playerName)
        )
        return false
    end

    table.insert(stalker.clones, clone)
    table.insert(stalker.targetHandles, targetHandle)
    stalker.animationApplied = stalker.animationApplied or {}
    stalker.hostileToTarget = stalker.hostileToTarget or {}
    TrackObject(clone)

    local settings = GetStalkerCloneSettings(playerId)
    ApplyStalkerCloneGodMode(clone, settings.godMode)

    -- Set this before assigning tasks; this native clears a ped's current tasks.
    Natives.InvokeVoid(SET_ENTITY_AS_MISSION_ENTITY, clone, true, true)
    Natives.InvokeVoid(SET_PED_FLEE_ATTRIBUTES, clone, 0, false)
    if settings.stopFollowing then
        if settings.animations then
            ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX)
            stalker.animationApplied = stalker.animationApplied or {}
            stalker.animationApplied[cloneIndex] = STALKER_CLONE_ANIMATION_INDEX
        else
            Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
            stalker.idleApplied = stalker.idleApplied or {}
            stalker.idleApplied[cloneIndex] = true
        end
    else
        ApplyStalkerFollowTask(clone, targetHandle, cloneIndex)
    end

    Logger.LogInfo(
        "[FAKEST FLEX] Stalker clone " .. tostring(cloneIndex) .. "/" ..
        tostring(stalker.requestedCount) .. " spawned for " .. tostring(stalker.playerName)
    )
    return true
end

local function UpdateStalkerClone(playerId, stalker)
    if not stalker or not stalker.active or not stalker.clones or #stalker.clones == 0 then
        return false
    end

    local targetPed = Players.GetCPed(playerId)
    if not targetPed then
        return false
    end

    local targetHandle = GTA.PointerToHandle(targetPed)
    if not targetHandle or targetHandle == 0 or not Natives.InvokeBool(DOES_ENTITY_EXIST, targetHandle) then
        return false
    end

    for index, clone in ipairs(stalker.clones) do
        if not clone or clone == 0 or not Natives.InvokeBool(DOES_ENTITY_EXIST, clone) then
            return false
        end

        -- Reissue the follow task on each update. Network ownership or other AI events
        -- can interrupt a task even when the target ped handle has not changed.
        stalker.targetHandles[index] = targetHandle

        local settings = GetStalkerCloneSettings(playerId)
        local selectedAnimation = STALKER_CLONE_ANIMATIONS[STALKER_CLONE_ANIMATION_INDEX]
        local fullBodyScenario = settings.animations and selectedAnimation and selectedAnimation.scenario ~= nil

        -- Detect either confirmed damage OR attack intent. The intent checks are important:
        -- invincible clones may not receive a damage record, even though the player is attacking.
        stalker.hostileToTarget = stalker.hostileToTarget or {}
        if settings.hostileWhenAttacked and not stalker.hostileToTarget[index] then
            local wasHitBySelectedPlayer = Natives.InvokeBool(
                stalkerCloneSettings.hasBeenDamagedByEntityHash,
                clone,
                targetHandle,
                true
            )

            local playerIsFiringAtClone =
                Natives.InvokeBool(stalkerCloneSettings.isPlayerFreeAimingAtEntityHash, playerId, clone) and
                Natives.InvokeBool(stalkerCloneSettings.isPedShootingHash, targetHandle)

            local playerIsMeleeAttackingClone =
                Natives.InvokeBool(stalkerCloneSettings.isPlayerTargettingEntityHash, playerId, clone) and
                (Natives.InvokeBool(stalkerCloneSettings.isPedInMeleeCombatHash, targetHandle) or
                 Natives.InvokeBool(stalkerCloneSettings.isPedPerformingMeleeActionHash, targetHandle))

            if wasHitBySelectedPlayer or playerIsFiringAtClone or playerIsMeleeAttackingClone then
                stalker.hostileToTarget[index] = true
                Natives.InvokeVoid(stalkerCloneSettings.clearLastDamageEntityHash, clone)
                Logger.LogInfo(
                    "[FAKEST FLEX] Stalker clone " .. tostring(index) ..
                    " detected an attack and is retaliating against " .. tostring(stalker.playerName)
                )
            else
                -- Clear stale damage records only after checking the current attack state.
                Natives.InvokeVoid(stalkerCloneSettings.clearLastDamageEntityHash, clone)
            end
        end

        if stalker.hostileToTarget[index] then
            -- Combat must own the task slot. Request control every update because network
            -- ownership can change after the clone is created or the player changes session state.
            Natives.InvokeBool(NETWORK_REQUEST_CONTROL_OF_ENTITY, clone)
            if Natives.InvokeBool(NETWORK_HAS_CONTROL_OF_ENTITY, clone) then
                Natives.InvokeVoid(SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, clone, false)
                Natives.InvokeVoid(stalkerCloneSettings.setPedAsEnemyHash, clone, true)
                Natives.InvokeVoid(stalkerCloneSettings.setPedCombatAbilityHash, clone, 2)
                Natives.InvokeVoid(stalkerCloneSettings.setPedCombatRangeHash, clone, 2)

                if not Natives.InvokeBool(stalkerCloneSettings.isPedInCombatHash, clone, targetHandle) then
                    Natives.InvokeVoid(CLEAR_PED_TASKS, clone)
                    Natives.InvokeVoid(
                        stalkerCloneSettings.taskCombatPedHash,
                        clone,
                        targetHandle,
                        0,
                        16
                    )
                    Natives.InvokeVoid(SET_PED_KEEP_TASK, clone, true)
                end
            end
        elseif not settings.stopFollowing and not fullBodyScenario then
            ApplyStalkerFollowTask(clone, targetHandle, index)
        elseif settings.stopFollowing and not settings.animations and
               (not stalker.idleApplied or not stalker.idleApplied[index]) then
            Natives.InvokeVoid(CLEAR_PED_TASKS, clone)
            Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
            stalker.idleApplied = stalker.idleApplied or {}
            stalker.idleApplied[index] = true
        end

        ApplyStalkerCloneGodMode(clone, settings.godMode)

        stalker.animationApplied = stalker.animationApplied or {}
        if not stalker.hostileToTarget[index] then
            if settings.animations then
                if stalker.animationApplied[index] ~= STALKER_CLONE_ANIMATION_INDEX then
                    if ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX) then
                        stalker.animationApplied[index] = STALKER_CLONE_ANIMATION_INDEX
                    end
                end
            elseif stalker.animationApplied[index] then
                -- Stop dancing, then either stand still or resume following.
                Natives.InvokeVoid(CLEAR_PED_TASKS, clone)
                if settings.stopFollowing then
                    Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
                    stalker.idleApplied = stalker.idleApplied or {}
                    stalker.idleApplied[index] = true
                else
                    ApplyStalkerFollowTask(clone, targetHandle, index)
                end
                stalker.animationApplied[index] = nil
            end
        end
    end

    return true
end

--========================================================
-- PLAYER FEATURES
--========================================================

local function ShowPlayerCoordinates()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    Logger.LogInfo("========== PLAYER COORDINATES ==========")
    Logger.LogInfo("X: " .. tostring(x))
    Logger.LogInfo("Y: " .. tostring(y))
    Logger.LogInfo("Z: " .. tostring(z))
    Logger.LogInfo("=========================================")
end

local function ShowHeading()
    local heading = GetPlayerHeading()

    if not heading then
        Logger.LogError("Unable to get player heading")
        return
    end

    Logger.LogInfo("Player heading: " .. tostring(heading))
end

local function ShowPlayerInformation()
    local ped = GTA.GetLocalPed()

    if not ped then
        Logger.LogError("Unable to find local player")
        return
    end

    local playerId = GTA.GetLocalPlayerId()
    local handle = GTA.PointerToHandle(ped)

    local playerName = Natives.InvokeString(GET_PLAYER_NAME, playerId)
    local model = Natives.InvokeInt(GET_ENTITY_MODEL, handle)
    local x, y, z = Natives.InvokeV3(GET_ENTITY_COORDS, handle, false)

    Logger.LogInfo("========== PLAYER INFORMATION ==========")
    Logger.LogInfo("Name: " .. tostring(playerName))
    Logger.LogInfo("Ped model hash: " .. tostring(model))
    Logger.LogInfo("Model name: " .. tostring(GTA.GetModelNameFromHash(model)))
    Logger.LogInfo("X: " .. tostring(x))
    Logger.LogInfo("Y: " .. tostring(y))
    Logger.LogInfo("Z: " .. tostring(z))
    Logger.LogInfo("=========================================")
end

local function CopyCoordinates()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    local coordinates = string.format("%.3f, %.3f, %.3f", x, y, z)
    Logger.LogInfo("Copy-ready coordinates: " .. coordinates)
end

local function TeleportToWaypoint()
    local blip = Natives.InvokeInt(GET_FIRST_BLIP_INFO_ID, 8)

    if not blip or blip == 0 then
        Logger.LogError("No waypoint found")
        return
    end

    if not Natives.InvokeBool(DOES_BLIP_EXIST, blip) then
        Logger.LogError("Waypoint does not exist")
        return
    end

    local x, y, z = Natives.InvokeV3(GET_BLIP_INFO_ID_COORD, blip)
    local handle = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    Natives.InvokeVoid(SET_ENTITY_COORDS, handle, x, y, z + 1.0, false, false, false, true)

    Logger.LogInfo("Waypoint teleport requested")
end

--========================================================
-- WEAPON TINT CYCLING
--========================================================

local function ApplyNextWeaponTint()
    local ped = GTA.GetLocalPed()

    if not ped then
        return
    end

    local pedHandle = GTA.PointerToHandle(ped)

    if not pedHandle or pedHandle == 0 then
        return
    end

    local weaponPtr = Memory.AllocInt()

    if not weaponPtr or weaponPtr == 0 then
        Logger.LogError("Weapon tint: memory allocation failed")
        return
    end

    local success, hasWeapon = pcall(function()
        Memory.WriteInt(weaponPtr, 0)

        return Natives.InvokeBool(GET_CURRENT_PED_WEAPON, pedHandle, weaponPtr, true)
    end)

    if not success or not hasWeapon then
        Memory.Free(weaponPtr)
        return
    end

    local weaponHash = 0

    local readSuccess = pcall(function()
        weaponHash = Memory.ReadInt(weaponPtr)
    end)

    Memory.Free(weaponPtr)

    if not readSuccess or not weaponHash or weaponHash == 0 then
        return
    end

    local currentTint = Natives.InvokeInt(GET_PED_WEAPON_TINT_INDEX, pedHandle, weaponHash)

    if currentTint == nil then
        currentTint = 0
    end

    local nextTint = (currentTint + 1) % 8

    Natives.InvokeVoid(SET_PED_WEAPON_TINT_INDEX, pedHandle, weaponHash, nextTint)
end

--========================================================
-- VEHICLE HELPERS
--========================================================

local function GetCurrentVehicle()
    local vehicle = GTA.GetLocalVehicle()

    if not vehicle then
        Logger.LogError("You are not in a vehicle")
        return nil
    end

    return vehicle, GTA.PointerToHandle(vehicle)
end

local function RepairCurrentVehicle()
    local vehicle, handle = GetCurrentVehicle()
    if not vehicle then return end

    Natives.InvokeVoid(SET_VEHICLE_FIXED, handle)
    Logger.LogInfo("Vehicle repair requested")
end

local function CleanCurrentVehicle()
    local vehicle = GetCurrentVehicle()
    if not vehicle then return end

    vehicle.DirtLevel = 0.0
    Logger.LogInfo("Vehicle cleaned")
end

local function FlipVehicleUpright()
    local vehicle, handle = GetCurrentVehicle()
    if not vehicle then return end

    Natives.InvokeBool(SET_VEHICLE_ON_GROUND, handle, 5.0)
    Logger.LogInfo("Vehicle upright requested")
end

local function ShowVehicleSpeed()
    local vehicle, handle = GetCurrentVehicle()
    if not vehicle then return end

    local speed = Natives.InvokeFloat(GET_ENTITY_SPEED, handle)
    local kmh = speed * 3.6
    local mph = speed * 2.236936

    Logger.LogInfo(
        "Vehicle speed: " ..
        string.format("%.1f km/h | %.1f mph", kmh, mph)
    )
end

local function DeleteCurrentVehicle()
    local vehicle, handle = GetCurrentVehicle()
    if not vehicle then return end

    Natives.InvokeVoid(SET_ENTITY_AS_MISSION_ENTITY, handle, true, true)

    local ptr = Memory.AllocInt()

    if not ptr or ptr == 0 then
        Logger.LogError("Memory allocation failed")
        return
    end

    local success, err = pcall(function()
        Memory.WriteInt(ptr, handle)
        Natives.InvokeVoid(DELETE_ENTITY, ptr)
    end)

    Memory.Free(ptr)

    if success then
        Logger.LogInfo("Vehicle deletion requested")
    else
        Logger.LogError("Vehicle deletion failed: " .. tostring(err))
    end
end

local selectedVehicle = 1

local function SpawnSelectedVehicle()
    local item = VEHICLE_MODELS[selectedVehicle]

    if not item then return end

    Logger.LogError(
        "Vehicle spawning needs a verified model streaming implementation: " ..
        item.name
    )
end

--========================================================
-- VEHICLE NEON COLOR CYCLING
--========================================================

local function ApplyNextVehicleNeonColor()
    local vehicle = GTA.GetLocalVehicle()

    if not vehicle then
        return
    end

    local handle = GTA.PointerToHandle(vehicle)

    if not handle or handle == 0 then
        return
    end

    local color = VEHICLE_NEON_COLORS[vehicleNeonColorIndex]

    if not color then
        vehicleNeonColorIndex = 1
        color = VEHICLE_NEON_COLORS[vehicleNeonColorIndex]
    end

    Natives.InvokeVoid(SET_VEHICLE_NEON_COLOUR, handle, color.r, color.g, color.b)

    for neonIndex = 0, 3 do
        Natives.InvokeVoid(SET_VEHICLE_NEON_ENABLED, handle, neonIndex, true)
    end

    vehicleNeonColorIndex = vehicleNeonColorIndex + 1

    if vehicleNeonColorIndex > #VEHICLE_NEON_COLORS then
        vehicleNeonColorIndex = 1
    end
end

--========================================================
-- VEHICLE HEADLIGHT COLOR CYCLING
--========================================================

local function ApplyNextVehicleHeadlightColor()
    local vehicle = GTA.GetLocalVehicle()

    if not vehicle then
        return
    end

    local handle = GTA.PointerToHandle(vehicle)

    if not handle or handle == 0 then
        return
    end

    local colorIndex = VEHICLE_HEADLIGHT_COLORS[vehicleHeadlightColorIndex]

    if colorIndex == nil then
        vehicleHeadlightColorIndex = 1
        colorIndex = VEHICLE_HEADLIGHT_COLORS[vehicleHeadlightColorIndex]
    end

    Natives.InvokeVoid(SET_VEHICLE_MOD_KIT, handle, 0)
    Natives.InvokeVoid(TOGGLE_VEHICLE_MOD, handle, 22, true)
    Natives.InvokeVoid(SET_VEHICLE_XENON_LIGHTS_COLOUR_INDEX, handle, colorIndex)

    vehicleHeadlightColorIndex = vehicleHeadlightColorIndex + 1

    if vehicleHeadlightColorIndex > #VEHICLE_HEADLIGHT_COLORS then
        vehicleHeadlightColorIndex = 1
    end
end

--========================================================
-- VISUAL & FUN FEATURES
--========================================================

local function StartFireworkShow()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    local fireworks = {
        {x=x+3, y=y+3, z=z+8},
        {x=x-3, y=y+3, z=z+10},
        {x=x+3, y=y-3, z=z+9},
        {x=x-3, y=y-3, z=z+12},
        {x=x, y=y+5, z=z+11}
    }

    for _, position in ipairs(fireworks) do
        Natives.InvokeVoid(
            ADD_EXPLOSION,
            position.x,
            position.y,
            position.z,
            38,
            0.0,
            true,
            false,
            0.0,
            true
        )
    end
end

local function TriggerVisualExplosion(playerId)
    if playerId == nil then
        return
    end

    local ped = Players.GetCPed(playerId)

    if not ped then
        return
    end

    local success, err = pcall(function()
        local position = ped.Position

        if not position then
            error("Target player position is unavailable")
        end

        local explosion = EXPLOSION_TYPES[selectedExplosionType]

        if not explosion then
            error("Selected visual effect is invalid")
        end

        Natives.InvokeVoid(
            ADD_EXPLOSION,
            position.x,
            position.y,
            position.z,
            explosion.hash,
            10000.0,   -- Zero damage scale
            true,  -- Play explosion audio
            false, -- Keep the visual effect visible
            0.0,   -- No camera shake
            false   -- Explicitly disable damage (ADD_EXPLOSION noDamage)
        )
    end)

    if not success then
        Logger.LogError("[FAKEST FLEX] Visual effect failed: " .. tostring(err))
        return false
    end

    return true
end

local function ConfettiEffect()
    local handle, x, y, z = GetPlayerPosition()

    if not handle then
        Logger.LogError("Unable to find local player")
        return
    end

    Logger.LogInfo(
        "Confetti effect requested at " ..
        string.format("%.2f, %.2f, %.2f", x, y, z)
    )

    Logger.LogError("Confetti particle playback is not implemented yet")
end

local function RandomOutfitVariation()
    Logger.LogError("Random outfit variation needs verified drawable/texture lookup functions")
end

local function PlayerSpotlight()
    Logger.LogError("Spotlight effect needs verified native support")
end

--========================================================
-- FAKEST FLEX | GTA V WELCOME NOTIFICATION
--========================================================

local function ShowWelcomeNotification()
    local success, err = pcall(function()
        Natives.InvokeVoid(
            BEGIN_TEXT_COMMAND_THEFEED_POST,
            "STRING"
        )

        Natives.InvokeVoid(
            ADD_TEXT_COMPONENT_SUBSTRING_PLAYER_NAME,
            "~b~FAKEST FLEX~s~ has loaded successfully!"
        )

        Natives.InvokeInt(
            END_TEXT_COMMAND_THEFEED_POST_TICKER,
            false,
            true
        )
    end)

    if not success then
        Logger.LogError(
            "[FAKEST FLEX] Welcome notification failed: " .. tostring(err)
        )
        return false
    end

    Logger.LogInfo("[FAKEST FLEX] Welcome notification displayed")
    return true
end

local function WelcomeMessage()
    ShowWelcomeNotification()
end

--========================================================
-- FAKEST FLEX | CONFIGURABLE WELCOME SOUND
--========================================================
-- Change these two values to try another GTA V frontend sound.
-- Current default: mission-complete style welcome chime.
FF_welcomeSoundName = "Mission_Pass_Notify"
FF_welcomeSoundSet = "DLC_HEISTS_GENERAL_FRONTEND_SOUNDS"

local function PlayWelcomeSound()
    local success, err = pcall(function()
        Natives.InvokeVoid(
            PLAY_SOUND_FRONTEND,
            -1,
            FF_welcomeSoundName,
            FF_welcomeSoundSet,
            false
        )
    end)

    if not success then
        Logger.LogError(
            "[FAKEST FLEX] Phone sound failed: " .. tostring(err)
        )
        return false
    end

    return true
end

--========================================================
-- FAKEST FLEX | GTA ONLINE MANSION AI ANGEL GREETING
--========================================================
-- Uses the game's prerecorded Prix Luxury Angel voice line.
-- The GTA username is displayed in the Scaleform; the recorded
-- voice itself uses the game's Mommy/Daddy greeting variants.

local function GetLocalGTAPlayerName()
    local playerId = GTA.GetLocalPlayerId()
    if playerId == nil then
        return "Player"
    end

    local playerName = Natives.InvokeString(GET_PLAYER_NAME, playerId)
    if not playerName or playerName == "" then
        return "Player"
    end

    -- Prevent GTA text-format control characters in player names
    -- from being interpreted as Scaleform formatting codes.
    return tostring(playerName):gsub("~", "")
end

local function PlayAngelWelcomeVoice()
    local success, err = pcall(function()
        local playerId = GTA.GetLocalPlayerId()
        local playerPed = Players.GetCPed(playerId)

        if not playerPed then
            error("local player ped was unavailable")
        end

        local pedHandle = GTA.PointerToHandle(playerPed)
        if not pedHandle or pedHandle == 0 or
            not Natives.InvokeBool(DOES_ENTITY_EXIST, pedHandle) then
            error("local player ped handle was invalid")
        end

        local isMale = Natives.InvokeBool(IS_PED_MALE, pedHandle)
        local speechName = isMale and
            "XM25_GENERIC_HI_MALE" or
            "XM25_GENERIC_HI_FEMALE"

        local x, y, z = Natives.InvokeV3(
            GET_ENTITY_COORDS,
            pedHandle,
            false
        )

        Natives.InvokeVoid(
            PLAY_AMBIENT_SPEECH_FROM_POSITION_NATIVE,
            speechName,
            "XM25_AISECRETARY",
            x,
            y,
            z,
            "SPEECH_PARAMS_FORCE"
        )
    end)

    if not success then
        Logger.LogError(
            "[FAKEST FLEX] Angel welcome voice failed: " .. tostring(err)
        )
        return false
    end

    Logger.LogInfo("[FAKEST FLEX] Mansion AI Angel welcome voice played")
    return true
end

--========================================================
-- FEATURE REGISTRATION HELPERS
--========================================================

local function RegisterButton(hashName, name, description, callback)
    FeatureMgr.AddFeature(
        Utils.Joaat(hashName),
        name,
        eFeatureType.Button,
        description,
        function(feature)
            callback()
        end,
        true
    )
end

local function RegisterToggle(hashName, name, description, callback)
    return FeatureMgr.AddFeature(
        Utils.Joaat(hashName),
        name,
        eFeatureType.Toggle,
        description,
        callback,
        true
    )
end

local function RegisterList(hashName, name, description, values, callback)
    local feature = FeatureMgr.AddFeature(
        Utils.Joaat(hashName),
        name,
        eFeatureType.Combo,
        description,
        function(f)
            callback(f:GetListIndex() + 1)
        end,
        true
    )

    feature:SetList(values)
    return feature
end

--========================================================
-- SUBMENU CONTROLLER
--========================================================

local activeSubMenu = "World & Objects"

local function SetActiveSubMenu(name)
    activeSubMenu = name
    Logger.LogInfo("[FAKEST FLEX] Opened submenu: " .. name)
end

--========================================================
-- NAVIGATION
--========================================================

RegisterButton("FFMenuWorldObjects", "World & Objects", "Open the World and Objects submenu", function()
    SetActiveSubMenu("World & Objects")
end)

RegisterButton("FFMenuPlayer", "Player", "Open the Player submenu", function()
    SetActiveSubMenu("Player")
end)

RegisterButton("FFMenuVehicle", "Vehicle", "Open the Vehicle submenu", function()
    SetActiveSubMenu("Vehicle")
end)

RegisterButton("FFMenuVisualFun", "Visual & Fun", "Open the Visual and Fun submenu", function()
    SetActiveSubMenu("Visual & Fun")
end)

--========================================================
-- WORLD & OBJECT FEATURES
--========================================================

RegisterButton("SpawnMexicanFlagFormation", "Spawn Flags", "Spawn four copies of the selected flag around your character", SpawnSelectedFlags)
RegisterButton("ClearMexicanFlags", "Clear Flags", "Delete flags spawned or attached by the flag features", ClearFlags)
RegisterButton("FFContentFlagCircle", "Spawn Flag Circle", "Spawn eight copies of the selected flag in a circle", SpawnFlagCircle)
RegisterButton("FFContentFlagWall", "Spawn Flag Wall", "Spawn seven copies of the selected flag in a row", SpawnFlagWall)

RegisterList(
    "FFPropCategory",
    "Prop Category",
    "Choose which prop category to browse",
    PROP_CATEGORIES,
    function(index)
        selectedCategory = PROP_CATEGORIES[index]
        RefreshObjectList()
        Logger.LogInfo("[FAKEST FLEX] Selected category: " .. selectedCategory)
    end
)

objectFeature = RegisterList(
    "FFObjectSelection",
    "Select Object",
    "Choose a prop from the selected category",
    GetObjectNames(selectedCategory),
    function(index)
        local objects = GetObjectsInCategory(selectedCategory)
        selectedObject = objects[index]

        if selectedObject then
            Logger.LogInfo("[FAKEST FLEX] Selected prop: " .. selectedObject.name)
        end
    end
)

RefreshObjectList()

RegisterButton("FFSpawnSelectedObject", "Spawn Selected Object", "Spawn your selected prop in front of you", SpawnSelectedObject)
RegisterButton("FFPlaceSelectedObject", "Place Object At Position", "Place your selected prop at your current position", PlaceObjectAtPlayer)
RegisterButton("FFContentClearObjects", "Clear All Spawned Objects", "Delete every object tracked by this script", ClearSpawnedObjects)

--========================================================
-- PLAYER FEATURES
--========================================================

RegisterButton("FFContentCoordinates", "Player Coordinates", "Print your current X, Y, Z coordinates", ShowPlayerCoordinates)
RegisterButton("FFPlayerHeading", "Heading Display", "Print the direction your character is facing", ShowHeading)
RegisterButton("FFPlayerInformation", "Player Information", "Display your player name, model and position", ShowPlayerInformation)
RegisterButton("FFCopyCoordinates", "Copy Coordinates", "Print a copy-ready coordinate string", CopyCoordinates)
RegisterButton("FFContentWaypoint", "Teleport to Waypoint", "Teleport to your map waypoint", TeleportToWaypoint)

do -- Scope feature locals; avoids exhausting Lua's 200-local main-chunk limit.

--========================================================
-- PLAYER FEATURES | DESIGNER DUFFEL BAG CYCLE
--========================================================
-- Component 5 is the freemode ped's bags/parachutes clothing slot.
-- The cycle uses the drawable count reported by the current ped, so it
-- adapts to male/female freemode characters and the installed game build.
local DUFFEL_BAG_COMPONENT = 5
local DUFFEL_BAG_CYCLE_DELAY = 1200
local duffelBagCyclePed = 0
local duffelBagCycleIndex = 0
local duffelBagOriginalDrawable = nil
local duffelBagOriginalTexture = nil

local function GetLocalPlayerPedHandle()
    local ped = GTA.GetLocalPed()
    if not ped then
        return nil
    end

    local handle = GTA.PointerToHandle(ped)
    if not handle or handle == 0 then
        return nil
    end

    if not Natives.InvokeBool(DOES_ENTITY_EXIST, handle) then
        return nil
    end

    return handle
end

local function RestoreOriginalDuffelBag()
    if duffelBagCyclePed ~= 0 and
        duffelBagOriginalDrawable ~= nil and
        duffelBagOriginalTexture ~= nil then
        local checkSucceeded, exists = pcall(function()
            return Natives.InvokeBool(DOES_ENTITY_EXIST, duffelBagCyclePed)
        end)

        if checkSucceeded and exists then
            pcall(function()
                Natives.InvokeVoid(
                    0x262B14F48D29DE80,
                    duffelBagCyclePed,
                    DUFFEL_BAG_COMPONENT,
                    duffelBagOriginalDrawable,
                    duffelBagOriginalTexture,
                    0
                )
            end)
        end
    end

    duffelBagCyclePed = 0
    duffelBagCycleIndex = 0
    duffelBagOriginalDrawable = nil
    duffelBagOriginalTexture = nil
end

local duffelBagCycleFeature = RegisterToggle(
    "FFDesignerDuffelBagCycle",
    "Designer Duffel Bag Cycle",
    "Automatically cycle through the available bag-slot variations on your player ped",
    function(feature)
        if not feature:IsToggled() then
            RestoreOriginalDuffelBag()
            Logger.LogInfo("[FAKEST FLEX] Duffel bag cycle disabled; original bag slot restored")
            return
        end

        local pedHandle = GetLocalPlayerPedHandle()
        if not pedHandle then
            Logger.LogError("[FAKEST FLEX] Unable to find your player ped for the duffel bag cycle")
            return
        end

        duffelBagCyclePed = pedHandle
        duffelBagOriginalDrawable = Natives.InvokeInt(
            0x67F3780DD425D4FC,
            pedHandle,
            DUFFEL_BAG_COMPONENT
        )
        duffelBagOriginalTexture = Natives.InvokeInt(
            0x04A355E041E004E6,
            pedHandle,
            DUFFEL_BAG_COMPONENT
        )
        duffelBagCycleIndex = duffelBagOriginalDrawable or 0

        Logger.LogInfo("[FAKEST FLEX] Duffel bag cycle enabled")
    end
)

Script.RegisterLooped(function()
    if duffelBagCycleFeature and duffelBagCycleFeature:IsToggled() then
        local success, err = pcall(function()
            local pedHandle = GetLocalPlayerPedHandle()
            if not pedHandle then
                Script.Yield(250)
                return
            end

            -- Re-capture the starting outfit if the local ped handle changes.
            if pedHandle ~= duffelBagCyclePed then
                duffelBagCyclePed = pedHandle
                duffelBagOriginalDrawable = Natives.InvokeInt(
                    0x67F3780DD425D4FC,
                    pedHandle,
                    DUFFEL_BAG_COMPONENT
                )
                duffelBagOriginalTexture = Natives.InvokeInt(
                    0x04A355E041E004E6,
                    pedHandle,
                    DUFFEL_BAG_COMPONENT
                )
                duffelBagCycleIndex = duffelBagOriginalDrawable or 0
            end

            local drawableCount = Natives.InvokeInt(
                0x27561561732A7842,
                pedHandle,
                DUFFEL_BAG_COMPONENT
            )

            if drawableCount and drawableCount > 0 then
                local foundVariation = false

                for attempt = 1, drawableCount do
                    duffelBagCycleIndex = (duffelBagCycleIndex + 1) % drawableCount

                    if Natives.InvokeBool(
                        0xE825F6B6CEA7671D,
                        pedHandle,
                        DUFFEL_BAG_COMPONENT,
                        duffelBagCycleIndex,
                        0
                    ) then
                        Natives.InvokeVoid(
                            0x262B14F48D29DE80,
                            pedHandle,
                            DUFFEL_BAG_COMPONENT,
                            duffelBagCycleIndex,
                            0,
                            0
                        )
                        foundVariation = true
                        break
                    end
                end

                if not foundVariation then
                    Logger.LogError("[FAKEST FLEX] No valid bag-slot variations were found")
                end
            end
        end)

        if not success then
            Logger.LogError("[FAKEST FLEX] Duffel bag cycle error: " .. tostring(err))
            Script.Yield(500)
        else
            Script.Yield(DUFFEL_BAG_CYCLE_DELAY)
        end
    else
        Script.Yield(100)
    end
end)

end -- End duffel-bag feature scope; locals no longer occupy main-chunk slots.

--========================================================
-- FLAG SELECTION DROPDOWNS
--========================================================

RegisterList(
    "FFSpawnFlagSelection",
    "Spawn Flag",
    "Choose which flag the Spawn Flags button uses",
    FLAG_DROPDOWN_NAMES,
    function(index)
        selectedSpawnFlagHash = SELECTABLE_FLAG_HASHES[index]
        Logger.LogInfo("Spawn flag selected: " .. FLAG_DROPDOWN_NAMES[index] .. " | hash: " .. tostring(selectedSpawnFlagHash))
    end
)

RegisterList(
    "FFFollowFlagSelection",
    "Follow Flag",
    "Choose which flag the Follow with Selected Flags toggle uses",
    FLAG_DROPDOWN_NAMES,
    function(index)
        selectedFollowFlagHash = SELECTABLE_FLAG_HASHES[index]
        Logger.LogInfo("Follow flag selected: " .. FLAG_DROPDOWN_NAMES[index] .. " | hash: " .. tostring(selectedFollowFlagHash))
    end
)

RegisterList(
    "FFVehicleTailLightFlagSelection",
    "Tail Light Flag",
    "Choose which flag is attached to the selected player's vehicle tail lights",
    FLAG_DROPDOWN_NAMES,
    function(index)
        selectedVehicleFlagHash = SELECTABLE_FLAG_HASHES[index]
        Logger.LogInfo("Tail light flag selected: " .. FLAG_DROPDOWN_NAMES[index] .. " | hash: " .. tostring(selectedVehicleFlagHash))
    end
)

--========================================================
-- PLAYER-SPECIFIC SELECTED FLAGS FEATURE
--========================================================

local PLAYER_FLAG_FEATURE_HASH = Utils.Joaat("FFSpawnMexicanFlagsAtSelectedPlayer")

FeatureMgr.AddPlayerFeature(
    PLAYER_FLAG_FEATURE_HASH,
    "Spawn Flags",
    eFeatureType.Button,
    "Spawn four copies of the selected flag at this player's position",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("Unable to identify selected player")
            return
        end

        SpawnSelectedFlagsForPlayer(playerId)
    end,
    true
)

--========================================================
-- PLAYER-SPECIFIC SELECTED FLAG FOLLOW TOGGLE
--========================================================

local PLAYER_FLAG_FOLLOW_HASH = Utils.Joaat("FFFollowMexicanFlags")

FeatureMgr.AddPlayerFeature(
    PLAYER_FLAG_FOLLOW_HASH,
    "Follow with Selected Flags",
    eFeatureType.Toggle,
    "Spawn four copies of the selected flag and make them follow this player",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("Unable to identify selected player")
            return
        end

        if feature:IsToggled() then
            SpawnFollowingFlags(playerId, selectedFollowFlagHash)
        else
            StopPlayerFlagFollow(playerId)
        end
    end,
    true
)

--========================================================
-- PLAYER-SPECIFIC STOP FOLLOWING BUTTON
--========================================================

local PLAYER_FLAG_STOP_HASH = Utils.Joaat("FFStopMexicanFlagFollow")

FeatureMgr.AddPlayerFeature(
    PLAYER_FLAG_STOP_HASH,
    "Stop Following",
    eFeatureType.Button,
    "Stop the flags from following this player and delete them",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("Unable to identify selected player")
            return
        end

        StopPlayerFlagFollow(playerId)
    end,
    true
)

--========================================================
-- PLAYER-SPECIFIC VEHICLE TAIL-LIGHT SELECTED FLAGS
--========================================================

local PLAYER_VEHICLE_FLAGS_HASH = Utils.Joaat("FFAttachVehicleTailLightFlags")

FeatureMgr.AddPlayerFeature(
    PLAYER_VEHICLE_FLAGS_HASH,
    "Attach Flags to Vehicle Tail Lights",
    eFeatureType.Button,
    "Attach two copies of the selected flag to this player's vehicle tail lights",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("Unable to identify selected player")
            return
        end

        AttachFlagsToPlayerVehicle(playerId, selectedVehicleFlagHash)
    end,
    true
)

--========================================================
-- TROLLING | PLAYER PASSENGER NPC
--========================================================

local PLAYER_TROLLING_PASSENGER_HASH = Utils.Joaat("FFSpawnPassengerNPC")

FeatureMgr.AddPlayerFeature(
    PLAYER_TROLLING_PASSENGER_HASH,
    "Spawn Passenger Slut",
    eFeatureType.Button,
    "Spawn a networked civilian passenger slut in this player's vehicle",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("Unable to identify selected player")
            return
        end

        SpawnPassengerNPCForPlayer(playerId)
    end,
    true
)

--========================================================
-- TROLLING | PLAYER STALKER CLONE
--========================================================

stalkerCloneSettings.playerFeatureHash = Utils.Joaat("FFPlayerStalkerClone")
stalkerCloneSettings.countFeatureHash = Utils.Joaat("FFStalkerCloneCount")

stalkerCloneSettings.countFeature = FeatureMgr.AddFeature(
    stalkerCloneSettings.countFeatureHash,
    "Stalker Clone Count",
    eFeatureType.SliderInt,
    "Choose how many copies of the selected player's ped to spawn (1-10)",
    function(feature)
        STALKER_CLONE_COUNT = feature:GetIntValue()
    end,
    true
)

stalkerCloneSettings.countFeature:SetIntValue(STALKER_CLONE_COUNT)
stalkerCloneSettings.countFeature:SetLimitValues(STALKER_CLONE_MIN_COUNT, STALKER_CLONE_MAX_COUNT)

stalkerCloneSettings.animationFeatureHash = Utils.Joaat("FFStalkerCloneAnimation")
stalkerCloneSettings.animationToggleFeatureHash = Utils.Joaat("FFStalkerCloneAnimations")
stalkerCloneSettings.godModeFeatureHash = Utils.Joaat("FFStalkerCloneGodMode")
stalkerCloneSettings.stopFollowingFeatureHash = Utils.Joaat("FFStalkerCloneStopFollowing")
stalkerCloneSettings.hostileFeatureHash = Utils.Joaat("FFStalkerCloneHostileWhenAttacked")

stalkerCloneSettings.animationLabels = {
    "Nightclub Dance A", "Nightclub Dance B", "Nightclub Dance C", "Nightclub Dance D",
    "Shuffle Dance", "Slow Dance", "Silly Dance", "Clown Dance A", "Clown Dance B",
    "Monkey Dance A", "Monkey Dance B", "Monkey Dance C", "Party / Clubbing",
    "Drinking", "Smoking", "Sit on Floor", "Sit on Floor (Cross Legs)",
    "Coffee Break",
    "Using Binoculars",
    "Freeway Bum",
    "Slumped Over",
    "Standing Around",
    "Washing Up",
    "Valet Attendant",
    "Cheering",
    "Clipboard Worker",
    "Construction Drilling",
    "Cop Idle",
    "Drug Dealer",
    "Leaf Blowing",
    "Gardening",
    "Golf Swing",
    "Guard Patrol",
    "Guard Standing",
    "Hammering",
    "Street Hangout",
    "Hiking",
    "Human Statue",
    "Janitor Cleaning",
    "Jogging in Place",
    "Leaning",
    "Maid Cleaning",
    "Muscle Flexing",
    "Lifting Weights",
    "Street Musician",
    "Paparazzi",
    "Picnic",
    "Push-Ups",
    "Sitting on Ledge",
    "Sitting on Steps",
    "Sitting Against Wall",
    "Sit-Ups",
    "Fishing",
    "Totally Wasted",
    "Sunbathing",
    "Superhero Pose",
    "Tourist with Map",
    "Tourist Taking Photos",
    "Vehicle Mechanic",
    "Welding",
    "Window Shopping",
    "Yoga",
    "Chicken Taunt", "Full Freakout", "Mind Blown", "Picking Nose", "No Way!",
    "Oh Snap", "Slow Clap", "Stinker", "Suck It Taunt", "Jazz Hands",
    "Air Guitar", "Air Drums", "Cry Baby", "Finger Wag", "Raining Cash",
    "Shush", "Shadow Boxing", "Fake Salute", "Finger Kiss", "Rock On"
}

stalkerCloneSettings.animationFeature = FeatureMgr.AddFeature(
    stalkerCloneSettings.animationFeatureHash,
    "Stalker Clone Animation",
    eFeatureType.Combo,
    "Choose the dance animation used by stalker clones",
    function(feature)
        STALKER_CLONE_ANIMATION_INDEX = feature:GetListIndex() + 1

        for playerId, stalker in pairs(activeStalkerClones) do
            if stalker and stalker.active and stalker.clones then
                for cloneIndex, clone in ipairs(stalker.clones) do
                    local settings = GetStalkerCloneSettings(playerId)
                    stalker.hostileToTarget = stalker.hostileToTarget or {}
                    if not stalker.hostileToTarget[cloneIndex] then
                        Natives.InvokeVoid(CLEAR_PED_TASKS, clone)
                        local targetHandle = stalker.targetHandles[cloneIndex]
                        if settings.animations then
                            ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX)
                        elseif settings.stopFollowing then
                            Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
                        elseif targetHandle and targetHandle ~= 0 then
                            ApplyStalkerFollowTask(clone, targetHandle, cloneIndex)
                        end
                    end
                end
                stalker.animationApplied = stalker.animationApplied or {}
            end
        end
    end,
    true
)
stalkerCloneSettings.animationFeature:SetList(stalkerCloneSettings.animationLabels)
stalkerCloneSettings.animationFeature:SetListIndex(STALKER_CLONE_ANIMATION_INDEX - 1)

FeatureMgr.AddPlayerFeature(
    stalkerCloneSettings.animationToggleFeatureHash,
    "Stalker Clone Animations",
    eFeatureType.Toggle,
    "Enable or disable the selected looping dance on this player's clones",
    function(feature)
        local playerId = feature:GetPlayerIndex()
        if playerId == nil then return end

        local settings = GetStalkerCloneSettings(playerId)
        settings.animations = feature:IsToggled()

        local stalker = activeStalkerClones[playerId]
        if stalker and stalker.clones then
            for cloneIndex, clone in ipairs(stalker.clones) do
                stalker.hostileToTarget = stalker.hostileToTarget or {}
                if not stalker.hostileToTarget[cloneIndex] and not settings.animations then
                    Natives.InvokeVoid(CLEAR_PED_TASKS, clone)
                    local targetHandle = stalker.targetHandles[cloneIndex]
                    if settings.stopFollowing then
                        Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
                        stalker.idleApplied = stalker.idleApplied or {}
                        stalker.idleApplied[cloneIndex] = true
                    elseif targetHandle and targetHandle ~= 0 then
                        ApplyStalkerFollowTask(clone, targetHandle, cloneIndex)
                    end
                end
            end
            stalker.animationApplied = stalker.animationApplied or {}
        end
    end,
    true
)

FeatureMgr.AddPlayerFeature(
    stalkerCloneSettings.godModeFeatureHash,
    "Stalker Clone God Mode",
    eFeatureType.Toggle,
    "Make this player's spawned clones invincible",
    function(feature)
        local playerId = feature:GetPlayerIndex()
        if playerId == nil then return end

        local settings = GetStalkerCloneSettings(playerId)
        settings.godMode = feature:IsToggled()

        local stalker = activeStalkerClones[playerId]
        if stalker and stalker.clones then
            for _, clone in ipairs(stalker.clones) do
                ApplyStalkerCloneGodMode(clone, settings.godMode)
            end
        end
    end,
    true
)

FeatureMgr.AddPlayerFeature(
    stalkerCloneSettings.stopFollowingFeatureHash,
    "Stalker Clone Stop Following",
    eFeatureType.Toggle,
    "Pause this player's clones in place; disable to make them follow again",
    function(feature)
        local playerId = feature:GetPlayerIndex()
        if playerId == nil then return end

        local settings = GetStalkerCloneSettings(playerId)
        settings.stopFollowing = feature:IsToggled()

        local stalker = activeStalkerClones[playerId]
        if stalker and stalker.clones then
            stalker.idleApplied = stalker.idleApplied or {}
            stalker.animationApplied = stalker.animationApplied or {}

            for cloneIndex, clone in ipairs(stalker.clones) do
                stalker.hostileToTarget = stalker.hostileToTarget or {}
                if not stalker.hostileToTarget[cloneIndex] then
                    Natives.InvokeVoid(CLEAR_PED_TASKS, clone)
                    local targetHandle = stalker.targetHandles[cloneIndex]

                    if settings.stopFollowing then
                        if settings.animations then
                            ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX)
                            stalker.animationApplied[cloneIndex] = STALKER_CLONE_ANIMATION_INDEX
                        else
                            Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
                            stalker.idleApplied[cloneIndex] = true
                        end
                    elseif targetHandle and targetHandle ~= 0 then
                        ApplyStalkerFollowTask(clone, targetHandle, cloneIndex)
                        if settings.animations then
                            ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX)
                            stalker.animationApplied[cloneIndex] = STALKER_CLONE_ANIMATION_INDEX
                        end
                    end
                end
            end
        end
    end,
    true
)

FeatureMgr.AddPlayerFeature(
    stalkerCloneSettings.hostileFeatureHash,
    "Stalker Clone Hostile When Attacked",
    eFeatureType.Toggle,
    "Make clones retaliate against this player if they are shot or melee'd",
    function(feature)
        local playerId = feature:GetPlayerIndex()
        if playerId == nil then return end

        local settings = GetStalkerCloneSettings(playerId)
        settings.hostileWhenAttacked = feature:IsToggled()

        local stalker = activeStalkerClones[playerId]
        if stalker and stalker.clones then
            stalker.hostileToTarget = stalker.hostileToTarget or {}
            for cloneIndex, clone in ipairs(stalker.clones) do
                if not settings.hostileWhenAttacked and stalker.hostileToTarget[cloneIndex] then
                    stalker.hostileToTarget[cloneIndex] = nil
                    Natives.InvokeVoid(stalkerCloneSettings.setPedAsEnemyHash, clone, false)
                    Natives.InvokeVoid(CLEAR_PED_TASKS, clone)

                    local targetHandle = stalker.targetHandles[cloneIndex]
                    if settings.stopFollowing then
                        if settings.animations then
                            ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX)
                            stalker.animationApplied[cloneIndex] = STALKER_CLONE_ANIMATION_INDEX
                        else
                            Natives.InvokeVoid(stalkerCloneSettings.taskStandStillHash, clone, -1)
                        end
                    elseif settings.animations then
                        ApplyStalkerCloneAnimation(clone, STALKER_CLONE_ANIMATION_INDEX)
                        stalker.animationApplied[cloneIndex] = STALKER_CLONE_ANIMATION_INDEX
                    elseif targetHandle and targetHandle ~= 0 then
                        ApplyStalkerFollowTask(clone, targetHandle, cloneIndex)
                    end
                end
            end
        end
    end,
    true
)

FeatureMgr.AddPlayerFeature(
    stalkerCloneSettings.playerFeatureHash,
    "Stalker Clone",
    eFeatureType.Toggle,
    "Spawn the selected number of networked copies of this player's appearance that follow them",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("[FAKEST FLEX] Unable to identify selected player for stalker clones")
            return
        end

        if feature:IsToggled() then
            if activeStalkerClones[playerId] then
                RemoveStalkerClone(playerId)
            end

            local requestedCount = STALKER_CLONE_COUNT
            activeStalkerClones[playerId] = {
                active = true,
                clones = {},
                targetHandles = {},
                hostileToTarget = {},
                requestedCount = requestedCount,
                playerName = Players.GetName(playerId)
            }

            Script.QueueJob(function()
                local success, err = pcall(function()
                    for cloneIndex = 1, requestedCount do
                        local current = activeStalkerClones[playerId]
                        if not current or not current.active then
                            break
                        end
                        SpawnStalkerCloneForPlayer(playerId, cloneIndex)
                    end

                    local current = activeStalkerClones[playerId]
                    if current and #current.clones == 0 then
                        activeStalkerClones[playerId] = nil
                    end
                end)

                if not success then
                    Logger.LogError("[FAKEST FLEX] Stalker clone spawn error: " .. tostring(err))
                    RemoveStalkerClone(playerId)
                end
            end)
        else
            RemoveStalkerClone(playerId)
        end
    end,
    true
)

--========================================================
-- TROLLING | PASSENGER NPC GOD MODE
--========================================================

local passengerNPCGodModeFeature = RegisterToggle(
    "FFPassengerNPCGodMode",
    "Passenger Slut God Mode",
    "Make all spawned passenger NPCs invincible",
    function(feature)
        SetPassengerNPCGodMode(feature:IsToggled())
    end
)

--========================================================
-- TROLLING | PASSENGER NPC NO REACTION
--========================================================

local passengerNPCBehaviorFeature = RegisterToggle(
    "FFPassengerNPCBehavior",
    "Passenger Slut No Reaction",
    "Reduce fleeing and ragdoll reactions and help keep NPCs seated",
    function(feature)
        SetPassengerNPCBehavior(feature:IsToggled())
    end
)

--========================================================
-- TROLLING | CLEAR PASSENGER NPCS
--========================================================

RegisterButton(
    "FFClearPassengerNPCs",
    "Clear Passenger NPCs",
    "Delete passenger NPCs spawned by this script",
    ClearPassengerNPCs
)

--========================================================
-- TROLLING | EXPLOSION TYPE DROPDOWN
--========================================================

local explosionTypeFeature = RegisterList(
    "FFExplosionType",
    "Explosion Type",
    "Choose the visual explosion effect",
    (function()
        local names = {}
        for _, explosion in ipairs(EXPLOSION_TYPES) do
            names[#names + 1] = explosion.name
        end
        return names
    end)(),
    function(index)
        selectedExplosionType = index
        Logger.LogInfo(
            "[FAKEST FLEX] Explosion selected: " ..
            EXPLOSION_TYPES[index].name
        )
    end
)


--========================================================
-- TROLLING | SINGLE VISUAL EXPLOSION
--========================================================

local PLAYER_VISUAL_EXPLOSION_HASH =
    Utils.Joaat("FFPlayerVisualExplosion")

FeatureMgr.AddPlayerFeature(
    PLAYER_VISUAL_EXPLOSION_HASH,
    "Explode Player",
    eFeatureType.Button,
    "Trigger one harmless visual explosion at this player's position",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            Logger.LogError("Unable to identify selected player")
            return
        end

        TriggerVisualExplosion(playerId)
    end,
    true
)

--========================================================
-- TROLLING | REPEATING VISUAL EXPLOSIONS
--========================================================

local PLAYER_VISUAL_EXPLOSION_LOOP_HASH =
    Utils.Joaat("FFPlayerVisualExplosionLoop")

FeatureMgr.AddPlayerFeature(
    PLAYER_VISUAL_EXPLOSION_LOOP_HASH,
    "Loop Explosions",
    eFeatureType.Toggle,
    "Continuously trigger harmless visual effects at this player's position",
    function(feature)
        local playerId = feature:GetPlayerIndex()

        if playerId == nil then
            return
        end

        if feature:IsToggled() then
            activeExplosionPlayers[playerId] = true
        else
            activeExplosionPlayers[playerId] = nil
        end
    end,
    true
)

--========================================================
-- TROLLING | VISUAL EXPLOSION LOOP
--========================================================

Script.RegisterLooped(function()
    for playerId, active in pairs(activeExplosionPlayers) do
        if active then
            local success, player = pcall(function()
                return Players.GetById(playerId)
            end)

            if success and player then
                TriggerVisualExplosion(playerId)
            else
                activeExplosionPlayers[playerId] = nil
            end
        end
    end

    Script.Yield(EXPLOSION_LOOP_DELAY)
end)

--========================================================
-- WEAPON TINT TOGGLE
--========================================================

local weaponTintFeature = RegisterToggle(
    "FFCycleWeaponTint",
    "Cycle Weapon Tint",
    "Continuously cycle the current weapon through all 8 tints",
    function(feature)
        if feature:IsToggled() then
            Logger.LogInfo("[FAKEST FLEX] Weapon tint cycling enabled")
        else
            Logger.LogInfo("[FAKEST FLEX] Weapon tint cycling disabled")
        end
    end
)

--========================================================
-- WEAPON TINT SPEED SLIDER
--========================================================

local weaponTintSpeedFeature = FeatureMgr.AddFeature(
    Utils.Joaat("FFWeaponTintSpeed"),
    "Cycle Speed",
    eFeatureType.SliderInt,
    "Control the delay between weapon tint changes (milliseconds)",
    function(feature)
        WEAPON_TINT_DELAY = feature:GetIntValue()
    end,
    true
)

weaponTintSpeedFeature:SetIntValue(1000)
weaponTintSpeedFeature:SetLimitValues(WEAPON_TINT_MIN_DELAY, WEAPON_TINT_MAX_DELAY)

--========================================================
-- WEAPON TINT BACKGROUND LOOP
--========================================================

Script.RegisterLooped(function()
    if weaponTintFeature and weaponTintFeature:IsToggled() then
        local success, err = pcall(ApplyNextWeaponTint)

        if not success then
            Logger.LogError("[FAKEST FLEX] Weapon tint error: " .. tostring(err))
        end

        Script.Yield(WEAPON_TINT_DELAY)
    else
        Script.Yield(100)
    end
end)

--========================================================
-- TROLLING | STALKER CLONE FOLLOW LOOP
--========================================================

Script.RegisterLooped(function()
    local playersToStop = {}

    for playerId, stalker in pairs(activeStalkerClones) do
        local success, result = pcall(function()
            local player = Players.GetById(playerId)

            if not player then
                return false
            end

            return UpdateStalkerClone(playerId, stalker)
        end)

        if not success or result ~= true then
            table.insert(playersToStop, playerId)
        end
    end

    for _, playerId in ipairs(playersToStop) do
        local stalker = activeStalkerClones[playerId]

        if stalker then
            Logger.LogInfo(
                "[FAKEST FLEX] Stalker clone stopped for " ..
                tostring(stalker.playerName) ..
                " (player left or clone became invalid)"
            )
            RemoveStalkerClone(playerId)
        end
    end

    Script.Yield(STALKER_CLONE_UPDATE_DELAY)
end)

--========================================================
-- MEXICAN FLAG FOLLOW BACKGROUND LOOP
--========================================================

Script.RegisterLooped(function()
    local playersToStop = {}

    for playerId, target in pairs(followTargets) do
        if target.active then
            local success, result = pcall(function()
                local player = Players.GetById(playerId)

                if not player then
                    return false
                end

                return UpdateFollowingFlags(playerId, target)
            end)

            if not success or result ~= true then
                table.insert(playersToStop, playerId)
            end
        end
    end

    for _, playerId in ipairs(playersToStop) do
        if followTargets[playerId] then
            ClearPlayerFlagFollow(playerId)

            Logger.LogInfo(
                "Flag following stopped for player " ..
                tostring(playerId) ..
                " (player left or flags became invalid)"
            )
        end
    end

    Script.Yield(FOLLOW_UPDATE_DELAY)
end)

--========================================================
-- VEHICLE FEATURES
--========================================================

RegisterButton("FFRepairVehicle", "Repair Current Vehicle", "Repair your current vehicle", RepairCurrentVehicle)
RegisterButton("FFCleanVehicle", "Clean Current Vehicle", "Remove dirt from your current vehicle", CleanCurrentVehicle)
RegisterButton("FFFlipVehicle", "Flip Vehicle Upright", "Attempt to place your vehicle upright", FlipVehicleUpright)
-- Live speedometer settings (MPH is the default).
FF_vehicleSpeedometerEnabled = false
FF_vehicleSpeedUnit = "MPH"
FF_vehicleSpeedDrawQueued = false
FF_vehicleSpeedRenderHandler = 0

RegisterToggle(
    "FFVehicleSpeed",
    "Live Vehicle Speedometer",
    "Display live vehicle speed beside the minimap",
    function(feature)
        FF_vehicleSpeedometerEnabled = feature:GetBoolValue()
    end
)

FF_vehicleSpeedUnitFeature = RegisterList(
    "FFVehicleSpeedUnit",
    "Speedometer Units",
    "Choose MPH or KMH for the live speedometer",
    { "MPH", "KMH" },
    function(index)
        if index == 1 then
            FF_vehicleSpeedUnit = "MPH"
        else
            FF_vehicleSpeedUnit = "KMH"
        end
    end
)

-- Render from ON_PRESENT, but queue GTA natives onto Cherax's native
-- thread because native calls are not permitted inside render callbacks.
FF_vehicleSpeedRenderHandler = EventMgr.RegisterHandler(
    eLuaEvent.ON_PRESENT,
    function()
        if not FF_vehicleSpeedometerEnabled or FF_vehicleSpeedDrawQueued then
            return
        end

        FF_vehicleSpeedDrawQueued = true

        Script.QueueJob(function()
            local drawOk, drawErr = pcall(function()
                if not FF_vehicleSpeedometerEnabled then
                    return
                end

                local ped = Natives.InvokeInt(0xD80958FC74E988A6) -- PLAYER_PED_ID
                if ped == 0 or not Natives.InvokeBool(0x997ABD671D25CA0B, ped, false) then -- IS_PED_IN_ANY_VEHICLE
                    return
                end

                local vehicle = Natives.InvokeInt(0x9A9112A0FE9A4713, ped, false) -- GET_VEHICLE_PED_IS_IN
                if vehicle == 0 then
                    return
                end

                local speedMs = Natives.InvokeFloat(GET_ENTITY_SPEED, vehicle)
                local speedValue = speedMs

                if FF_vehicleSpeedUnit == "KMH" then
                    speedValue = speedMs * 3.6
                else
                    speedValue = speedMs * 2.236936
                end

                local speedText = string.format(
                    "%d %s",
                    math.floor(speedValue + 0.5),
                    FF_vehicleSpeedUnit
                )

                -- Small label and large teal speed readout, positioned
                -- just to the right of the minimap.
                Natives.InvokeVoid(0x66E0276CC5F6B9DA, 4) -- SET_TEXT_FONT
                Natives.InvokeVoid(0x07C837F9A01C34C9, 0.0, 0.27) -- SET_TEXT_SCALE
                Natives.InvokeVoid(0xBE6B23FFA53FB442, 190, 205, 210, 230) -- SET_TEXT_COLOUR
                Natives.InvokeVoid(0x2513DFB0FB8400FE) -- SET_TEXT_OUTLINE
                Natives.InvokeVoid(0x25FBB336DF1804CB, "STRING") -- BEGIN_TEXT_COMMAND_DISPLAY_TEXT
                Natives.InvokeVoid(0x6C188BE134E074AA, "VEHICLE SPEED") -- ADD_TEXT_COMPONENT_SUBSTRING_PLAYER_NAME
                Natives.InvokeVoid(0xCD015E5BB0D96A57, 0.165, 0.805, 0) -- END_TEXT_COMMAND_DISPLAY_TEXT

                Natives.InvokeVoid(0x66E0276CC5F6B9DA, 4) -- SET_TEXT_FONT
                Natives.InvokeVoid(0x07C837F9A01C34C9, 0.0, 0.43) -- SET_TEXT_SCALE
                Natives.InvokeVoid(0xBE6B23FFA53FB442, 55, 210, 220, 255) -- SET_TEXT_COLOUR
                Natives.InvokeVoid(0x2513DFB0FB8400FE) -- SET_TEXT_OUTLINE
                Natives.InvokeVoid(0x25FBB336DF1804CB, "STRING") -- BEGIN_TEXT_COMMAND_DISPLAY_TEXT
                Natives.InvokeVoid(0x6C188BE134E074AA, speedText) -- ADD_TEXT_COMPONENT_SUBSTRING_PLAYER_NAME
                Natives.InvokeVoid(0xCD015E5BB0D96A57, 0.165, 0.827, 0) -- END_TEXT_COMMAND_DISPLAY_TEXT
            end)

            if not drawOk then
                Logger.LogError(
                    "[FAKEST FLEX] Vehicle speedometer draw failed: " ..
                    tostring(drawErr)
                )
            end

            FF_vehicleSpeedDrawQueued = false
        end)
    end
)

RegisterList(
    "FFVehicleSelection",
    "Select Vehicle",
    "Choose a vehicle model",
    { "Adder", "Sultan", "Elegy RH8", "Zentorno", "Kuruma" },
    function(index)
        selectedVehicle = index
    end
)

RegisterButton("FFSpawnSelectedVehicle", "Spawn Selected Vehicle", "Spawn the selected vehicle model", SpawnSelectedVehicle)
RegisterButton("FFDeleteVehicle", "Delete Current Vehicle", "Delete the vehicle you are currently using", DeleteCurrentVehicle)

--========================================================
-- ANIMATED / SCROLLING VEHICLE LICENSE PLATE
--========================================================

stalkerCloneSettings.vehiclePlate.textFeature = FeatureMgr.AddFeature(
    stalkerCloneSettings.vehiclePlate.textFeatureHash,
    "License Plate Text",
    eFeatureType.InputText,
    "Type the text to display on your vehicle plate (long text scrolls when animation is enabled)",
    function(feature)
        stalkerCloneSettings.vehiclePlate.desiredText = feature:GetStringValue() or ""
    end,
    true
)
stalkerCloneSettings.vehiclePlate.textFeature:SetStringValue(stalkerCloneSettings.vehiclePlate.desiredText)

RegisterButton(
    "FFApplyVehiclePlateText",
    "Apply License Plate Text",
    "Apply the first 8 characters of your text as a normal, non-animated plate",
    function()
        local vehiclePointer = GTA.GetLocalVehicle()
        if not vehiclePointer then
            Logger.LogError("You must be inside a vehicle to apply a license plate")
            return
        end

        local vehicleHandle = GTA.PointerToHandle(vehiclePointer)
        local plateText = stalkerCloneSettings.vehiclePlate.desiredText or ""
        plateText = string.upper(plateText)
        if plateText == "" then
            Logger.LogError("Enter license plate text first")
            return
        end

        Natives.InvokeVoid(
            stalkerCloneSettings.vehiclePlate.setPlateTextHash,
            vehicleHandle,
            string.sub(plateText, 1, 8)
        )
        Logger.LogInfo("[FAKEST FLEX] Vehicle license plate text applied")
    end
)

stalkerCloneSettings.vehiclePlate.animationFeature = RegisterToggle(
    "FFAnimatedVehiclePlate",
    "Animated License Plate",
    "Scroll your custom license plate text across the vehicle's 8-character plate display",
    function(feature)
        stalkerCloneSettings.vehiclePlate.scrollIndex = 1
        stalkerCloneSettings.vehiclePlate.lastVehicle = 0

        if feature:IsToggled() then
            Logger.LogInfo("[FAKEST FLEX] Animated license plate enabled")
        else
            local vehiclePointer = GTA.GetLocalVehicle()
            local plateText = string.upper(stalkerCloneSettings.vehiclePlate.desiredText or "")
            if vehiclePointer and plateText ~= "" then
                Natives.InvokeVoid(
                    stalkerCloneSettings.vehiclePlate.setPlateTextHash,
                    GTA.PointerToHandle(vehiclePointer),
                    string.sub(plateText, 1, 8)
                )
            end
            Logger.LogInfo("[FAKEST FLEX] Animated license plate disabled")
        end
    end
)

stalkerCloneSettings.vehiclePlate.styleFeature = FeatureMgr.AddFeature(
    stalkerCloneSettings.vehiclePlate.styleFeatureHash,
    "Plate Text Animation Style",
    eFeatureType.Combo,
    "Choose how your custom license plate text animates",
    function(feature)
        stalkerCloneSettings.vehiclePlate.animationStyle = feature:GetListIndex() + 1
        stalkerCloneSettings.vehiclePlate.scrollIndex = 1
        stalkerCloneSettings.vehiclePlate.scrollDirection = 1
        stalkerCloneSettings.vehiclePlate.revealCount = 0
        stalkerCloneSettings.vehiclePlate.blinkVisible = true
        stalkerCloneSettings.vehiclePlate.flickerStep = 0
    end,
    true
)
stalkerCloneSettings.vehiclePlate.styleFeature:SetList({
    "Scrolling Marquee",
    "Blink On / Off",
    "Typewriter Reveal",
    "Reverse Scrolling",
    "Bouncing Text",
    "Flicker",
    "Static Text"
})
stalkerCloneSettings.vehiclePlate.styleFeature:SetListIndex(0)

stalkerCloneSettings.vehiclePlate.speedFeature = FeatureMgr.AddFeature(
    stalkerCloneSettings.vehiclePlate.speedFeatureHash,
    "Plate Scroll Speed",
    eFeatureType.SliderInt,
    "Set the delay between scrolling plate characters (milliseconds)",
    function(feature)
        stalkerCloneSettings.vehiclePlate.scrollDelay = feature:GetIntValue()
    end,
    true
)
stalkerCloneSettings.vehiclePlate.speedFeature:SetIntValue(350)
stalkerCloneSettings.vehiclePlate.speedFeature:SetLimitValues(100, 1500)

-- Cycle through every built-in GTA V license-plate design/color.
-- The native documentation lists six plate styles (indices 0 through 5).
stalkerCloneSettings.vehiclePlate.plateStyleCycleFeature = RegisterToggle(
    "FFBennysPlateStyleCycle",
    "Benny's Plate Style Cycle",
    "Automatically cycle through all six built-in license plate designs/colors",
    function(feature)
        stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex = 0
        stalkerCloneSettings.vehiclePlate.plateStyleCycleLastVehicle = 0
        if feature:IsToggled() then
            Logger.LogInfo("[FAKEST FLEX] License plate style cycling enabled")
        else
            Logger.LogInfo("[FAKEST FLEX] License plate style cycling disabled")
        end
    end
)

stalkerCloneSettings.vehiclePlate.plateStyleCycleSpeedFeature = FeatureMgr.AddFeature(
    stalkerCloneSettings.vehiclePlate.plateStyleCycleSpeedHash,
    "Plate Color Cycle Speed",
    eFeatureType.SliderInt,
    "Set the delay between plate design/color changes (milliseconds)",
    function(feature)
        stalkerCloneSettings.vehiclePlate.plateStyleCycleDelay = feature:GetIntValue()
    end,
    true
)
stalkerCloneSettings.vehiclePlate.plateStyleCycleSpeedFeature:SetIntValue(1500)
stalkerCloneSettings.vehiclePlate.plateStyleCycleSpeedFeature:SetLimitValues(250, 10000)

Script.RegisterLooped(function()
    if stalkerCloneSettings.vehiclePlate.plateStyleCycleFeature and
       stalkerCloneSettings.vehiclePlate.plateStyleCycleFeature:IsToggled() then

        local success, err = pcall(function()
            local vehiclePointer = GTA.GetLocalVehicle()

            if vehiclePointer then
                local vehicleHandle = GTA.PointerToHandle(vehiclePointer)

                if vehicleHandle and vehicleHandle ~= 0 and
                   Natives.InvokeBool(DOES_ENTITY_EXIST, vehicleHandle) then

                    if stalkerCloneSettings.vehiclePlate.plateStyleCycleLastVehicle ~= vehicleHandle then
                        stalkerCloneSettings.vehiclePlate.plateStyleCycleLastVehicle = vehicleHandle
                        stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex = 0
                    end

                    local plateCount = Natives.InvokeInt(
                        stalkerCloneSettings.vehiclePlate.getPlateStyleCountHash
                    )
                    if not plateCount or plateCount < 1 then
                        plateCount = 6
                    end

                    Natives.InvokeVoid(
                        stalkerCloneSettings.vehiclePlate.setPlateStyleHash,
                        vehicleHandle,
                        stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex
                    )

                    stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex =
                        stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex + 1

                    if stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex >= plateCount then
                        stalkerCloneSettings.vehiclePlate.plateStyleCycleIndex = 0
                    end
                end
            end
        end)

        if not success then
            Logger.LogError("[FAKEST FLEX] Plate style cycle error: " .. tostring(err))
            Script.Yield(1000)
        else
            Script.Yield(stalkerCloneSettings.vehiclePlate.plateStyleCycleDelay)
        end
    else
        Script.Yield(100)
    end
end)

-- GTA V's native plate display accepts up to 8 characters. The selected style
-- updates that 8-character display repeatedly while the animation toggle is enabled.
Script.RegisterLooped(function()
    if stalkerCloneSettings.vehiclePlate.animationFeature and
       stalkerCloneSettings.vehiclePlate.animationFeature:IsToggled() then

        local success, err = pcall(function()
            local vehiclePointer = GTA.GetLocalVehicle()
            local plateText = string.upper(stalkerCloneSettings.vehiclePlate.desiredText or "")

            if vehiclePointer and plateText ~= "" then
                local vehicleHandle = GTA.PointerToHandle(vehiclePointer)

                if vehicleHandle and vehicleHandle ~= 0 and
                   Natives.InvokeBool(DOES_ENTITY_EXIST, vehicleHandle) then

                    if stalkerCloneSettings.vehiclePlate.lastVehicle ~= vehicleHandle then
                        stalkerCloneSettings.vehiclePlate.lastVehicle = vehicleHandle
                        stalkerCloneSettings.vehiclePlate.scrollIndex = 1
                        stalkerCloneSettings.vehiclePlate.scrollDirection = 1
                        stalkerCloneSettings.vehiclePlate.revealCount = 0
                        stalkerCloneSettings.vehiclePlate.blinkVisible = true
                        stalkerCloneSettings.vehiclePlate.flickerStep = 0
                    end

                    local style = stalkerCloneSettings.vehiclePlate.animationStyle
                    local visibleText = ""
                    local paddedText = string.sub(plateText, 1, 8)
                    local sequence = plateText .. "        "

                    if style == 1 then
                        -- Scrolling marquee, including short phrases.
                        local startIndex = stalkerCloneSettings.vehiclePlate.scrollIndex
                        local scrollingSequence = sequence .. plateText
                        visibleText = string.sub(scrollingSequence, startIndex, startIndex + 7)
                        if #visibleText < 8 then
                            visibleText = visibleText .. string.rep(" ", 8 - #visibleText)
                        end
                        stalkerCloneSettings.vehiclePlate.scrollIndex = startIndex + 1
                        if stalkerCloneSettings.vehiclePlate.scrollIndex > (#plateText + 8) then
                            stalkerCloneSettings.vehiclePlate.scrollIndex = 1
                        end

                    elseif style == 2 then
                        -- Blink the whole plate text on and off.
                        if stalkerCloneSettings.vehiclePlate.blinkVisible then
                            visibleText = paddedText
                        else
                            visibleText = "        "
                        end
                        stalkerCloneSettings.vehiclePlate.blinkVisible =
                            not stalkerCloneSettings.vehiclePlate.blinkVisible

                    elseif style == 3 then
                        -- Typewriter: reveal one more character each update, then restart.
                        local reveal = stalkerCloneSettings.vehiclePlate.revealCount + 1
                        if reveal > #plateText then
                            reveal = 0
                        end
                        stalkerCloneSettings.vehiclePlate.revealCount = reveal
                        visibleText = string.sub(plateText, 1, math.min(reveal, 8))

                    elseif style == 4 then
                        -- Reverse the phrase and scroll it across the plate.
                        local reversedText = string.reverse(plateText)
                        local reverseSequence = reversedText .. "        " .. reversedText
                        local startIndex = stalkerCloneSettings.vehiclePlate.scrollIndex
                        visibleText = string.sub(reverseSequence, startIndex, startIndex + 7)
                        if #visibleText < 8 then
                            visibleText = visibleText .. string.rep(" ", 8 - #visibleText)
                        end
                        stalkerCloneSettings.vehiclePlate.scrollIndex = startIndex + 1
                        if stalkerCloneSettings.vehiclePlate.scrollIndex > (#reversedText + 8) then
                            stalkerCloneSettings.vehiclePlate.scrollIndex = 1
                        end

                    elseif style == 5 then
                        -- Bounce the visible window left-to-right and right-to-left.
                        local maxStart = math.max(1, #plateText + 1)
                        local startIndex = stalkerCloneSettings.vehiclePlate.scrollIndex
                        visibleText = string.sub(sequence .. plateText, startIndex, startIndex + 7)
                        if #visibleText < 8 then
                            visibleText = visibleText .. string.rep(" ", 8 - #visibleText)
                        end
                        startIndex = startIndex + stalkerCloneSettings.vehiclePlate.scrollDirection
                        if startIndex >= maxStart then
                            startIndex = maxStart
                            stalkerCloneSettings.vehiclePlate.scrollDirection = -1
                        elseif startIndex <= 1 then
                            startIndex = 1
                            stalkerCloneSettings.vehiclePlate.scrollDirection = 1
                        end
                        stalkerCloneSettings.vehiclePlate.scrollIndex = startIndex

                    elseif style == 6 then
                        -- Brief electronic-style flicker: two visible updates, one blank.
                        local flickerStep = stalkerCloneSettings.vehiclePlate.flickerStep + 1
                        if flickerStep > 3 then
                            flickerStep = 1
                        end
                        stalkerCloneSettings.vehiclePlate.flickerStep = flickerStep
                        if flickerStep == 3 then
                            visibleText = "        "
                        else
                            visibleText = paddedText
                        end

                    else
                        -- Static text (still controlled by the master animation toggle).
                        visibleText = paddedText
                    end

                    Natives.InvokeVoid(
                        stalkerCloneSettings.vehiclePlate.setPlateTextHash,
                        vehicleHandle,
                        visibleText
                    )
                end
            end
        end)

        if not success then
            Logger.LogError("[FAKEST FLEX] Animated license plate error: " .. tostring(err))
            Script.Yield(500)
        else
            Script.Yield(stalkerCloneSettings.vehiclePlate.scrollDelay)
        end
    else
        Script.Yield(100)
    end
end)

--========================================================
-- VEHICLE NEON COLOR TOGGLE
--========================================================

FF_vehicleNeonFeature = RegisterToggle(
    "FFCycleVehicleNeon",
    "Mexican Cycle Vehicle Neon Lights",
    "Continuously cycle vehicle neon lights through green, white, and red",
    function(feature)
        if feature:IsToggled() then
            if FF_vehicleNeonFlashFeature and FF_vehicleNeonFlashFeature:IsToggled() then
                FF_vehicleNeonFlashFeature:Toggle(false)
            end
            vehicleNeonColorIndex = 1
            Logger.LogInfo("[FAKEST FLEX] Vehicle neon cycling enabled")
        else
            Logger.LogInfo("[FAKEST FLEX] Vehicle neon cycling disabled")
        end
    end
)

--========================================================
-- VEHICLE NEON SPEED SLIDER
--========================================================

FF_vehicleNeonSpeedFeature = FeatureMgr.AddFeature(
    Utils.Joaat("FFVehicleNeonSpeed"),
    "Neon Cycle Speed",
    eFeatureType.SliderInt,
    "Control the delay between neon color changes (milliseconds)",
    function(feature)
        VEHICLE_NEON_DELAY = feature:GetIntValue()
    end,
    true
)

FF_vehicleNeonSpeedFeature:SetIntValue(1000)
FF_vehicleNeonSpeedFeature:SetLimitValues(VEHICLE_NEON_MIN_DELAY, VEHICLE_NEON_MAX_DELAY)


--========================================================
-- VEHICLE NEON FLASH ANIMATION STYLES
--========================================================

FF_vehicleNeonFlashStyleFeature = FeatureMgr.AddFeature(
    Utils.Joaat("FFVehicleNeonFlashStyle"),
    "Neon Flash Animation Style",
    eFeatureType.Combo,
    "Choose a flashing neon-light animation for your vehicle",
    function(feature)
        FF_VEHICLE_NEON_FLASH.style = feature:GetListIndex() + 1
        FF_VEHICLE_NEON_FLASH.phase = 0
        FF_VEHICLE_NEON_FLASH.colorIndex = 1
    end,
    true
)
FF_vehicleNeonFlashStyleFeature:SetList({
    "Police Red / Blue",
    "Ambulance Red / White",
    "Fire Truck Red / Orange",
    "Miami Cyan / Pink",
    "Jiggy Gang Teal / Gold",
    "Rainbow Chase",
    "White Strobe",
    "Red Alert Pulse",
    "Disco Party",
    "Double Blue Flash",
    "Clockwise Neon Circle",
    "Counter-Clockwise Neon Circle",
    "Front-to-Back Sweep",
    "Left / Right Alternating",
    "Front / Rear Alternating",
    "Opposite Sides Cross-Flash",
    "Jiggy Teal / Gold Circle",
    "Rainbow Side Circle",
    "Four-Side Emergency Sweep",
    "Double-Side Party Pulse"
})
FF_vehicleNeonFlashStyleFeature:SetListIndex(0)

FF_vehicleNeonFlashFeature = RegisterToggle(
    "FFVehicleNeonFlash",
    "Neon Flash Animation",
    "Enable the selected animated neon-light pattern on your current vehicle",
    function(feature)
        FF_VEHICLE_NEON_FLASH.enabled = feature:IsToggled()
        FF_VEHICLE_NEON_FLASH.phase = 0
        FF_VEHICLE_NEON_FLASH.colorIndex = 1

        if FF_VEHICLE_NEON_FLASH.enabled then
            -- Prevent the older Mexican color cycle from fighting this animation.
            if FF_vehicleNeonFeature and FF_vehicleNeonFeature:IsToggled() then
                FF_vehicleNeonFeature:Toggle(false)
            end
            Logger.LogInfo("[FAKEST FLEX] Neon flash animation enabled")
        else
            Logger.LogInfo("[FAKEST FLEX] Neon flash animation disabled")
        end
    end
)

FF_vehicleNeonFlashSpeedFeature = FeatureMgr.AddFeature(
    Utils.Joaat("FFVehicleNeonFlashSpeed"),
    "Neon Flash Speed",
    eFeatureType.SliderInt,
    "Set the time between neon flash steps (milliseconds)",
    function(feature)
        FF_VEHICLE_NEON_FLASH.speed = feature:GetIntValue()
    end,
    true
)
FF_vehicleNeonFlashSpeedFeature:SetIntValue(250)
FF_vehicleNeonFlashSpeedFeature:SetLimitValues(75, 2000)

--========================================================
-- VEHICLE HEADLIGHT COLOR TOGGLE
--========================================================

FF_vehicleHeadlightFeature = RegisterToggle(
    "FFCycleVehicleHeadlights",
    "Mexican Cycle Headlight Colors",
    "Continuously cycle xenon headlights through green, white, and red",
    function(feature)
        if feature:IsToggled() then
            vehicleHeadlightColorIndex = 1
            Logger.LogInfo("[FAKEST FLEX] Headlight color cycling enabled")
        else
            Logger.LogInfo("[FAKEST FLEX] Headlight color cycling disabled")
        end
    end
)

--========================================================
-- VEHICLE HEADLIGHT SPEED SLIDER
--========================================================

FF_vehicleHeadlightSpeedFeature = FeatureMgr.AddFeature(
    Utils.Joaat("FFVehicleHeadlightSpeed"),
    "Headlight Cycle Speed",
    eFeatureType.SliderInt,
    "Control the delay between headlight color changes (milliseconds)",
    function(feature)
        VEHICLE_HEADLIGHT_DELAY = feature:GetIntValue()
    end,
    true
)

FF_vehicleHeadlightSpeedFeature:SetIntValue(1000)
FF_vehicleHeadlightSpeedFeature:SetLimitValues(VEHICLE_HEADLIGHT_MIN_DELAY, VEHICLE_HEADLIGHT_MAX_DELAY)

--========================================================
-- VEHICLE NEON COLOR BACKGROUND LOOP
--========================================================

Script.RegisterLooped(function()
    if FF_vehicleNeonFeature and FF_vehicleNeonFeature:IsToggled() then
        local success, err = pcall(ApplyNextVehicleNeonColor)

        if not success then
            Logger.LogError("[FAKEST FLEX] Vehicle neon error: " .. tostring(err))
            Script.Yield(500)
        else
            Script.Yield(VEHICLE_NEON_DELAY)
        end
    else
        Script.Yield(100)
    end
end)

--========================================================
-- VEHICLE NEON FLASH ANIMATION LOOP
--========================================================

Script.RegisterLooped(function()
    if FF_vehicleNeonFlashFeature and FF_vehicleNeonFlashFeature:IsToggled() then
        local success, err = pcall(function()
            local vehiclePointer = GTA.GetLocalVehicle()

            if not vehiclePointer then
                return
            end

            local vehicleHandle = GTA.PointerToHandle(vehiclePointer)
            if not vehicleHandle or vehicleHandle == 0 or
               not Natives.InvokeBool(DOES_ENTITY_EXIST, vehicleHandle) then
                return
            end

            if FF_VEHICLE_NEON_FLASH.lastVehicle ~= vehicleHandle then
                FF_VEHICLE_NEON_FLASH.lastVehicle = vehicleHandle
                FF_VEHICLE_NEON_FLASH.phase = 0
                FF_VEHICLE_NEON_FLASH.colorIndex = 1
            end

            local phase = FF_VEHICLE_NEON_FLASH.phase
            local style = FF_VEHICLE_NEON_FLASH.style
            local red, green, blue = 255, 0, 0
            local enabled = true
            local palette = {
                {255, 0, 0},       -- red
                {0, 80, 255},       -- blue
                {255, 255, 255},    -- white
                {255, 90, 0},       -- orange
                {0, 220, 255},      -- cyan
                {255, 0, 180},      -- pink
                {0, 220, 170},      -- teal
                {255, 190, 0},      -- gold
                {0, 255, 40},       -- green
                {150, 0, 255},      -- purple
                {255, 255, 0}       -- yellow
            }

            if style == 1 then
                -- Police: alternate red and blue.
                local c = palette[(phase % 2 == 0) and 1 or 2]
                red, green, blue = c[1], c[2], c[3]
            elseif style == 2 then
                -- Ambulance: alternate red and white.
                local c = palette[(phase % 2 == 0) and 1 or 3]
                red, green, blue = c[1], c[2], c[3]
            elseif style == 3 then
                -- Fire truck: alternate red and orange.
                local c = palette[(phase % 2 == 0) and 1 or 4]
                red, green, blue = c[1], c[2], c[3]
            elseif style == 4 then
                -- Miami: cyan and hot pink.
                local c = palette[(phase % 2 == 0) and 5 or 6]
                red, green, blue = c[1], c[2], c[3]
            elseif style == 5 then
                -- Jiggy Gang signature: diamond teal and gold.
                local c = palette[(phase % 2 == 0) and 7 or 8]
                red, green, blue = c[1], c[2], c[3]
            elseif style == 6 then
                -- Rainbow chase.
                local c = palette[(phase % #palette) + 1]
                red, green, blue = c[1], c[2], c[3]
            elseif style == 7 then
                -- White strobe: two flashes followed by a short blackout.
                red, green, blue = 255, 255, 255
                enabled = (phase % 4 == 0 or phase % 4 == 1)
            elseif style == 8 then
                -- Red alert pulse.
                red, green, blue = 255, 0, 0
                enabled = (phase % 3 ~= 2)
            elseif style == 9 then
                -- Disco party: cycle a bright multicolor palette with brief dark beats.
                local c = palette[(phase % #palette) + 1]
                red, green, blue = c[1], c[2], c[3]
                enabled = (phase % 5 ~= 4)
            elseif style == 10 then
                -- Double blue flash with a white pause.
                local sequence = {
                    {0, 80, 255, true},
                    {0, 80, 255, false},
                    {0, 80, 255, true},
                    {0, 80, 255, false},
                    {255, 255, 255, false},
                    {255, 255, 255, false}
                }
                local c = sequence[(phase % #sequence) + 1]
                red, green, blue, enabled = c[1], c[2], c[3], c[4]
            elseif style >= 11 and FF_VEHICLE_NEON_SIDE_PATTERNS[style] then
                -- Directional animations switch individual neon sides instead of all four together.
                local pattern = FF_VEHICLE_NEON_SIDE_PATTERNS[style]
                local step = pattern[(phase % #pattern) + 1]
                local c = palette[step.color]
                red, green, blue = c[1], c[2], c[3]

                Natives.InvokeVoid(SET_VEHICLE_NEON_COLOUR, vehicleHandle, red, green, blue)
                for neonIndex = 0, 3 do
                    Natives.InvokeVoid(SET_VEHICLE_NEON_ENABLED, vehicleHandle, neonIndex, false)
                end
                for _, sideIndex in ipairs(step.sides) do
                    Natives.InvokeVoid(SET_VEHICLE_NEON_ENABLED, vehicleHandle, sideIndex, true)
                end
            end

            if style < 11 then
                Natives.InvokeVoid(SET_VEHICLE_NEON_COLOUR, vehicleHandle, red, green, blue)
                for neonIndex = 0, 3 do
                    Natives.InvokeVoid(SET_VEHICLE_NEON_ENABLED, vehicleHandle, neonIndex, enabled)
                end
            end

            FF_VEHICLE_NEON_FLASH.phase = phase + 1
        end)

        if not success then
            Logger.LogError("[FAKEST FLEX] Neon flash animation error: " .. tostring(err))
            Script.Yield(500)
        else
            Script.Yield(FF_VEHICLE_NEON_FLASH.speed)
        end
    else
        Script.Yield(100)
    end
end)

--========================================================
-- VEHICLE HEADLIGHT COLOR BACKGROUND LOOP
--========================================================

Script.RegisterLooped(function()
    if FF_vehicleHeadlightFeature and FF_vehicleHeadlightFeature:IsToggled() then
        local success, err = pcall(ApplyNextVehicleHeadlightColor)

        if not success then
            Logger.LogError("[FAKEST FLEX] Vehicle headlight error: " .. tostring(err))
            Script.Yield(500)
        else
            Script.Yield(VEHICLE_HEADLIGHT_DELAY)
        end
    else
        Script.Yield(100)
    end
end)

--========================================================
-- VISUAL & FUN FEATURES
--========================================================

RegisterButton("FFWelcomeMessage", "Welcome Message", "Display the FAKEST FLEX welcome message", WelcomeMessage)
RegisterButton("FFContentFireworks", "Firework Show", "Launch fireworks around your character", StartFireworkShow)
RegisterButton("FFConfettiEffect", "Confetti Effect", "Trigger a celebration effect", ConfettiEffect)
RegisterButton("FFRandomOutfit", "Random Outfit Variation", "Cycle through available outfit variations", RandomOutfitVariation)
RegisterButton("FFPlayerSpotlight", "Player Spotlight", "Create a spotlight effect around your character", PlayerSpotlight)

--========================================================
-- PLAYER TAB
--========================================================

ClickGUI.AddPlayerTab("Fakest Flex", function()

    -- FLAG FORMATION
    if ClickGUI.BeginCustomChildWindow("Flag Formation") then
        local selectedPlayer = Utils.GetSelectedPlayer()

        ClickGUI.RenderFeature(Utils.Joaat("FFSpawnFlagSelection"))
        if selectedPlayer ~= nil then
            ClickGUI.RenderFeature(PLAYER_FLAG_FEATURE_HASH, selectedPlayer)
        end

        ClickGUI.RenderFeature(Utils.Joaat("FFFollowFlagSelection"))
        if selectedPlayer ~= nil then
            ClickGUI.RenderFeature(PLAYER_FLAG_FOLLOW_HASH, selectedPlayer)
            ClickGUI.RenderFeature(PLAYER_FLAG_STOP_HASH, selectedPlayer)
        end

        ClickGUI.RenderFeature(Utils.Joaat("FFVehicleTailLightFlagSelection"))
        if selectedPlayer ~= nil then
            ClickGUI.RenderFeature(PLAYER_VEHICLE_FLAGS_HASH, selectedPlayer)
        end

        ClickGUI.RenderFeature(Utils.Joaat("ClearMexicanFlags"))

        ClickGUI.EndCustomChildWindow()
    end

    -- TROLLING
    if ClickGUI.BeginCustomChildWindow("Trolling") then
        local selectedPlayer = Utils.GetSelectedPlayer()

        if selectedPlayer ~= nil then
            ClickGUI.RenderFeature(stalkerCloneSettings.countFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.animationFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.playerFeatureHash, selectedPlayer)
            ClickGUI.RenderFeature(stalkerCloneSettings.animationToggleFeatureHash, selectedPlayer)
            ClickGUI.RenderFeature(stalkerCloneSettings.godModeFeatureHash, selectedPlayer)
            ClickGUI.RenderFeature(stalkerCloneSettings.stopFollowingFeatureHash, selectedPlayer)
            ClickGUI.RenderFeature(stalkerCloneSettings.hostileFeatureHash, selectedPlayer)
            ClickGUI.RenderFeature(PLAYER_VISUAL_EXPLOSION_HASH, selectedPlayer)
            ClickGUI.RenderFeature(PLAYER_VISUAL_EXPLOSION_LOOP_HASH, selectedPlayer)
        end

        -- Explosion selection, followed immediately by the passenger spawn action.
        ClickGUI.RenderFeature(Utils.Joaat("FFExplosionType"))

        if selectedPlayer ~= nil then
            ClickGUI.RenderFeature(PLAYER_TROLLING_PASSENGER_HASH, selectedPlayer)
        end

        -- Passenger NPC management controls.
        ClickGUI.RenderFeature(Utils.Joaat("FFPassengerNPCGodMode"))
        ClickGUI.RenderFeature(Utils.Joaat("FFPassengerNPCBehavior"))
        ClickGUI.RenderFeature(Utils.Joaat("FFClearPassengerNPCs"))

        ClickGUI.EndCustomChildWindow()
    end

end) -- IMPORTANT: Closes the PLAYER TAB callback

--========================================================
-- MAIN FAKEST FLEX TAB
--========================================================

ClickGUI.AddTab("Fakest Flex", function()

    if ClickGUI.BeginCustomChildWindow("FAKEST FLEX | NAVIGATION") then
        ClickGUI.RenderFeature(Utils.Joaat("FFMenuWorldObjects"))
        ClickGUI.RenderFeature(Utils.Joaat("FFMenuPlayer"))
        ClickGUI.RenderFeature(Utils.Joaat("FFMenuVehicle"))
        ClickGUI.RenderFeature(Utils.Joaat("FFMenuVisualFun"))
        ClickGUI.EndCustomChildWindow()
    end

    if activeSubMenu == "World & Objects" then
        if ClickGUI.BeginCustomChildWindow("WORLD & OBJECTS") then
            ImGui.Text("FLAG FORMATIONS")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFContentFlagCircle"))
            ClickGUI.RenderFeature(Utils.Joaat("FFContentFlagWall"))

            ImGui.Spacing()
            ImGui.Text("OBJECT SPAWNER")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFPropCategory"))
            ClickGUI.RenderFeature(Utils.Joaat("FFObjectSelection"))
            ClickGUI.RenderFeature(Utils.Joaat("FFSpawnSelectedObject"))
            ClickGUI.RenderFeature(Utils.Joaat("FFPlaceSelectedObject"))
            ClickGUI.RenderFeature(Utils.Joaat("FFContentClearObjects"))
            ClickGUI.EndCustomChildWindow()
        end

    elseif activeSubMenu == "Player" then
        if ClickGUI.BeginCustomChildWindow("PLAYER FEATURES") then
            ImGui.Text("PLAYER INFORMATION & NAVIGATION")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFContentCoordinates"))
            ClickGUI.RenderFeature(Utils.Joaat("FFPlayerHeading"))
            ClickGUI.RenderFeature(Utils.Joaat("FFPlayerInformation"))
            ClickGUI.RenderFeature(Utils.Joaat("FFCopyCoordinates"))
            ClickGUI.RenderFeature(Utils.Joaat("FFContentWaypoint"))

            ImGui.Spacing()
            ImGui.Text("DUFFEL BAG CUSTOMIZATION")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFDesignerDuffelBagCycle"))

            ImGui.Spacing()
            ImGui.Text("WEAPON CUSTOMIZATION")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFCycleWeaponTint"))
            ClickGUI.RenderFeature(Utils.Joaat("FFWeaponTintSpeed"))
            ClickGUI.EndCustomChildWindow()
        end

    elseif activeSubMenu == "Vehicle" then
        if ClickGUI.BeginCustomChildWindow("VEHICLE FEATURES") then
            ImGui.Text("VEHICLE MAINTENANCE & PERFORMANCE")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFRepairVehicle"))
            ClickGUI.RenderFeature(Utils.Joaat("FFCleanVehicle"))
            ClickGUI.RenderFeature(Utils.Joaat("FFFlipVehicle"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleSpeed"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleSpeedUnit"))

            ImGui.Spacing()
            ImGui.Text("LICENSE PLATE CUSTOMIZATION")
            ImGui.Separator()
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.textFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.applyFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.animationFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.styleFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.speedFeatureHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.plateStyleCycleToggleHash)
            ClickGUI.RenderFeature(stalkerCloneSettings.vehiclePlate.plateStyleCycleSpeedHash)

            ImGui.Spacing()
            ImGui.Text("VEHICLE SPAWNER")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleSelection"))
            ClickGUI.RenderFeature(Utils.Joaat("FFSpawnSelectedVehicle"))
            ClickGUI.RenderFeature(Utils.Joaat("FFDeleteVehicle"))

            ImGui.Spacing()
            ImGui.Text("NEON & LIGHTING")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFCycleVehicleNeon"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleNeonSpeed"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleNeonFlashStyle"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleNeonFlash"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleNeonFlashSpeed"))
            ClickGUI.RenderFeature(Utils.Joaat("FFCycleVehicleHeadlights"))
            ClickGUI.RenderFeature(Utils.Joaat("FFVehicleHeadlightSpeed"))
            ClickGUI.EndCustomChildWindow()
        end

    elseif activeSubMenu == "Visual & Fun" then
        if ClickGUI.BeginCustomChildWindow("VISUAL & FUN") then
            ImGui.Text("CELEBRATIONS & EFFECTS")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFWelcomeMessage"))
            ClickGUI.RenderFeature(Utils.Joaat("FFContentFireworks"))
            ClickGUI.RenderFeature(Utils.Joaat("FFConfettiEffect"))

            ImGui.Spacing()
            ImGui.Text("CHARACTER EFFECTS")
            ImGui.Separator()
            ClickGUI.RenderFeature(Utils.Joaat("FFRandomOutfit"))
            ClickGUI.RenderFeature(Utils.Joaat("FFPlayerSpotlight"))
            ClickGUI.EndCustomChildWindow()
        end
    end
end)

--========================================================
-- SCRIPT LOADED
--========================================================

Logger.LogInfo([=[
▄▄                                 ▄▄        ▄▄                              ▄▄                    ▄▄            
  ▄▄▄▄▄███   ▄▄▄▄▄▄    ▄▄▄▄   ▄▄▄    ▄▄▄▄▄███   ▄▄▄▄███   ▄▄▄▄▄▄▄▄▄▄▄▄▄        ▄▄▄▄▄███   ▄▄         ▄▄▄▄▄███  ▄▄▄   ▄▄▄ 
▄█▓▓▀▀▀███ ▄█▓▓▀▀▓█▄▄  ██▓█   ████ ▄█▓▓▀▀▀███ ▄███▀▀███   ░▒▀██▓▓▀▀▀███      ▄█▓▓▀▀▀███ ▄█▓█       ▄█▓▓▀▀▀███ ██▓█   ████
█▓▒█ ▄▄ ▀▀ █▓▒█   ▓▒▄▄ █▓▒█  ▄▓▒██ █▓▒█ ▄▄ ▀▀ ▀██▄▄▄▄▓▄▄     █▓▒█    ▀▀      █▓▒█ ▄▄ ▀▀ █▓▒█       █▓▒█ ▄▄ ▀▀ ▀▓▒▄▄ ▄▓▒▀▀
▓▒░▒▓██    ▓▒░░▒▓▓██▓█ ▓▒░░▒▓▓█▀▀  ▓▒░▒▓██      ▀▀▀▀▀▓▓▓█    ▓▒░█            ▓▒░▒▓██    ▓▒░█       ▓▒░▒▓██     ▄░░▒▓▓█▌▌ 
▒░██ ▀▀    ▒░██   ▓▒▓█ ▒░██  ▓▓▄▄  ▒░██ ▀▀            ░▒█    ▒░██            ▒░██ ▀▀    ▒░██       ▒░██ ▀▀    ▒░█▀▀ ▀▓▒▌▌
░███       ░███  ▐▒▒█  ░███  ░▒▒▌▌ ░██▀▄  ▄░█ ░▄    ▄░░▄▀    ░███            ░███       ░██▀▄      ░██▀▄  ▄░█ ░███   ▒▒▌▌
▀███        ▀██  █░▒█  ▓▓██  ░░▒█   ▀████████ ██████░▄▀      ▀███            ▀███        ▀██████▄▀  ▀████████  ▀██   ░▒██
  ▀                                       ▀██ █▄▀              ▀               ▀                          ▀██            
]=])
Logger.LogInfo("========================================")
Logger.LogInfo("FAKEST FLEX")
Logger.LogInfo("JIGGY GANG FOREVER")
Logger.LogInfo("========================================")

GUI.AddToast(
    "FAKEST FLEX",
    "Script loaded successfully! 💎",
    5000,
    eToastPos.TOP_RIGHT
)


--========================================================
-- FAKEST FLEX | HIDDEN DEVELOPER PRESENCE EASTER EGG
--========================================================
-- Detects the developer's Rockstar account in the current session.
-- Each running copy of Fakest Flex checks for this account and
-- displays one toast when the developer first appears.
-- The toast/sound will not repeat until the developer leaves
-- and joins another session (or re-enters the current session).

FF_developerRockstarId = 268060108
FF_developerPresenceDetected = false
FF_developerPresencePlayer = nil

Script.RegisterLooped(function()
    FF_developerPresencePlayer = Players.GetByRockstarId(
        FF_developerRockstarId
    )

    if FF_developerPresencePlayer ~= nil then
        if not FF_developerPresenceDetected then
            GUI.AddToast(
                "FAKEST FLEX LUA",
                "Fakest Flex Lua Dev is in the Session 💎",
                6000,
                eToastPos.TOP_RIGHT
            )

            PlayWelcomeSound()

            FF_developerPresenceDetected = true

            Logger.LogInfo(
                "[FAKEST FLEX] Developer detected in the current session"
            )
        end
    else
        -- Re-arm the notification after the developer leaves.
        FF_developerPresenceDetected = false
        FF_developerPresencePlayer = nil
    end

    -- Check twice per second for quick join detection without
    -- constantly polling the player list every frame.
    Script.Yield(500)
end)

--========================================================
-- AUTOMATIC GTA V WELCOME NOTIFICATION
--========================================================

FF_welcomeNotificationShown = false

Script.RegisterLooped(function()
    if not FF_welcomeNotificationShown then
        Script.Yield(1500)

        ShowWelcomeNotification()

        FF_welcomeNotificationShown = true
    end

    Script.Yield(1000)
end)


--========================================================
-- FAKEST FLEX | AUTOMATIC SCALEFORM WELCOME SCREEN
--========================================================
-- The Scaleform is prepared in a native loop, but DRAW is
-- performed from Cherax's ON_PRESENT event (once per frame).
-- This avoids intermittent drawing caused by a yielded loop.

FF_scaleformWelcomeHandle = 0
FF_scaleformWelcomeStarted = false
FF_scaleformWelcomeStartTime = 0
FF_scaleformWelcomeRequested = false
FF_scaleformWelcomeReleasePtr = 0
FF_scaleformWelcomeRenderHandler = 0
FF_scaleformWelcomeDrawQueued = false
FF_scaleformWelcomeReadyToDraw = false

Script.RegisterLooped(function()
    if not FF_scaleformWelcomeRequested then
        FF_scaleformWelcomeHandle = Natives.InvokeInt(
            0xC514489CFB8AF806, -- REQUEST_SCALEFORM_MOVIE_INSTANCE
            "mp_big_message_freemode"
        )
        FF_scaleformWelcomeRequested = true
    end

    if FF_scaleformWelcomeHandle ~= 0 then
        if Natives.InvokeBool(
            0x85F01B8D5B90570E, -- HAS_SCALEFORM_MOVIE_LOADED
            FF_scaleformWelcomeHandle
        ) then
            if not FF_scaleformWelcomeStarted then
                if Natives.InvokeBool(
                    0xF6E48914C7A8694E, -- BEGIN_SCALEFORM_MOVIE_METHOD
                    FF_scaleformWelcomeHandle,
                    "SHOW_SHARD_CENTERED_MP_MESSAGE"
                ) then
                    Natives.InvokeVoid(
                        0x77FE3402004CD1B0, -- SCALEFORM_MOVIE_METHOD_ADD_PARAM_LITERAL_STRING
                        "~b~FAKEST FLEX"
                    )
                    local welcomePlayerName = GetLocalGTAPlayerName()
                    Natives.InvokeVoid(
                        0x77FE3402004CD1B0, -- SCALEFORM_MOVIE_METHOD_ADD_PARAM_LITERAL_STRING
                        "~w~Welcome, " .. welcomePlayerName .. "!"
                    )
                    Natives.InvokeVoid(
                        0xC3D0841A0CC546A6, -- SCALEFORM_MOVIE_METHOD_ADD_PARAM_INT
                        5000
                    )
                    Natives.InvokeVoid(
                        0xC6796A8FFA375E53 -- END_SCALEFORM_MOVIE_METHOD
                    )

                    FF_scaleformWelcomeStartTime = Natives.InvokeInt(
                        0x9CD27B0045628463 -- GET_GAME_TIMER
                    )
                    FF_scaleformWelcomeStarted = true
                    FF_scaleformWelcomeReadyToDraw = false

                    -- Play the real GTA Online mansion AI Angel greeting.
                    PlayAngelWelcomeVoice()

                    -- Draw the movie in the actual frame-present callback,
                    -- rather than from this yielding background loop.
                    FF_scaleformWelcomeRenderHandler = EventMgr.RegisterHandler(
                        eLuaEvent.ON_PRESENT,
                        function()
                            -- ON_PRESENT is a render-thread callback. Do not
                            -- invoke GTA natives directly from this callback.
                            -- Queue the draw operation onto Cherax's native thread.
                            if FF_scaleformWelcomeStarted and
                                FF_scaleformWelcomeReadyToDraw and
                                FF_scaleformWelcomeHandle ~= 0 and
                                not FF_scaleformWelcomeDrawQueued then

                                FF_scaleformWelcomeDrawQueued = true

                                Script.QueueJob(function()
                                    if FF_scaleformWelcomeStarted and
                                        FF_scaleformWelcomeHandle ~= 0 then
                                        local drawOk, drawErr = pcall(function()
                                            Natives.InvokeVoid(
                                                0x61BB1D9B3A95D802, -- SET_SCRIPT_GFX_DRAW_ORDER
                                                7
                                            )
                                            Natives.InvokeVoid(
                                                0x0DF606929C105BE1, -- DRAW_SCALEFORM_MOVIE_FULLSCREEN
                                                FF_scaleformWelcomeHandle,
                                                255,
                                                255,
                                                255,
                                                255,
                                                0
                                            )
                                        end)

                                        if not drawOk then
                                            Logger.LogError(
                                                "[FAKEST FLEX] Scaleform draw failed: " ..
                                                tostring(drawErr)
                                            )
                                        end
                                    end

                                    FF_scaleformWelcomeDrawQueued = false
                                end)
                            end
                        end
                    )

                    Logger.LogInfo("[FAKEST FLEX] Scaleform welcome screen started")
                end
            end

            -- Give the Scaleform a short warm-up period after its message
            -- method is submitted before beginning frame drawing.
            if FF_scaleformWelcomeStarted and
                not FF_scaleformWelcomeReadyToDraw and
                Natives.InvokeInt(0x9CD27B0045628463) -
                FF_scaleformWelcomeStartTime >= 250 then
                FF_scaleformWelcomeReadyToDraw = true
            end

            if FF_scaleformWelcomeStarted and
                Natives.InvokeInt(0x9CD27B0045628463) -
                FF_scaleformWelcomeStartTime >= 6500 then

                -- Stop frame rendering before releasing the movie.
                if FF_scaleformWelcomeRenderHandler and
                    FF_scaleformWelcomeRenderHandler ~= 0 then
                    EventMgr.RemoveHandler(FF_scaleformWelcomeRenderHandler)
                    FF_scaleformWelcomeRenderHandler = 0
                end

                -- SET_SCALEFORM_MOVIE_AS_NO_LONGER_NEEDED takes int*.
                FF_scaleformWelcomeReleasePtr = Memory.AllocInt()

                if FF_scaleformWelcomeReleasePtr and
                    FF_scaleformWelcomeReleasePtr ~= 0 then
                    Memory.WriteInt(
                        FF_scaleformWelcomeReleasePtr,
                        FF_scaleformWelcomeHandle
                    )

                    local releaseOk, releaseErr = pcall(function()
                        Natives.InvokeVoid(
                            0x1D132D614DD86811, -- SET_SCALEFORM_MOVIE_AS_NO_LONGER_NEEDED
                            FF_scaleformWelcomeReleasePtr
                        )
                    end)

                    Memory.Free(FF_scaleformWelcomeReleasePtr)
                    FF_scaleformWelcomeReleasePtr = 0

                    if not releaseOk then
                        Logger.LogError(
                            "[FAKEST FLEX] Scaleform release failed: " ..
                            tostring(releaseErr)
                        )
                    end
                else
                    Logger.LogError(
                        "[FAKEST FLEX] Could not allocate Scaleform release pointer"
                    )
                end

                FF_scaleformWelcomeHandle = 0
                FF_scaleformWelcomeStarted = false
                FF_scaleformWelcomeReadyToDraw = false
            end
        end
    end

    Script.Yield(0)
end)

--========================================================
-- FAKEST FLEX AUTO-UPDATER
-- Checks the public release repository and downloads newer
-- obfuscated builds to a separate folder. It does not hot-reload
-- or overwrite the currently running script.
--========================================================

FFUpdater = FFUpdater or {}
FFUpdater.currentVersion = "1.0.0"
FFUpdater.versionUrl = "https://raw.githubusercontent.com/FakeFlexing/Fakest-Flex-Releases/main/version.txt"
FFUpdater.releaseUrl = "https://raw.githubusercontent.com/FakeFlexing/Fakest-Flex-Releases/main/Fakest_Flex.lua"
FFUpdater.started = false

function FFUpdater.Notify(message, duration)
    Logger.LogInfo("[FAKEST FLEX UPDATER] " .. tostring(message))
    pcall(GUI.AddToast, "Fakest Flex Updater", tostring(message), duration or 7000)
end

function FFUpdater.Fetch(url)
    local request = Curl.Easy()
    if not request then
        return nil, "Could not create a Curl request"
    end

    request:Setopt(eCurlOption.CURLOPT_URL, url)
    request:Perform()

    -- QueueJob runs in a native thread, where Script.Yield is supported.
    while not request:GetFinished() do
        Script.Yield(100)
    end

    -- No custom write function is configured, so GetResponse returns
    -- the response body as documented by the Cherax API.
    local curlCode, responseBody = request:GetResponse()
    if curlCode ~= eCurlCode.CURLE_OK then
        return nil, "Curl failed with code " .. tostring(curlCode)
    end

    if type(responseBody) ~= "string" or responseBody == "" then
        return nil, "The server returned an empty response"
    end

    return responseBody
end

function FFUpdater.IsNewer(remoteVersion, currentVersion)
    local remoteMajor, remoteMinor, remotePatch = string.match(
        remoteVersion,
        "^(%d+)%.(%d+)%.(%d+)$"
    )
    local currentMajor, currentMinor, currentPatch = string.match(
        currentVersion,
        "^(%d+)%.(%d+)%.(%d+)$"
    )

    if not remoteMajor or not currentMajor then
        return false
    end

    remoteMajor = tonumber(remoteMajor)
    remoteMinor = tonumber(remoteMinor)
    remotePatch = tonumber(remotePatch)
    currentMajor = tonumber(currentMajor)
    currentMinor = tonumber(currentMinor)
    currentPatch = tonumber(currentPatch)

    if remoteMajor ~= currentMajor then
        return remoteMajor > currentMajor
    end
    if remoteMinor ~= currentMinor then
        return remoteMinor > currentMinor
    end
    return remotePatch > currentPatch
end

function FFUpdater.CheckAndDownload()
    if FFUpdater.started then
        return
    end
    FFUpdater.started = true

    Script.QueueJob(function()
        FFUpdater.Notify("Checking for updates...")

        local versionBody, versionError = FFUpdater.Fetch(FFUpdater.versionUrl)
        if not versionBody then
            FFUpdater.Notify("Update check failed: " .. tostring(versionError))
            return
        end

        local remoteVersion = string.match(versionBody, "(%d+%.%d+%.%d+)")
        if not remoteVersion then
            FFUpdater.Notify("The online version file is invalid")
            return
        end

        if not FFUpdater.IsNewer(remoteVersion, FFUpdater.currentVersion) then
            FFUpdater.Notify("You're up to date (v" .. FFUpdater.currentVersion .. ")")
            return
        end

        -- Clearly show the installed script version and the available release.
        FFUpdater.Notify(
            "Update available: v" .. FFUpdater.currentVersion .. " -> v" .. remoteVersion,
            9000
        )

        local rootPath = FileMgr.GetMenuRootPath()
        if type(rootPath) ~= "string" or rootPath == "" then
            FFUpdater.Notify("Could not locate the Cherax menu folder")
            return
        end

        local updateDirectory = rootPath:gsub("[\\/]+$", "") .. "\\FakestFlexUpdates"

        -- CreateDir is documented to ensure the directory exists. Some builds
        -- may report false when the directory is already present, so don't
        -- abort here; attempt the file write and report that result separately.
        local directoryCreated = FileMgr.CreateDir(updateDirectory)
        Logger.LogInfo("[FAKEST FLEX UPDATER] Update folder: " .. updateDirectory)
        Logger.LogInfo("[FAKEST FLEX UPDATER] CreateDir result: " .. tostring(directoryCreated))

        local safeVersion = string.gsub(remoteVersion, "%.", "_")
        -- Cherax successfully writes this release content with a .txt extension,
        -- but the same content fails when the destination ends in .lua.
        -- The inspected Cherax FileMgr API documents DeleteFile, ReadFileContent,
        -- and WriteFileContent, but does not document a rename/move operation.
        -- Do not call an undocumented rename function; stage as .txt for now.
        local updatePath = updateDirectory .. "\\Fakest_Flex_Update_" .. safeVersion .. ".txt"

        if FileMgr.DoesFileExist(updatePath) then
            local stagedContent = FileMgr.ReadFileContent(updatePath)
            if type(stagedContent) == "string" and #stagedContent > 1000 then
                FFUpdater.Notify(
                    "v" .. remoteVersion .. " is already saved here: " .. updatePath .. " | Rename .txt to .lua to load it.",
                    10000
                )
                return
            end
        end

        FFUpdater.Notify("Downloading v" .. remoteVersion .. "...")
        local releaseBody, releaseError = FFUpdater.Fetch(FFUpdater.releaseUrl)
        if not releaseBody then
            FFUpdater.Notify("Download failed: " .. tostring(releaseError))
            return
        end

        -- Diagnose the exact response before deciding whether to reject it.
        -- These values show whether the body is unexpectedly small or
        -- contains the raw-GitHub 404 text.
        local releaseBytes = #releaseBody
        local contains404Text =
            string.find(releaseBody, "404: Not Found", 1, true) ~= nil
        local belowMinimumSize = releaseBytes < 1000

        Logger.LogInfo("[FAKEST FLEX UPDATER] Release response bytes: " .. tostring(releaseBytes))
        Logger.LogInfo("[FAKEST FLEX UPDATER] Below minimum size (1000): " .. tostring(belowMinimumSize))
        Logger.LogInfo("[FAKEST FLEX UPDATER] Contains 404 text: " .. tostring(contains404Text))

        -- The downloaded Lua release can contain this same 404 marker
        -- inside its own updater code. Do not reject it based on that text.
        -- The minimum-size check still rejects the usual tiny error response.
        if belowMinimumSize then
            FFUpdater.Notify("The release file appears missing or incomplete")
            return
        end

        Logger.LogInfo("[FAKEST FLEX UPDATER] Downloaded bytes: " .. tostring(#releaseBody))
        Logger.LogInfo("[FAKEST FLEX UPDATER] Saving release as TXT: " .. updatePath)

        local saveOk = FileMgr.WriteFileContent(updatePath, releaseBody, false)
        Logger.LogInfo("[FAKEST FLEX UPDATER] TXT write result: " .. tostring(saveOk))

        local savedExists = FileMgr.DoesFileExist(updatePath)
        Logger.LogInfo("[FAKEST FLEX UPDATER] TXT exists after save: " .. tostring(savedExists))

        if not saveOk or not savedExists then
            FFUpdater.Notify("Could not save the downloaded update. Check updater logs.")
            return
        end

        local savedBody = FileMgr.ReadFileContent(updatePath)
        local savedBytes = type(savedBody) == "string" and #savedBody or -1
        local contentMatches = savedBody == releaseBody
        Logger.LogInfo("[FAKEST FLEX UPDATER] Downloaded bytes: " .. tostring(#releaseBody))
        Logger.LogInfo("[FAKEST FLEX UPDATER] Saved bytes: " .. tostring(savedBytes))
        Logger.LogInfo("[FAKEST FLEX UPDATER] Full content matches: " .. tostring(contentMatches))

        if not contentMatches then
            FFUpdater.Notify("The update file was saved but verification failed")
            return
        end

        FFUpdater.Notify(
            "Update v" .. remoteVersion .. " saved to: " .. updatePath .. " | Rename .txt to .lua before loading.",
            12000
        )

    end)
end

-- Start one update check when Fakest Flex loads.
FFUpdater.CheckAndDownload()

