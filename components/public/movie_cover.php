<?php
$cover = ltrim($movie['cover_path'], './');
$isAdminPage = strpos($_SERVER['PHP_SELF'] ?? '', '/pages/admin/') !== false;
$movieUrl = $isAdminPage
    ? "/pages/admin/movies/moviepage.php?movie=" . $movie['movie_id']
    : "/pages/public/movies/moviepage.php?movie=" . $movie['movie_id'];
?>
<a class="movie pointer-button" href="<?= $movieUrl ?>">
    <img class="cover" src="/<?= $cover ?>">
    <div class="movie-bottom-text">
        <div class="movie-card-title">
            <span><?= $movie['title'] ?></span>
            <p><?= $movie['release_year'] ?></p>
        </div>
    </div>
</a>