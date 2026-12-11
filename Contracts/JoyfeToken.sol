// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {ERC20} from "@openzeppelin/contracts@5.0.2/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts@5.0.2/access/Ownable.sol";
/// @title JoyfeToken
/// @notice Moneda del juego con un único contrato emisor autorizado.
contract JoyfeToken is ERC20, Ownable {
 address public game;
 error InvalidGame(address candidate);
 error NotGame(address caller);
 event GameAuthorized(address indexed gameAddress);
 modifier onlyGame() {
 if (msg.sender != game) revert NotGame(msg.sender);
 _;
 }
 /// @notice Crea JOY con oferta inicial cero y 18 decimales heredados.
 constructor() ERC20("Joyfe Token", "JOY") Ownable(msg.sender) {}
 /// @notice Sustituye el contrato autorizado a emitir tokens.
 /// @param newGame Dirección del contrato de juego ya desplegado.
 function setGame(address newGame) external onlyOwner {
 if (newGame.code.length == 0) revert InvalidGame(newGame);
 game = newGame;
 emit GameAuthorized(newGame);
 }
 /// @notice Emite tokens para un destinatario.
 /// @param player Cuenta que recibe JOY.
 /// @param amount Importe en unidades mínimas de JOY.
 function mint(address player, uint256 amount) external onlyGame {
 _mint(player, amount);
 }
}