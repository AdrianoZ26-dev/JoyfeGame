// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "./JoyfeToken.sol";
import "./JoyfeWhitelist.sol";

/// @title JoyfeGame
/// @author Adriano
/// @notice Contrato principal del juego: jugadores, swap ETH a JOY, tienda de items
contract JoyfeGame is Ownable {
    /// @notice Datos de un jugador (solo un nick, nada personal)
    struct Jugador {
        string nick;
        uint256 fechaAlta;
        uint256 itemsComprados;
        uint256 nivel;
        bool registrado;
    }

    /// @notice Item de la tienda
    struct Item {
        string nombre;
        uint256 precio;
        uint256 stock;
        bool activo;
    }

    /// @notice 1 ETH = 1000 JOY
    uint256 public constant TASA = 1000;

    /// @notice Lo que cuesta subir de nivel (0.5 JOY)
    uint256 public constant PRECIO_NIVEL = 0.5 ether;

    JoyfeToken public token;
    JoyfeWhitelist public whitelist;

    /// @notice Cuando el contrato llega a este saldo, envia el ETH al owner
    uint256 public umbral;

    /// @notice Lista de items. El id es la posicion en la lista
    Item[] public catalogo;

    mapping(address => Jugador) private jugadores;
    mapping(address => uint256[]) private inventario;

    event JugadorRegistrado(address jugador, string nick);
    event SwapRealizado(address jugador, uint256 eth, uint256 joy);
    event ItemCreado(uint256 id, string nombre);
    event ItemComprado(address jugador, uint256 id);
    event NivelSubido(address jugador, uint256 nivel);
    event FondosRetirados(uint256 cantidad);

    error JugadorBaneado(address jugador);
    error JugadorNoPermitido(address jugador);
    error JugadorNoRegistrado(address jugador);
    error YaRegistrado(address jugador);
    error CantidadCero();
    error ItemNoDisponible(uint256 id);
    error TransferenciaFallida();

    /// @notice Solo jugadores registrados y no baneados
    modifier onlyRegisteredPlayer() {
        if (whitelist.isBanned(msg.sender)) {
            revert JugadorBaneado(msg.sender);
        }
        if (!jugadores[msg.sender].registrado) {
            revert JugadorNoRegistrado(msg.sender);
        }
        _;
    }

    /// @param _token Direccion de JoyfeToken
    /// @param _whitelist Direccion de JoyfeWhitelist
    /// @param _umbral Saldo en wei para enviar el ETH al owner
    constructor(address _token, address _whitelist, uint256 _umbral) Ownable(msg.sender) {
        token = JoyfeToken(_token);
        whitelist = JoyfeWhitelist(_whitelist);
        umbral = _umbral;
    }

    /// @notice Si alguien envia ETH directamente tambien se comprueba el umbral
    receive() external payable {
        comprobarUmbral();
    }

    /// @notice El owner permite jugar a una direccion
    function permitirJugador(address jugador) external onlyOwner {
        whitelist.permitir(jugador);
    }

    /// @notice El owner banea a una direccion
    function banearJugador(address jugador) external onlyOwner {
        whitelist.banear(jugador);
    }

    /// @notice Un jugador permitido se registra con su nick
    /// @param nick Apodo del jugador
    function registrarse(string memory nick) external {
        if (whitelist.isBanned(msg.sender)) {
            revert JugadorBaneado(msg.sender);
        }
        if (!whitelist.isAllowed(msg.sender)) {
            revert JugadorNoPermitido(msg.sender);
        }
        if (jugadores[msg.sender].registrado) {
            revert YaRegistrado(msg.sender);
        }

        jugadores[msg.sender] = Jugador(nick, block.timestamp, 0, 1, true);
        emit JugadorRegistrado(msg.sender, nick);
    }

    /// @notice Envia ETH y recibe JOY (1 ETH = 1000 JOY)
    function comprarJoy() external payable onlyRegisteredPlayer {
        if (msg.value == 0) {
            revert CantidadCero();
        }
        uint256 cantidadJoy = msg.value * TASA;
        token.mint(msg.sender, cantidadJoy);
        emit SwapRealizado(msg.sender, msg.value, cantidadJoy);

        comprobarUmbral();
    }

    /// @notice El owner crea un item nuevo
    /// @param nombre Nombre del item
    /// @param precio Precio en JOY (con 18 decimales)
    /// @param stock Unidades disponibles
    function crearItem(string memory nombre, uint256 precio, uint256 stock) external onlyOwner {
        catalogo.push(Item(nombre, precio, stock, true));
        emit ItemCreado(catalogo.length - 1, nombre);
    }

    /// @notice El owner activa o desactiva un item
    function setItemActivo(uint256 id, bool activo) external onlyOwner {
        catalogo[id].activo = activo;
    }

    /// @notice Comprar un item con JOY. Antes hay que hacer approve en JoyfeToken
    /// @param id Posicion del item en el catalogo
    function comprarItem(uint256 id) external onlyRegisteredPlayer {
        if (id >= catalogo.length || !catalogo[id].activo || catalogo[id].stock == 0) {
            revert ItemNoDisponible(id);
        }

        token.transferFrom(msg.sender, address(this), catalogo[id].precio);

        catalogo[id].stock = catalogo[id].stock - 1;
        inventario[msg.sender].push(id);
        jugadores[msg.sender].itemsComprados++;
        emit ItemComprado(msg.sender, id);
    }

    /// @notice Funcionalidad libre: subir de nivel pagando JOY
    function subirNivel() external onlyRegisteredPlayer {
        token.transferFrom(msg.sender, address(this), PRECIO_NIVEL);
        jugadores[msg.sender].nivel++;
        emit NivelSubido(msg.sender, jugadores[msg.sender].nivel);
    }

    /// @notice Perfil de un jugador
    function getJugador(address jugador) external view returns (Jugador memory) {
        return jugadores[jugador];
    }

    /// @notice Items que tiene un jugador
    function getInventario(address jugador) external view returns (uint256[] memory) {
        return inventario[jugador];
    }

    /// @dev Si el saldo llega al umbral, envia todo el ETH al owner
    function comprobarUmbral() private {
        if (address(this).balance >= umbral) {
            uint256 cantidad = address(this).balance;
            (bool ok, ) = payable(owner()).call{value: cantidad}("");
            if (!ok) {
                revert TransferenciaFallida();
            }
            emit FondosRetirados(cantidad);
        }
    }
}
