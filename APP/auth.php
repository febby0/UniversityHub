<?php

function requireRole($allowedRoles) {
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    
    if (!isset($_SESSION[CURRENT_ACCOUNT])) {
        http_response_code(401);
        throw new Exception("Unauthorized: User not logged in");
    }
    
    if (empty($allowedRoles)) {
        return true;
    }
    
    if (!is_array($allowedRoles)) {
        $allowedRoles = [$allowedRoles];
    }
    
    $userRole = $_SESSION[CURRENT_ACCOUNT]['jenis'] ?? null;
    
    if (!in_array($userRole, $allowedRoles)) {
        http_response_code(403);
        throw new Exception("Forbidden: User does not have required role");
    }
    
    return true;
}


function isLoggedIn() {
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    return isset($_SESSION[CURRENT_ACCOUNT]);
}

function getCurrentUser() {
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    return $_SESSION[CURRENT_ACCOUNT] ?? null;
}
?>
