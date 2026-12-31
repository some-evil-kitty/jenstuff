params ["_position"];

private _unit = createAgent [jen_shadowPeople_class, _position,[], 0, "NONE"];

_unit disableAI "ALL";

_unit switchmove "amovpercmstpsnonwnondnon";

_unit removeAllEventHandlers "HandleDamage";

{
    _unit setObjectTextureGlobal [_x, "#(argb,8,8,3)color(0,0,0,1,co)"];
    _unit setObjectMaterialGlobal [_x, "\a3\weapons_f\acc\data\nodiffuse.rvmat"];
} forEach jen_shadowPeople_selections;

[_unit, true] call ace_headless_fnc_blacklist;

_unit addEventHandler ["HandleDamage", {
    _this call jen_fnc_handleShadowDamage;
}];

["jen_hideObjectGlobal", [_unit, true]] call cba_fnc_serverEvent;

[_unit] call jen_fnc_addShadowPersonAI;
