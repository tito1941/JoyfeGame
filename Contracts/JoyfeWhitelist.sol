// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {Ownable} from "@openzeppelin/contracts@5.0.2/access/Ownable.sol";
/// @title JoyfeWhitelist
/// @notice Controla qué direcciones tienen acceso al juego.
contract JoyfeWhitelist is Ownable {
 enum Status { Unregistered, Allowed, Banned }
 address public game;
 mapping(address => Status) private statuses;
 error InvalidGame(address candidate);
 error NotOperator(address caller);
 error ZeroPlayer();
 error PlayerBanned(address player);
 error PlayerNotBanned(address player);
 event GameAuthorized(address indexed gameAddress);
 event StatusChanged(address indexed player, Status newStatus);
 modifier onlyOperator() {
 if (msg.sender != owner() && msg.sender != game) {
 revert NotOperator(msg.sender);
 }
 _;
 }
 constructor() Ownable(msg.sender) {}
 /// @notice Autoriza al contrato de juego a permitir y banear.
 function setGame(address newGame) external onlyOwner {
 if (newGame.code.length == 0) revert InvalidGame(newGame);
 game = newGame;
 emit GameAuthorized(newGame);
 }

/// @notice Permite jugar a una dirección que no está baneada.
 function allow(address player) external onlyOperator {
 if (player == address(0)) revert ZeroPlayer();
 if (statuses[player] == Status.Banned) revert PlayerBanned(player);
 statuses[player] = Status.Allowed;
 emit StatusChanged(player, Status.Allowed);
 }
 /// @notice Bloquea el acceso de la dirección.
 function ban(address player) external onlyOperator {
 if (player == address(0)) revert ZeroPlayer();
 statuses[player] = Status.Banned;
 emit StatusChanged(player, Status.Banned);
 }
 /// @notice Levanta el ban y deja pendiente el próximo permiso.
 function unban(address player) external onlyOwner {
 if (statuses[player] != Status.Banned) revert PlayerNotBanned(player);
 statuses[player] = Status.Unregistered;
 emit StatusChanged(player, Status.Unregistered);
 }
 /// @notice Indica si la dirección tiene permiso.
 function isAllowed(address player) external view returns (bool) {
 return statuses[player] == Status.Allowed;
 }
 /// @notice Indica si la dirección está bloqueada.
 function isBanned(address player) external view returns (bool) {
 return statuses[player] == Status.Banned;
 }
}