<?php
header('Content-Type: application/json; charset=utf-8');

try {
    require_once __DIR__ . '/../config/database.php';

    $sql = "SELECT id, categorie_id, nom, description, prix, stock, image, date_ajout
            FROM produit
            ORDER BY date_ajout DESC, id DESC";

    $products = $pdo->query($sql)->fetchAll();

    echo json_encode([
        'success' => true,
        'products' => $products
    ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
} catch (Throwable $error) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Impossible de charger les produits. Vérifiez la connexion à la base ecommerce.'
    ], JSON_UNESCAPED_UNICODE);
}
