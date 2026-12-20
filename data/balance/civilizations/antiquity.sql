-- Aksum
UPDATE ModifierArguments
SET Value=2
WHERE Name='Amount' AND ModifierId='AKSUM_SYNCRETISM_EXPLORATION_TRADE_ROUTE_PRODUCTION';
UPDATE ModifierArguments
SET Value=3
WHERE Name='Amount' AND ModifierId='AKSUM_SYNCRETISM_MODERN_TRADE_ROUTE_PRODUCTION';

-- Assyria
UPDATE ModifierArguments
SET Value=3
WHERE Name='Amount' AND ModifierId='GIRRU_MOD_COMBAT';

-- Babylon
-- Remove its Settlement Limit penalty in every Age.
DELETE FROM TraitModifiers
WHERE TraitType='TRAIT_BABYLON_ABILITY' AND ModifierId='TRAIT_LESS_SETTLEMENT_CAP';

-- Greece
UPDATE ModifierArguments
SET Value=3
WHERE Name='Amount' AND ModifierId='MOD_GREECE_ACROPOLIS_PARTHENON_GOLD_PER_SUZERAIN';

-- Han
UPDATE ModifierArguments
SET Value=2
WHERE Name='Amount' AND ModifierId='HAN_SYNCRETISM_EXPLORATION_MOD_SCIENCE_PER_TRADITION';
UPDATE ModifierArguments
SET Value=3
WHERE Name='Amount' AND ModifierId='HAN_SYNCRETISM_MODERN_MOD_SCIENCE_PER_TRADITION';

-- Persia
-- Kara I and II: no Infantry Maintenance reduction.
DELETE FROM TraditionModifiers
WHERE ModifierId IN ('KARA_MOD_CLASS_INFANTRY_MAINTENANCE', 'KARA_II_MOD_CLASS_INFANTRY_MAINTENANCE');

-- Heian
UPDATE Adjacency_YieldChanges
SET YieldChange='1'
WHERE ID='JinjaAppealCharmingCulture';

-- Maurya
UPDATE ModifierArguments
SET Value=25
WHERE Name='Percent' AND ModifierId='MOD_MAURYA_MATHA_HAPPINESS';

-- Dhamma Thambha: the Celebration heal covers Cavalry only (the Charlemagne Celebration trigger's UnitTag).
INSERT OR REPLACE INTO ModifierArguments (ModifierId, Name, Value)
VALUES ('TRAIT_MOD_DHAMMA_THAMBHA_CELEBRATION_HEAL', 'UnitTag', 'UNIT_CLASS_CAVALRY');

-- Khmer
-- Ksekam Chamnon: -1 Happiness per Age in Cities other than the Capital (base -5).
UPDATE ModifierArguments
SET Value=-1
WHERE Name='Amount' AND ModifierId='TRAIT_MOD_KSEKAM_CHAMNON_CITY_HAPPINESS_PENALTY';
UPDATE ModifierArguments
SET Value='YIELD_GOLD, YIELD_SCIENCE'
WHERE Name='YieldType' AND ModifierId='KHMER_SYNCRETISM_WORKER_GOLD';
UPDATE ModifierArguments
SET Value='YIELD_GOLD, YIELD_SCIENCE'
WHERE Name='YieldType' AND ModifierId='KHMER_SYNCRETISM_WORKER_SCIENCE';

-- Silla
-- Alliance Trade Routes: Silla's and the Ally's shares are reduced.
UPDATE ModifierArguments
SET Value='50'
WHERE Name='SelfPercent' AND ModifierId='STRATEGIC_ALLIES_MOD_ALLIANCE_ROUTE_YIELDS';
UPDATE ModifierArguments
SET Value='15'
WHERE Name='OtherPercent' AND ModifierId IN ('STRATEGIC_ALLIES_MOD_ALLIANCE_ROUTE_YIELDS', 'THE_GOLDEN_ROAD_MOD_ALLIANCE_ROUTE_YIELDS');
UPDATE ModifierArguments
SET Value='25'
WHERE Name='OtherPercent' AND ModifierId='THE_GOLDEN_ROAD_II_MOD_ALLIANCE_ROUTE_YIELDS';

-- Tonga
-- Start bias: Coast 20 (base 15), Reefs and other aquatic Features 5 (base none).
UPDATE StartBiasTerrains
SET Score = 20
WHERE CivilizationType = 'CIVILIZATION_TONGA'
    AND TerrainType = 'TERRAIN_COAST';

INSERT OR REPLACE INTO StartBiasFeatureClasses (CivilizationType, FeatureClassType, Score)
SELECT 'CIVILIZATION_TONGA', 'FEATURE_CLASS_AQUATIC', 5
WHERE EXISTS (SELECT 1 FROM Civilizations WHERE CivilizationType = 'CIVILIZATION_TONGA');
