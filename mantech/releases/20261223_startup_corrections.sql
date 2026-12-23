SET SESSION lock_wait_timeout=12;
SET NAMES utf8mb4;
-- Winter Veil already applies Snowball Cloud to each of the seven event spawns.
UPDATE creature_template_addon SET auras=NULL WHERE entry=15730 AND auras='26000' AND (SELECT COUNT(*) FROM creature WHERE id=15730)=7 AND (SELECT COUNT(DISTINCT c.guid) FROM creature c JOIN game_event_creature_data g ON g.guid=c.guid JOIN game_event_creature a ON a.guid=c.guid AND a.event=g.event WHERE c.id=15730 AND c.guid IN (54900,54902,54904,54905,54906,54907,54908) AND g.spell_start=26000 AND g.event=2)=7;

-- Match sql/scriptdev2/spell.sql for 19636
INSERT INTO spell_scripts (Id,ScriptName) SELECT 19636,'spell_fire_blossom' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=19636) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=19636);
