-- =====================================================================
-- Siwa Oasis - World Wonder (Civilization VI)
-- Ancient Era (Currency). Flat Desert tile only.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Type + building
-- ---------------------------------------------------------------------
INSERT INTO Types (Type, Kind) VALUES
	('BUILDING_SIWA_OASIS',        'KIND_BUILDING'),
	('ABILITY_SIWA_DESERT_RIDERS', 'KIND_ABILITY');

INSERT INTO Buildings (
	BuildingType, Name, Description, Quote,
	PrereqTech, Cost, AdvisorType,
	MaxWorldInstances, IsWonder, RequiresPlacement,
	Housing, ObsoleteEra
) VALUES (
	'BUILDING_SIWA_OASIS',
	'LOC_BUILDING_SIWA_OASIS_NAME',
	'LOC_BUILDING_SIWA_OASIS_DESCRIPTION',
	'LOC_BUILDING_SIWA_OASIS_QUOTE',
	'TECH_CURRENCY', 400, 'ADVISOR_RELIGIOUS',
	1, 1, 1,
	2, 'ERA_RENAISSANCE'
);

-- Placement: flat Desert only (no Desert Hills, no Floodplains).
INSERT INTO Building_ValidTerrains (BuildingType, TerrainType) VALUES
	('BUILDING_SIWA_OASIS', 'TERRAIN_DESERT');

-- +2 Faith, +2 Culture (Temple of the Oracle of Amun).
INSERT INTO Building_YieldChanges (BuildingType, YieldType, YieldChange) VALUES
	('BUILDING_SIWA_OASIS', 'YIELD_FAITH',   2),
	('BUILDING_SIWA_OASIS', 'YIELD_CULTURE', 2);

-- +2 Great Prophet, +1 Great Merchant points per turn.
INSERT INTO Building_GreatPersonPoints (BuildingType, GreatPersonClassType, PointsPerTurn) VALUES
	('BUILDING_SIWA_OASIS', 'GREAT_PERSON_CLASS_PROPHET',  2),
	('BUILDING_SIWA_OASIS', 'GREAT_PERSON_CLASS_MERCHANT', 1);

-- ---------------------------------------------------------------------
-- Modifiers
-- ---------------------------------------------------------------------
INSERT INTO BuildingModifiers (BuildingType, ModifierId) VALUES
	('BUILDING_SIWA_OASIS', 'SIWA_DESERT_TILE_YIELDS'),
	('BUILDING_SIWA_OASIS', 'SIWA_DESERT_CITY_GROWTH'),
	('BUILDING_SIWA_OASIS', 'SIWA_TRADE_ROUTE_CAPACITY'),
	('BUILDING_SIWA_OASIS', 'SIWA_INTERNATIONAL_TRADE_GOLD'),
	('BUILDING_SIWA_OASIS', 'SIWA_GRANT_DESERT_RIDERS');

INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
	-- +1 Food +1 Production on Oasis and unimproved flat Desert in this city (stacks with Petra).
	('SIWA_DESERT_TILE_YIELDS',       'MODIFIER_CITY_PLOT_YIELDS_ADJUST_PLOT_YIELD',               'SIWA_REQSET_OASIS_OR_OPEN_DESERT'),
	-- +15% growth in this city and in every city founded on Desert / Desert Hills.
	('SIWA_DESERT_CITY_GROWTH',       'MODIFIER_PLAYER_CITIES_ADJUST_CITY_GROWTH',                 'SIWA_REQSET_DESERT_CITY'),
	-- +1 Trade Route capacity.
	('SIWA_TRADE_ROUTE_CAPACITY',     'MODIFIER_PLAYER_ADJUST_TRADE_ROUTE_CAPACITY',               NULL),
	-- +3 Gold on international trade routes from this city.
	('SIWA_INTERNATIONAL_TRADE_GOLD', 'MODIFIER_SINGLE_CITY_ADJUST_TRADE_ROUTE_YIELD_FOR_INTERNATIONAL', NULL),
	-- Recon + cavalry units gain the Desert Riders ability.
	('SIWA_GRANT_DESERT_RIDERS',      'MODIFIER_PLAYER_UNITS_GRANT_ABILITY',                       NULL);

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
	('SIWA_DESERT_TILE_YIELDS',       'YieldType',   'YIELD_FOOD,YIELD_PRODUCTION'),
	('SIWA_DESERT_TILE_YIELDS',       'Amount',      '1,1'),
	('SIWA_DESERT_CITY_GROWTH',       'Amount',      '15'),
	('SIWA_TRADE_ROUTE_CAPACITY',     'Amount',      '1'),
	('SIWA_INTERNATIONAL_TRADE_GOLD', 'YieldType',   'YIELD_GOLD'),
	('SIWA_INTERNATIONAL_TRADE_GOLD', 'Amount',      '3'),
	('SIWA_GRANT_DESERT_RIDERS',      'AbilityType', 'ABILITY_SIWA_DESERT_RIDERS');

