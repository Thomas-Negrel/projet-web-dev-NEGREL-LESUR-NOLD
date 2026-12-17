<?php

class PageController
{
    // Affiche une vue à l'intérieur de layout.php
    protected function afficher(string $titre, string $vue, array $donnees = []): void
    {
        extract($donnees);

        ob_start();                                   // on capture le HTML de la vue...
        require __DIR__ . '/../Vue/' . $vue . '.php';
        $contenu = ob_get_clean();                    // ...dans $contenu

        require __DIR__ . '/../Vue/layout.php';       // puis on l'injecte dans la page de base
    }

    public function accueil(): void
    {
        $this->afficher('Accueil', 'accueil');
    }

    public function introuvable(): void
    {
        http_response_code(404);
        $this->afficher('Page introuvable', 'introuvable');
    }
}