<?php
session_start();

require __DIR__ . '/../src/Controleur/PageController.php';
require __DIR__ . '/../config/ConnexionBdd.php';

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