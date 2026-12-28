<?php
declare(strict_types=1);
require_once __DIR__.'/../config/config.php';
date_default_timezone_set('Asia/Jakarta');
if (session_status() !== PHP_SESSION_ACTIVE) {
    ini_set('session.use_strict_mode', '1');
    session_set_cookie_params(['httponly'=>true,'secure'=>!empty($_SERVER['HTTPS']),'samesite'=>'Lax']);
    session_start();
}
if (isset($_SESSION['last_activity']) && time()-$_SESSION['last_activity'] > SESSION_TIMEOUT) { session_unset(); session_destroy(); session_start(); }
$_SESSION['last_activity'] = time();
function db(): PDO { static $pdo; if (!$pdo) $pdo = new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4', DB_USER, DB_PASS, [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]); return $pdo; }
function h(mixed $v): string { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
function csrf(): string { return $_SESSION['csrf'] ??= bin2hex(random_bytes(32)); }
function check_csrf(): void { if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['_csrf'] ?? '')) { http_response_code(419); exit('Token keamanan kedaluwarsa. Muat ulang halaman.'); } }
function user(): ?array { return $_SESSION['user'] ?? null; }
function require_login(): void { if (!user()) { header('Location: login.php'); exit; } }
function family_id(): int { return (int)(user()['family_id'] ?? 0); }
function rupiah(float|int|string $n): string { return 'Rp'.number_format((float)$n,0,',','.'); }
function flash(string $type,string $text): void { $_SESSION['flash']=['type'=>$type,'text'=>$text]; }
function redirect(string $url='index.php'): never { header('Location: '.$url); exit; }
