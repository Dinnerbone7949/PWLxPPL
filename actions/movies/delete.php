<?php
session_start();
require_once __DIR__ . "/../../config/database.php";
require_once __DIR__ . "/../../middleware/auth.php";
require_once __DIR__ . "/../../repositories/movie-repositories.php";

requireAuth();

if (isset($_POST['delete']) && $_SERVER['REQUEST_METHOD'] == 'POST') {
    $movieId = (int) ($_POST['movie_id'] ?? 0);

    if ($movieId <= 0) {
        header("location: ../../pages/admin/index.php");
        exit;
    }

    $movie = getMovie($movieId);

    try {
        $pdo->beginTransaction();

        $stmt = $pdo->prepare("DELETE FROM movie_categories WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        $stmt = $pdo->prepare("DELETE FROM movie_genres WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        $stmt = $pdo->prepare("DELETE FROM movie_actors WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        $stmt = $pdo->prepare("DELETE FROM movie_details WHERE head_id = :head_id");
        $stmt->execute(['head_id' => $movieId]);

        $stmt = $pdo->prepare("DELETE FROM movies_head WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        $pdo->commit();

        if (!empty($movie['cover_path'])) {
            $coverFile = __DIR__ . "/../../" . ltrim($movie['cover_path'], './');
            if (is_file($coverFile)) {
                unlink($coverFile);
            }
        }

        header("location: ../../pages/admin/index.php");
        exit;
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
}