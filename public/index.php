<?php
session_start();

$route = trim($_SERVER['PATH_INFO'] ?? '', '/');

switch ($route) {
    case '':
        case 'accueil':
            echo 'Accueil';
            break;

            default:
                http_response_code(404);
                echo 'Erreur 404 page non trouvé';

}
