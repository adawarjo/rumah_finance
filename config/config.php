<?php
declare(strict_types=1);
// Override with environment variables in production.
define('DB_HOST', getenv('RTF_DB_HOST') ?: '127.0.0.1');
define('DB_NAME', getenv('RTF_DB_NAME') ?: 'finance');
define('DB_USER', getenv('RTF_DB_USER') ?: 'root');
define('DB_PASS', getenv('RTF_DB_PASS') ?: 'password');
define('APP_NAME', 'RumahTangga Finance');
define('APP_URL', getenv('RTF_APP_URL') ?: '');
define('SESSION_TIMEOUT', (int)(getenv('RTF_SESSION_TIMEOUT') ?: 7200));
