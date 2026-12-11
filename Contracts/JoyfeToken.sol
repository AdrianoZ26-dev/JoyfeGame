// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title JoyfeToken
/// @author Adriano
/// @notice Moneda del juego (JOY). Solo JoyfeGame puede crear tokens.
contract JoyfeToken is ERC20, Ownable {
    /// @notice Direccion que puede mintear (JoyfeGame)
    address public minter;

    /// @notice Se emite al cambiar el minter
    event MinterCambiado(address nuevoMinter);

    /// @notice Error si alguien que no es el minter intenta mintear
    error NoAutorizado(address cuenta);

    /// @notice Solo deja pasar al minter
    modifier onlyMinter() {
        if (msg.sender != minter) {
            revert NoAutorizado(msg.sender);
        }
        _;
    }

    constructor() ERC20("Joyfe Token", "JOY") Ownable(msg.sender) {}

    /// @notice El owner elige quien puede mintear
    /// @param nuevoMinter Direccion de JoyfeGame
    function setMinter(address nuevoMinter) external onlyOwner {
        minter = nuevoMinter;
        emit MinterCambiado(nuevoMinter);
    }

    /// @notice Crea tokens nuevos
    /// @param to Quien recibe los tokens
    /// @param amount Cantidad (con 18 decimales)
    function mint(address to, uint256 amount) external onlyMinter {
        _mint(to, amount);
    }
}
