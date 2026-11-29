<?php
session_start();
require_once __DIR__ . "/../../config/database.php";
require_once __DIR__ . "/../../middleware/auth.php";
require_once __DIR__ . "/../../repositories/movie-repositories.php";

if (isset($_POST['update']) && $_SERVER['REQUEST_METHOD'] == 'POST') {
    $movieId     = (int) ($_POST['movie_id'] ?? 0);
    $title       = trim($_POST['title'] ?? '');
    $releaseYear = (int) ($_POST['release_year'] ?? 0);
    $duration    = (int) ($_POST['duration'] ?? 0);
    $description = trim($_POST['description'] ?? '');
    $sinopsis    = trim($_POST['sinopsis'] ?? '');
    $categories  = $_POST['categories'] ?? [];
    $genres      = $_POST['genres'] ?? [];
    $actors      = $_POST['actors'] ?? [];

    $errors = [];

    if ($movieId <= 0) {
        $errors['movie_id'] = "Movie tidak valid";
    }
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

    // Handle optional cover upload
    $existingMovie = getMovie($movieId);
    if (!$existingMovie) {
        $errors['movie_id'] = "Movie tidak ditemukan";
    }

    $coverPath = $existingMovie['cover_path'] ?? '';

    if (isset($_FILES['cover']) && $_FILES['cover']['error'] === UPLOAD_ERR_OK) {
        $allowedExt = ['jpg', 'jpeg', 'png', 'webp'];
        $ext = strtolower(pathinfo($_FILES['cover']['name'], PATHINFO_EXTENSION));

        if (!in_array($ext, $allowedExt)) {
            $errors['cover'] = "Format cover harus jpg, jpeg, png, atau webp";
        } else {
            $uploadDir = __DIR__ . "/../../assets/images/covers/";
            if (!is_dir($uploadDir)) {
                mkdir($uploadDir, 0777, true);
            }

            $fileName = "movie_" . $movieId . "_" . time() . "." . $ext;
            $targetFile = $uploadDir . $fileName;

            if (move_uploaded_file($_FILES['cover']['tmp_name'], $targetFile)) {
                $coverPath = "assets/images/covers/" . $fileName;
            } else {
                $errors['cover'] = "Gagal mengupload cover";
            }
        }
    }

    if (count($errors) > 0) {
        $_SESSION['errors'] = $errors;
        $_SESSION['old'] = $_POST;
        header("location: ../../pages/admin/movies/moviepage.php?movie=" . $movieId);
        exit;
    }

    try {
        $pdo->beginTransaction();

        // 1. Update movies_head
        $stmt = $pdo->prepare("
            UPDATE movies_head
            SET release_year = :release_year,
                duration = :duration,
                cover_path = :cover_path
            WHERE movie_id = :movie_id
        ");
        $stmt->execute([
            'release_year' => $releaseYear,
            'duration'     => $duration,
            'cover_path'   => $coverPath,
            'movie_id'     => $movieId,
        ]);

        // 2. Update movie_details
        $stmt = $pdo->prepare("
            UPDATE movie_details
            SET title = :title,
                description = :description,
                sinopsis = :sinopsis
            WHERE head_id = :head_id
        ");
        $stmt->execute([
            'title'       => $title,
            'description' => $description,
            'sinopsis'    => $sinopsis,
            'head_id'     => $movieId,
        ]);

        // 3. Sync movie_categories
        $stmt = $pdo->prepare("DELETE FROM movie_categories WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        if (!empty($categories)) {
            $stmt = $pdo->prepare("INSERT INTO movie_categories (movie_id, category_id) VALUES (:movie_id, :category_id)");
            foreach ($categories as $categoryId) {
                $stmt->execute([
                    'movie_id'    => $movieId,
                    'category_id' => (int) $categoryId,
                ]);
            }
        }

        // 4. Sync movie_genres
        $stmt = $pdo->prepare("DELETE FROM movie_genres WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        if (!empty($genres)) {
            $stmt = $pdo->prepare("INSERT INTO movie_genres (movie_id, genre_id) VALUES (:movie_id, :genre_id)");
            foreach ($genres as $genreId) {
                $stmt->execute([
                    'movie_id' => $movieId,
                    'genre_id' => (int) $genreId,
                ]);
            }
        }

        // 5. Sync movie_actors from comma-separated names
        $stmt = $pdo->prepare("DELETE FROM movie_actors WHERE movie_id = :movie_id");
        $stmt->execute(['movie_id' => $movieId]);

        $actorsInput = trim($_POST['actors'] ?? '');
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

        $_SESSION['success'] = "Movie berhasil diperbarui";
        header("location: ../../pages/admin/movies/moviepage.php?movie=" . $movieId);
        exit;
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
}