-- Aksum
UPDATE ModifierArguments
SET value=2
WHERE name='Amount' AND ModifierId='AKSUM_SYNCRETISM_EXPLORATION_TRADE_ROUTE_PRODUCTION';
UPDATE ModifierArguments
SET value=3
WHERE name='Amount' AND ModifierId='AKSUM_SYNCRETISM_MODERN_TRADE_ROUTE_PRODUCTION';

-- Assyria
UPDATE ModifierArguments
SET value=3
WHERE name='Amount' AND ModifierId='GIRRU_MOD_COMBAT';

-- Babylon
-- Remove its Settlement Limit penalty in every Age.
DELETE FROM TraitModifiers
WHERE TraitType='TRAIT_BABYLON_ABILITY' AND ModifierId='TRAIT_LESS_SETTLEMENT_CAP';

-- Greece
UPDATE ModifierArguments
SET value=3
WHERE name='Amount' AND ModifierId='MOD_GREECE_ACROPOLIS_PARTHENON_GOLD_PER_SUZERAIN';

-- Han
UPDATE ModifierArguments
SET value=2
WHERE name='Amount' AND ModifierId='HAN_SYNCRETISM_EXPLORATION_MOD_SCIENCE_PER_TRADITION';
UPDATE ModifierArguments
SET value=3
WHERE name='Amount' AND ModifierId='HAN_SYNCRETISM_MODERN_MOD_SCIENCE_PER_TRADITION';

-- Persia
-- In the current game data, the Infantry maintenance effects are attached
-- to Kara I/II (rather than Shahanshah I/II).
DELETE FROM TraditionModifiers
WHERE TraditionType='TRADITION_KARA' AND ModifierId='KARA_MOD_CLASS_INFANTRY_MAINTENANCE';

UPDATE ModifierArguments
SET Value=2
WHERE Name='Amount' AND ModifierId='KARA_II_MOD_CLASS_INFANTRY_MAINTENANCE';

-- Heian
UPDATE Adjacency_YieldChanges
SET YieldChange='1'
WHERE ID='JinjaAppealCharmingCulture';

-- Maurya
UPDATE ModifierArguments
SET Value=25
WHERE Name='Percent' AND ModifierId='MOD_MAURYA_MATHA_HAPPINESS';

-- Khmer
UPDATE ModifierArguments
SET value='YIELD_GOLD, YIELD_SCIENCE'
WHERE name='YieldType' AND ModifierId='KHMER_SYNCRETISM_WORKER_GOLD';
UPDATE ModifierArguments
SET value='YIELD_GOLD, YIELD_SCIENCE'
WHERE name='YieldType' AND ModifierId='KHMER_SYNCRETISM_WORKER_SCIENCE';
