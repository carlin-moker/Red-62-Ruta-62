// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

contract CosmicjuanAsset {
    string public name = "Cosmicjuan";
    string public symbol = "CJ";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    address public maestroNodoRed62;

    mapping(address => uint256) public balanceOf;

    modifier soloMaestroNodoRed62() {
        require(msg.sender == maestroNodoRed62, "Solo maestro nodo Red-62");
        _;
    }

    constructor(uint256 suministroInicial) {
        maestroNodoRed62 = msg.sender;
        totalSupply = suministroInicial * (10 ** decimals);
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer(address para, uint256 monto) external returns (bool) {
        require(balanceOf[msg.sender] >= monto, "Saldo CJ insuficiente");
        balanceOf[msg.sender] -= monto;
        balanceOf[para] += monto;
        return true;
    }

    function mint(address para, uint256 monto) external soloMaestroNodoRed62 {
        totalSupply += monto;
        balanceOf[para] += monto;
    }
}
