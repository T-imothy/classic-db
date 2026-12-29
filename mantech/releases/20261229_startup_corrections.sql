SET SESSION lock_wait_timeout=12;
SET NAMES utf8mb4;
-- Clear an unavailable visual on the unused Naxxramas teleporter trap.
UPDATE gameobject_template SET `data3`=0 WHERE `entry`=129 AND `name`='Naxx Teleporter trap' AND `type`=6 AND `data3`=41232 AND NOT EXISTS (SELECT 1 FROM spell_template WHERE Id IN (41232)) AND NOT EXISTS (SELECT 1 FROM gameobject WHERE id=129) AND NOT EXISTS (SELECT 1 FROM (SELECT type,data7,data3 FROM gameobject_template GROUP BY type,data7,data3) AS linked WHERE (type IN(3,10) AND data7=129) OR (type=1 AND data3=129));
