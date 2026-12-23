-- Incremental ACID binding pass for scripts with no existing AI or custom script.
-- Only populate blank assignments in the reviewed set. Safe to rerun.
UPDATE creature_template
SET AIName='EventAI'
WHERE AIName='' AND entry IN (2070,2110,2316,3414,4076,9030,9678,9681,11389,11390,11873,13440,13441,13576,13777,15854,15857,15862,15866,15869,15870,16050) AND ScriptName='' AND EXISTS (SELECT 1 FROM creature_ai_scripts s WHERE s.creature_id=creature_template.entry);
