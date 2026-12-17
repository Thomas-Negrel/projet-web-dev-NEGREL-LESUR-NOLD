<?php

class PageController
{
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