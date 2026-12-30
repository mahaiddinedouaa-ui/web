<?php
header('Content-Type: application/json; charset=utf-8');

try {
    require_once __DIR__ . '/../config/database.php';

    $categories = $pdo->query('SELECT id, nom FROM categorie ORDER BY nom')->fetchAll();

    echo json_encode([
        'success' => true,
        'categories' => $categories
    ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
} catch (Throwable $error) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Impossible de charger les catégories. Vérifiez la connexion à la base ecommerce.'
    ], JSON_UNESCAPED_UNICODE);
}
