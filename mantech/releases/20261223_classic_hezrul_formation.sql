-- Classic only. Update 4882 reused the group from update 4874, leaving its
-- formation on Gerenzo's random spawn group. Keep 19066 for Gerenzo and
-- reserve 9019066 locally for Hezrul. The independent path stays at 19066.
SET SESSION lock_wait_timeout=12;
SET SESSION innodb_lock_wait_timeout=12;
START TRANSACTION;
SET @restore_hezrul = (
    EXISTS (SELECT 1 FROM spawn_group WHERE Id=19066 AND Name='Stonetalon Mountains - Gerenzo Wrenchwhistle (4202)' AND Type=0 AND MaxCount=1)
    AND (SELECT COUNT(*) FROM spawn_group_spawn WHERE Id=19066)=3
    AND (SELECT COUNT(*) FROM spawn_group_spawn s JOIN creature c ON c.guid=s.Guid
         WHERE s.Id=19066 AND s.Guid IN (29254,191723,191724) AND c.id=4202 AND c.map=1 AND s.SlotId=-1)=3
    AND EXISTS (SELECT 1 FROM spawn_group_formation WHERE Id=19066 AND FormationType=3 AND FormationSpread=2
                AND FormationOptions=0 AND PathId=19066 AND MovementType=2 AND Comment='The Barrens - Hezrul Bloodmark | Kolkar Bloodcharger (3)')
    AND EXISTS (SELECT 1 FROM waypoint_path_name WHERE PathId=19066 AND Name='The Barrens - Hezrul Bloodmark | Kolkar Bloodcharger (3)')
    AND (SELECT COUNT(*) FROM waypoint_path WHERE PathId=19066 AND Point BETWEEN 1 AND 31)=31
    AND (SELECT COUNT(*) FROM creature WHERE (guid,id) IN ((13990,3396),(13991,3397),(13992,3397)) AND map=1 AND MovementType=0)=3
    AND NOT EXISTS (SELECT 1 FROM spawn_group WHERE Id=9019066 OR Name LIKE '%Hezrul Bloodmark%')
    AND NOT EXISTS (SELECT 1 FROM spawn_group_spawn WHERE Id=9019066 OR Guid IN (13990,13991,13992))
    AND NOT EXISTS (SELECT 1 FROM spawn_group_formation WHERE Id=9019066 OR (PathId=19066 AND Id<>19066))
    AND NOT EXISTS (SELECT 1 FROM spawn_group_entry WHERE Id IN (19066,9019066))
    AND NOT EXISTS (SELECT 1 FROM spawn_group_linked_group WHERE Id IN (19066,9019066) OR LinkedId IN (19066,9019066))
    AND NOT EXISTS (SELECT 1 FROM spawn_group_squad WHERE Id IN (19066,9019066) OR Guid IN (13990,13991,13992))
);
INSERT INTO spawn_group (Id,Name,Type,MaxCount,WorldState,WorldStateExpression,Flags,StringId)
SELECT 9019066,'The Barrens - Hezrul Bloodmark | Kolkar Bloodcharger (3)',0,0,0,0,0,0
WHERE @restore_hezrul=1;
INSERT INTO spawn_group_spawn (Id,Guid,SlotId,Chance)
SELECT 9019066,guid,guid-13990,0 FROM creature WHERE guid IN (13990,13991,13992) AND @restore_hezrul=1;
UPDATE spawn_group_formation SET Id=9019066 WHERE Id=19066 AND PathId=19066 AND @restore_hezrul=1;
COMMIT;
SET @restore_hezrul=NULL;
