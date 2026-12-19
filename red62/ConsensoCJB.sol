// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

contract ConsensoCJB {
    address public maestroNodoRed62;
    uint256 public bloquesValidados;

    modifier soloMaestroNodoRed62() {
        require(msg.sender == maestroNodoRed62, "Solo maestro nodo Red-62");
        _;
    }

    constructor() {
        maestroNodoRed62 = msg.sender;
    }

    function validarBloque() external soloMaestroNodoRed62 {
        bloquesValidados += 1;
    }

    function obtenerBloquesValidados() external view returns (uint256) {
        return bloquesValidados;
    }
}