-- ---------------------------------------------------------------------
-- Unit ability: Desert Riders (Alexander's march to Siwa)
-- +1 Movement and +10 HP healing per turn when on Desert / Desert Hills.
-- ---------------------------------------------------------------------
INSERT INTO TypeTags (Type, Tag) VALUES
	('ABILITY_SIWA_DESERT_RIDERS', 'CLASS_RECON'),
	('ABILITY_SIWA_DESERT_RIDERS', 'CLASS_LIGHT_CAVALRY'),
	('ABILITY_SIWA_DESERT_RIDERS', 'CLASS_HEAVY_CAVALRY'),
	('ABILITY_SIWA_DESERT_RIDERS', 'CLASS_RANGED_CAVALRY');

INSERT INTO UnitAbilities (UnitAbilityType, Name, Description, Inactive) VALUES
	('ABILITY_SIWA_DESERT_RIDERS',
	 'LOC_ABILITY_SIWA_DESERT_RIDERS_NAME',
	 'LOC_ABILITY_SIWA_DESERT_RIDERS_DESCRIPTION',
	 1);

INSERT INTO UnitAbilityModifiers (UnitAbilityType, ModifierId) VALUES
	('ABILITY_SIWA_DESERT_RIDERS', 'SIWA_DESERT_RIDERS_MOVEMENT'),
	('ABILITY_SIWA_DESERT_RIDERS', 'SIWA_DESERT_RIDERS_HEAL');

INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
	('SIWA_DESERT_RIDERS_MOVEMENT', 'MODIFIER_PLAYER_UNIT_ADJUST_MOVEMENT',      'SIWA_REQSET_UNIT_ON_DESERT'),
	('SIWA_DESERT_RIDERS_HEAL',     'MODIFIER_PLAYER_UNIT_ADJUST_HEAL_PER_TURN', 'SIWA_REQSET_UNIT_ON_DESERT');

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
	('SIWA_DESERT_RIDERS_MOVEMENT', 'Amount', '1'),
	('SIWA_DESERT_RIDERS_HEAL',     'Amount', '10'),
	('SIWA_DESERT_RIDERS_HEAL',     'Type',   'ALL');

-- ---------------------------------------------------------------------
-- Requirements
-- ---------------------------------------------------------------------
INSERT INTO RequirementSets (RequirementSetId, RequirementSetType) VALUES
	('SIWA_REQSET_OASIS_OR_OPEN_DESERT', 'REQUIREMENTSET_TEST_ANY'),
	('SIWA_REQSET_OPEN_DESERT',          'REQUIREMENTSET_TEST_ALL'),
	('SIWA_REQSET_DESERT_CITY',          'REQUIREMENTSET_TEST_ANY'),
	('SIWA_REQSET_UNIT_ON_DESERT',       'REQUIREMENTSET_TEST_ANY');

INSERT INTO RequirementSetRequirements (RequirementSetId, RequirementId) VALUES
	('SIWA_REQSET_OASIS_OR_OPEN_DESERT', 'SIWA_REQ_PLOT_IS_OASIS'),
	('SIWA_REQSET_OASIS_OR_OPEN_DESERT', 'SIWA_REQ_OPEN_DESERT_MET'),
	('SIWA_REQSET_OPEN_DESERT',          'SIWA_REQ_PLOT_IS_DESERT'),
	('SIWA_REQSET_OPEN_DESERT',          'SIWA_REQ_PLOT_UNIMPROVED'),
	('SIWA_REQSET_DESERT_CITY',          'SIWA_REQ_CITY_HAS_SIWA'),
	('SIWA_REQSET_DESERT_CITY',          'SIWA_REQ_PLOT_IS_DESERT'),
	('SIWA_REQSET_DESERT_CITY',          'SIWA_REQ_PLOT_IS_DESERT_HILLS'),
	('SIWA_REQSET_UNIT_ON_DESERT',       'SIWA_REQ_PLOT_IS_DESERT'),
	('SIWA_REQSET_UNIT_ON_DESERT',       'SIWA_REQ_PLOT_IS_DESERT_HILLS');

INSERT INTO Requirements (RequirementId, RequirementType, Inverse) VALUES
	('SIWA_REQ_PLOT_IS_OASIS',        'REQUIREMENT_PLOT_FEATURE_TYPE_MATCHES', 0),
	('SIWA_REQ_OPEN_DESERT_MET',      'REQUIREMENT_REQUIREMENTSET_IS_MET',     0),
	('SIWA_REQ_PLOT_IS_DESERT',       'REQUIREMENT_PLOT_TERRAIN_TYPE_MATCHES', 0),
	('SIWA_REQ_PLOT_IS_DESERT_HILLS', 'REQUIREMENT_PLOT_TERRAIN_TYPE_MATCHES', 0),
	('SIWA_REQ_PLOT_UNIMPROVED',      'REQUIREMENT_PLOT_HAS_ANY_IMPROVEMENT',  1),
	('SIWA_REQ_CITY_HAS_SIWA',        'REQUIREMENT_CITY_HAS_BUILDING',         0);

INSERT INTO RequirementArguments (RequirementId, Name, Value) VALUES
	('SIWA_REQ_PLOT_IS_OASIS',        'FeatureType',      'FEATURE_OASIS'),
	('SIWA_REQ_OPEN_DESERT_MET',      'RequirementSetId', 'SIWA_REQSET_OPEN_DESERT'),
	('SIWA_REQ_PLOT_IS_DESERT',       'TerrainType',      'TERRAIN_DESERT'),
	('SIWA_REQ_PLOT_IS_DESERT_HILLS', 'TerrainType',      'TERRAIN_DESERT_HILLS'),
	('SIWA_REQ_CITY_HAS_SIWA',        'BuildingType',     'BUILDING_SIWA_OASIS');
