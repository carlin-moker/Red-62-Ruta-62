// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

contract GobernanzaCJ {
    address public maestroNodoRed62;
    mapping(string => uint256) public votosPropuesta;

    modifier soloMaestroNodoRed62() {
        require(msg.sender == maestroNodoRed62, "Solo maestro nodo Red-62");
        _;
    }

    constructor() {
        maestroNodoRed62 = msg.sender;
    }

    function crearPropuesta(string memory nombre) external soloMaestroNodoRed62 {
        votosPropuesta[nombre] = 0;
    }

    function votar(string memory nombre) external {
        votosPropuesta[nombre] += 1;
    }

    function obtenerPropuesta(string memory nombre) external view returns (uint256) {
        return votosPropuesta[nombre];
    }
}
