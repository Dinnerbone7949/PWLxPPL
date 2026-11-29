<?php
session_start();
require_once __DIR__ . "/../../config/database.php";
require_once __DIR__ . "/../../middleware/auth.php";
require_once __DIR__ . "/../../repositories/user-repositories.php";
if (isset($_POST['edit']) && $_SERVER['REQUEST_METHOD'] == 'POST') {
    try {
        $userId = $_SESSION['user']['id'];
        $currentUser = getUserByEmail($_SESSION['user']['email']);

        $name = trim($_POST['name'] ?? '');
        $dateOfBirth = $_POST['date_of_birth'] ?? '';
        $password = $_POST['password'] ?? '';

        $errors = [];

        if ($name === '') {
            $errors['name'] = "Nama wajib diisi";
        }

        if ($dateOfBirth === '') {
            $errors['date_of_birth'] = "Tanggal lahir wajib diisi";
        }

        if ($password === '') {
            $errors['password'] = "Kata sandi wajib diisi";
        } elseif (!$currentUser || !password_verify($password, $currentUser['password'])) {
            $errors['password'] = "Kata sandi salah";
        }

        if (count($errors) > 0) {
            $_SESSION['errors'] = $errors;
            header('location: ../../pages/public/account/');
            exit;
        }

        $pdo->beginTransaction();

        $query = "UPDATE users SET name = :name, date_of_birth = :date_of_birth WHERE id = :id";
        $stmt = $pdo->prepare($query);
        $stmt->execute([
            'name' => $name,
            'date_of_birth' => $dateOfBirth,
            'id' => $userId,
        ]);

        $pdo->commit();

        $_SESSION['user']['name'] = $name;
        $_SESSION['success'] = "Profil berhasil diperbarui";

        header('location: ../../pages/public/account/');
        exit;
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
}