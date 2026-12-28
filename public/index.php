<?php
session_start();

require __DIR__ . '/../config/ConnexionBdd.php';

// Core
require __DIR__ . '/../src/Core/fonctions.php';
require __DIR__ . '/../src/Core/Controleur.php';

// Contrôleurs
require __DIR__ . '/../src/Controleur/PageController.php';

// Lire la route : "/accueil" devient "accueil", "/" devient ""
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