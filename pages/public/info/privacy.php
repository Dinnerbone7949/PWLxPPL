<?php
require __DIR__ . "/../../../repositories/user-repositories.php";
$banner_title = "Privacy Policy";
$banner_paragraph = "We respect your privacy and protect your personal data, using it solely to personalize your streaming experience and never selling it to third parties.";
$bannerimgpath = "/assets/images/banner/banner-temp.png";
$content = "genre.php";
?>
<!DOCTYPE html>
<html>
<head>
    <title>Privacy Police</title>
    <?php if(checkSettingsByUserId() == "dark"): ?>
        <link rel="stylesheet" href="/styles/index.css">
    <?php else:?>
        <link rel="stylesheet" href="/styles/light.css">
    <?php endif ?>
    <link rel="icon" href="/assets/images/logo/watchme.png" type="image/x-icon">
    <style>
    :root {
        <?php if(checkSettingsByUserId() == "dark"): ?>
            --privacy-border: rgba(255, 255, 255, 0.75);
            --privacy-bg: rgba(255, 255, 255, 0.01);
            --privacy-title: #ffffff;
            --privacy-text: #e2e8f0;
        <?php else: ?>
            --privacy-border: rgba(15, 23, 42, 0.65);
            --privacy-bg: rgba(15, 23, 42, 0.02);
            --privacy-title: #0f172a;
            --privacy-text: #334155;
        <?php endif ?>
    }

    .privacy-container,
    .privacy-container * {
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    .privacy-container {
        width: 100%;
        max-width: 1120px;
        margin: 40px auto;
        padding: 0 24px;
        display: flex;
        justify-content: space-between;
        gap: 96px;
    }

    .privacy-col {
        flex: 1;
        display: flex;
        flex-direction: column;
        gap: 36px;
    }

    .privacy-card {
        border: 1px solid var(--privacy-border);
        border-radius: 14px;
        padding: 28px 32px;
        background-color: var(--privacy-bg);
    }

    .privacy-card h2 {
        font-size: 26px;
        font-weight: 700;
        line-height: 1.25;
        color: var(--privacy-title);
        margin: 0 0 14px 0;
    }

    .privacy-card p {
        font-size: 14.5px;
        font-weight: 400;
        line-height: 1.6;
        color: var(--privacy-text);
        margin: 0;
    }

    @media (max-width: 768px) {
        .privacy-container {
            flex-direction: column;
            gap: 24px;
        }

        .privacy-col {
            gap: 24px;
        }
    }
</style>
</head>
<body>
    <?php include_once __DIR__ . "/../../../components/public/navbar.php"; ?>
    <?php include_once __DIR__ . "/../../../components/public/movie_banner.php"; ?>
    <main>
        <section class="privacy-container">
            <div class="privacy-col">
                <div class="privacy-card">
                    <h2>Introduction</h2>
                    <p>Welcome to Movie Verse. Your privacy is important to us. This Privacy Policy explains how we collect, use, and protect your information when you use our website.</p>
                </div>

                <div class="privacy-card">
                    <h2>Information We Collect</h2>
                    <p>We may collect information such as your name, email address, account details, and movie preferences when you use our platform.</p>
                </div>

                <div class="privacy-card">
                    <h2>How We Use Your Information</h2>
                    <p>We use collected information to manage user accounts, personalize movie recommendations, organize playlists, and improve our website experience.</p>
                </div>

                <div class="privacy-card">
                    <h2>Cookies and Tracking</h2>
                    <p>Movie Verse may use cookies or similar technologies to remember user preferences, maintain website functionality, and understand how visitors interact with our platform.</p>
                </div>
            </div>

            <div class="privacy-col">
                <div class="privacy-card">
                    <h2>Data Protection</h2>
                    <p>We take reasonable measures to protect user information against unauthorized access, alteration, or disclosure.</p>
                </div>

                <div class="privacy-card">
                    <h2>Third-Party Services</h2>
                    <p>Our website may contain links to external websites or services. Their privacy practices are governed by their own policies, which we encourage users to review.</p>
                </div>

                <div class="privacy-card">
                    <h2>Your Privacy Rights</h2>
                    <p>Depending on applicable laws, you may have the right to access, correct, or request deletion of your personal information. You may also contact us with questions about how your information is handled.</p>
                </div>

                <div class="privacy-card">
                    <h2>Changes and Contact</h2>
                    <p>We may update this Privacy Policy as our website develops. Any changes will be published on this page. For privacy-related questions, please contact the Movie Verse team through the contact information provided on our website.</p>
                </div>
            </div>
        </section>
    </main>
    <?php include_once __DIR__ . "/../../../components/public/footer.php" ?>
</body>
</html>