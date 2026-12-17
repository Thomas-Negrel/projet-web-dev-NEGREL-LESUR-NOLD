<?php
session_start();

require __DIR__ . '/../src/Controleur/PageController.php';

$route = trim($_SERVER['PATH_INFO'] ?? '', '/');
$controleur = new PageController();

switch ($route) {
    case '':
    case 'accueil':
        $controleur->accueil();
        break;

    default:
        $controleur->introuvable();
}