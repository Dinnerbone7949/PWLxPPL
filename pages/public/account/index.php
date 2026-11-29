<?php 
require_once __DIR__. "/../../../middleware/auth.php";
require __DIR__ . "/../../../repositories/user-repositories.php";
$bannerimgpath = "/../../../assets/images/banner/banner-temp.png";
$content = "account.php";
$Watchme = "/assets/profile/profile.png";
requireAuth();
$user = getUserByEmail($_SESSION['user']['email']);
$errors = $_SESSION['errors'] ?? [];
$old = $_SESSION['old'] ?? [];
$success = $_SESSION['success'] ?? null;
unset($_SESSION['errors'], $_SESSION['old'], $_SESSION['success']);
?>
<html>
<head>
    <title>Profile</title>
    <?php if(checkSettingsByUserId() == "dark"): ?>
        <link rel="stylesheet" href="/styles/index.css">
    <?php else:?>
        <link rel="stylesheet" href="/styles/light.css">
    <?php endif ?>
    <link rel="icon" href="/assets/images/logo/watchme.png" type="image/x-icon">
</head>
<body>
    <?php include_once __DIR__ . "/../../../components/public/navbar.php"; ?>
    <?php include_once __DIR__ . "/../../../components/public/movie_banner.php"?>
    <main id="account-main">
    <?php if($success): ?>
        <p style="font-size: 30px; margin-bottom: 12px; color: lime;"><?= htmlspecialchars($success) ?></p>
    <?php endif ?>

    <form id="form-acc" action="/../../../actions/auth/edit.php" method="POST">
        <div class="input-groups">
            <div class="input-group">
                <label for="name">Name</label>
                <input type="text" value="<?= htmlspecialchars($old['name'] ?? $_SESSION['user']['name'] ?? '') ?>" id="name" name="name" placeholder="Name">
                <?php if(isset($errors["name"])): ?>
                    <p style="font-size: 15px; margin-top: 4px; color: red">
                        <?= $errors["name"] ?>
                    </p>
                <?php endif ?>
            </div>
            <div class="input-group">
                <label for="email">Email</label>
                <input type="text" value="<?= htmlspecialchars($_SESSION['user']['email'] ?? '') ?>" id="email" name="email" placeholder="Email" disabled>
            </div>
        </div>
        <div class="input-groups">
            <div class="input-group">
                <label for="date_of_birth">Date of Birth</label>
                <input type="date" value="<?= htmlspecialchars($old['date_of_birth'] ?? $user['date_of_birth'] ?? '') ?>" id="date_of_birth" name="date_of_birth">
                <?php if(isset($errors["date_of_birth"])): ?>
                    <p style="font-size: 15px; margin-top: 4px; color: red">
                        <?= $errors["date_of_birth"] ?>
                    </p>
                <?php endif ?>
            </div>
            <div class="input-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Put the correct password">
                <?php if(isset($errors["password"])): ?>
                    <p style="font-size: 15px; margin-top: 4px; color: red">
                        <?= $errors["password"] ?>
                    </p>
                <?php endif ?>
            </div>
        </div>
        <div id="form-acc-control">
            <button type="submit" name="edit" class="pointer-button" id="form-edit">Edit</button>
            <a id="log-out" onclick="return confirm('Are you sure?')" href="../../../../actions/auth/logout.php">Log out</a>
        </div>
    </form>
    </main>
    <?php include_once __DIR__ . "/../../../components/public/footer.php" ?>
</body>
</html>