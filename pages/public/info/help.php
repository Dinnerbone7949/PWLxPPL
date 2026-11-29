<?php
require __DIR__ . "/../../../repositories/user-repositories.php";
$banner_title = "Help Center";
$banner_paragraph = "Find quick answers, troubleshooting guides, and dedicated support to help you get the most out of your streaming experience.";
$bannerimgpath = "/assets/images/banner/banner-temp.png";
$content = "genre.php";
?>
<!DOCTYPE html>
<html>
<head>
    <title>Help</title>
    <?php if(checkSettingsByUserId() == "dark"): ?>
        <link rel="stylesheet" href="/styles/index.css">
    <?php else: ?>
        <link rel="stylesheet" href="/styles/light.css">
    <?php endif ?>
    <link rel="icon" href="/assets/images/logo/watchme.png" type="image/x-icon">
<style>
    :root {
        <?php if(checkSettingsByUserId() == "dark"): ?>
            --help-border: rgba(255, 255, 255, 0.75);
            --help-bg: rgba(255, 255, 255, 0.01);
            --help-title: #ffffff;
            --help-text: #e2e8f0;
        <?php else: ?>
            --help-border: rgba(15, 23, 42, 0.65);
            --help-bg: rgba(15, 23, 42, 0.02);
            --help-title: #0f172a;
            --help-text: #334155;
        <?php endif ?>
    }

    .help-container,
    .help-container * {
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    .help-container {
        width: 100%;
        max-width: 1020px;
        margin: 48px auto;
        padding: 0 24px;
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 52px;
    }

    .help-card {
        border: 1px solid var(--help-border);
        border-radius: 14px;
        padding: 44px 36px;
        background-color: var(--help-bg);
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        text-align: center;
    }

    .help-card h2 {
        font-size: 26px;
        font-weight: 700;
        line-height: 1.25;
        color: var(--help-title);
        margin: 0 0 16px 0;
    }

    .help-card p {
        font-size: 16px;
        font-weight: 400;
        line-height: 1.5;
        color: var(--help-text);
        max-width: 340px;
        margin: 0;
    }

    @media (max-width: 768px) {
        .help-container {
            grid-template-columns: 1fr;
            gap: 24px;
        }
    }
</style>
</head>
<body>
    <?php include_once __DIR__ . "/../../../components/public/navbar.php"; ?>
    <?php include_once __DIR__ . "/../../../components/public/movie_banner.php"; ?>
    <main>
    <section class="help-container">
        <div class="help-card">
            <h2>Account &amp; Login</h2>
            <p>Find help with creating an account, signing in, and managing your profile.</p>
        </div>

        <div class="help-card">
            <h2>Favorites Management</h2>
            <p>Get help Managing, adding, and organizing your Favorite movies</p>
        </div>

        <div class="help-card">
            <h2>Movies &amp; Genres</h2>
            <p>Learn how to explore movies, search for titles, and browse different genres.</p>
        </div>

        <div class="help-card">
            <h2>Technical Support</h2>
            <p>Find solutions for website errors, loading problems, and other technical issues.</p>
        </div>
    </section>
</main>
    <?php include_once __DIR__ . "/../../../components/public/footer.php" ?>
</body>
</html>