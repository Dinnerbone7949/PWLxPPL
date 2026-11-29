<?php
session_start();
require_once __DIR__ . "/../../../repositories/movie-repositories.php";
require_once __DIR__ . "/../../../repositories/actor-repositories.php";
require_once __DIR__ . "/../../../repositories/category-repositories.php";
require_once __DIR__ . "/../../../repositories/genre-repositories.php";
require_once __DIR__ . "/../../../middleware/auth.php";
requireAuth();
requireRole(['admin']);

$movieId = (int) ($_GET['movie'] ?? 0);
$movie = getMovie($movieId);

$allCategories = getCategories();
$allGenres     = getGenres();

$selectedCategories = array_column(getCategoriesById($movieId), 'name');
$selectedGenres     = array_column(getGenresById($movieId), 'name');
$selectedActors     = array_column(getActorsByid($movieId), 'name');

$cover = ltrim($movie['cover_path'] ?? '', './');

$errors  = $_SESSION['errors'] ?? [];
$old     = $_SESSION['old'] ?? [];
$success = $_SESSION['success'] ?? null;
unset($_SESSION['errors'], $_SESSION['old'], $_SESSION['success']);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <title><?= htmlspecialchars($movie['title'] ?? 'Edit Movie') ?></title>
    <link rel="stylesheet" href="/styles/index.css">
    <link rel="icon" href="/assets/images/logo/watchme.png" type="image/x-icon">
    <style>
        .movie-edit-container {
            width: 100%;
            max-width: 1050px;
            margin: 40px auto;
            padding: 0 24px;
            display: flex;
            flex-direction: row;
            align-items: flex-start;
            gap: 36px;
            box-sizing: border-box;
        }

        .movie-cover-col {
            width: 240px;
            flex-shrink: 0;
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .movie-cover-col img {
            width: 100%;
            aspect-ratio: 2 / 3;
            object-fit: cover;
            border-radius: 10px;
            border: 1px solid rgba(255, 255, 255, 0.15);
            display: block;
        }

        .movie-cover-upload {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .movie-cover-upload label {
            font-size: 13px;
            font-weight: 600;
            color: #cbd5e1;
        }

        .movie-cover-upload input[type="file"] {
            width: 100%;
            font-size: 12px;
            color: #94a3b8;
        }

        .movie-form-col {
            flex: 1;
            min-width: 0;
            display: flex;
            flex-direction: column;
            align-items: stretch;
            gap: 18px;
        }

        .movie-row {
            display: flex;
            gap: 18px;
            width: 100%;
        }

        .movie-field {
            flex: 1;
            min-width: 0;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 6px;
        }

        .movie-field label {
            font-size: 13px;
            font-weight: 600;
            color: #cbd5e1;
        }

        .movie-field input[type="text"],
        .movie-field input[type="number"],
        .movie-field textarea {
            width: 100%;
            max-width: 100%;
            padding: 10px 14px;
            border-radius: 8px;
            border: 1px solid rgba(255, 255, 255, 0.18);
            background-color: rgba(255, 255, 255, 0.06);
            color: #f8fafc;
            font-family: inherit;
            font-size: 14px;
            line-height: 1.5;
            box-sizing: border-box;
        }

        .movie-field input[type="text"]:focus,
        .movie-field input[type="number"]:focus,
        .movie-field textarea:focus {
            outline: none;
            border-color: #3b82f6;
            background-color: rgba(255, 255, 255, 0.09);
        }

        .movie-field textarea {
            resize: vertical;
        }

        .movie-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            width: 100%;
        }

        .movie-tag {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 6px 12px;
            border-radius: 6px;
            border: 1px solid rgba(255, 255, 255, 0.18);
            background-color: rgba(255, 255, 255, 0.05);
            color: #e2e8f0;
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            user-select: none;
        }

        .movie-tag input[type="checkbox"] {
            width: 14px;
            height: 14px;
            margin: 0;
            flex: 0 0 auto;
            accent-color: #3b82f6;
            cursor: pointer;
        }

        .movie-tag:has(input:checked) {
            background-color: rgba(59, 130, 246, 0.22);
            border-color: #3b82f6;
            color: #ffffff;
        }

        .movie-actions {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-top: 6px;
        }

        .btn-save {
            padding: 10px 22px;
            border-radius: 8px;
            border: none;
            background-color: #2563eb;
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-save:hover {
            background-color: #1d4ed8;
        }

        .btn-delete {
            padding: 10px 22px;
            border-radius: 8px;
            border: none;
            background-color: #dc2626;
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-delete:hover {
            background-color: #b91c1c;
        }

        .btn-back {
            padding: 10px 22px;
            border-radius: 8px;
            background-color: rgba(255, 255, 255, 0.12);
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
        }

        .btn-back:hover {
            background-color: rgba(255, 255, 255, 0.2);
        }

        .movie-error {
            font-size: 12px;
            color: #f87171;
            margin: 0;
        }

        .movie-success {
            font-size: 14px;
            color: #4ade80;
            margin: 0;
        }
    </style>
</head>
<body>
    <main>
        <div class="movie-edit-container">
            <div class="movie-cover-col">
                <?php if ($cover !== ''): ?>
                    <img src="/<?= htmlspecialchars($cover) ?>" alt="Current Cover">
                <?php endif ?>
                <div class="movie-cover-upload">
                    <label for="cover">Change Cover</label>
                    <input type="file" id="cover" name="cover" form="movie-edit-form" accept="image/*">
                    <?php if (isset($errors['cover'])): ?>
                        <p class="movie-error"><?= $errors['cover'] ?></p>
                    <?php endif ?>
                </div>
            </div>

            <form id="movie-edit-form" class="movie-form-col" action="/actions/movies/update.php" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="movie_id" value="<?= $movie['movie_id'] ?>">

                <?php if ($success): ?>
                    <p class="movie-success"><?= $success ?></p>
                <?php endif ?>

                <div class="movie-field">
                    <label for="title">Title</label>
                    <input type="text" id="title" name="title" value="<?= htmlspecialchars($old['title'] ?? $movie['title'] ?? '') ?>">
                    <?php if (isset($errors['title'])): ?>
                        <p class="movie-error"><?= $errors['title'] ?></p>
                    <?php endif ?>
                </div>

                <div class="movie-row">
                    <div class="movie-field">
                        <label for="release_year">Release Year</label>
                        <input type="number" id="release_year" name="release_year" value="<?= htmlspecialchars($old['release_year'] ?? $movie['release_year'] ?? '') ?>">
                        <?php if (isset($errors['release_year'])): ?>
                            <p class="movie-error"><?= $errors['release_year'] ?></p>
                        <?php endif ?>
                    </div>

                    <div class="movie-field">
                        <label for="duration">Duration (minutes)</label>
                        <input type="number" id="duration" name="duration" value="<?= htmlspecialchars($old['duration'] ?? $movie['duration'] ?? '') ?>">
                        <?php if (isset($errors['duration'])): ?>
                            <p class="movie-error"><?= $errors['duration'] ?></p>
                        <?php endif ?>
                    </div>
                </div>

                <div class="movie-field">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="2"><?= htmlspecialchars($old['description'] ?? $movie['description'] ?? '') ?></textarea>
                    <?php if (isset($errors['description'])): ?>
                        <p class="movie-error"><?= $errors['description'] ?></p>
                    <?php endif ?>
                </div>

                <div class="movie-field">
                    <label for="sinopsis">Sinopsis</label>
                    <textarea id="sinopsis" name="sinopsis" rows="4"><?= htmlspecialchars($old['sinopsis'] ?? $movie['sinopsis'] ?? '') ?></textarea>
                    <?php if (isset($errors['sinopsis'])): ?>
                        <p class="movie-error"><?= $errors['sinopsis'] ?></p>
                    <?php endif ?>
                </div>

                <div class="movie-field">
                    <label for="actors">Actors (pisahkan dengan koma)</label>
                    <input type="text" id="actors" name="actors" value="<?= htmlspecialchars($old['actors'] ?? implode(', ', $selectedActors)) ?>" placeholder="Amy Poehler, Phyllis Smith, Bill Hader">
                </div>

                <div class="movie-field">
                    <label>Categories</label>
                    <div class="movie-tags">
                        <?php foreach ($allCategories as $category): ?>
                            <label class="movie-tag">
                                <input type="checkbox" name="categories[]" value="<?= $category['id'] ?>"
                                    <?= in_array($category['name'], $selectedCategories) ? 'checked' : '' ?>>
                                <?= $category['name'] ?>
                            </label>
                        <?php endforeach ?>
                    </div>
                </div>

                <div class="movie-field">
                    <label>Genres</label>
                    <div class="movie-tags">
                        <?php foreach ($allGenres as $genre): ?>
                            <label class="movie-tag">
                                <input type="checkbox" name="genres[]" value="<?= $genre['id'] ?>"
                                    <?= in_array($genre['name'], $selectedGenres) ? 'checked' : '' ?>>
                                <?= $genre['name'] ?>
                            </label>
                        <?php endforeach ?>
                    </div>
                </div>

                <div class="movie-actions">
                    <button type="submit" name="update" class="btn-save">Update Movie</button>
                    <button type="submit" name="delete" formaction="/actions/movies/delete.php" class="btn-delete" onclick="return confirm('Yakin ingin menghapus movie ini?')">Delete Movie</button>
                    <a href="/pages/admin/index.php" class="btn-back">Back</a>
                </div>
            </form>
        </div>
    </main>
</body>
</html>