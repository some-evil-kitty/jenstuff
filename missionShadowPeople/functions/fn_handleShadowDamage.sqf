params ["_unit", "_selection", "_damage", "_source", "_projectile", "_hitPartIndex", "_instigator", "_hitPoint", "_directHit", "_context"];
if !_directHit exitWith {0};
if (_unit getVariable ["jen_shadowPeople_damageDebounce", false]) exitWith {0};
private _health = _unit getVariable ["jen_shadowPeople_health", 3];
if (_context == 0) then {
    _health = _health - 1;
    if (_health == 0) then {
        playSound3D [getMissionPath "snd\shadowPersonDeath.wss", _unit, false, nil, 4];
        deleteVehicle _unit;
    } else {
        private _currentTarget = _unit getVariable ["jen_shadowPeople_currentTarget", objNull];
        private _distance = _unit distance _currentTarget;
        private _newPos = _currentTarget modelToWorld [random [-5, 0, 5], -(_distance max 25), 15];
        _unit say3d "jen_shadowPersonDamage";
        _unit setPosASL _newPos;
    };
    _unit setVariable ["jen_shadowPeople_damageDebounce", true];
    [{
        params ["_unit"];
        _unit setVariable ["jen_shadowPeople_damageDebounce", false];
    }, [_unit], 0.1] call CBA_fnc_waitAndExecute;
    0
} else {
    0
};


0