// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

/// @title JoyfeWhitelist
/// @author Adriano
/// @notice Es la lista de los usuarios permitidos que puedes entrar o no
contract JoyfeWhitelist is Ownable {
    /// @notice Los posibles estados de un usuario
    enum Estado {
        SinRegistrar,
        Permitida,
        Baneada
    }

    /// @notice Direccion del contrato con nuestro jueguito
    address public game;

    // El estado de las direcciones, por defecto podremos sin registrwar
    mapping(address => Estado) private estados;

    /// @notice Cuando cambia el estado de una direccion le pondremos esta flag
    event EstadoCambiado(address cuenta, Estado nuevoEstado);

    /// @notice Si llama alguien que no es joyfeGame o el owener no lo dejaremos tocar nada
    error NoAutorizado(address cuenta);

    /// @notice Tipico error de una direccion baneada
    error DireccionBaneada(address cuenta);

    /// @notice Comprobacion para cosas que solo puede tocar el owner o el juego
    modifier onlyOwnerOrGame() {
        if (msg.sender != owner() && msg.sender != game) {
            revert NoAutorizado(msg.sender);
        }
        _;
    }

    constructor() Ownable(msg.sender) {}

    /// @notice Guarda la direccion de JoyfeGame
    /// @param _game Direccion de JoyfeGame
    function setGame(address _game) external onlyOwner {
        game = _game;
    }

    /// @notice Permite jugar a una direccion solo si no esta baneada preciamente
    /// @param cuenta Direccion a permitir
    function permitir(address cuenta) external onlyOwnerOrGame {
        if (estados[cuenta] == Estado.Baneada) {
            revert DireccionBaneada(cuenta);
        }
        estados[cuenta] = Estado.Permitida;
        emit EstadoCambiado(cuenta, Estado.Permitida);
    }

    /// @notice Banea una direccion
    /// @param cuenta Direccion a banear
    function banear(address cuenta) external onlyOwnerOrGame {
        estados[cuenta] = Estado.Baneada;
        emit EstadoCambiado(cuenta, Estado.Baneada);
    }

    /// @notice Quita el baneo (solo el owner). Vuelve a SinRegistrar
    /// @param cuenta Direccion a desbanear
    function desbanear(address cuenta) external onlyOwner {
        estados[cuenta] = Estado.SinRegistrar;
        emit EstadoCambiado(cuenta, Estado.SinRegistrar);
    }

    /// @notice Dice si una direccion esta permitida
    /// @param cuenta Direccion a consultar
    /// @return true si esta permitida
    function isAllowed(address cuenta) external view returns (bool) {
        return estados[cuenta] == Estado.Permitida;
    }

    /// @notice Dice si una direccion esta baneada
    /// @param cuenta Direccion a consultar
    /// @return true si esta baneada
    function isBanned(address cuenta) external view returns (bool) {
        return estados[cuenta] == Estado.Baneada;
    }
}
