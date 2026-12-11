# Datos del despliegue

Red testnet: Sepolia
EOA del despliegue (owner): 0x1A58e22b483812aBdcB22A8f0C635F0340D84c50
Cuenta del jugador de pruebas: 0xE660Be959e34C9B78494C8572548688446f16d5C

| Contrato        | Address | Verificado (enlace) |
|-----------------|---------|---------------------|
| JoyfeToken      | 0x1142E3Dd5a832C6a6CD01B3491A810f7C234824b | https://sepolia.etherscan.io/address/0x1142E3Dd5a832C6a6CD01B3491A810f7C234824b#code |
| JoyfeWhitelist  | 0x1830e1d67f456af952185a004fAa02CCbfC944A0 | https://sepolia.etherscan.io/address/0x1830e1d67f456af952185a004fAa02CCbfC944A0#code |
| JoyfeGame       | 0x7d33EAF93CDE896dA31F92438531E8799a58fA98 | https://sepolia.etherscan.io/address/0x7d33EAF93CDE896dA31F92438531E8799a58fA98#code |

Umbral de retirada usado en el despliegue: 0.001 ETH (1000000000000000 wei).

| Requisito | Prueba realizada | TX hash |
|-----------|------------------|---------|
| F-1       | Mint desde la cuenta del jugador (no autorizada): revierte NoAutorizado | [0x9e8b0f05531094b43cf3aa4d6c336d2f1589a97ef31ed14ead07d529787e86f7](https://sepolia.etherscan.io/tx/0x9e8b0f05531094b43cf3aa4d6c336d2f1589a97ef31ed14ead07d529787e86f7) |
| F-2       | whitelist.permitir(0x...a11c) por el owner | [0x3c702a75699e154234c2fe85d0f826855dfa2ecf1406df7bbf4d4b7a37cd6c44](https://sepolia.etherscan.io/tx/0x3c702a75699e154234c2fe85d0f826855dfa2ecf1406df7bbf4d4b7a37cd6c44) |
| F-2       | whitelist.banear(0x...ba11) por el owner | [0xd98096879867f8a19daacbc8cec4ddfb02d9f4227865468db8764630d32a83eb](https://sepolia.etherscan.io/tx/0xd98096879867f8a19daacbc8cec4ddfb02d9f4227865468db8764630d32a83eb) |
| F-2       | whitelist.permitir(0x...ba11) estando baneada: revierte DireccionBaneada | [0x969101d9a9d095335ffee8da44cf55156a90ef30f723c523a811a784a10d84f7](https://sepolia.etherscan.io/tx/0x969101d9a9d095335ffee8da44cf55156a90ef30f723c523a811a784a10d84f7) |
| F-2       | whitelist.desbanear(0x...ba11) por el owner | [0x98ed4f95372427f31d0d42686033e1c186f3c0e37d467db608076d2c63ea5e35](https://sepolia.etherscan.io/tx/0x98ed4f95372427f31d0d42686033e1c186f3c0e37d467db608076d2c63ea5e35) |
| F-3       | game.permitirJugador(jugador) | [0x4d6b8decf0991c76ce8f6d5b87bb85a1be22c87d52355d1bbffa57ce32a78709](https://sepolia.etherscan.io/tx/0x4d6b8decf0991c76ce8f6d5b87bb85a1be22c87d52355d1bbffa57ce32a78709) |
| F-3       | game.banearJugador(0x...ba22) | [0xe6eddfb066cc37a105e3ac9ad057943fc45676ba1aa2a03f6f8f5c0d92603109](https://sepolia.etherscan.io/tx/0xe6eddfb066cc37a105e3ac9ad057943fc45676ba1aa2a03f6f8f5c0d92603109) |
| F-4       | registrarse("neo") sin estar permitido: revierte JugadorNoPermitido | [0xd79fbd47eae7bb46c3af15979655f699a8457bfebabe2355882c6216c4006657](https://sepolia.etherscan.io/tx/0xd79fbd47eae7bb46c3af15979655f699a8457bfebabe2355882c6216c4006657) |
| F-4       | Registro del jugador "neo" | [0x9b8714d29552632a6700d9bb290df058e45d2859d04d5d1c4a86f86608b476e8](https://sepolia.etherscan.io/tx/0x9b8714d29552632a6700d9bb290df058e45d2859d04d5d1c4a86f86608b476e8) |
| F-5       | Swap 0.0004 ETH -> 0.4 JOY | [0xede07fe5bc4143200d3e1bb9bd60adc23d584da77bc389eac376ac8f674c6197](https://sepolia.etherscan.io/tx/0xede07fe5bc4143200d3e1bb9bd60adc23d584da77bc389eac376ac8f674c6197) |
| F-6       | crearItem("Espada de fuego", 0.2 JOY, stock 10) | [0x3889b3a2ab9b155bf5885e0a14c73cd625854abd4856fd1f572737fb5c9e96eb](https://sepolia.etherscan.io/tx/0x3889b3a2ab9b155bf5885e0a14c73cd625854abd4856fd1f572737fb5c9e96eb) |
| F-6       | crearItem("Escudo de hielo", 0.3 JOY, stock 5) | [0x3579236eb63dc5326425c2dbc37cd0e5a337bbd171c95776599e763245b4212d](https://sepolia.etherscan.io/tx/0x3579236eb63dc5326425c2dbc37cd0e5a337bbd171c95776599e763245b4212d) |
| F-6       | setItemActivo(1, false) | [0xac1574b32f90ac37971df5a0773fa80fb241871832b85ce127c6238ddca491fb](https://sepolia.etherscan.io/tx/0xac1574b32f90ac37971df5a0773fa80fb241871832b85ce127c6238ddca491fb) |
| F-7       | token.approve(JoyfeGame, 1 JOY) desde el jugador | [0x4a8e88b899fa2b433f955acff4dfcf79a6cb7d8419ab799ce0715e69815527df](https://sepolia.etherscan.io/tx/0x4a8e88b899fa2b433f955acff4dfcf79a6cb7d8419ab799ce0715e69815527df) |
| F-7       | comprarItem(0): paga 0.2 JOY, stock 10 -> 9 | [0xf38a24acdad6dc35014b2fff7f55b84452b22821db0441b30f74ff87b3393f02](https://sepolia.etherscan.io/tx/0xf38a24acdad6dc35014b2fff7f55b84452b22821db0441b30f74ff87b3393f02) |
| F-7       | comprarItem(1) desactivado: revierte ItemNoDisponible | [0x66079aa55134448aa8761d8842f2db722ed7c0a60bc6eab86c90c99e3a9e5a45](https://sepolia.etherscan.io/tx/0x66079aa55134448aa8761d8842f2db722ed7c0a60bc6eab86c90c99e3a9e5a45) |
| F-8       | comprarItem(0): paga 0.2 JOY, stock 10 -> 9 | [0xf38a24acdad6dc35014b2fff7f55b84452b22821db0441b30f74ff87b3393f02](https://sepolia.etherscan.io/tx/0xf38a24acdad6dc35014b2fff7f55b84452b22821db0441b30f74ff87b3393f02) |
| F-9       | Swap 0.0007 ETH: saldo 0.0011 >= 0.001, envia todo al owner | [0x3eacbab82bf54fa06b094bd9a6f82a5bb1036a1fb426c60a6dfa889cec23b900](https://sepolia.etherscan.io/tx/0x3eacbab82bf54fa06b094bd9a6f82a5bb1036a1fb426c60a6dfa889cec23b900) |
| F-10      | subirNivel(): paga 0.5 JOY, nivel 1 -> 2 | [0xa197fa152387586cda7662393674884773a70ce0a1d09412d1dd9cbc017bd8ae](https://sepolia.etherscan.io/tx/0xa197fa152387586cda7662393674884773a70ce0a1d09412d1dd9cbc017bd8ae) |

F-8: getJugador y getInventario son funciones view (no generan TX); la captura se hace desde
"Read Contract" de JoyfeGame en Etherscan. La TX de referencia es la compra que modifica el inventario.
