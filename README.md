# JoyfeGame

## Qué hace el proyecto

JoyfeGame es un juego en la red de pruebas Sepolia. Los jugadores autorizados pueden registrarse
con un alias, cambiar ETH de prueba por tokens JOY y usar esos tokens para comprar objetos del juego, 
como el Escudo, que fue el que yo probé.

## Los tres contratos

- `JoyfeToken`: gestiona el token JOY.
- `JoyfeWhitelist`: controla quién puede jugar y quién está baneado.
- `JoyfeGame`: gestiona el registro, el cambio de ETH por JOY y la tienda.

JoyfeGame consulta a JoyfeWhitelist para comprobar si el jugador tiene permiso. Cuando un jugador cambia ETH por JOY, JoyfeGame le pide a JoyfeToken que cree los tokens. Para comprar un objeto, el jugador primero autoriza al juego a gastar el precio en JOY.

## Cómo lo probé en Sepolia

Usé Account 1 como administrador y Account 2 para el jugador. Primero intenté registrar al jugador mientras 
estaba baneado y Remix mostró un error. Después lo desbaneé, le di permiso desde JoyfeGame y pude registrarlo
con el alias neo.

Cambié ETH de prueba por JOY y compré un Escudo por 0,2 JOY. Comprobé que el stock bajó de 2 a 1 y
que el Escudo aparecía en mi inventario.

Después hice un segundo swap. El saldo del juego llegó a 0,001 SepoliaETH y el contrato lo transfirió 
automáticamente a Account 1.

Funcionalidad libre: cambiar el alias
Añadí la opción de cambiar el alias sin perder el progreso. Lo probé cambiando neo a neo_v2: el perfil mantuvo la fecha de registro y seguía mostrando una compra.

## Enlaces y evidencias

- [Direcciones, verificación y transacciones](DATOS.md)
- [Capturas de las pruebas](Evidencias/)
