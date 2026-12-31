params ["_unit"];

private _slowPFH = [{
    params ["_args", "_handle"];
    _args params ["_unit"];
    if !(alive _unit) exitWith {
        _handle call CBA_fnc_removePerFrameHandler;
    };
    private _currentTarget = _unit getVariable ["jen_shadowPeople_currentTarget", objNull];
    if hasInterface then {
        if ((lifeState player isEqualTo "INCAPACITATED")) exitWith {
            deleteVehicle _unit;
        };
        _currentTarget = player;
        _unit setVariable ["jen_shadowPeople_currentTarget", _currentTarget];
        ["jen_shadowPeople_beingTargeted", [_currentTarget, _unit], _currentTarget] call cba_fnc_targetEvent;
    };
    if (!(alive _currentTarget) || (lifeState _unit isEqualTo "INCAPACITATED")) then {
        private _nearTargets = allPlayers select {_unit distance _x < jen_shadowPeople_searchRadius};
        _nearTargets = _nearTargets select {!(lifeState _x isEqualTo "INCAPACITATED")};
        _currentTarget = selectRandom _nearTargets;
        _unit setVariable ["jen_shadowPeople_currentTarget", _currentTarget];
        ["jen_shadowPeople_beingTargeted", [_currentTarget, _unit], _currentTarget] call cba_fnc_targetEvent;
    };
    _unit setVariable ["jen_shadowPeople_lastPosition", getPosASL _unit];
}, 1, [_unit]] call cba_fnc_addPerFrameHandler;

private _fastPFH = [{
    params ["_args", "_handle"];
    _args params ["_unit"];
    if !(alive _unit) exitWith {
        _handle call CBA_fnc_removePerFrameHandler;
    };
    private _currentTarget = _unit getVariable ["jen_shadowPeople_currentTarget", objNull];
    if (!(alive _currentTarget)) exitWith {};
    private _svtParams = [getPosASL _unit, getPosASL _currentTarget, [0,0,0], [0,0,0]];
    private _lookAtDirAndUp = [getPosASL _unit, getPosASL _currentTarget] call BIS_fnc_findLookAt;
    private _lookAtDir = _lookAtDirAndUp#0;
    private _lookAtUp = _lookAtDirAndUp#1;
    private _distance = (_currentTarget distance _unit);
    private _projectedTime = _distance / jen_shadowPeople_desiredVelocity;
    private _timeStep = _projectedTime * diag_deltaTime;
    if (((_currentTarget direction _unit) < 90) && ((_currentTarget direction _unit) > 270) && (_distance < 15)) then {
        _svtParams set [1, (getPosASL _currentTarget vectorAdd [0,0,10])]
    };
    _svtParams = _svtParams + [_lookAtDir, _lookAtDir, _lookAtUp, _lookAtUp, _timeStep];
    _unit setVelocityTransformation _svtParams;
    if (_unit distance _currentTarget < 1) exitWith {
        deleteVehicle _unit;
        ["jen_shadowPeople_hurtTarget", _currentTarget, _currentTarget] call cba_fnc_targetEvent;
        _handle call CBA_fnc_removePerFrameHandler;
    };
}, 0, [_unit]] call cba_fnc_addPerFrameHandler;

_unit setVariable ["jen_shadowPeople_AI_handles", [_slowPFH, _fastPFH]]; setVelocityTransformation

object setVelocityTransformation [fromPosASL, toPosASL, fromVelocity, toVelocity, fromVectorDir, toVectorDir, fromVectorUp, toVectorUp, interval, customCenter]