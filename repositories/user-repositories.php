<?php
require_once __DIR__ ."/../middleware/auth.php";
require_once __DIR__ . "/../config/database.php";
function isEmailTaken($email){
  global $pdo;
  $query = "select count(id) from users where email = :email";
  $stmt = $pdo->prepare($query);
  $stmt->execute(['email' => $email]);
  $isEmailTaken = $stmt->fetchColumn() > 0;
  
  return $isEmailTaken;
}

function getUserByEmail($email){
  global $pdo;
  $query = "select * from users where email = :email";
  $stmt = $pdo->prepare($query);
  $stmt->execute(['email' => $email]);
  $user = $stmt->fetch();
  return $user;
  }
  
function checkSettingsByUserId(){
  global $pdo;
  if(isLoggedIn() == 1){
    $query = "select theme from settings where user_id = :user_id";
    $stmt = $pdo->prepare($query);
    $stmt->execute(['user_id' => $_SESSION['user']['id']]);
    $theme = $stmt->fetch();
    return $theme['theme'];
  }
  else{
    return;
  }
}