<?php

class PageController
{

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
        require __DIR__ . '/../Vue/accueil.php';
    }

    public function introuvable(): void
    {
        http_response_code(404);
        require __DIR__ . '/../Vue/introuvable.php';
    }
}