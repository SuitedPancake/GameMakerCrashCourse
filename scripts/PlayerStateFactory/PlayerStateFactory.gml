// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function PlayerStateFactory() constructor {
    Idle = {
        tag: PlayerStateId.Idle,
    };

    HoldItem = function(item_id) {
        return {
            tag: PlayerStateId.HoldItem,
            item_held: item_id,
        };
    }
	

}