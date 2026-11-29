<?php
require_once __DIR__ . "/../../middleware/auth.php";
require_once __DIR__ . "/../../config/database.php";

sessionStart();
$url = $_GET['url'];
$curent_theme = $_GET['theme'];
if(isLoggedIn() == 1){
    try{
        global $pdo;
        $pdo->beginTransaction();
        if($curent_theme == "dark"){
            $query = "update settings set theme = 'light' WHERE user_id = :user_id";
        }
        if($curent_theme == "light"){
            $query = "update settings set theme = 'dark' WHERE user_id = :user_id";
        }
        $stmt = $pdo->prepare($query);
        $stmt->execute(['user_id' => $_SESSION['user']['id']]);
        $pdo->commit();
        header("Location: http://" . $url);
        exit;
    }
    catch(PDOException $e){
        $pdo->rollBack();  
        throw $e;          
    }                      
}
else{
    echo "<script>alert('Login first to change theme');</script>";
    header("Location: " . $url);
    exit;
}