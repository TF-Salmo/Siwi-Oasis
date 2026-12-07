-- ============================================================
-- Siwa Oasis - Natural Wonder (Civilization VI)
-- Single-tile natural wonder, placed by the map generator on flat Desert.
-- Discovered on the map like any other natural wonder; it cannot be built.
-- ============================================================

-- Type
INSERT INTO Types (Type, Kind) VALUES
('FEATURE_SIWA_OASIS', 'KIND_FEATURE');

-- Feature
-- Passable and workable (like a normal oasis), fresh water, no city on it.
INSERT INTO Features
(FeatureType, Name, Description, Quote,
 NaturalWonder, Tiles, Impassable, Removable, Settlement,
 AddsFreshWater, Appeal, NoCoast, NoRiver,
 MinDistanceNW, FollowRulesInWB, AntiquityPriority)
VALUES
('FEATURE_SIWA_OASIS', 'LOC_FEATURE_SIWA_OASIS_NAME', 'LOC_FEATURE_SIWA_OASIS_DESCRIPTION', 'LOC_FEATURE_SIWA_OASIS_QUOTE',
 1, 1, 0, 0, 0,
 1, 2, 1, 1,
 8, 0, 2);

-- Placement: flat Desert only
INSERT INTO Feature_ValidTerrains (FeatureType, TerrainType) VALUES
('FEATURE_SIWA_OASIS', 'TERRAIN_DESERT');

-- Wonder tile yields: oasis base (+3 Food, +1 Gold) + the old wonder's +2 Faith, +2 Culture
INSERT INTO Feature_YieldChanges (FeatureType, YieldType, YieldChange) VALUES
('FEATURE_SIWA_OASIS', 'YIELD_FOOD',    3),
('FEATURE_SIWA_OASIS', 'YIELD_GOLD',    1),
('FEATURE_SIWA_OASIS', 'YIELD_FAITH',   2),
('FEATURE_SIWA_OASIS', 'YIELD_CULTURE', 2);

-- Every adjacent tile: +1 Food, +1 Gold (trade)
INSERT INTO Feature_AdjacentYields (FeatureType, YieldType, YieldChange) VALUES
('FEATURE_SIWA_OASIS', 'YIELD_FOOD', 1),
('FEATURE_SIWA_OASIS', 'YIELD_GOLD', 1);
