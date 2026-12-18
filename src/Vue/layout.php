<?php
/**
 * Page de base commune, affichée par Controleur::afficher()
 * @var string $titre   Titre de l'onglet
 * @var string $contenu HTML de la vue
 */
?>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= htmlspecialchars($titre) ?> — Atelier Pièces</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:ital,wght@0,700;0,800;1,800&family=Be+Vietnam+Pro:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header class="entete">

    <!-- Logo + liens utilitaires -->
    <div class="conteneur barre-principale">
        <a class="marque" href="accueil" aria-label="Atelier Pièces — Accueil">
            <span class="icone-marque" aria-hidden="true">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                     stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M14.7 6.3a5 5 0 0 0-6.4 6.4l-5 5a2.1 2.1 0 0 0 3 3l5-5a5 5 0 0 0 6.4-6.4l-3 3-3-3z"/>
                </svg>
            </span>
            <span class="nom-marque">Méca<span class="accent">Pièces</span></span>
        </a>

        <nav class="liens-utilitaires" aria-label="Liens utiles">
            <a href="panier" class="lien-panier">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                     stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <circle cx="9" cy="20" r="1.4"/><circle cx="18" cy="20" r="1.4"/>
                    <path d="M2 3h3l2.7 12.4a1.5 1.5 0 0 0 1.5 1.1h8.6a1.5 1.5 0 0 0 1.5-1.1L21 7H6"/>
                </svg>
                Panier
            </a>
            <a href="connexion" class="lien-connexion">
                Se connecter
            </a>
        </nav>
    </div>

    <!-- Menu des catégories -->
    <nav class="menu-categories" aria-label="Catégories">
        <div class="conteneur menu-categories-interieur">
            <ul>
                <li><a href="catalogue" class="actif">Toutes les pièces</a></li>
                <li><a href="catalogue">Freinage</a></li>
                <li><a href="catalogue">Filtres</a></li>
                <li><a href="catalogue">Batteries</a></li>
                <li><a href="catalogue">Suspension</a></li>
                <li><a href="catalogue">Moteur</a></li>
                <li><a href="catalogue">Essuyage</a></li>
            </ul>
        </div>
    </nav>
</header>

<main class="contenu">
    <?= $contenu ?>
</main>

<footer class="pied">
    <div class="conteneur">&copy; <?= date('Y') ?> MécaPièces - Tout droits réservés</div>
</footer>

</body>
</html>