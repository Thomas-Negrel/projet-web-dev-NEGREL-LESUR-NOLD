<?php

/**
 * Classe parente de tous les contrôleurs du site.
 * Chaque contrôleur fait : class XxxController extends Controleur
 */
abstract class Controleur
{
    // Affiche une vue à l'intérieur de layout.php
    protected function afficher(string $titre, string $vue, array $donnees = []): void
    {
        extract($donnees);

        ob_start();
        require __DIR__ . '/../Vue/' . $vue . '.php';
        $contenu = ob_get_clean();

        require __DIR__ . '/../Vue/layout.php';
    }

    // Redirige vers une autre route du site, ex : $this->rediriger('accueil')
    protected function rediriger(string $route): void
    {
        header('Location: ' . $route);
        exit;
    }
}