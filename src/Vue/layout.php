<?php
/**
 * Page de base commune, affichée par PageController::afficher()
 * @var string $titre   Titre de l'onglet
 * @var string $contenu HTML de la vue
 */
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($titre) ?> - Ma Boutique en ligne</title>
    <link href="https://fonts.googleapis.com/css2?family=Jost:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header class="entete">
    <a href="accueil" class="logo">Ma Boutique en ligne</a>
    <nav class="menu">
        <a href="accueil">Accueil</a>
    </nav>
</header>

<main class="contenu">
    <?= $contenu ?>
</main>

<footer class="pied">
    <p>&copy; <?= date('Y') ?> Ma Boutique en ligne</p>
</footer>

</body>
</html>