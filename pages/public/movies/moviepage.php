<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
require_once __DIR__ . "/../../../repositories/movie-repositories.php";
require_once __DIR__ . "/../../../repositories/actor-repositories.php";
require __DIR__ . "/../../../repositories/user-repositories.php";
require_once __DIR__ . "/../../../repositories/category-repositories.php";
require_once __DIR__ . "/../../../repositories/genre-repositories.php";

$movieId = (int) ($_GET['movie'] ?? 0);
$userId  = (int) ($_SESSION['user']['id'] ?? 0);

$movie = getMovie($movieId);
$movie_title = $movie['title'];
$year = $movie['release_year'];
$categories = $movie['categories'];
$duration = floor($movie['duration'] / 60) . 'h ' . ($movie['duration'] % 60) . 'm';
$description = $movie['description'];
$synopsis = $movie['sinopsis'];
$movie_cover_path = $movie['cover_path'];
$content = "content.php";
$bannerimgpath = "../../../assets/images/banner/banner-temp.png";
$getActors = getActorsByid($movieId);
$getCategories = getCategoriesById($movieId);
$getGenres = getGenresById($movieId);
$actors = array_column($getActors, 'name');
$categories = array_column($getCategories, 'name');
$genres = array_column($getGenres, 'name');

$isFavorited = isMovieFavorited($movieId, $userId);
?>
<!DOCTYPE html>
<html>
<head>
    <title><?= $movie_title?></title>
    <?php if(checkSettingsByUserId() == "dark"): ?>
        <link rel="stylesheet" href="/styles/index.css">
    <?php else:?>
        <link rel="stylesheet" href="/styles/light.css">
    <?php endif ?>
    <link rel="icon" href="/assets/images/logo/watchme.png" type="image/x-icon">
    <style>
        :root {
            <?php if(checkSettingsByUserId() == "dark"): ?>
                --fav-bg: #111827;
                --fav-border: rgba(255, 255, 255, 0.12);
                --fav-text: #f8fafc;
                --fav-hover: #1e293b;
            <?php else: ?>
                --fav-bg: #f1f5f9;
                --fav-border: rgba(15, 23, 42, 0.15);
                --fav-text: #0f172a;
                --fav-hover: #e2e8f0;
            <?php endif ?>
        }

        #side-panel {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        #fav-btn {
            width: 100%;
            padding: 14px 20px;
            border-radius: 12px;
            border: 1px solid var(--fav-border);
            background-color: var(--fav-bg);
            color: var(--fav-text);
            font-family: 'Poppins', sans-serif;
            font-size: 15px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            cursor: pointer;
            transition: background-color 0.2s ease, border-color 0.2s ease, transform 0.1s ease;
        }

        #fav-btn:hover {
            background-color: var(--fav-hover);
        }

        #fav-btn:active {
            transform: scale(0.98);
        }

        #fav-btn svg {
            width: 20px;
            height: 20px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
            transition: fill 0.2s ease, stroke 0.2s ease;
        }

        #fav-btn.favorited {
            border-color: rgba(239, 68, 68, 0.5);
        }

        #fav-btn.favorited svg {
            fill: #ef4444;
            stroke: #ef4444;
        }
    </style>
</head>
<body>
    <?php include_once __DIR__ . "/../../../components/public/navbar.php"; ?>
    <?php include_once __DIR__ . "/../../../components/public/movie_banner.php"; ?>
    <main id="movie_main">
        <div id="main-panel">
            <?php include_once __DIR__ . "/../../../components/public/description.php"?>
            <?php include_once __DIR__ . "/../../../components/public/playmovie.php"?>
            <?php include_once __DIR__ . "/../../../components/public/synopsis.php"?>
        </div>
        <div id="side-panel">
            <button type="button" id="fav-btn" class="<?= $isFavorited ? 'favorited' : '' ?>" data-movie-id="<?= $movieId ?>">
                <svg viewBox="0 0 24 24" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                </svg>
                <span id="fav-text"><?= $isFavorited ? 'Favorited' : 'Add to Favorites' ?></span>
            </button>

            <div id="mini-panel">
                <div class="row gap desc">
                    <p>Actors: </p>
                    <div class="mini-desc">
                        <?php foreach ($actors as $actor) :?>
                            <p><?= $actor?></p>
                        <?php endforeach ?>
                    </div>
                </div>
                <div class="row gap desc">
                    <p>Category: </p>
                    <div class="mini-desc">
                        <?php foreach ($categories as $category) :?>
                            <p><?= $category?></p>
                        <?php endforeach ?>
                    </div>
                </div>
                <div class="row gap desc">
                    <p>Genres: </p>
                    <div class="mini-desc">
                        <?php foreach ($genres as $genre) :?>
                            <p><?= $genre?></p>
                        <?php endforeach ?>
                    </div>
                </div>
            </div>
        </div>
    </main>
    <?php include_once __DIR__ . "/../../../components/public/footer.php" ?>

    <script>
        const favBtn = document.getElementById('fav-btn');
        const favText = document.getElementById('fav-text');

        favBtn.addEventListener('click', async () => {
            const movieId = favBtn.dataset.movieId;
            const formData = new FormData();
            formData.append('movie_id', movieId);

            const res = await fetch('/actions/favorites/toggle.php', {
                method: 'POST',
                body: formData
            });
            const data = await res.json();

            if (data.status === 'unauthenticated') {
                window.location.href = data.redirect;
                return;
            }

            if (data.status === 'ok') {
                favBtn.classList.toggle('favorited', data.favorited);
                favText.textContent = data.favorited ? 'Favorited' : 'Add to Favorites';
            }
        });
    </script>
</body>
</html>