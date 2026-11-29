<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
require_once __DIR__ . "/../../../middleware/auth.php";
require_once __DIR__ . "/../../../repositories/movie-repositories.php";
require_once __DIR__ . "/../../../repositories/user-repositories.php";

requireAuth();

$banner_title = "Favorites";
$banner_paragraph = "Your saved movies in one place, ready whenever you want to watch.";
$bannerimgpath = "/assets/images/banner/banner-temp.png";
$content = "genre.php";
$search = $_GET["search"] ?? '';
$limit = 1000;
$movies = getMovieList($search, $limit);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Favorites</title>
    <?php if (checkSettingsByUserId() == "dark"): ?>
        <link rel="stylesheet" href="/styles/index.css">
    <?php else: ?>
        <link rel="stylesheet" href="/styles/light.css">
    <?php endif ?>
    <link rel="icon" href="/assets/images/logo/watchme.png" type="image/x-icon">
</head>
<body>
    <?php require_once __DIR__ . "/../../../components/public/navbar.php" ?>
    <?php require_once __DIR__ . "/../../../components/public/movie_banner.php" ?>
    <div id="search-main">
        <div id="search-box">
            <div id="search-search-page">
                <p>Search</p>
            </div>
            <form action="" method="GET" id="btn-search">
                <input type="text" name="search" value="<?= htmlspecialchars($search) ?>">
                <button type="submit">Search</button>
            </form>
        </div>
    </div>
    <main>
        <div class="movies-header">
            <h1>Favorites</h1>
        </div>
        <section class="movies_group">
            <?php if (empty($movies)): ?>
                <p>No favorite movies found.</p>
            <?php else: ?>
                <?php foreach ($movies as $movie): ?>
                    <?php include __DIR__ . "/../../../components/public/movie_cover.php"; ?>
                <?php endforeach ?>
            <?php endif ?>
        </section>
    </main>
    <?php require_once __DIR__ . "/../../../components/public/footer.php" ?>
</body>
</html>