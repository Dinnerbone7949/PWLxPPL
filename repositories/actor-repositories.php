<?php
require_once __DIR__ . "/../config/database.php";
function getActorsByid($id)
{
  global $pdo;
  $query = "select name, title from actors join movie_actors on actors.id = movie_actors.actor_id join movie_details on movie_actors.movie_id = movie_details.head_id where head_id = :id";
  $stmt = $pdo->prepare($query);
  $stmt->execute([
    'id' => $id,
  ]);
  $actors = $stmt->fetchAll();

  return $actors;
}
