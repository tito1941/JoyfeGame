# Datos del despliegue

Red testnet: Sepolia (11155111)

EOA del despliegue (owner): `0xe979b5ca6208ba3ab62a70de918e1dcbee87784a`

| Contrato | Address | Verificado (enlace) | Recibo de despliegue |
|---|---|---|---|
| JoyfeToken | `0x29eF06DDA575EF60135d60e50980a9A7854ba938` | [Blockscout](https://eth-sepolia.blockscout.com/address/0x29eF06DDA575EF60135d60e50980a9A7854ba938?tab=contract) · [Etherscan (código verificado)](https://sepolia.etherscan.io/address/0x29eF06DDA575EF60135d60e50980a9A7854ba938#code) | [Etherscan](https://sepolia.etherscan.io/tx/0x575c9732c26c6c3c77303d0094b397c5325406dddc9a31d5a9f65c69001c93a2) |
| JoyfeWhitelist | `0x675daBfd1405B5D45C1AE7a67772F7eed239513D` | [Blockscout](https://eth-sepolia.blockscout.com/address/0x675daBfd1405B5D45C1AE7a67772F7eed239513D?tab=contract) · [Etherscan (código verificado)](https://sepolia.etherscan.io/address/0x675daBfd1405B5D45C1AE7a67772F7eed239513D#code) | [Etherscan](https://sepolia.etherscan.io/tx/0xc3f8a8494640cfef6320886aea88f30f9e35f17882b58445659dfe02198c57e3) |
| JoyfeGame | `0xcF154F92df0afB7E0c12B7F9ca100Caba84de186` | [Blockscout](https://eth-sepolia.blockscout.com/address/0xcF154F92df0afB7E0c12B7F9ca100Caba84de186?tab=contract) · [Etherscan (código verificado)](https://sepolia.etherscan.io/address/0xcF154F92df0afB7E0c12B7F9ca100Caba84de186#code) | [Etherscan](https://sepolia.etherscan.io/tx/0xd89574b94c582970a9833749f18f3baba9c2d401fdc0e225d89ac1e18baaa5b8) |

Estado: despliegues y pruebas funcionales documentados en Sepolia. Código de los tres contratos verificado en Etherscan Sepolia y Blockscout.

- Enlace JoyfeToken → JoyfeGame: [recibo de setGame](https://sepolia.etherscan.io/tx/0xde4257e816fbcf09398c26c4cb88eb82606cde85bff05b2f904b94ab9f5a5d35).
- Enlace JoyfeWhitelist → JoyfeGame: [recibo de setGame](https://sepolia.etherscan.io/tx/0xcf1e12d3120a25c858fd17c571b4e3c1ecce8b5012a4ae42255c38050e128adf).

| Requisito | Prueba realizada | TX hash / evidencia relacionada |
|---|---|---|
| F-1 | Mint directo desde una cuenta no autorizada | [Captura del rechazo](Evidencias/F-1_mint_rechazado.png). Rechazado durante la estimación de gas; no se transmitió y no tiene hash. |
| F-2 | Permitir, banear y consultar el estado | [TX allow](https://sepolia.etherscan.io/tx/0xb082a08a5db42b727ac8232b887c39b5520c3952cf9a91de9f92d9a3e17787ea) · [TX ban](https://sepolia.etherscan.io/tx/0xf0610dfe7295971bf7e7d1759aecd34fd048259928156560f6653e4b0ce916fe) · [Permitido](Evidencias/F-2a_permitido.png) · [Baneado](Evidencias/F-2b_baneado.png) |
| F-3 | Alta y baneo desde JoyfeGame | [TX allowPlayer](https://sepolia.etherscan.io/tx/0x9109b019ba8c66670452f553f326b11f615fca4aac6a8218c78a01f4a0e1803c) (tras [unban](https://sepolia.etherscan.io/tx/0x0924cf5c61d7ffcd5ea8b59ebe3de7aabff8ff43647a6314dbc7bc91fe10a62e)); [TX banPlayer](https://sepolia.etherscan.io/tx/0x87f5eb112d5101ba23118dc709e1de14135e3fd05a2d24e5c9326a9d916179b9) · [Baneo desde el juego](Evidencias/F-3_baneo_desde_juego.png). |
| F-4 | Registro con alias y rechazo de no autorizado | [Captura del rechazo](Evidencias/F-4a_registro_rechazado.png) en la estimación de gas (sin hash). [TX register](https://sepolia.etherscan.io/tx/0x63be8cf725130296743f79c494e8f723e2b31816ee5ab027f8cf87840dc2ceb0) · [Perfil neo](Evidencias/F-4b_registro_neo.png). |
| F-5 | Swap ETH → JOY y saldo resultante | [TX swap](https://sepolia.etherscan.io/tx/0x6883b5b6e0d327de9b7006e16221fbeb0f73d8ad14f7b3025580e518ba8c1bf7) · [Saldo: 0,4 JOY](Evidencias/F-5_swap_saldo.png) |
| F-6 | Crear, desactivar y volver a activar el ítem | [TX createItem](https://sepolia.etherscan.io/tx/0xa07302282a055b540e882b8339b5ed6a0bf4bf02f2c96dd6342ccd591e439eb7) · [Escudo creado](Evidencias/F-6a_escudo_creado.png). [TX desactivar](https://sepolia.etherscan.io/tx/0xf9b15a25233355ee535df5891d4fa3989be1cd1e050876d0883a20e86183964b) · [Captura desactivado](Evidencias/F-6b_escudo_desactivado.png) · [TX reactivar](https://sepolia.etherscan.io/tx/0xe527f72f89edb698f30e254a8643bbc6bd323ba98a133083f794ee0bff4694bd) · [Captura reactivado](Evidencias/F-6c_escudo_reactivado.png). |
| F-7 | Approve, compra y cambio de stock | [TX approve por 0,2 JOY](https://sepolia.etherscan.io/tx/0x52443dee6ae3a0c70f585b0466fab1029bf8e8c37f7245e907e1af5e75019e88). [Stock tras la compra](Evidencias/F-7_compra_escudo.png). [TX buyItem](https://sepolia.etherscan.io/tx/0x6706321ab4bdee618cae9d44c5bfa9340b534010d5a6cd89d19359733c32ec1d). |
| F-8 | Consultas de perfil e inventario | [Perfil](Evidencias/F-8a_perfil.png) · [Inventario](Evidencias/F-8b_inventario.png). Las consultas no generan hash propio. |
| F-9 | Segundo swap que alcanza el umbral y transfiere el saldo | [TX del segundo swap y retiro](https://sepolia.etherscan.io/tx/0x6ef9f9fda457f1b397882178f3e94ea4ded6231a8df1ab19c5c34b459e799b13) · [Captura](Evidencias/F-9_swap_umbral.png). FundsWithdrawn: 0,001 SepoliaETH al owner. |
| F-10 | Cambio de alias sin perder el progreso | [TX changeNick](https://sepolia.etherscan.io/tx/0xe56479712cb7b2b079e7e7c0e40bd4cbe406db75b83c60a8e9b50063781a2a99) · [Perfil neo_v2](Evidencias/F-10_cambio_alias.png). Misma fecha de registro y 1 compra. |
