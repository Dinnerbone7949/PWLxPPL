<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
require_once __DIR__ . "/../../config/database.php";

header('Content-Type: application/json');

$userId  = (int) ($_SESSION['user']['id'] ?? 0);
$movieId = (int) ($_POST['movie_id'] ?? 0);

if ($userId <= 0) {
    echo json_encode(['status' => 'unauthenticated', 'redirect' => '/pages/public/login.php']);
    exit;
}

if ($movieId <= 0) {
    echo json_encode(['status' => 'error']);
    exit;
}

$stmt = $pdo->prepare("SELECT id FROM favorites WHERE user_id = :user_id AND movie_id = :movie_id LIMIT 1");
$stmt->execute([
    'user_id'  => $userId,
    'movie_id' => $movieId,
]);
$existing = $stmt->fetch();

if ($existing) {
    $del = $pdo->prepare("DELETE FROM favorites WHERE id = :id");
    $del->execute(['id' => $existing['id']]);
    echo json_encode(['status' => 'ok', 'favorited' => false]);
} else {
    $ins = $pdo->prepare("INSERT INTO favorites (user_id, movie_id) VALUES (:user_id, :movie_id)");
    $ins->execute([
        'user_id'  => $userId,
        'movie_id' => $movieId,
    ]);
    echo json_encode(['status' => 'ok', 'favorited' => true]);
}