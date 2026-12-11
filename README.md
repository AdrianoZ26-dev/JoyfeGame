# JoyfeGame

JoyfeGame es un minijuego on-chain en Solidity, en el cual manejamos un token ERC-20 propio llamado JOY, donde manejamos una whitelist de jugadores, tienda de items, niveles y swaps.

## Contratos

Tenemos 3 contratos:

- **JoyfeToken**
- **JoyfeWhitelist**
- **JoyfeGame**

## Funcionamiento

El diagrama es senchillo JoyfeGame es el cerebro de todo, el cual mintea joyfe token y se hace las consultas en JoyfeWhitelist.

Tenemos estados de usuario, registros con nicknames, swaps con retirada, creacion de items, compras y una subida de nivel.

## Seguridad

En seguridad manejamos un control de acceso con funciones como `onlyOwner` y `onlyOwnerOrGame`.

## Evidencias

En la carpeta `Evidencias` manejamos las imagenes en donde vemos todo corriendo correctamente.

## Explicacion de retirada automatica y funcionalidad libre

No manejo una funcion especifica donde se retire a mano, en vez de eso lo que tengo es una funcion que detecta si el saldo ha alcanzado nuestro limite puesto a mano. Este envia el eth a el owner. Lo hago todo con la funcion comprobarUmbral() que llama al evento FondosRetirados, estas comprobaciones se llaman en todos los sitios donde entra ETH asi siempre que haya movimiento se puede detectar si se ha llegado al limite.
Sobre la funcionalidad libre añadi un sistema de niveles en donde todos empezamos en nivel 1 pero con la funcion subirNivel() se puede subir de nivel gastando 0.5 JOY se cobra con transferFrom y hacemos el evento NivelSubido.

## Contratos

**JoyfeToken** -> `0x1142E3Dd5a832C6a6CD01B3491A810f7C234824b` -> (https://sepolia.etherscan.io/address/0x1142E3Dd5a832C6a6CD01B3491A810f7C234824b#code) |
**JoyfeWhitelist** -> `0x1830e1d67f456af952185a004fAa02CCbfC944A0` -> (https://sepolia.etherscan.io/address/0x1830e1d67f456af952185a004fAa02CCbfC944A0#code) |
**JoyfeGame** ->`0x7d33EAF93CDE896dA31F92438531E8799a58fA98` -> (https://sepolia.etherscan.io/address/0x7d33EAF93CDE896dA31F92438531E8799a58fA98#code) |