<?php
require_once __DIR__ . "/../repositories/user-repositories.php";

function getRegisterRequest($request){
    return [
        'name' => trim(htmlspecialchars($request['name'] ?? '')),
        'email' => trim(htmlspecialchars($request['email'] ?? '')),
        'date_of_birth' => trim(htmlspecialchars($request['date_of_birth'] ?? '')),
        'password' => $request['password'] ?? '', 
        'confirm_password' => $request['confirm_password'] ?? '', 
    ];
}

function validateRegister($request){
    $errors = [];

    if($request['name'] == ''){
        $errors['name'] = "Nama lengkap wajib diisi";
    }
    elseif(mb_strlen($request['name']) > 150 ){
        $errors['name'] = "Nama lengkap tidak boleh melebihi dari 150 karakter";
    }

    if($request['email'] == ''){
        $errors['email'] = "Email wajib diisi";
    }
    elseif(mb_strlen($request['email']) > 150 ){
        $errors['email'] = "Email tidak boleh melebihi dari 150 karakter";
    }
    elseif(!filter_var($request['email'], FILTER_VALIDATE_EMAIL) ){
        $errors['email'] = "Email yang diberikan tidak valid";
    }
    elseif(isEmailTaken($request['email'])){
        $errors['email'] = "Email sudah didaftarkan sebelumnya";
    }

    if($request['date_of_birth'] == ''){
        $errors['date_of_birth'] = "Tanggal lahir wajib diisi";
    }
    elseif(strtotime($request['date_of_birth']) === false){
        $errors['date_of_birth'] = "Format tanggal lahir tidak valid";
    }
    elseif($request['date_of_birth'] > date('Y-m-d')){
        $errors['date_of_birth'] = "Tanggal lahir tidak boleh di masa depan";
    }

    if($request['password'] == ''){
        $errors['password'] = "Kata sandi wajib diisi";
    }
    elseif(mb_strlen($request['password']) < 8 ){
        $errors['password'] = "Kata sandi tidak boleh kurang dari 8 karakter";
    }

    if($request['confirm_password'] == ''){
        $errors['confirm_password'] = "Konfirmasi kata sandi wajib diisi";
    }
    elseif($request['password'] != $request['confirm_password']){
        $errors['confirm_password'] = "Kata sandi yang dimasukan tidak cocok";
    }

    return $errors;
}

function getLoginRequest($request) {
    return [
        'email' => $request['email'],
        'password' => $request['password'],
    ];
}

function validateLogin($request){
    $errors = [];
    if($request['email'] == ''){               
        $errors['email'] = "Email wajib diisi";
    }
    if($request['password'] == ''){
        $errors['password'] = "Kata sandi wajib diisi";
    }
    return $errors;
}