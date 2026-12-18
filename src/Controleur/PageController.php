<?php

class PageController extends Controleur
{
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