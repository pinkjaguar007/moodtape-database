-- Moodtape : schema de la base de donnees

DROP DATABASE IF EXISTS moodtape;
CREATE DATABASE moodtape;
USE moodtape;

--  une playlist contient plusieurs morceaux
CREATE TABLE playlists (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  pseudo_createur VARCHAR(50) NOT NULL,
  mood VARCHAR(20) CHECK (mood IN ('study', 'gym', 'chill', 'road_trip', 'party')),
  est_publique BOOLEAN NOT NULL DEFAULT TRUE,
  date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- Table enfant : chaque morceau appartient a une seule playlist
CREATE TABLE morceaux (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titre VARCHAR(150) NOT NULL,
  artiste VARCHAR(100) NOT NULL,
  genre VARCHAR(50) NOT NULL,
  duree_secondes INT NOT NULL CHECK (duree_secondes > 0),
  annee_sortie YEAR,
  nb_ecoutes INT NOT NULL DEFAULT 0 CHECK (nb_ecoutes >= 0),  
  date_ajout DATE NOT NULL DEFAULT (CURRENT_DATE),
  playlist_id INT NOT NULL,
  FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE 
);