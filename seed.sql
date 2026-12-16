SET NAMES utf8mb4;
USE moodtape;

-- les morceaux ont besoin de leur id
-- La playlist 5 reste vide, la playlist 6 est privee
INSERT INTO playlists (nom, pseudo_createur, mood, est_publique, date_creation) VALUES
  ('Focus de nuit', 'nadia_beats', 'study', TRUE, '2026-08-10'),
  ('Muscu Max', 'karim_mix', 'gym', TRUE, '2026-08-12'),
  ('Chill du dimanche', 'sara_vibes', 'chill', TRUE, '2026-09-05'),
  ('Route de Marrakech', 'omar_dj', 'road_trip', TRUE, '2026-10-02'),
  ('Soirée Casablanca', 'lina_music', 'party', TRUE, '2026-10-20'),
  ('Étude secrète', 'nadia_beats', 'study', FALSE, '2026-11-28');



-- playlist_id doit deja exister dans playlists
INSERT INTO morceaux (titre, artiste, genre, duree_secondes, annee_sortie, nb_ecoutes, date_ajout, playlist_id) VALUES
  ('Nuit sur la corniche', 'Nuit Blanche', 'Lo-fi', 187, 2022, 1520, '2026-08-12', 1),
  ('Encre et café', 'Lina Moon', 'Lo-fi', 203, 2023, 980, '2026-08-19', 1),
  ('Pages blanches', 'Nuit Blanche', 'Lo-fi', 165, 2021, 760, '2026-09-02', 1),
  ('Silence du matin', 'Kenza Echo', 'Lo-fi', 152, 2024, 430, '2026-09-15', 1),
  ('Pluie sur Rabat', 'Lina Moon', 'Pop', 214, 2020, 640, '2026-10-01', 1),
  ('Algorithme doux', 'DJ Atlas Wave', 'Électro', 236, 2025, 310, '2026-10-18', 1),
  ('Poids lourd', 'Yassir Flow', 'Rap', 198, 2023, 2310, '2026-08-14', 2),
  ('Dernière série', 'Yassir Flow', 'Rap', 221, 2022, 1875, '2026-08-30', 2),
  ('Fer et sueur', 'Yassir Flow', 'Rap', 245, 2019, 1210, '2026-09-21', 2),
  ('Turbo Atlas', 'DJ Atlas Wave', 'Électro', 262, 2024, 1690, '2026-10-09', 2),
  ('Sprint final', 'DJ Atlas Wave', 'Électro', 289, 2025, 905, '2026-11-03', 2),
  ('Thé à la menthe', 'Latifa Bennani', 'Chaâbi', 271, 2018, 520, '2026-09-08', 3),
  ('Terrasse au soleil', 'Sara Belhaj', 'Pop', 207, 2021, 1340, '2026-09-27', 3),
  ('Marée basse', 'Kenza Echo', 'Lo-fi', 178, 2023, 390, '2026-10-25', 3),
  ('Souvenirs Essaouira', 'Idriss Sahraoui', 'Gnaoua', 318, 2017, 275, '2026-11-12', 3),
  ('Cap sur le désert', 'Hamza El Fassi', 'Raï', 254, 2020, 1450, '2026-10-05', 4),
  ('Kilomètre zéro', 'Hamza El Fassi', 'Raï', 232, 2021, 1120, '2026-10-30', 4),
  ('Autoroute du soleil', 'Sara Belhaj', 'Pop', 195, 2022, 830, '2026-11-18', 4),
  ('Reviens cette nuit', 'Hamza El Fassi', 'Raï', 301, 2023, 1960, '2026-11-26', 4),
  ('Code et pénombre', 'DJ Atlas Wave', 'Électro', 247, 2026, 120, '2026-12-01', 6),
  ('Gnaoua du soir', 'Idriss Sahraoui', 'Gnaoua', 289, 2019, 340, '2026-12-06', 6),
  ('Chaâbi des ruelles', 'Latifa Bennani', 'Chaâbi', 226, 2020, 410, '2026-12-10', 6);
