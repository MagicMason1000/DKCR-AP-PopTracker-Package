-- This is stored separately because of how large it is and how often I use/change it. This is loaded immediately by archipelago.lua. 

function ApplySlotData(APWorldData) -- Takes APWorldData table provided by the AP World and uses it to automatically adjust randomizer settings in the pack.
	local abled = {"Disabled", "Enabled"} -- used only for debug logging
    local setting = { -- Easy list of item codes for the various settings.
		GoalOption = Tracker:FindObjectForCode("setting_goal"),
		GoldenTemple = Tracker:FindObjectForCode("setting_golden_temple"),
        RareOrbAmount = Tracker:FindObjectForCode("setting_orb_amount"),

        NormalClears = Tracker:FindObjectForCode("setting_normal_clears"),
		MMEnabled = Tracker:FindObjectForCode("setting_mirror_mode"),
		MMShards = Tracker:FindObjectForCode("setting_mirror_shards"),
        PPLocations = Tracker:FindObjectForCode("setting_pp_locations"),
        PPBosses = Tracker:FindObjectForCode("setting_pp_bosses"),
        KONGLetters = Tracker:FindObjectForCode("setting_kong"),

        BossReq1 = Tracker:FindObjectForCode("setting_bossReq1"),
        BossReq2 = Tracker:FindObjectForCode("setting_bossReq2"),
        BossReq3 = Tracker:FindObjectForCode("setting_bossReq3"),
        BossReq4 = Tracker:FindObjectForCode("setting_bossReq4"),
        BossReq5 = Tracker:FindObjectForCode("setting_bossReq5"),
        BossReq6 = Tracker:FindObjectForCode("setting_bossReq6"),
        BossReq7 = Tracker:FindObjectForCode("setting_bossReq7"),
        BossReq8 = Tracker:FindObjectForCode("setting_bossReq8"),

        LetterReq1 = Tracker:FindObjectForCode("setting_kReq1"),
        LetterReq2 = Tracker:FindObjectForCode("setting_kReq2"),
        LetterReq3 = Tracker:FindObjectForCode("setting_kReq3"),
        LetterReq4 = Tracker:FindObjectForCode("setting_kReq4"),
        LetterReq5 = Tracker:FindObjectForCode("setting_kReq5"),
        LetterReq6 = Tracker:FindObjectForCode("setting_kReq6"),
        LetterReq7 = Tracker:FindObjectForCode("setting_kReq7"),
        LetterReq8 = Tracker:FindObjectForCode("setting_kReq8"),

        Key1 = Tracker:FindObjectForCode("setting_key1"),
        Key2 = Tracker:FindObjectForCode("setting_key2"),
        Key3 = Tracker:FindObjectForCode("setting_key3"),
        Key4 = Tracker:FindObjectForCode("setting_key4"),
        Key5 = Tracker:FindObjectForCode("setting_key5"),
        Key6 = Tracker:FindObjectForCode("setting_key6"),
        Key7 = Tracker:FindObjectForCode("setting_key7"),
        Key8 = Tracker:FindObjectForCode("setting_key8"),

        KLevels = Tracker:FindObjectForCode("setting_k_levels"),

        TABronze = Tracker:FindObjectForCode("setting_ta_bronze"),
        TASilver = Tracker:FindObjectForCode("setting_ta_silver"),
        TAGold = Tracker:FindObjectForCode("setting_ta_gold"),
        TAShinyGold = Tracker:FindObjectForCode("setting_ta_shiny_gold"),

        BundlePP = Tracker:FindObjectForCode("setting_bundle_pp"),
        BundleKONG = Tracker:FindObjectForCode("setting_bundle_kong"),
        BundleClears = Tracker:FindObjectForCode("setting_bundle_clear"),
        BundleMirror = Tracker:FindObjectForCode("setting_bundle_mirror"),
        BundleTA = Tracker:FindObjectForCode("setting_bundle_ta"),

        SmogClear = Tracker:FindObjectForCode("setting_smog_clear"),
        LOL = Tracker:FindObjectForCode("setting_lolReq"),
        FactoryButton = Tracker:FindObjectForCode("setting_factory_button"),
        FeatheryCompanion = Tracker:FindObjectForCode("setting_fc")
    }
	local item = {
		FactoryButton = Tracker:FindObjectForCode("factory_button")
	}
	local slotData = { -- populates full table of all slotdata provided by the AP World connection.
		GoalOption = APWorldData["goal_option"],
		KLevelsToGoal = APWorldData["k_level_requirement"],
		GoldenTemple = APWorldData["golden_temple"],
		RareOrbAmount = APWorldData["rare_orbs"],

		NormalClears = APWorldData["level_clear_type_resolved"]["Normal"],
		MMClears = APWorldData["level_clear_type_resolved"]["Mirror Mode"],
		MMShards = APWorldData["mirror_mode_shards"],
		TAClears = APWorldData["level_clear_type_resolved"]["Time Attack"],
		TABronze = APWorldData["time_attack_resolved"]["Bronze"],
		TASilver = APWorldData["time_attack_resolved"]["Silver"],
		TAGold = APWorldData["time_attack_resolved"]["Gold"],
		TAShinyGold = APWorldData["time_attack_resolved"]["Shiny Gold"],

		PPLocations = APWorldData["puzzle_pieces"],
		PPBosses = APWorldData["puzzle_pieces_unlock_bosses"],
		MaxPP = APWorldData["puzzle_piece_amount"],
		
		BossReq1 = APWorldData["jungle_boss_access"],
		BossReq2 = APWorldData["beach_boss_access"],
		BossReq3 = APWorldData["ruins_boss_access"],
		BossReq4 = APWorldData["cave_boss_access"],
		BossReq5 = APWorldData["forest_boss_access"],
		BossReq6 = APWorldData["cliff_boss_access"],
		BossReq7 = APWorldData["factory_boss_access"],
		BossReq8 = APWorldData["volcano_boss_access"],
		
		LettersEnabled = APWorldData["kong_letter"],
		KLevelsEnabled = APWorldData["k_level"],
		LettersUnlockKs = APWorldData["kong_letter_unlock_k_level"],

		LetterReq1 = APWorldData["jungle_k_level_access"],
		LetterReq2 = APWorldData["beach_k_level_access"],
		LetterReq3 = APWorldData["ruins_k_level_access"],
		LetterReq4 = APWorldData["cave_k_level_access"],
		LetterReq5 = APWorldData["forest_k_level_access"],
		LetterReq6 = APWorldData["cliff_k_level_access"],
		LetterReq7 = APWorldData["factory_k_level_access"],
		LetterReq8 = APWorldData["volcano_k_level_access"],

		MaxLetters1 = APWorldData["jungle_kong_letter_amount"],
		MaxLetters2 = APWorldData["beach_kong_letter_amount"],
		MaxLetters3 = APWorldData["ruins_kong_letter_amount"],
		MaxLetters4 = APWorldData["cave_kong_letter_amount"],
		MaxLetters5 = APWorldData["forest_kong_letter_amount"],
		MaxLetters6 = APWorldData["cliff_kong_letter_amount"],
		MaxLetters7 = APWorldData["factory_kong_letter_amount"],
		MaxLetters8 = APWorldData["volcano_kong_letter_amount"],

		BundleKONG = APWorldData["world_kong_bundle"],
		BundlePP = APWorldData["world_puzzle_piece_bundle"],
		BundleClearsMirror = APWorldData["world_cleared_mirror"],
		BundleClearsNormal = APWorldData["world_cleared"],
		BundleClearsTA = APWorldData["world_cleared_time_attack"],

		Key1 = APWorldData["sunset_shore_key"],
		Key2 = APWorldData["blowhole_bound_key"],
		Key3 = APWorldData["damp_dungeon_key"],
		Key4 = APWorldData["mole_patrol_key"],
		Key5 = APWorldData["springy_spores_key"],
		Key6 = APWorldData["precarious_plateau_key"],
		Key7 = APWorldData["handy_hazards_key"],
		Key8 = APWorldData["smokey_peak_key"],

		SmogClear = APWorldData["smog_clear"],
		FactoryButtons = APWorldData["factory_buttons"],
		LoL = APWorldData["lift_off_launch"],
		Squawks = APWorldData["squawks"]
	}

	-- MARK: Goals
	-- Goal Requirement
	-- 0 = Triple T
	-- 1 = Golden Temple
	-- 2 = All K Levels
	if (setting.GoalOption and slotData.GoalOption) then
		setting.GoalOption.CurrentStage = slotData.GoalOption
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: set Goal setting to %s", slotData.GoalOption))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Goal setting.\n\tsetting.GoalOption = %s\n\tslotData.GoalOption = %s", setting.GoalOption, slotData.GoalOption))
	end
	
	-- Golden Temple Enabled setting
	if (setting.GoldenTemple and slotData.GoldenTemple) then
		setting.GoldenTemple.CurrentStage = slotData.GoldenTemple
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Golden Temple enabled setting set to %s (%s)", slotData.GoldenTemple, abled[1 + slotData.GoldenTemple]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Golden Temple setting.\n\tsetting.GoldenTemple = %s\n\tslotData.GoldenTemple = %s", setting.GoldenTemple, slotData.GoldenTemple))
	end
	
	-- Rare Orb entrance requirement
	if (setting.RareOrbAmount and slotData.RareOrbAmount) then
		setting.RareOrbAmount.CurrentStage = slotData.RareOrbAmount
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Golden Temple Orb Requirement set to %s Rare Orbs", slotData.RareOrbAmount))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil on Rare Orb req setting.\n\tsetting.RareOrbAmount = %s\n\tslotData.RareOrbAmount = %s", setting.RareOrbAmount, slotData.RareOrbAmount))
	end

	-- MARK: PPs
	-- Puzzle Piece locations enabled setting
	if (setting.PPLocations and slotData.PPLocations) then
		setting.PPLocations.CurrentStage = slotData.PPLocations
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Puzzle Pieces enabled setting set to %s (%s)", slotData.PPLocations, abled[1 + slotData.PPLocations]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Puzzle Pieces enabled setting.\n\tsetting.PPLocations = %s\n\tslotData.PPLocations = %s", setting.PPLocations, slotData.PPLocations))
	end
	
	-- Puzzle Pieces Unlock Bosses setting
	if (setting.PPBosses and slotData.PPBosses) then
		setting.PPBosses.CurrentStage = slotData.PPBosses
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Puzzle Pieces Unlock Bosses setting set to %s (%s)", slotData.PPBosses, abled[1 + slotData.PPBosses]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Puzzle Pieces Unlock Bosses setting.\n\tsetting.PPBosses = %s\n\tslotData.PPBosses = %s", setting.PPBosses, slotData.PPBosses))
	end

	-- Puzzle Piece Boss Requirement settings
	local ppReqs = {
		slotData.BossReq1,
		slotData.BossReq2,
		slotData.BossReq3,
		slotData.BossReq4,
		slotData.BossReq5,
		slotData.BossReq6,
		slotData.BossReq7,
		slotData.BossReq8
	}
	for world = 1, 8 do
		if setting.BossReq1 and ppReqs[world] then
			setting.BossReq1.AcquiredCount = ppReqs[world]
			if ENABLE_DEBUG_LOG then
				print(string.format("ApplySlotData: set boss requirement for World %s to %s Puzzle Pieces", world, ppReqs[world]))
			end
		elseif ENABLE_DEBUG_LOG then
			print(string.format(ERROR .. "ApplySlotData failed check nil for Puzzle Piece requirements.\n\tsetting.BossReq1 = %s\n\tworld = %s\n\tppReqs[world] = %s", setting.BossReq1, world, ppReqs[world]))
		end
	end

	-- MARK: Letters
	-- KONG Letters enabled setting
	if (setting.KONGLetters and slotData.LettersEnabled) then
		setting.KONGLetters.CurrentStage = slotData.LettersEnabled
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: KONG Letters enabled setting set to %s (%s)", slotData.LettersEnabled, abled[1 + slotData.LettersEnabled]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for KONG Letters enabled setting.\n\tsetting.KONGLetters = %s\n\tslotData.LettersEnabled = %s", setting.KONGLetters, slotData.LettersEnabled))
	end

	-- K Levels enabled setting
	if (setting.KLevels and slotData.KLevelsEnabled) then
		setting.KLevels.CurrentStage = slotData.KLevelsEnabled
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: K Levels enabled setting set to %s (%s)", slotData.KLevelsEnabled, abled[1 + slotData.KLevelsEnabled]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for K Levels enabled setting.\n\tsetting.KLevels = %s\n\tslotData.KLevelsEnabled = %s", setting.KLevels, slotData.KLevelsEnabled))
	end

	-- K Level Letter Requirement settings
	local kReqsData = {
		slotData.LetterReq1,
		slotData.LetterReq2,
		slotData.LetterReq3,
		slotData.LetterReq4,
		slotData.LetterReq5,
		slotData.LetterReq6,
		slotData.LetterReq7,
		slotData.LetterReq8
	}
	local kReqSettings = {
		setting.LetterReq1,
		setting.LetterReq2,
		setting.LetterReq3,
		setting.LetterReq4,
		setting.LetterReq5,
		setting.LetterReq6,
		setting.LetterReq7,
		setting.LetterReq8
	}
	for world = 1, 8 do
		if (kReqSettings[world] and kReqsData[world]) then
			kReqSettings[world].AcquiredCount = kReqsData[world]
			if ENABLE_DEBUG_LOG then
				print(string.format("ApplySlotData: set K Level requirement for World %s to %s KONG Letters", world, kReqsData[world]))
			end
		elseif ENABLE_DEBUG_LOG then
			print(string.format(ERROR .. "ApplySlotData failed check nil for K Level reqs.\n\tkReqSettings[%s] = %s\n\tkReqsData[%s] = %s", world, kReqSettings[world], world, kReqsData[world]))
		end
	end
	
	-- MARK: Clear Types
	-- Level Clear type settings
	if (setting.NormalClears and slotData.NormalClears) then
		setting.NormalClears.CurrentStage = slotData.NormalClears
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: set Normal Clear setting to %s (%s)", slotData.NormalClears, abled[1 + slotData.NormalClears]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Level Clear type settings.\n\tsetting.NormalClears = %s\n\tslotData.NormalClears = %s", setting.NormalClears, slotData.NormalClears))
	end

	-- Time Attack Enabled setting
	if (slotData.TAClears) then

		if (slotData.TAClears == 0) then
			if (setting.TABronze and setting.TASilver and setting.TAGold and setting.TAShinyGold) then
				setting.TABronze.CurrentStage = slotData.TABronze
				setting.TASilver.CurrentStage = slotData.TASilver
				setting.TAGold.CurrentStage = slotData.TAGold
				setting.TAShinyGold.CurrentStage = slotData.TAShinyGold
				if ENABLE_DEBUG_LOG then
					print(string.format("ApplySlotData: set Time Attack Bronze Medal setting to %s (%s)", slotData.TABronze, abled[1 + slotData.TABronze]))
					print(string.format("ApplySlotData: set Time Attack Silver Medal setting to %s (%s)", slotData.TASilver, abled[1 + slotData.TASilver]))
					print(string.format("ApplySlotData: set Time Attack Gold Medal setting to %s (%s)", slotData.TAGold, abled[1 + slotData.TAGold]))
					print(string.format("ApplySlotData: set Time Attack Shiny Gold Medal setting to %s (%s)", slotData.TAShinyGold, abled[1 + slotData.TAShinyGold]))
				end
			elseif ENABLE_DEBUG_LOG then
				print(string.format(ERROR .. "ApplySlotData failed check nil for Time Attack medals.\n\ttaBronzeObj = %s\n\ttaSilverObj = %s\n\ttaGoldObj = %s\n\ttaShinyGoldObj = %s", setting.TABronze, setting.TASilver, setting.TAGold, setting.TAShinyGold))
			end
		elseif ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Time Attack not enabled. Skipping medal settings."))		
		end
	
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Level Clear type settings.\n\tslotData.TAClears = %s", slotData.TAClears))
	end

	-- Mirror Mode Enabled setting
	if (setting.MMEnabled and slotData.MMClears) then
		setting.MMEnabled.CurrentStage = slotData.MMClears
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Mirror Mode enabled setting set to %s (%s)", slotData.MMClears, abled[1 + slotData.MMClears]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Mirror Mode enabled setting.\n\tsetting.MMEnabled = %s\n\tslotData.MMClears = %s", setting.MMEnabled, slotData.MMClears))
	end

	-- Mirror Mode Shard Amount setting
	if (setting.MMShards and slotData.MMShards) then
		if (slotData.MMShards == 0) then
			setting.MMShards.AcquiredCount = 1
		else
			setting.MMShards.AcquiredCount = slotData.MMShards
		end
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Mirror Mode unlock amount setting set to %s Mirror Shards", slotData.MMShards))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Mirror Shards setting.\n\tsetting.MMShards = %s\n\tslotData.MMShards = %s", setting.MMShards, slotData.MMShards))
	end

	-- Puzzle Piece Bundles
	if (setting.BundlePP and slotData.BundlePP) then
		setting.BundlePP.CurrentStage = slotData.BundlePP
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Puzzle Piece Bundle setting set to %s (%s)", slotData.BundlePP, abled[1 + slotData.BundlePP]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Puzzle Piece Bundle setting.\n\tsetting.BundlePP = %s\n\tslotData.BundlePP = %s", setting.BundlePP, slotData.BundlePP))
	end
	
	-- KONG Letters Bundles
	if (setting.BundleKONG and slotData.BundleKONG) then
		setting.BundleKONG.CurrentStage = slotData.BundleKONG
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Puzzle Piece Bundle setting set to %s (%s)", slotData.BundleKONG, abled[1 + slotData.BundleKONG]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Puzzle Piece Bundle setting.\n\tsetting.BundleKONG = %s\n\tslotData.BundleKONG = %s", setting.BundleKONG, slotData.BundleKONG))
	end

	-- MARK: Misc
	-- Map Key settings
	local keyData = {
		slotData.Key1,
		slotData.Key2,
		slotData.Key3,
		slotData.Key4,
		slotData.Key5,
		slotData.Key6,
		slotData.Key7,
		slotData.Key8
	}
	local keySettings = {
		setting.Key1,
		setting.Key2,
		setting.Key3,
		setting.Key4,
		setting.Key5,
		setting.Key6,
		setting.Key7,
		setting.Key8
	}
	for world = 1, 8 do
		if (keySettings[world] and keyData[world]) then
			keySettings[world].CurrentStage = keyData[world]
			if ENABLE_DEBUG_LOG then
				print(string.format("ApplySlotData: set Randomized Map Key option for World %s to %s (%s)", world, keyData[world], abled[1 + keyData[world]]))
			end
		elseif ENABLE_DEBUG_LOG then
			print(string.format(ERROR .. "ApplySlotData failed check nil for Map Key settings.\n\tkeySettings[%s] = %s\n\tkeyData[%s] = %s", world, keySettings[world], world, keyData[world]))
		end
	end

	-- Smog Clear required setting
	if setting.SmogClear and slotData.SmogClear then
		setting.SmogClear.CurrentStage = slotData.SmogClear
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Smog Clear required setting set to %s (%s)", slotData.SmogClear, abled[1 + slotData.SmogClear]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Smog Clear setting.\n\tsetting.SmogClear = %s\n\tslotData.SmogClear = %s", setting.SmogClear, slotData.SmogClear))
	end

	-- 7-R Required setting
	if setting.LOL and slotData.LoL then
		setting.LOL.CurrentStage = slotData.LoL
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: 7-R Required setting set to %s (%s)", slotData.LoL, abled[1 + slotData.LoL]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for 7-R setting.\n\tsetting.LOL = %s\n\tslotData.LoL = %s", setting.LOL, slotData.LoL))
	end
	
	-- Factory Button Amount setting
	if setting.FactoryButton and item.FactoryButton and slotData.FactoryButtons then
		setting.FactoryButton.AcquiredCount = slotData.FactoryButtons
		item.FactoryButton.MaxCount = slotData.FactoryButtons
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: 7-R Unlock amount setting set to %s Factory Buttons", slotData.FactoryButtons))
			print(string.format("ApplySlotData: Factory Button max item amount set to %s", slotData.FactoryButtons))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Factory Button setting.\n\tsetting.FactoryButton = %s\n\tsetting.FactoryButton = %s\n\tslotData.FactoryButtons = %s", setting.FactoryButton, item.FactoryButton, slotData.FactoryButtons))
	end
	
	-- Feathery Companion setting
	if setting.FeatheryCompanion and slotData.Squawks then
		setting.FeatheryCompanion.CurrentStage = slotData.Squawks
		SetSquawks() -- called from watch.lua
		if ENABLE_DEBUG_LOG then
			print(string.format("ApplySlotData: Squawks enabled setting set to %s (%s)", slotData.Squawks, abled[1 + slotData.Squawks]))
		end
	elseif ENABLE_DEBUG_LOG then
		print(string.format(ERROR .. "ApplySlotData failed check nil for Squawks setting.\n\tsetting.FeatheryCompanion = %s\n\tslotData.Squawks = %s", setting.FeatheryCompanion, slotData.Squawks))
	end
end