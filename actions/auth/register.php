<?php
session_start();
require_once __DIR__ . "/../../config/database.php";
require_once __DIR__ . "/../../validations/auth-validation.php";


if(isset($_POST['register']) && $_SERVER['REQUEST_METHOD'] == 'POST'){
    try{
        $pdo->beginTransaction();
        $request = getRegisterRequest($_POST);
        $errors = validateRegister($request);

        if(count($errors) > 0){
            $_SESSION['errors'] = $errors;
            unset($request['password'], $request['confirm_password']);
            $_SESSION['old'] = $request;
            header('location: ../../pages/auth/register.php');
            exit;
        }

        $query = "insert into users(name, email, password, date_of_birth, role) values (:name, :email, :password, :date_of_birth, :role)";
        $stmt = $pdo->prepare($query);
        $stmt->execute([
            'name' => $request['name'],
            'email' => $request['email'],
            'password' => password_hash($request['password'], PASSWORD_BCRYPT),
            'date_of_birth' => $request['date_of_birth'],
            'role' => 'member',
        ]);
        $userId = $pdo->lastInsertId();
        $query = "insert into settings(user_id) values (:user_id)";
        $stmt = $pdo->prepare($query);
        $stmt->execute([
            'user_id' => $userId,
        ]);
        $pdo->commit();
        $_SESSION['success'] = "Registrasi pengguna baru sudah berhasil";
        header('location: ../../pages/auth/login.php');
        exit;
    }
    catch(PDOException $e){
        $pdo->rollBack();
        throw $e;
    }
}