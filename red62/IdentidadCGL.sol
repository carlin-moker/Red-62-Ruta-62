// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

contract IdentidadCGL {
    address public maestroNodoRed62;

    struct Identidad {
        string nombre;
        string rol;
        bool activa;
    }

    mapping(address => Identidad) private identidades;

    modifier soloMaestroNodoRed62() {
        require(msg.sender == maestroNodoRed62, "Solo maestro nodo Red-62");
        _;
    }

    constructor() {
        maestroNodoRed62 = msg.sender;
    }

    function registrarIdentidad(address cuenta, string memory nombre, string memory rol) external soloMaestroNodoRed62 {
        identidades[cuenta] = Identidad(nombre, rol, true);
    }

    function activarIdentidad(address cuenta) external soloMaestroNodoRed62 {
        identidades[cuenta].activa = true;
    }

    function desactivarIdentidad(address cuenta) external soloMaestroNodoRed62 {
        identidades[cuenta].activa = false;
    }

    function obtenerIdentidad(address cuenta) external view returns (string memory, string memory, bool) {
        Identidad memory id = identidades[cuenta];
        return (id.nombre, id.rol, id.activa);
    }
}
