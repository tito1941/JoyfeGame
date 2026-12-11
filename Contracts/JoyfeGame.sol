// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {Ownable} from "@openzeppelin/contracts@5.0.2/access/Ownable.sol";
import {
 ReentrancyGuard
} from "@openzeppelin/contracts@5.0.2/utils/ReentrancyGuard.sol";
import {
 IERC20
} from "@openzeppelin/contracts@5.0.2/token/ERC20/IERC20.sol";
import {
 SafeERC20
} from "@openzeppelin/contracts@5.0.2/token/ERC20/utils/SafeERC20.sol";
import {JoyfeToken} from "./JoyfeToken.sol";
import {JoyfeWhitelist} from "./JoyfeWhitelist.sol";
/// @title JoyfeGame
/// @notice Coordina el acceso, el catálogo y la economía del juego.
contract JoyfeGame is Ownable, ReentrancyGuard {
 using SafeERC20 for IERC20;
 struct Player {
 string nick;
 uint256 registeredAt;
 uint256 itemsBought;
 bool registered;
 }
 struct Item {
 string name;
 uint256 price;
 uint256 stock;
 bool active;
 }
 uint256 public constant JOY_PER_ETH = 1000;
 JoyfeToken public immutable token;
 JoyfeWhitelist public immutable whitelist;
 address payable public immutable treasury;
 uint256 public immutable withdrawalThreshold;
 uint256 private lastItemId;
 mapping(address => Player) private players;
 mapping(uint256 => Item) private items;
 mapping(address => uint256[]) private inventories;
error InvalidConfiguration();
 error PlayerNotAllowed(address player);
 error PlayerNotRegistered(address player);
 error AlreadyRegistered(address player);
 error InvalidNick();
 error InvalidItem();
 error ItemNotFound(uint256 itemId);
 error ItemInactive(uint256 itemId);
 error NoStock(uint256 itemId);
 error ZeroEth();
 error EthTransferFailed();
 event PlayerRegistered(address indexed player, string nick);
 event NickChanged(address indexed player, string newNick);
 event Swapped(address indexed player, uint256 weiIn, uint256 joyOut);
 event ItemCreated(uint256 indexed itemId, uint256 price, uint256 stock);
 event ItemStatusChanged(uint256 indexed itemId, bool active);
 event ItemBought(address indexed player, uint256 indexed itemId);
 event FundsWithdrawn(address indexed recipient, uint256 amount);
 modifier onlyActivePlayer() {
 _checkAllowed(msg.sender);
 if (!players[msg.sender].registered) {
 revert PlayerNotRegistered(msg.sender);
 }
 _;
 }
 /// @notice Conecta los contratos y fija el umbral en wei.
 constructor(address token_, address whitelist_, uint256 threshold_)
 Ownable(msg.sender)
 {
 if (token_.code.length == 0 || whitelist_.code.length == 0
 || threshold_ == 0) {
 revert InvalidConfiguration();
 }
 token = JoyfeToken(token_);
 whitelist = JoyfeWhitelist(whitelist_);
 treasury = payable(msg.sender);
 withdrawalThreshold = threshold_;
 }

/// @notice Recibe aportaciones directas de ETH sin emitir JOY.
 receive() external payable nonReentrant {
 if (msg.value == 0) revert ZeroEth();
 _withdrawIfNeeded();
 }
 /// @notice Da permiso de juego mediante JoyfeWhitelist.
 function allowPlayer(address player) external onlyOwner {
 whitelist.allow(player);
 }
 /// @notice Banea a un jugador mediante JoyfeWhitelist.
 function banPlayer(address player) external onlyOwner {
 whitelist.ban(player);
 }
 /// @notice Crea el perfil del remitente con su alias público.
 function register(string calldata nick) external {
 _checkAllowed(msg.sender);
 if (players[msg.sender].registered) revert AlreadyRegistered(msg.sender);
 _checkNick(nick);
 players[msg.sender] = Player(nick, block.timestamp, 0, true);
 emit PlayerRegistered(msg.sender, nick);
 }
 /// @notice Cambia el alias sin alterar la fecha ni las compras.
 function changeNick(string calldata newNick) external onlyActivePlayer {
 _checkNick(newNick);
 players[msg.sender].nick = newNick;
 emit NickChanged(msg.sender, newNick);
 }
 /// @notice Emite JOY a cambio de ETH enviado en esta transacción.
 function swap() external payable nonReentrant onlyActivePlayer {
 if (msg.value == 0) revert ZeroEth();
 uint256 joyOut = msg.value * JOY_PER_ETH;
 token.mint(msg.sender, joyOut);
 emit Swapped(msg.sender, msg.value, joyOut);
 _withdrawIfNeeded();
 }
 /// @notice Crea un ítem activo con precio en unidades mínimas de JOY.
 function createItem(string calldata name, uint256 price, uint256 stock)
 external
 onlyOwner
 {
 if (bytes(name).length == 0 || price == 0) revert InvalidItem();
 uint256 itemId = ++lastItemId;
 items[itemId] = Item(name, price, stock, true);
 emit ItemCreated(itemId, price, stock);
 }
 /// @notice Activa o desactiva un ítem existente.
 function setItemActive(uint256 itemId, bool active) external onlyOwner {
 Item storage item = _getItem(itemId);
 item.active = active;
 emit ItemStatusChanged(itemId, active);
 }
 /// @notice Cobra JOY y añade al inventario una unidad del ítem.
 function buyItem(uint256 itemId) external nonReentrant onlyActivePlayer {
 Item storage item = _getItem(itemId);
 if (!item.active) revert ItemInactive(itemId);
 if (item.stock == 0) revert NoStock(itemId);
 item.stock -= 1;
 players[msg.sender].itemsBought += 1;
 inventories[msg.sender].push(itemId);
 IERC20(address(token)).safeTransferFrom(
 msg.sender, treasury, item.price
 );
 emit ItemBought(msg.sender, itemId);
 }
/// @notice Devuelve el perfil público de la dirección consultada.
 function getProfile(address player) external view returns (Player memory) {
 return players[player];
 }
 /// @notice Devuelve los IDs comprados, con repeticiones por unidad.
 function getInventory(address player)
 external
 view
 returns (uint256[] memory)
 {
 return inventories[player];
 }
 /// @notice Devuelve los datos de un ítem existente.
 function getItem(uint256 itemId) external view returns (Item memory) {
 return _getItem(itemId);
 }
 function _checkAllowed(address player) private view {
 if (!whitelist.isAllowed(player)) revert PlayerNotAllowed(player);
 }
 function _checkNick(string calldata nick) private pure {
 uint256 length = bytes(nick).length;
 if (length == 0 || length > 32) revert InvalidNick();
 }
 function _getItem(uint256 itemId) private view returns (Item storage) {
 if (itemId == 0 || itemId > lastItemId) revert ItemNotFound(itemId);
 return items[itemId];
 }
 function _withdrawIfNeeded() private {
 uint256 balance = address(this).balance;
 if (balance < withdrawalThreshold) return;
 (bool sent, ) = treasury.call{value: balance}("");
 if (!sent) revert EthTransferFailed();
 emit FundsWithdrawn(treasury, balance);
 }
}
