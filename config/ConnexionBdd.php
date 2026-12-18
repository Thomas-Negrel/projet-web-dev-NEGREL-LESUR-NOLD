<?php

function getConnexionBdd(): PDO
{
    static $pdo = null;

    if ($pdo === null) {
        $pdo = new PDO('mysql:host=localhost;dbname=eshop', 'root', '');
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    }
    return $pdo;
}