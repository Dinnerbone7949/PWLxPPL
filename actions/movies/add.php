<?php
session_start();
require_once __DIR__ . "/../../config/database.php";
require_once __DIR__ . "/../../middleware/auth.php";

if (isset($_POST['add']) && $_SERVER['REQUEST_METHOD'] == 'POST') {
    $title       = trim($_POST['title'] ?? '');
    $releaseYear = (int) ($_POST['release_year'] ?? 0);
    $duration    = (int) ($_POST['duration'] ?? 0);
    $description = trim($_POST['description'] ?? '');
    $sinopsis    = trim($_POST['sinopsis'] ?? '');
    $categories  = $_POST['categories'] ?? [];
    $genres      = $_POST['genres'] ?? [];
    $actorsInput = trim($_POST['actors'] ?? '');

    $errors = [];

    if ($title === '') {
        $errors['title'] = "Judul wajib diisi";
    }
    if ($releaseYear <= 0) {
        $errors['release_year'] = "Tahun rilis wajib diisi";
    }
    if ($duration <= 0) {
        $errors['duration'] = "Durasi wajib diisi (dalam menit)";
    }
    if ($description === '') {
        $errors['description'] = "Deskripsi wajib diisi";
    }
    if ($sinopsis === '') {
        $errors['sinopsis'] = "Sinopsis wajib diisi";
    }

    if (!isset($_FILES['cover']) || $_FILES['cover']['error'] !== UPLOAD_ERR_OK) {
        $errors['cover'] = "Cover wajib diupload";
    } else {
        $allowedExt = ['jpg', 'jpeg', 'png', 'webp'];
        $ext = strtolower(pathinfo($_FILES['cover']['name'], PATHINFO_EXTENSION));
        if (!in_array($ext, $allowedExt)) {
            $errors['cover'] = "Format cover harus jpg, jpeg, png, atau webp";
        }
    }

    if (count($errors) > 0) {
        $_SESSION['errors'] = $errors;
        $_SESSION['old'] = $_POST;
        header("location: ../../pages/admin/movies/add.php");
        exit;
    }

    $uploadDir = __DIR__ . "/../../assets/images/covers/";
    if (!is_dir($uploadDir)) {
        mkdir($uploadDir, 0777, true);
    }

    $fileName   = "movie_" . time() . "_" . uniqid() . "." . $ext;
    $targetFile = $uploadDir . $fileName;

    if (!move_uploaded_file($_FILES['cover']['tmp_name'], $targetFile)) {
        $_SESSION['errors'] = ['cover' => "Gagal mengupload cover"];
        $_SESSION['old'] = $_POST;
        header("location: ../../pages/admin/movies/add.php");
        exit;
    }

    $coverPath = "assets/images/covers/" . $fileName;

    try {
        $pdo->beginTransaction();

        // 1. Insert into movies_head
        $stmt = $pdo->prepare("
            INSERT INTO movies_head (release_year, duration, cover_path)
            VALUES (:release_year, :duration, :cover_path)
        ");
        $stmt->execute([
            'release_year' => $releaseYear,
            'duration'     => $duration,
            'cover_path'   => $coverPath,
        ]);

        $movieId = $pdo->lastInsertId();

        // 2. Insert into movie_details
        $stmt = $pdo->prepare("
            INSERT INTO movie_details (head_id, title, description, sinopsis)
            VALUES (:head_id, :title, :description, :sinopsis)
        ");
        $stmt->execute([
            'head_id'     => $movieId,
            'title'       => $title,
            'description' => $description,
            'sinopsis'    => $sinopsis,
        ]);

        // 3. Insert movie_categories
        if (!empty($categories)) {
            $stmt = $pdo->prepare("INSERT INTO movie_categories (movie_id, category_id) VALUES (:movie_id, :category_id)");
            foreach ($categories as $categoryId) {
                $stmt->execute([
                    'movie_id'    => $movieId,
                    'category_id' => (int) $categoryId,
                ]);
            }
        }

        // 4. Insert movie_genres
        if (!empty($genres)) {
            $stmt = $pdo->prepare("INSERT INTO movie_genres (movie_id, genre_id) VALUES (:movie_id, :genre_id)");
            foreach ($genres as $genreId) {
                $stmt->execute([
                    'movie_id' => $movieId,
                    'genre_id' => (int) $genreId,
                ]);
            }
        }

        // 5. Insert actors and link in movie_actors
        if ($actorsInput !== '') {
            $actorNames  = array_filter(array_map('trim', explode(',', $actorsInput)));
            $findActor   = $pdo->prepare("SELECT id FROM actors WHERE name = :name LIMIT 1");
            $insertActor = $pdo->prepare("INSERT INTO actors (name) VALUES (:name)");
            $linkActor   = $pdo->prepare("INSERT INTO movie_actors (movie_id, actor_id) VALUES (:movie_id, :actor_id)");

            foreach ($actorNames as $actorName) {
                $findActor->execute(['name' => $actorName]);
                $actor = $findActor->fetch();

                if ($actor) {
                    $actorId = $actor['id'];
                } else {
                    $insertActor->execute(['name' => $actorName]);
                    $actorId = $pdo->lastInsertId();
                }

                $linkActor->execute([
                    'movie_id' => $movieId,
                    'actor_id' => $actorId,
                ]);
            }
        }

        $pdo->commit();

        $_SESSION['success'] = "Movie berhasil ditambahkan";
        header("location: ../../pages/admin/movies/add.php");
        exit;
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
}