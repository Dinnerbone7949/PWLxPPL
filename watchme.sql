-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 29, 2026 at 12:28 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `watchme`
--

-- --------------------------------------------------------

--
-- Table structure for table `actors`
--

CREATE TABLE `actors` (
  `id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `actors`
--

INSERT INTO `actors` (`id`, `name`) VALUES
(1, 'Aaron Eckhart'),
(2, 'Adèle Haenel'),
(3, 'Al Pacino'),
(4, 'Amy Adams'),
(5, 'Anne Hathaway'),
(6, 'Audrey Hepburn'),
(7, 'Austin Butler'),
(8, 'Ben Kingsley'),
(9, 'Bernard Hill'),
(10, 'Bill Irwin'),
(11, 'Bill Nighy'),
(12, 'Bill Paxton'),
(13, 'Billy Zane'),
(14, 'Bob Gunton'),
(15, 'Brenda Blethyn'),
(16, 'Brie Larson'),
(17, 'Carey Mulligan'),
(18, 'Caroline Goodall'),
(19, 'Charlize Theron'),
(20, 'Chloë Grace Moretz'),
(21, 'Chris Evans'),
(22, 'Chris Hemsworth'),
(23, 'Christian Bale'),
(24, 'Christopher Walken'),
(25, 'Cillian Murphy'),
(26, 'Clancy Brown'),
(27, 'Claude Rains'),
(28, 'Conrad Veidt'),
(29, 'Dave Bautista'),
(30, 'David Bowie'),
(31, 'Diane Keaton'),
(32, 'Domhnall Gleeson'),
(33, 'Don Cheadle'),
(34, 'Donald Sutherland'),
(35, 'E.G. Marshall'),
(36, 'Ed Begley'),
(37, 'Ed Harris'),
(38, 'Eddie Albert'),
(39, 'Ellen Burstyn'),
(40, 'Elliot Page'),
(41, 'Embeth Davidtz'),
(42, 'Emma Stone'),
(43, 'Ethan Hawke'),
(44, 'Florence Pugh'),
(45, 'Frances Fisher'),
(46, 'Gary Oldman'),
(47, 'Gary Sinise'),
(48, 'Gena Rowlands'),
(49, 'Geoffrey Arend'),
(50, 'Glen Powell'),
(51, 'Gregory Peck'),
(52, 'Greta Lee'),
(53, 'Heath Ledger'),
(54, 'Henry Fonda'),
(55, 'Hugh Jackman'),
(56, 'Humphrey Bogart'),
(57, 'Ingrid Bergman'),
(58, 'J.K. Simmons'),
(59, 'Jack Warden'),
(60, 'James Caan'),
(61, 'James Garner'),
(62, 'James Marsden'),
(63, 'James Whitmore'),
(64, 'Javier Bardem'),
(65, 'Jeff Goldblum'),
(66, 'Jennifer Connelly'),
(67, 'Jeremy Renner'),
(68, 'Jessica Chastain'),
(69, 'John Cazale'),
(70, 'John Legend'),
(71, 'John Magaro'),
(72, 'Jon Bernthal'),
(73, 'Jon Hamm'),
(74, 'Joseph Gordon-Levitt'),
(75, 'Josh Brolin'),
(76, 'Julie Delpy'),
(77, 'Karen Gillan'),
(78, 'Kate Winslet'),
(79, 'Kathy Bates'),
(80, 'Keira Knightley'),
(81, 'Ken Watanabe'),
(82, 'Laura Dern'),
(83, 'Lee J. Cobb'),
(84, 'Leonardo DiCaprio'),
(85, 'Liam Neeson'),
(86, 'Lupita Nyong\'o'),
(87, 'Luàna Bajrami'),
(88, 'Maggie Cheung'),
(89, 'Maggie Gyllenhaal'),
(90, 'Margot Robbie'),
(91, 'Marion Cotillard'),
(92, 'Mark Ruffalo'),
(93, 'Marlon Brando'),
(94, 'Martin Balsam'),
(95, 'Martin Sheen'),
(96, 'Matt Damon'),
(97, 'Matthew Macfadyen'),
(98, 'Matthew McConaughey'),
(99, 'Michael Caine'),
(100, 'Miles Teller'),
(101, 'Morgan Freeman'),
(102, 'Mykelti Williamson'),
(103, 'Noémie Merlant'),
(104, 'Paul Henreid'),
(105, 'Paul Rudd'),
(106, 'Rachel McAdams'),
(107, 'Ralph Fiennes'),
(108, 'Rebecca Ferguson'),
(109, 'Rebecca Hall'),
(110, 'Richard Attenborough'),
(111, 'Robert Downey Jr.'),
(112, 'Robert Duvall'),
(113, 'Robert Pattinson'),
(114, 'Robin Wright'),
(115, 'Rosamund Pike'),
(116, 'Ryan Gosling'),
(117, 'Sally Field'),
(118, 'Sam Neill'),
(119, 'Samuel L. Jackson'),
(120, 'Scarlett Johansson'),
(121, 'Teo Yoo'),
(122, 'Tim Robbins'),
(123, 'Timothée Chalamet'),
(124, 'Tom Cruise'),
(125, 'Tom Hanks'),
(126, 'Tom Hardy'),
(127, 'Tom Holland'),
(128, 'Tom Hollander'),
(129, 'Tony Leung Chiu-wai'),
(130, 'Val Kilmer'),
(131, 'Valeria Golino'),
(132, 'William Sadler'),
(133, 'Zendaya'),
(134, 'Zooey Deschanel'),
(135, 'Meryl Streep'),
(136, 'Emily Blunt'),
(137, 'Chris Pratt'),
(138, 'Jack Black'),
(139, 'Sandra Hüller'),
(140, 'Jaafar Jackson'),
(141, 'Colman Domingo'),
(142, 'Sadie Sink'),
(143, 'Tim Allen'),
(144, 'Keanu Reeves'),
(145, 'Brad Pitt'),
(146, 'Edward Norton'),
(147, 'Johnny Depp'),
(148, 'Orlando Bloom'),
(149, 'Daniel Radcliffe'),
(150, 'Emma Watson'),
(151, 'Rupert Grint'),
(152, 'Elijah Wood'),
(153, 'Ian McKellen'),
(154, 'Viggo Mortensen'),
(155, 'Sigourney Weaver'),
(156, 'Harrison Ford'),
(157, 'Arnold Schwarzenegger'),
(158, 'Bruce Willis'),
(159, 'Russell Crowe'),
(160, 'Joaquin Phoenix'),
(161, 'Anthony Hopkins'),
(162, 'Jodie Foster'),
(163, 'Jack Nicholson'),
(164, 'Uma Thurman'),
(165, 'John Travolta'),
(166, 'Song Kang-ho'),
(167, 'Michael J. Fox'),
(168, 'Christopher Lloyd'),
(169, 'Jamie Lee Curtis'),
(170, 'Toni Collette'),
(171, 'Daniel Kaluuya'),
(172, 'Michelle Yeoh'),
(173, 'Ke Huy Quan'),
(174, 'Jeff Bridges'),
(175, 'John Goodman'),
(176, 'Jim Carrey'),
(177, 'Jeff Daniels'),
(178, 'Will Ferrell'),
(179, 'Steve Carell'),
(180, 'Ben Stiller'),
(181, 'Simon Pegg'),
(182, 'Nick Frost'),
(183, 'Bill Murray'),
(184, 'Andie MacDowell'),
(185, 'Jonah Hill'),
(186, 'Michael Cera'),
(187, 'Bradley Cooper'),
(188, 'Zach Galifianakis'),
(189, 'Lindsay Lohan'),
(190, 'Julie Andrews'),
(191, 'Macaulay Culkin'),
(192, 'Ben Affleck'),
(194, 'Pierre Coffin');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'General'),
(2, 'PG'),
(3, 'PG-13'),
(4, 'Fiction'),
(5, 'Non-fiction'),
(6, 'R');

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `movie_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

CREATE TABLE `genres` (
  `id` int NOT NULL,
  `name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`id`, `name`) VALUES
(1, 'Animation'),
(2, 'Action'),
(3, 'Comedy'),
(4, 'Drama'),
(5, 'Romance'),
(6, 'Horror'),
(7, 'Family'),
(8, 'Fantasy');

-- --------------------------------------------------------

--
-- Table structure for table `movies_head`
--

CREATE TABLE `movies_head` (
  `movie_id` int NOT NULL,
  `release_year` year DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `cover_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movies_head`
--

INSERT INTO `movies_head` (`movie_id`, `release_year`, `duration`, `cover_path`) VALUES
(1, '2026', 173, 'assets/images/movie-cover/The_Odyssey.png'),
(19, '1997', 194, 'assets/images/movie-cover/titanic.png'),
(20, '2016', 128, 'assets/images/movie-cover/land.png'),
(21, '1995', 101, 'assets/images/movie-cover/sunrise.png'),
(22, '2004', 123, 'assets/images/movie-cover/notebook.png'),
(23, '2005', 129, 'assets/images/movie-cover/pride.png'),
(24, '2009', 95, 'assets/images/movie-cover/summer.png'),
(25, '2013', 123, 'assets/images/movie-cover/abouttime.png'),
(26, '2000', 98, 'assets/images/movie-cover/mood.png'),
(27, '1942', 102, 'assets/images/movie-cover/casablanca.png'),
(28, '2019', 122, 'assets/images/movie-cover/lady.png'),
(29, '2023', 106, 'assets/images/movie-cover/past.png'),
(30, '2008', 152, 'assets/images/movie-cover/darkknight.png'),
(31, '2022', 130, 'assets/images/movie-cover/topgun.png'),
(32, '1994', 142, 'assets/images/movie-cover/shawshank.png'),
(33, '1972', 175, 'assets/images/movie-cover/godfather.png'),
(34, '1993', 195, 'assets/images/movie-cover/schindler.png'),
(35, '1957', 96, 'assets/images/movie-cover/angrymen.png'),
(36, '2007', 113, 'assets/images/movie-cover/superbad.png'),
(37, '2009', 100, 'assets/images/movie-cover/the_hangover.png'),
(38, '1993', 101, 'assets/images/movie-cover/groundhog_day.png'),
(39, '2007', 121, 'assets/images/movie-cover/hot_fuzz.png'),
(40, '2004', 97, 'assets/images/movie-cover/mean_girls.png'),
(41, '1975', 91, 'assets/images/movie-cover/monty_python_and_the_holy_grail.png'),
(42, '2004', 99, 'assets/images/movie-cover/shaun_of_the_dead.png'),
(43, '2004', 95, 'assets/images/movie-cover/anchorman.png'),
(44, '1994', 107, 'assets/images/movie-cover/dumb_and_dumber.png'),
(45, '2008', 107, 'assets/images/movie-cover/tropic_thunder.png'),
(46, '2022', 139, 'assets/images/movie-cover/everything_everywhere_all_at_once.png'),
(47, '1998', 117, 'assets/images/movie-cover/the_big_lebowski.png'),
(48, '1994', 142, 'assets/images/movie-cover/forrest_gump.png'),
(49, '1999', 139, 'assets/images/movie-cover/fight_club.png'),
(50, '2003', 201, 'assets/images/movie-cover/the_return_of_the_king.png'),
(51, '2001', 178, 'assets/images/movie-cover/the_fellowship_of_the_ring.png'),
(52, '2004', 142, 'assets/images/movie-cover/harry_potter_and_the_prisoner_of_azkaban.png'),
(53, '2006', 118, 'assets/images/movie-cover/pans_labyrinth.png'),
(54, '2009', 162, 'assets/images/movie-cover/avatar.png'),
(55, '1987', 98, 'assets/images/movie-cover/the_princess_bride.png'),
(56, '2003', 143, 'assets/images/movie-cover/pirates_of_the_caribbean_black_pearl.png'),
(57, '2007', 127, 'assets/images/movie-cover/stardust.png'),
(58, '2003', 125, 'assets/images/movie-cover/big_fish.png'),
(59, '2017', 123, 'assets/images/movie-cover/the_shape_of_water.png'),
(60, '2005', 143, 'assets/images/movie-cover/chronicles_of_narnia.png'),
(61, '2016', 115, 'assets/images/movie-cover/doctor_strange.png'),
(62, '1982', 115, 'assets/images/movie-cover/et_the_extra_terrestrial.png'),
(63, '2017', 103, 'assets/images/movie-cover/paddington_2.png'),
(64, '1990', 103, 'assets/images/movie-cover/home_alone.png'),
(65, '2001', 152, 'assets/images/movie-cover/harry_potter_and_the_sorcerers_stone.png'),
(66, '1965', 172, 'assets/images/movie-cover/the_sound_of_music.png'),
(67, '2005', 115, 'assets/images/movie-cover/charlie_and_the_chocolate_factory.png'),
(68, '2006', 108, 'assets/images/movie-cover/night_at_the_museum.png'),
(69, '1964', 139, 'assets/images/movie-cover/mary_poppins.png'),
(70, '2010', 140, 'assets/images/movie-cover/the_karate_kid.png'),
(71, '1998', 128, 'assets/images/movie-cover/the_parent_trap.png'),
(72, '2011', 126, 'assets/images/movie-cover/hugo.png'),
(73, '1939', 102, 'assets/images/movie-cover/the_wizard_of_oz.png'),
(74, '1999', 136, 'assets/images/movie-cover/the_matrix.png'),
(75, '2011', 101, 'assets/images/movie-cover/the_raid_redemption.png'),
(76, '2000', 155, 'assets/images/movie-cover/gladiator.png'),
(77, '1988', 132, 'assets/images/movie-cover/die_hard.png'),
(78, '2014', 101, 'assets/images/movie-cover/john_wick.png'),
(79, '1991', 137, 'assets/images/movie-cover/terminator_2.png'),
(80, '2018', 147, 'assets/images/movie-cover/mission_impossible_fallout.png'),
(81, '2015', 120, 'assets/images/movie-cover/mad_max_fury_road.png'),
(82, '1981', 115, 'assets/images/movie-cover/raiders_of_the_lost_ark.png'),
(83, '2001', 125, 'assets/images/movie-cover/spirited_away.png'),
(84, '2018', 117, 'assets/images/movie-cover/spider_man_into_the_spider_verse.png'),
(85, '1994', 88, 'assets/images/movie-cover/the_lion_king.png'),
(86, '1995', 81, 'assets/images/movie-cover/toy_story.png'),
(87, '2008', 98, 'assets/images/movie-cover/wall_e.png'),
(88, '2017', 105, 'assets/images/movie-cover/coco.png'),
(89, '2015', 95, 'assets/images/covers/movie_89_1795951469.png'),
(90, '2016', 106, 'assets/images/movie-cover/your_name.png'),
(91, '1997', 134, 'assets/images/movie-cover/princess_mononoke.png'),
(92, '2023', 140, 'assets/images/movie-cover/spider_man_across_the_spider_verse.png'),
(93, '2009', 96, 'assets/images/movie-cover/up.png'),
(94, '2003', 100, 'assets/images/movie-cover/finding_nemo.png'),
(95, '1973', 122, 'assets/images/movie-cover/the_exorcist.png'),
(96, '1980', 146, 'assets/images/movie-cover/the_shining.png'),
(97, '1960', 109, 'assets/images/movie-cover/psycho.png'),
(98, '1979', 117, 'assets/images/movie-cover/alien.png'),
(99, '2017', 104, 'assets/images/movie-cover/get_out.png'),
(100, '2018', 127, 'assets/images/movie-cover/hereditary.png'),
(101, '2013', 112, 'assets/images/movie-cover/the_conjuring.png'),
(102, '1984', 91, 'assets/images/movie-cover/a_nightmare_on_elm_street.png'),
(103, '1978', 91, 'assets/images/movie-cover/halloween.png'),
(104, '1991', 118, 'assets/images/movie-cover/the_silence_of_the_lambs.png'),
(105, '1982', 109, 'assets/images/movie-cover/the_thing.png'),
(106, '2018', 90, 'assets/images/movie-cover/a_quiet_place.png'),
(107, '2010', 148, 'assets/images/movie-cover/inception.png'),
(108, '2014', 169, 'assets/images/movie-cover/interstellar.png'),
(109, '1993', 127, 'assets/images/movie-cover/jurassic_park.png'),
(110, '2019', 181, 'assets/images/movie-cover/avengers_endgame.png'),
(111, '2006', 130, 'assets/images/movie-cover/the_prestige.png'),
(112, '2024', 166, 'assets/images/movie-cover/dune_part_two.png'),
(113, '2007', 111, 'assets/images/movie-cover/ratatouille.png'),
(114, '2019', 132, 'assets/images/movie-cover/parasite.png'),
(115, '1994', 154, 'assets/images/movie-cover/pulp_fiction.png'),
(116, '2018', 100, 'assets/images/movie-cover/free_solo.png'),
(117, '2020', 85, 'assets/images/movie-cover/my_octopus_teacher.png'),
(118, '2016', 100, 'assets/images/movie-cover/13th.png'),
(119, '2018', 94, 'assets/images/movie-cover/wont_you_be_my_neighbor.png'),
(120, '2012', 117, 'assets/images/movie-cover/the_act_of_killing.png'),
(121, '2008', 94, 'assets/images/movie-cover/man_on_wire.png'),
(122, '2010', 106, 'assets/images/movie-cover/senna.png'),
(123, '1994', 170, 'assets/images/movie-cover/hoop_dreams.png'),
(124, '2012', 86, 'assets/images/movie-cover/searching_for_sugar_man.png'),
(125, '2019', 93, 'assets/images/movie-cover/apollo_11.png'),
(126, '2023', 94, 'assets/images/movie-cover/20_days_in_mariupol.png'),
(127, '2021', 118, 'assets/images/movie-cover/summer_of_soul.png'),
(128, '2004', 115, 'assets/images/movie-cover/the_incredibles.png'),
(129, '2016', 108, 'assets/images/movie-cover/zootopia.png'),
(130, '1985', 116, 'assets/images/movie-cover/back_to_the_future.png'),
(131, '1999', 107, 'assets/images/movie-cover/the_sixth_sense.png'),
(132, '2026', 138, 'assets/images/movie-cover/spiderman_brand_new_day.png'),
(134, '2026', 102, 'assets/images/movie-cover/toy_story_5.png'),
(135, '2026', 98, 'assets/images/movie-cover/super_mario_galaxy.png'),
(136, '2026', 144, 'assets/images/movie-cover/project_hail_mary.png'),
(137, '2026', 118, 'assets/images/movie-cover/devil_wears_prada_2.png'),
(138, '2026', 150, 'assets/images/movie-cover/michael_2026.png'),
(139, '2026', 92, 'assets/images/movie-cover/minions_and_monsters.png');

-- --------------------------------------------------------

--
-- Table structure for table `movie_actors`
--

CREATE TABLE `movie_actors` (
  `id` int NOT NULL,
  `movie_id` int NOT NULL,
  `actor_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movie_actors`
--

INSERT INTO `movie_actors` (`id`, `movie_id`, `actor_id`) VALUES
(1, 1, 96),
(2, 1, 127),
(3, 1, 5),
(4, 1, 133),
(5, 1, 113),
(6, 1, 19),
(7, 1, 86),
(8, 1, 72),
(9, 19, 84),
(10, 19, 78),
(11, 19, 13),
(12, 19, 79),
(13, 19, 45),
(14, 19, 9),
(15, 19, 12),
(16, 20, 116),
(17, 20, 42),
(18, 20, 70),
(19, 20, 58),
(20, 21, 43),
(21, 21, 76),
(22, 22, 116),
(23, 22, 106),
(24, 22, 61),
(25, 22, 48),
(26, 22, 62),
(27, 23, 80),
(28, 23, 97),
(29, 23, 15),
(30, 23, 34),
(31, 23, 115),
(32, 23, 17),
(33, 23, 128),
(34, 24, 74),
(35, 24, 134),
(36, 24, 49),
(37, 24, 20),
(38, 25, 32),
(39, 25, 106),
(40, 25, 11),
(41, 25, 90),
(42, 25, 128),
(43, 26, 129),
(44, 26, 88),
(45, 27, 56),
(46, 27, 57),
(47, 27, 104),
(48, 27, 27),
(49, 27, 28),
(50, 28, 103),
(51, 28, 2),
(52, 28, 87),
(53, 28, 131),
(54, 29, 52),
(55, 29, 121),
(56, 29, 71),
(57, 30, 23),
(58, 30, 53),
(59, 30, 1),
(60, 30, 99),
(61, 30, 89),
(62, 30, 46),
(63, 30, 101),
(64, 30, 25),
(65, 31, 124),
(66, 31, 100),
(67, 31, 66),
(68, 31, 73),
(69, 31, 50),
(70, 31, 37),
(71, 31, 130),
(72, 32, 122),
(73, 32, 101),
(74, 32, 14),
(75, 32, 132),
(76, 32, 26),
(77, 32, 63),
(78, 33, 93),
(79, 33, 3),
(80, 33, 60),
(81, 33, 112),
(82, 33, 31),
(83, 33, 69),
(84, 34, 85),
(85, 34, 8),
(86, 34, 107),
(87, 34, 18),
(88, 34, 41),
(89, 35, 54),
(90, 35, 83),
(91, 35, 94),
(92, 35, 35),
(93, 35, 59),
(94, 35, 36),
(95, 36, 185),
(96, 36, 186),
(97, 36, 42),
(98, 37, 187),
(99, 37, 188),
(100, 38, 183),
(101, 38, 184),
(102, 39, 181),
(103, 39, 182),
(104, 39, 11),
(105, 40, 189),
(106, 40, 106),
(107, 42, 181),
(108, 42, 182),
(109, 42, 11),
(110, 43, 178),
(111, 43, 179),
(112, 43, 105),
(113, 44, 176),
(114, 44, 177),
(115, 45, 180),
(116, 45, 138),
(117, 45, 111),
(118, 45, 124),
(119, 45, 98),
(120, 46, 172),
(121, 46, 173),
(122, 47, 174),
(123, 47, 175),
(124, 48, 125),
(125, 48, 114),
(126, 48, 47),
(127, 48, 102),
(128, 48, 117),
(129, 49, 145),
(130, 49, 146),
(131, 50, 152),
(132, 50, 153),
(133, 50, 154),
(134, 50, 9),
(135, 51, 152),
(136, 51, 153),
(137, 51, 154),
(138, 52, 149),
(139, 52, 150),
(140, 52, 151),
(141, 52, 46),
(142, 54, 155),
(143, 55, 114),
(144, 56, 147),
(145, 56, 148),
(146, 56, 80),
(147, 58, 91),
(148, 60, 85),
(149, 61, 106),
(150, 64, 191),
(151, 65, 149),
(152, 65, 150),
(153, 65, 151),
(154, 66, 190),
(155, 67, 147),
(156, 68, 180),
(157, 69, 190),
(158, 71, 189),
(159, 72, 8),
(160, 72, 20),
(161, 74, 144),
(162, 76, 159),
(163, 76, 160),
(164, 77, 158),
(165, 78, 144),
(166, 79, 157),
(167, 80, 124),
(168, 80, 108),
(169, 81, 126),
(170, 81, 19),
(171, 82, 156),
(172, 86, 125),
(173, 86, 143),
(174, 95, 39),
(175, 96, 163),
(176, 98, 155),
(177, 99, 171),
(178, 100, 170),
(179, 103, 169),
(180, 104, 162),
(181, 104, 161),
(182, 106, 136),
(183, 107, 84),
(184, 107, 74),
(185, 107, 40),
(186, 107, 126),
(187, 107, 81),
(188, 107, 25),
(189, 107, 91),
(190, 107, 99),
(191, 108, 98),
(192, 108, 5),
(193, 108, 68),
(194, 108, 10),
(195, 108, 39),
(196, 108, 99),
(197, 108, 96),
(198, 108, 123),
(199, 109, 118),
(200, 109, 82),
(201, 109, 65),
(202, 109, 110),
(203, 109, 119),
(204, 110, 111),
(205, 110, 21),
(206, 110, 92),
(207, 110, 22),
(208, 110, 120),
(209, 110, 67),
(210, 110, 33),
(211, 110, 105),
(212, 110, 16),
(213, 110, 77),
(214, 110, 75),
(215, 110, 127),
(216, 110, 29),
(217, 111, 55),
(218, 111, 23),
(219, 111, 99),
(220, 111, 120),
(221, 111, 109),
(222, 111, 30),
(223, 112, 123),
(224, 112, 133),
(225, 112, 108),
(226, 112, 75),
(227, 112, 7),
(228, 112, 44),
(229, 112, 29),
(230, 112, 24),
(231, 112, 64),
(232, 114, 166),
(233, 115, 165),
(234, 115, 119),
(235, 115, 164),
(236, 115, 158),
(237, 130, 167),
(238, 130, 168),
(239, 131, 158),
(240, 131, 170),
(241, 132, 127),
(242, 132, 133),
(243, 132, 142),
(244, 132, 92),
(245, 132, 72),
(246, 134, 125),
(247, 134, 143),
(248, 134, 144),
(249, 135, 137),
(250, 135, 138),
(251, 135, 16),
(252, 136, 116),
(253, 136, 139),
(254, 137, 135),
(255, 137, 5),
(256, 137, 136),
(257, 138, 140),
(258, 138, 141),
(259, 138, 100),
(260, 139, 179),
(261, 139, 194);

-- --------------------------------------------------------

--
-- Table structure for table `movie_categories`
--

CREATE TABLE `movie_categories` (
  `movie_categories_id` int NOT NULL,
  `movie_id` int NOT NULL,
  `category_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movie_categories`
--

INSERT INTO `movie_categories` (`movie_categories_id`, `movie_id`, `category_id`) VALUES
(1, 118, 5),
(2, 126, 5),
(3, 102, 4),
(4, 106, 3),
(5, 106, 4),
(6, 25, 4),
(7, 98, 4),
(8, 43, 3),
(9, 43, 4),
(10, 35, 1),
(11, 35, 4),
(12, 125, 1),
(13, 125, 5),
(14, 54, 3),
(15, 54, 4),
(16, 110, 3),
(17, 110, 4),
(18, 130, 2),
(19, 130, 4),
(20, 58, 3),
(21, 58, 4),
(22, 27, 2),
(23, 27, 4),
(24, 67, 2),
(25, 67, 4),
(26, 60, 2),
(27, 60, 4),
(28, 88, 2),
(29, 88, 4),
(30, 30, 3),
(31, 30, 4),
(32, 77, 4),
(33, 61, 3),
(34, 61, 4),
(35, 44, 3),
(36, 44, 4),
(37, 112, 3),
(38, 112, 4),
(39, 62, 2),
(40, 62, 4),
(41, 46, 4),
(42, 49, 4),
(43, 94, 1),
(44, 94, 4),
(45, 48, 3),
(46, 48, 4),
(47, 116, 3),
(48, 116, 5),
(49, 99, 4),
(50, 76, 4),
(51, 33, 4),
(52, 38, 2),
(53, 38, 4),
(54, 103, 4),
(55, 52, 2),
(56, 52, 4),
(57, 65, 2),
(58, 65, 4),
(59, 100, 4),
(60, 64, 2),
(61, 64, 4),
(62, 123, 3),
(63, 123, 5),
(64, 39, 4),
(65, 72, 2),
(66, 72, 4),
(67, 107, 3),
(68, 107, 4),
(71, 108, 3),
(72, 108, 4),
(73, 78, 4),
(74, 109, 3),
(75, 109, 4),
(76, 28, 4),
(77, 20, 3),
(78, 20, 4),
(79, 81, 4),
(80, 121, 3),
(81, 121, 5),
(82, 69, 1),
(83, 69, 4),
(84, 40, 3),
(85, 40, 4),
(86, 80, 3),
(87, 80, 4),
(88, 41, 2),
(89, 41, 4),
(90, 26, 2),
(91, 26, 4),
(92, 117, 1),
(93, 117, 5),
(94, 68, 2),
(95, 68, 4),
(96, 22, 3),
(97, 22, 4),
(98, 63, 2),
(99, 63, 4),
(100, 53, 4),
(101, 114, 4),
(102, 29, 3),
(103, 29, 4),
(104, 56, 3),
(105, 56, 4),
(106, 23, 2),
(107, 23, 4),
(108, 91, 3),
(109, 91, 4),
(110, 97, 4),
(111, 115, 4),
(112, 82, 2),
(113, 82, 4),
(114, 113, 1),
(115, 113, 4),
(116, 34, 4),
(117, 124, 3),
(118, 124, 5),
(119, 122, 3),
(120, 122, 5),
(121, 42, 4),
(122, 32, 4),
(123, 92, 2),
(124, 92, 4),
(125, 84, 2),
(126, 84, 4),
(127, 83, 2),
(128, 83, 4),
(129, 57, 3),
(130, 57, 4),
(131, 127, 3),
(132, 127, 5),
(133, 24, 3),
(134, 24, 4),
(135, 21, 4),
(136, 36, 4),
(137, 79, 4),
(138, 120, 5),
(139, 47, 4),
(140, 101, 4),
(141, 95, 4),
(142, 51, 3),
(143, 51, 4),
(144, 37, 4),
(145, 128, 2),
(146, 128, 4),
(147, 70, 2),
(148, 70, 4),
(149, 85, 1),
(150, 85, 4),
(151, 74, 4),
(152, 1, 3),
(153, 1, 4),
(154, 71, 2),
(155, 71, 4),
(156, 111, 3),
(157, 111, 4),
(158, 55, 2),
(159, 55, 4),
(160, 75, 4),
(161, 50, 3),
(162, 50, 4),
(163, 59, 4),
(164, 96, 4),
(165, 104, 4),
(166, 131, 3),
(167, 131, 4),
(168, 66, 1),
(169, 66, 4),
(170, 105, 4),
(171, 73, 1),
(172, 73, 4),
(173, 19, 3),
(174, 19, 4),
(175, 31, 3),
(176, 31, 4),
(177, 86, 1),
(178, 86, 4),
(179, 45, 4),
(180, 93, 2),
(181, 93, 4),
(182, 87, 1),
(183, 87, 4),
(184, 119, 3),
(185, 119, 5),
(186, 90, 2),
(187, 90, 4),
(188, 129, 2),
(189, 129, 4),
(190, 102, 6),
(191, 98, 6),
(192, 49, 6),
(193, 33, 6),
(194, 103, 6),
(195, 100, 6),
(196, 78, 6),
(197, 81, 6),
(198, 97, 6),
(199, 115, 6),
(200, 34, 6),
(201, 42, 6),
(202, 32, 6),
(203, 101, 6),
(204, 95, 6),
(205, 74, 6),
(206, 75, 6),
(207, 59, 6),
(208, 96, 6),
(209, 104, 6),
(210, 105, 6),
(211, 45, 6),
(212, 76, 6),
(213, 77, 6),
(214, 79, 6),
(215, 99, 6),
(216, 47, 6),
(217, 37, 6),
(218, 36, 6),
(219, 132, 3),
(220, 132, 4),
(223, 134, 1),
(224, 134, 4),
(225, 135, 2),
(226, 135, 4),
(227, 136, 3),
(228, 136, 4),
(229, 137, 3),
(230, 137, 4),
(231, 138, 3),
(232, 138, 5),
(233, 139, 2),
(234, 139, 4),
(242, 89, 2),
(243, 89, 4);

-- --------------------------------------------------------

--
-- Table structure for table `movie_details`
--

CREATE TABLE `movie_details` (
  `head_id` int NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `description` text,
  `sinopsis` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movie_details`
--

INSERT INTO `movie_details` (`head_id`, `title`, `description`, `sinopsis`) VALUES
(1, 'The Odyssey ', 'Odysseus, king of Ithaca, embarks on a perilous journey to return home after the Trojan War. Crossing the Mediterranean Sea with his fellow soldiers, they soon find themselves battling not only the elements, but an array of deadly obstacles and mythical creatures along the way.', 'This film tells the story of the long and perilous journey of Odysseus (Matt Damon), King of Ithaca, as he attempts to return to his homeland following the end of the Trojan War. What should have been a short journey turned into a 10-year odyssey fraught with obstacles due to the wrath of Poseidon, the god of the sea.'),
(19, 'Titanic', 'Kisah cinta epik antara bangsawan muda dan seniman miskin di atas pelayaran perdana kapal megah RMS Titanic yang berakhir tragis setelah menabrak gunung es.', 'Rose DeWitt Bukater, seorang gadis bangsawan yang tertekan oleh perjodohan keluarganya, bertemu dengan Jack Dawson, seniman miskin berjiwa bebas, di atas pelayaran perdana kapal mewah RMS Titanic pada tahun 1912. Meskipun dipisahkan oleh perbedaan kelas sosial yang tajam dan tentangan tunangan Rose yang posesif, keduanya jatuh cinta secara mendalam. Kebahagiaan mereka berubah menjadi perjuangan hidup dan mati ketika kapal tersebut menabrak gunung es di tengah Samudra Atlantik.'),
(20, 'La La Land', 'Perjalanan romansa sekaligus ambisi antara seorang pianis jazz idealis dan aktris yang tengah merintis karier di kota Los Angeles.', 'Di tengah hiruk-pikuk kota Los Angeles, Sebastian, seorang pianis jazz idealis yang berjuang mempertahankan musik tradisional, bertemu dengan Mia, seorang aktris muda yang terus mengalami penolakan audisi. Keduanya saling mendukung untuk mengejar impian masing-masing hingga perlahan tumbuh benih cinta di antara mereka. Namun, seiring kesuksesan karier mulai menghampiri, hubungan mereka diuji oleh jarak, jadwal yang padat, dan kompromi berat antara cinta atau ambisi.'),
(21, 'Before Sunrise', 'Dua orang asing bertemu secara kebetulan di kereta Eropa dan menghabiskan satu malam penuh menyusuri kota Wina sambil berbincang tentang cinta dan kehidupan.', 'Jesse, seorang pemuda Amerika yang sedang berkeliling Eropa, secara tidak sengaja bertemu dengan Céline, mahasiswi asal Prancis, di dalam kereta menuju Wina. Merasakan kecocokan instan, Jesse mengajak Céline turun bersamanya untuk menghabiskan waktu bersama sebelum penerbangan pulangnya keesokan pagi. Sepanjang malam menyusuri jalanan kota Wina, keduanya terlibat dalam percakapan intim tentang cinta, kematian, dan makna hidup.'),
(22, 'The Notebook', 'Kisah cinta penuh gairah pada era 1940-an antara seorang pemuda pekerja keras dan putri keluarga kaya yang terhalang perbedaan status sosial serta perang.', 'Di sebuah panti jompo modern, seorang pria tua membacakan kisah cinta dari buku catatan usang kepada seorang wanita penderita demensia. Cerita tersebut mengisahkan Noah Calhoun, pemuda pekerja pabrik kayu yang miskin, dan Allie Hamilton, putri keluarga kaya yang jatuh cinta pada musim panas tahun 1940. Hubungan mereka dipisahkan secara paksa oleh orang tua Allie dan pecahnya Perang Dunia II, sebelum takdir kembali mempertemukan mereka bertahun-tahun kemudian.'),
(23, 'Pride & Prejudice', 'Dinamika hubungan penuh gengsi dan kesalahpahaman antara Elizabeth Bennet yang cerdas dan Tuan Darcy yang angkuh di Inggris abad ke-19.', 'Berlatar di pedesaan Inggris pada akhir abad ke-18, keluarga Bennet menghadapi tekanan untuk menikahkan kelima putri mereka demi menjamin masa depan finansial. Putri kedua mereka, Elizabeth Bennet yang cerdas dan berpendirian teguh, langsung berselisih paham dengan Tuan Darcy, seorang bangsawan kaya raya yang tampak dingin dan angkuh. Melalui serangkaian kesalahpahaman, skandal keluarga, dan pengungkapan kebenaran, keduanya perlahan menyadari bahwa prasangka awal mereka keliru.'),
(24, '500 Days of Summer', 'Kilas balik tidak berurutan selama 500 hari mengenai jatuh bangunnya seorang pria romantis yang jatuh cinta pada wanita yang tidak percaya pada komitmen.', 'Tom Hansen, seorang penulis kartu ucapan yang sangat percaya pada konsep cinta sejati, langsung jatuh hati pada rekan kerja barunya yang unik bernama Summer Finn. Meskipun keduanya menjalin kedekatan yang tampak seperti pasangan kekasih, Summer sejak awal menegaskan bahwa ia tidak menginginkan hubungan serius. Disajikan dengan alur maju-mundur selama 500 hari, film ini membedah ekspektasi romantis Tom yang berbenturan dengan realitas pahit patah hati.'),
(25, 'About Time', 'Seorang pemuda menyadari bahwa para pria di keluarganya memiliki kemampuan menjelajahi waktu dan menggunakannya untuk memperbaiki kehidupan asmaranya.', 'Pada usia 21 tahun, Tim Lake diberitahu oleh ayahnya bahwa seluruh pria dalam keluarga mereka memiliki kemampuan rahasia untuk kembali ke masa lalu di momen yang pernah mereka alami. Tim memutuskan pindah ke London dan menggunakan kekuatan tersebut untuk memperbaiki kehidupan asmaranya hingga berhasil memikat hati wanita bernama Mary. Namun, ia segera menyadari bahwa mengubah masa lalu selalu membawa konsekuensi tak terduga bagi orang-orang yang ia cintai.'),
(26, 'In the Mood for Love', 'Dua tetangga di Hong Kong tahun 1962 perlahan membangun ikatan emosional yang mendalam setelah mengetahui pasangan masing-masing berselingkuh.', 'Di Hong Kong pada tahun 1962, jurnalis Chow Mo-wan dan sekretaris Su Li-zhen menyewa kamar di gedung apartemen yang bersebelahan pada hari yang sama. Karena pasangan masing-masing sering bepergian ke luar negeri untuk urusan pekerjaan, keduanya mulai sering berinteraksi hingga menemukan fakta pahit bahwa pasangan mereka berselingkuh satu sama lain. Dalam kesepian dan luka batin, Chow dan Su membangun ikatan emosional yang dalam namun memilih menahan diri agar tidak mengkhianati nilai moral mereka.'),
(27, 'Casablanca', 'Di tengah Perang Dunia II, seorang pemilik klub malam di Maroko harus memilih antara cintanya pada mantan kekasih atau membantu pelarian suami sang wanita dari kejaran Nazi.', 'Selama Perang Dunia II, kota Casablanca di Maroko menjadi titik transit bagi para pengungsi yang ingin melarikan diri dari kekuasaan Nazi menuju Amerika. Rick Blaine, pemilik klub malam sinis yang selalu bersikap netral, dikejutkan oleh kedatangan mantan kekasihnya, Ilsa Lund, bersama suaminya yang merupakan pemimpin perlawanan anti-Nazi, Victor Laszlo. Rick kini memegang surat izin lintas berharga dan harus memilih antara merebut kembali cinta sejatinya atau membantu pelarian sang pejuang kebebasan.'),
(28, 'Portrait of a Lady on Fire', 'Seorang pelukis wanita di Prancis abad ke-18 ditugaskan melukis potret pernikahan seorang bangsawan secara diam-diam, memicu tumbuhnya cinta terlarang di antara keduanya.', 'Di sebuah pulau terpencil di Brittany, Prancis, pada akhir abad ke-18, pelukis muda Marianne ditugaskan untuk melukis potret pernikahan Héloïse, seorang bangsawan muda yang baru keluar dari biara. Karena Héloïse menolak perjodohan tersebut dan enggan berpose, Marianne harus mengamati wajahnya secara diam-diam pada siang hari dan melukisnya pada malam hari. Kedekatan yang tumbuh selama hari-hari penuh keheningan itu berkembang menjadi kisah cinta terlarang yang intens sebelum pernikahan Héloïse tiba.'),
(29, 'Past Lives', 'Dua sahabat masa kecil dari Korea Selatan berpisah selama puluhan tahun sebelum akhirnya bertemu kembali di New York dan merenungkan takdir serta pilihan hidup mereka.', 'Nora dan Hae Sung adalah dua sahabat masa kecil yang sangat dekat di Seoul sebelum keluarga Nora beremigrasi ke Kanada saat mereka berusia 12 tahun. Dua dekade kemudian, setelah sempat terhubung kembali lewat media sosial dan terpisah lagi, Hae Sung mengunjungi Nora yang kini telah menikah dan menetap sebagai penulis di New York. Selama satu minggu kebersamaan mereka, keduanya merenungkan konsep takdir (In-Yun), cinta masa lalu, dan pilihan hidup yang membentuk diri mereka.'),
(30, 'The Dark Knight', 'Batman menghadapi ujian psikologis dan fisik terbesarnya saat kriminal jenius bernama Joker menebar kekacauan tanpa henti di Kota Gotham.', 'Dengan bantuan Letnan Jim Gordon dan Jaksa Wilayah baru yang idealis, Harvey Dent, Batman berhasil menekan angka kejahatan terorganisir di Kota Gotham. Namun, ketenangan tersebut hancur ketika muncul dalang kriminal anarkis berwajah badut bernama Joker yang menjerumuskan Gotham ke dalam kekacauan total. Joker memaksa Batman menghadapi dilema moral paling kelam dan menguji batas prinsipnya untuk tidak membunuh.'),
(31, 'Top Gun: Maverick', 'Setelah lebih dari tiga dekade mengabdi, pilot tempur veteran Pete \"Maverick\" Mitchell dipanggil kembali untuk melatih lulusan muda terbaik demi misi berbahaya yang nyaris mustahil.', 'Setelah lebih dari tiga puluh tahun mengabdi sebagai salah satu penerbang tempur terbaik Angkatan Laut AS, Kapten Pete \"Maverick\" Mitchell ditugaskan kembali ke akademi Top Gun sebagai instruktur. Ia harus melatih sekelompok lulusan muda elit untuk menjalankan misi penghancuran fasilitas pengayaan uranium musuh yang berada di medan ekstrem. Di tengah latihan berat tersebut, Maverick juga harus berhadapan dengan Bradley \"Rooster\" Bradshaw, putra mendiang sahabatnya yang masih menyimpan dendam masa lalu.'),
(32, 'The Shawshank Redemption', 'Seorang bankir yang dipenjara atas pembunuhan yang tidak dilakukannya menjalin persahabatan erat selama puluhan tahun dan merencanakan kebebasan dengan penuh kesabaran.', 'Pada tahun 1947, bankir muda Andy Dufresne dijatuhi hukuman penjara seumur hidup di Lembaga Pemasyarakatan Shawshank atas pembunuhan istri dan selingkuhannya, kejahatan yang ia tegaskan tidak pernah ia lakukan. Di tengah kekerasan sipir dan narapidana, Andy menjalin persahabatan erat dengan Red, narapidana senior yang pandai menyelundupkan barang. Menggunakan kecerdasan finansial dan kesabaran luar biasa selama dua dekade, Andy diam-diam menyusun rencana pembebasan sekaligus pembalasan terhadap kepala penjara yang korup.'),
(33, 'The Godfather', 'Patriark dinasti mafia New York menyerahkan kendali kerajaan kriminal bawah tanahnya kepada putra bungsunya yang semula enggan terlibat.', 'Berlatar di New York pasca-Perang Dunia II, Don Vito Corleone memimpin salah satu keluarga mafia paling berpengaruh dengan menjunjung tinggi nilai kesetiaan dan kehormatan. Ketika Don Vito menolak terlibat dalam bisnis narkotika yang ditawarkan keluarga pesaing, upaya pembunuhan terhadap dirinya memicu perang antar-geng yang berdarah. Putra bungsunya, Michael Corleone, seorang pahlawan perang yang semula menjauhi bisnis keluarga, terpaksa mengambil alih kendali dan perlahan berubah menjadi pemimpin yang kejam.'),
(34, 'Schindler\'s List', 'Kisah nyata seorang industrialis Jerman yang awalnya mengejar keuntungan perang, namun akhirnya mempertaruhkan segalanya untuk menyelamatkan lebih dari seribu pengungsi Yahudi dari Holocaust.', 'Di Polandia yang diduduki Jerman selama Perang Dunia II, pengusaha oportunis dan anggota partai Nazi bernama Oskar Schindler memanfaatkan tenaga kerja murah pengungsi Yahudi untuk meraih keuntungan besar di pabrik peralatannya. Namun, setelah menyaksikan kebrutalan pembantaian di ghetto Kraków, hati nurani Schindler tergugah. Ia rela mengorbankan seluruh kekayaannya untuk menyuap para pejabat Nazi demi memasukkan lebih dari 1.100 pekerja Yahudi ke dalam daftar perlindungan pabriknya.'),
(35, '12 Angry Men', 'Dua belas anggota juri berdebat sengit di dalam ruang tertutup untuk menentukan nasib seorang remaja terdakwa pembunuhan di tengah prasangka pribadi masing-masing.', 'Di dalam ruang sidang New York pada hari musim panas yang gerah, dua belas anggota juri dikunci di sebuah ruangan untuk memutuskan nasib seorang remaja miskin berusia 18 tahun yang dituduh membunuh ayahnya sendiri. Sebelas juri langsung menyatakan terdakwa bersalah karena bukti tampak meyakinkan, namun Juri Nomor 8 mengajukan keraguan yang beralasan dan meminta diskusi ulang. Ketegangan emosional pun memuncak saat prasangka pribadi, amarah, dan pengalaman masa lalu masing-masing juri terungkap satu per satu.'),
(36, 'Superbad', 'Komedi remaja tentang malam terakhir dua sahabat SMA sebelum berpisah kuliah.', 'Seth dan Evan berencana membeli minuman keras dengan kartu identitas palsu untuk pesta kelulusan demi memikat gadis pujaan mereka, namun malam itu berubah menjadi rangkaian kekacauan bersama dua polisi konyol.'),
(37, 'The Hangover', 'Komedi misteri tentang pencarian pengantin pria yang hilang setelah pesta bujang di Las Vegas.', 'Tiga pria terbangun di kamar hotel yang hancur tanpa ingatan semalam dan harus menelusuri jejak petunjuk aneh?mulai dari bayi hingga seekor harimau?untuk menemukan sahabat mereka sebelum pernikahan dimulai.'),
(38, 'Groundhog Day', 'Komedi fantasi romantis tentang seorang pria yang terjebak mengulang hari yang sama berulang kali.', 'Pembawa acara cuaca yang sinis, Phil Connors, mendapati dirinya terus bangun pada tanggal 2 Februari di kota kecil Punxsutawney hingga ia belajar memperbaiki sikap dan memenangkan hati produsernya.'),
(39, 'Hot Fuzz', 'Komedi aksi satir tentang polisi kota elite yang dipindahkan ke desa Inggris yang tampak damai.', 'Nicholas Angel dipindahtugaskan ke desa Sandford yang tenang, namun ia segera mencurigai bahwa serangkaian kecelakaan warga sebenarnya adalah pembunuhan berencana oleh kelompok rahasia desa.'),
(40, 'Mean Girls', 'Komedi remaja tentang kerasnya persaingan sosial dan perundungan di sekolah menengah Amerika.', 'Cady Heron, remaja yang tumbuh di Afrika, masuk SMA untuk pertama kalinya dan menyusup ke geng populer The Plastics demi menjatuhkan pemimpinnya, Regina George, sebelum ia sendiri ikut berubah kejam.'),
(41, 'Monty Python and the Holy Grail', 'Parodi komedi absurdis tentang legenda Raja Arthur dan para Ksatria Meja Bundar.', 'Raja Arthur berkeliling Inggris merekrut para ksatria untuk mencari Cawan Suci sambil menghadapi berbagai rintangan konyol seperti kelinci pembunuh, ksatria tanpa anggota tubuh, dan ejekan tentara Prancis.'),
(42, 'Shaun of the Dead', 'Komedi horor romantis Inggris di tengah wabah kiamat zombi di London.', 'Shaun, penjual elektronik yang hidupnya stagnan, berusaha menyelamatkan mantan pacar, ibu, dan sahabatnya dari serangan mayat hidup dengan berlindung di pub lokal favorit mereka.'),
(43, 'Anchorman: The Legend of Ron Burgundy', 'Komedi satir tentang dunia penyiaran berita televisi San Diego era 1970-an.', 'Pembaca berita populer Ron Burgundy merasa posisinya terancam ketika jurnalis wanita ambisius Veronica Corningstone bergabung di stasiun TV-nya dan mulai bersaing memperebutkan kursi utama.'),
(44, 'Dumb and Dumber', 'Komedi perjalanan lintas negara tentang dua sahabat berhati baik namun sangat bodoh.', 'Lloyd dan Harry mengendarai mobil berbentuk anjing menuju Aspen untuk mengembalikan koper berisi uang tebusan milik seorang wanita, tanpa menyadari mereka sedang diburu para penculik.'),
(45, 'Tropic Thunder', 'Satir komedi aksi tentang para aktor Hollywood manja yang terjebak dalam konflik senjata sungguhan.', 'Saat syuting film perang berbiaya besar di hutan Asia Tenggara terhenti, sang sutradara meninggalkan para aktor di belantara hingga mereka terpaksa berhadapan langsung dengan kartel narkoba bersenjata.'),
(46, 'Everything Everywhere All at Once', 'Petualangan fiksi ilmiah komedi-drama tentang keluarga imigran dan krisis lintas multisemesta.', 'Evelyn Wang, pemilik binatu yang kewalahan menghadapi audit pajak dan keretakan keluarga, harus mengakses ingatan serta kemampuan versi dirinya di alam semesta lain untuk menghentikan kehancuran realitas.'),
(47, 'The Big Lebowski', 'Komedi kriminal neo-noir tentang kasus salah identitas di Los Angeles.', 'Pemalas bernama Jeffrey \"The Dude\" Lebowski terseret dalam skema penculikan dan pemerasan setelah dua preman mengiranya sebagai miliarder tua yang memiliki nama sama.'),
(48, 'Forrest Gump', 'Drama kehidupan tentang perjalanan luar biasa seorang pria sederhana melintasi sejarah Amerika abad ke-20.', 'Forrest Gump, pria berhati tulus dengan IQ di bawah rata-rata, secara tidak sengaja terlibat dalam berbagai momen penting Amerika mulai dari Perang Vietnam hingga bisnis udang sembari terus mencintai Jenny.'),
(49, 'Fight Club', 'Drama psikologis gelap tentang krisis maskulinitas, konsumerisme, dan pemberontakan modern.', 'Pekerja kantoran yang menderita insomnia membentuk klub pertarungan bawah tanah bersama penjual sabun karismatik Tyler Durden, yang perlahan berkembang menjadi organisasi teroris anarkis.'),
(50, 'The Lord of the Rings: The Return of the King', 'Fantasi epik tentang pertempuran penentuan nasib Dunia Tengah melawan kegelapan.', 'Aragorn memimpin pasukan terakhir manusia di Gerbang Hitam untuk mengalihkan perhatian Sauron sementara Frodo dan Sam berjuang mencapai kawah Gunung Doom untuk menghancurkan Cincin Utama.'),
(51, 'The Lord of the Rings: The Fellowship of the Ring', 'Petualangan fantasi epik tentang awal mula perjalanan menghancurkan cincin terkutuk.', 'Hobbit muda Frodo Baggins mewarisi Cincin Utama milik Pangeran Kegelapan Sauron dan membentuk persekutuan bersama delapan pejuang untuk membawanya menuju Gunung Doom.'),
(52, 'Harry Potter and the Prisoner of Azkaban', 'Fantasi misteri tentang rahasia masa lalu orang tua Harry Potter di tahun ketiganya di Hogwarts.', 'Harry menghadapi ancaman kaburnya narapidana berbahaya Sirius Black dari penjara Azkaban yang diduga mengincarnya, hingga kebenaran mengejutkan tentang pengkhianatan masa lalu terungkap.'),
(53, 'Pan\'s Labyrinth', 'Fantasi gelap berlatar Spanyol pascaperang saudara tahun 1944.', 'Gadis muda bernama Ofelia melarikan diri dari kekejaman ayah tirinya yang seorang kapten fasis dengan memasuki dunia bawah tanah mistis dan menyelesaikan tiga tugas dari makhluk faun.'),
(54, 'Avatar', 'Fiksi ilmiah epik tentang benturan eksploitasi manusia dan kelestarian alam di bulan asing.', 'Mantan marinir lumpuh Jake Sully mengendalikan tubuh avatar Na\'vi di bulan Pandora dan berbalik membela suku pribumi melawan perusahaan tambang manusia yang ingin menghancurkan rumah mereka.'),
(55, 'The Princess Bride', 'Dongeng petualangan komedi romantis tentang cinta sejati dan kepahlawanan klasik.', 'Westley, seorang pemuda yang dikira tewas oleh bajak laut, kembali untuk menyelamatkan kekasihnya Buttercup dari penculikan dan pernikahan paksa dengan Pangeran Humperdinck yang licik.'),
(56, 'Pirates of the Caribbean: The Curse of the Black Pearl', 'Petualangan aksi fantasi bajak laut di perairan Karibia abad ke-18.', 'Pandai besi muda Will Turner bekerja sama dengan bajak laut eksentrik Kapten Jack Sparrow untuk menyelamatkan Elizabeth Swann dari kru bajak laut terkutuk pimpinan Kapten Barbossa.'),
(57, 'Stardust', 'Fantasi romantis tentang pencarian bintang jatuh di negeri sihir.', 'Pemuda bernama Tristan melintasi tembok perbatasan ke kerajaan magis Stormhold untuk mengambil bintang jatuh bagi gadis pujaannya, namun mendapati bintang itu berwujud wanita yang diburu para penyihir.'),
(58, 'Big Fish', 'Drama fantasi tentang rekonsiliasi hubungan ayah dan anak melalui kekuatan cerita.', 'Will Bloom mencoba mengungkap kebenaran nyata di balik kisah-kisah hidup ayahnya yang penuh raksasa, penyihir, dan sirkus sebelum sang ayah meninggal dunia.'),
(59, 'The Shape of Water', 'Dongeng fantasi romantis berlatar era Perang Dingin Amerika tahun 1962.', 'Elisa, petugas kebersihan bisu di laboratorium rahasia pemerintah, menjalin ikatan cinta dengan makhluk amfibi humanoid yang disiksa dan merencanakan pelariannya.'),
(60, 'The Chronicles of Narnia: The Lion, the Witch and the Wardrobe', 'Fantasi petualangan anak tentang empat bersaudara yang memasuki dunia ajaib lewat lemari pakaian.', 'Empat bersaudara Pevensie terdampar di negeri Narnia yang membeku dalam musim dingin abadi dan bergabung dengan singa agung Aslan untuk mengalahkan Penyihir Putih.'),
(61, 'Doctor Strange', 'Aksi fantasi pahlawan super tentang penguasaan sihir dan dimensi paralel.', 'Dokter bedah saraf sombong Stephen Strange mencari penyembuhan tangannya di Kamar-Taj, lalu mempelajari seni mistis untuk melindungi Bumi dari ancaman entitas gelap Dormammu.'),
(62, 'E.T. the Extra-Terrestrial', 'Fiksi ilmiah keluarga tentang persahabatan erat antara seorang bocah dan makhluk luar angkasa.', 'Elliott menyembunyikan alien ramah yang tertinggal di Bumi di kamarnya dan berusaha membantunya menghubungi pesawat induk sebelum agen pemerintah menangkap mereka.'),
(63, 'Paddington 2', 'Komedi petualangan keluarga tentang beruang sopan asal Peru di London.', 'Paddington dijebak atas pencurian buku pop-up antik hadiah ulang tahun bibinya dan harus bekerja sama dengan keluarga Brown dari balik jeruji penjara untuk menangkap pencuri sebenarnya.'),
(64, 'Home Alone', 'Komedi keluarga klasik tentang kecerdikan bocah yang tertinggal sendirian saat liburan Natal.', 'Kevin McCallister yang berusia delapan tahun tidak sengaja tertinggal di rumah saat keluarganya terbang ke Paris dan memasang serangkaian jebakan kreatif untuk menghalau dua pencuri.'),
(65, 'Harry Potter and the Sorcerer\'s Stone', 'Fantasi petualangan tentang tahun pertama seorang bocah yatim piatu di sekolah sihir.', 'Pada ulang tahunnya yang ke-11, Harry Potter mengetahui bahwa dirinya adalah penyihir, bersekolah di Hogwarts, dan berusaha mencegah pencurian Batu Bertuah yang memberi keabadian.'),
(66, 'The Sound of Music', 'Drama musikal keluarga tentang musik, cinta, dan pelarian dari ancaman Nazi di Austria.', 'Maria, seorang calon biarawati berjiwa bebas, menjadi pengasuh tujuh anak Kapten von Trapp yang disiplin dan menyatukan kembali keluarga itu lewat musik menjelang invasi Nazi.'),
(67, 'Charlie and the Chocolate Factory', 'Fantasi musikal keluarga tentang tur rahasia di pabrik cokelat paling eksentrik di dunia.', 'Bocah miskin bernama Charlie Bucket memenangkan satu dari lima tiket emas untuk mengikuti tur pabrik cokelat Willy Wonka yang penuh kejutan dan ujian karakter bagi para peserta.'),
(68, 'Night at the Museum', 'Komedi fantasi petualangan tentang keajaiban koleksi museum yang hidup di malam hari.', 'Larry Daley menerima pekerjaan sebagai penjaga malam di Museum Sejarah Alam dan harus mengendalikan kekacauan ketika seluruh patung serta kerangka dinosaurus hidup kembali setiap malam.'),
(69, 'Mary Poppins', 'Fantasi musikal klasik tentang pengasuh ajaib yang membawa kehangatan bagi keluarga di London.', 'Mary Poppins turun dari langit menggunakan payungnya untuk mengasuh anak-anak keluarga Banks dan membawa mereka ke berbagai petualangan ajaib penuh nyanyian.'),
(70, 'The Karate Kid', 'Drama olahraga keluarga tentang ketekunan dan bela diri seorang remaja Amerika di Tiongkok.', 'Dre Parker yang baru pindah ke Beijing dirundung oleh siswa jago kung fu, hingga petugas pemeliharaan gedung Tuan Han melatihnya kung fu sejati untuk bertanding di turnamen terbuka.'),
(71, 'The Parent Trap', 'Komedi romantis keluarga tentang rencana nakal saudari kembar untuk menyatukan orang tua mereka.', 'Hallie dan Annie, kembar identik yang terpisah sejak bayi, bertemu di perkemahan musim panas dan sepakat bertukar identitas agar kedua orang tua mereka yang bercerai kembali bertemu.'),
(72, 'Hugo', 'Petualangan drama misteri berlatar stasiun kereta Paris pada tahun 1930-an.', 'Anak yatim piatu Hugo Cabret yang merawat jam stasiun berusaha memperbaiki robot automaton peninggalan ayahnya dan mengungkap rahasia masa lalu pionir sinema Georges Méliès.'),
(73, 'The Wizard of Oz', 'Fantasi musikal klasik tentang perjalanan pulang seorang gadis dari negeri dongeng.', 'Dorothy dan anjingnya Toto tersapu angin topan dari Kansas ke negeri ajaib Oz, lalu menyusuri jalan bata kuning bersama Orang-orangan Sawah, Manusia Kaleng, dan Singa Penakut untuk menemui Penyihir Oz.'),
(74, 'The Matrix', 'Aksi fiksi ilmiah cyberpunk tentang realitas simulasi dan kebebasan umat manusia.', 'Peretas komputer Thomas Anderson \"Neo\" direkrut oleh Morpheus setelah mengetahui bahwa dunia yang ia kenal hanyalah simulasi komputer buatan mesin untuk memperbudak manusia.'),
(75, 'The Raid: Redemption', 'Aksi seni bela diri pencak silat tentang operasi penggerebekan polisi di sarang mafia Jakarta.', 'Pasukan khusus polisi terjebak di gedung apartemen 15 lantai milik gembong narkotika kejam Tama dan harus bertarung habis-habisan dari lantai ke lantai untuk bertahan hidup.'),
(76, 'Gladiator', 'Drama aksi sejarah epik tentang pengkhianatan dan balas dendam di Kekaisaran Romawi.', 'Jenderal Romawi Maximus Decimus Meridius dijadikan budak setelah keluarganya dibunuh oleh Kaisar Commodus yang korup, lalu bangkit menjadi gladiator legendaris di Koloseum.'),
(77, 'Die Hard', 'Aksi thriller klasik tentang polisi tunggal melawan teroris di gedung pencakar langit.', 'Detektif NYPD John McClane berjuang seorang diri dengan kaki telanjang menyelamatkan istrinya dan puluhan sandera di gedung Nakatomi Plaza yang disandera kelompok perampok bersenjata pimpinan Hans Gruber.'),
(78, 'John Wick', 'Aksi neo-noir tentang kembalinya pembunuh bayaran legendaris demi membalas dendam.', 'John Wick keluar dari masa pensiunnya dan memburu sindikat mafia Rusia di New York setelah putra bos mafia mencuri mobilnya dan membunuh anak anjing pemberian mendiang istrinya.'),
(79, 'Terminator 2: Judgment Day', 'Aksi fiksi ilmiah tentang perlindungan pemimpin perlawanan manusia dari robot pembunuh masa depan.', 'Cyborg T-800 dikirim dari masa depan untuk melindungi remaja John Connor dan ibunya Sarah dari kejaran mesin pembunuh logam cair canggih T-1000.'),
(80, 'Mission: Impossible - Fallout', 'Aksi spionase beroktan tinggi tentang misi menggagalkan bencana nuklir global.', 'Setelah misi di Berlin gagal dan tiga inti plutonium dicuri kelompok teroris The Apostles, Ethan Hunt dan tim IMF berpacu melawan waktu dan CIA untuk mencegah serangan nuklir.'),
(81, 'Mad Max: Fury Road', 'Aksi pasca-apokaliptik berkecepatan tinggi di gurun tandus yang gersang.', 'Max Rockatansky bergabung dengan pemberontak Imperator Furiosa yang melarikan diri mengendarai truk lapis baja demi membebaskan lima istri tawanan dari panglima perang tiran Immortan Joe.'),
(82, 'Raiders of the Lost Ark', 'Petualangan aksi klasik tentang perburuan artefak suci kuno melawan pasukan Nazi.', 'Pada tahun 1936, arkeolog Indiana Jones ditugaskan pemerintah AS menemukan Tabut Perjanjian sebelum pasukan Adolf Hitler memanfaatkannya untuk membuat tentara mereka tak terkalahkan.'),
(83, 'Spirited Away', 'Animasi fantasi Jepang tentang kedewasaan seorang gadis di dunia para roh.', 'Chihiro yang berusia sepuluh tahun tersesat ke dunia gaib bersama orang tuanya yang berubah menjadi babi, sehingga ia harus bekerja di pemandian penyihir Yubaba untuk membebaskan mereka.'),
(84, 'Spider-Man: Into the Spider-Verse', 'Animasi pahlawan super tentang pertemuan berbagai versi Spider-Man lintas dimensi.', 'Remaja Brooklyn Miles Morales mendapatkan kekuatan laba-laba dan bekerja sama dengan Peter B. Parker serta Spider-People dari dimensi lain untuk menghentikan mesin pemecah realitas Kingpin.'),
(85, 'The Lion King', 'Animasi drama musikal tentang tanggung jawab dan perjalanan seorang pangeran singa merebut takhtanya.', 'Anak singa Simba melarikan diri dari Pride Lands karena merasa bersalah atas kematian ayahnya Raja Mufasa akibat jebakan pamannya Scar, sebelum kembali saat dewasa untuk memulihkan kerajaannya.'),
(86, 'Toy Story', 'Animasi komedi petualangan tentang kehidupan rahasia mainan saat manusia tidak melihat.', 'Koboi mainan Woody merasa cemburu pada figur astronot baru Buzz Lightyear, hingga keduanya terpisah dari pemiliknya dan harus bekerja sama untuk pulang sebelum keluarga mereka pindah rumah.'),
(87, 'WALL-E', 'Animasi fiksi ilmiah romantis tentang robot pembersih sampah dan masa depan Bumi.', 'Setelah ratusan tahun membersihkan Bumi yang ditinggalkan manusia karena tumpukan sampah, robot kesepian WALL-E jatuh cinta pada robot pencari EVE dan mengikutinya ke kapal luar angkasa Axiom.'),
(88, 'Coco', 'Animasi musikal keluarga tentang pentingnya mengingat leluhur dalam tradisi Hari Orang Mati Meksiko.', 'Miguel yang bercita-cita menjadi musisi meski dilarang keluarganya secara tidak sengaja masuk ke Negeri Orang Mati dan dibantu arwah penipu Héctor untuk mencari kakek buyutnya.'),
(89, 'Inside Out', 'Animasi komedi-drama tentang cara kerja lima emosi di dalam pikiran seorang anak.', 'Ketika Riley yang berusia 11 tahun pindah ke San Francisco, emosi Joy dan Sadness tersesat di luar markas pikiran dan harus segera kembali sebelum kehidupan emosional Riley runtuh.'),
(90, 'Your Name. (Kimi no Na wa.)', 'Animasi drama fantasi romantis Jepang tentang pertukaran tubuh lintas waktu.', 'Gadis desa Mitsuha dan pemuda Tokyo Taki secara misterius saling bertukar tubuh saat tertidur, lalu berusaha saling menemui sebelum sebuah tragedi komet mengubah segalanya.'),
(91, 'Princess Mononoke', 'Animasi fantasi sejarah epik tentang konflik antara alam liar dan industrialisasi manusia.', 'Pangeran Ashitaka yang terkena kutukan melakukan perjalanan ke barat dan berupaya mendamaikan Lady Eboshi, pemimpin kota besi, dengan San, gadis manusia yang dibesarkan oleh serigala dewa hutan.'),
(92, 'Spider-Man: Across the Spider-Verse', 'Animasi aksi multisemesta tentang dilema moral seorang pahlawan super muda.', 'Miles Morales melintasi multisemesta bersama Gwen Stacy dan berkonflik dengan pemimpin Spider-Society, Miguel O\'Hara, demi menyelamatkan ayahnya dari takdir kematian kanon.'),
(93, 'Up', 'Animasi petualangan mengharukan tentang perjalanan mewujudkan janji lama di usia senja.', 'Duda lansia Carl Fredricksen mengikat ribuan balon ke rumahnya untuk terbang ke Paradise Falls di Amerika Selatan, tanpa sadar membawa anggota pramuka cilik bernama Russell.'),
(94, 'Finding Nemo', 'Animasi petualangan bawah laut tentang perjuangan seorang ayah mencari anaknya yang hilang.', 'Ikan badut Marlin mengarungi samudra luas bersama ikan pelupa Dory menuju Sydney untuk menyelamatkan putranya Nemo yang ditangkap penyelam dan ditempatkan di akuarium dokter gigi.'),
(95, 'The Exorcist', 'Horor supranatural klasik tentang ritual pengusiran setan pada seorang gadis muda.', 'Ketika putrinya yang berusia 12 tahun menunjukkan perilaku mengerikan dan perubahan fisik ekstrem, aktris Chris MacNeil meminta dua pastor Katolik melakukan eksorsisme di rumah mereka.'),
(96, 'The Shining', 'Horor psikologis tentang isolasi musim dingin dan kegilaan di sebuah hotel berhantu.', 'Penulis Jack Torrance menjadi penjaga musim dingin di Hotel Overlook yang terputus salju bersama istri dan putranya yang berbakat telepati, hingga kekuatan jahat hotel mendorongnya membunuh keluarganya.'),
(97, 'Psycho', 'Thriller horor psikologis klasik tentang rahasia kelam di sebuah motel terpencil.', 'Sekretaris Marion Crane kabur membawa uang curian dan menginap di Bates Motel yang dikelola pemuda pemalu Norman Bates di bawah bayang-bayang ibunya yang dominan.'),
(98, 'Alien', 'Horor fiksi ilmiah tentang teror makhluk asing mematikan di dalam pesawat luar angkasa.', 'Awak kapal kargo Nostromo menyelidiki sinyal misterius di bulan terpencil dan membawa masuk parasit alien yang tumbuh menjadi predator mematikan yang memburu mereka satu per satu.'),
(99, 'Get Out', 'Horor thriller satir sosial tentang rasisme tersembunyi di balik keramahan liberal.', 'Fotografer kulit hitam Chris Washington mengunjungi rumah keluarga pacar kulit putihnya pada akhir pekan dan mengungkap konspirasi pencangkokan otak yang mengerikan.'),
(100, 'Hereditary', 'Horor psikologis supranatural tentang trauma keluarga dan kutukan okultisme turun-temurun.', 'Sepeninggal nenek mereka yang tertutup, keluarga Graham mengalami serangkaian tragedi mengerikan dan perlahan menyadari bahwa nasib mereka dikendalikan oleh sekte pemuja iblis.'),
(101, 'The Conjuring', 'Horor supranatural yang diangkat dari arsip kasus pasangan penyelidik paranormal Ed dan Lorraine Warren.', 'Keluarga Perron pindah ke rumah pertanian tua di Rhode Island pada tahun 1971 dan diteror roh penyihir jahat hingga pasangan Warren dipanggil untuk melakukan penyelidikan dan pengusiran.'),
(102, 'A Nightmare on Elm Street', 'Horor slasher supranatural tentang pembunuh yang menyerang korbannya lewat alam mimpi.', 'Remaja bernama Nancy Thompson dan teman-temannya dihantui dalam mimpi oleh Freddy Krueger, arwah pembunuh berjari pisau yang kematiannya di mimpi berakibat fatal di dunia nyata.'),
(103, 'Halloween', 'Horor slasher klasik tentang teror pembunuh bertopeng pada malam Halloween.', 'Lima belas tahun setelah membunuh kakak perempuannya saat kecil, Michael Myers melarikan diri dari rumah sakit jiwa dan kembali ke kota Haddonfield untuk menguntit pengasuh bayi Laurie Strode.'),
(104, 'The Silence of the Lambs', 'Thriller psikologis kriminal tentang kerja sama agen FBI muda dengan psikiater kanibal.', 'Kadet FBI Clarice Starling meminta analisis psikologis dari terpidana pembunuh kanibal cerdas Dr. Hannibal Lecter demi melacak pembunuh berantai Buffalo Bill sebelum korban berikutnya tewas.'),
(105, 'The Thing', 'Horor fiksi ilmiah tentang paranoia di stasiun riset Antartika yang terisolasi.', 'Tim peneliti Amerika di Antartika harus bertahan hidup dan saling mencurigai setelah menemukan organisme alien parasit yang mampu meniru wujud fisik siapa pun yang diasimilasinya.'),
(106, 'A Quiet Place', 'Horor thriller pasca-apokaliptik tentang perjuangan bertahan hidup dalam keheningan total.', 'Keluarga Abbott hidup menggunakan bahasa isyarat dan berjalan tanpa alas kaki di dunia yang dikuasai monster buta berpendengaran tajam yang langsung menyerang sumber suara sekecil apa pun.'),
(107, 'Inception', 'Thriller aksi fiksi ilmiah tentang pencurian dan penanaman ide melalui alam bawah sadar mimpi.', 'Dom Cobb, pencuri rahasia perusahaan lewat mimpi bersama, ditawari penghapusan catatan kriminal jika berhasil menanamkan ide ke pikiran pewaris konglomerat energi di dalam mimpi berlapis.'),
(108, 'Interstellar', 'Drama fiksi ilmiah epik tentang misi penjelajahan antarbintang demi menyelamatkan umat manusia.', 'Saat Bumi dilanda krisis pangan parah, mantan pilot NASA Cooper meninggalkan anak-anaknya untuk memimpin ekspedisi melewati lubang cacing guna mencari planet baru yang layak huni.'),
(109, 'Jurassic Park', 'Petualangan fiksi ilmiah tentang kebangkitan dinosaurus prasejarah di taman hiburan pulau.', 'Sekelompok ilmuwan diundang meninjau taman hiburan dinosaurus hasil kloning milik miliarder John Hammond di Isla Nublar sebelum sabotase mematikan pagar listrik dan melepas para predator.'),
(110, 'Avengers: Endgame', 'Aksi epik pahlawan super tentang misi perjalanan waktu untuk memulihkan semesta.', 'Lima tahun setelah Thanos memusnahkan separuh kehidupan semesta, para Avengers yang tersisa melakukan perjalanan lintas waktu untuk mengumpulkan Infinity Stones dan membalikkan keadaan.'),
(111, 'The Prestige', 'Drama thriller misteri tentang rivalitas obsesif dua pesulap di London era Victoria.', 'Setelah sebuah kecelakaan tragis di atas panggung, pesulap Robert Angier dan Alfred Borden saling menyabotase dan mengorbankan segalanya demi menciptakan trik sulap teleportasi terbaik.'),
(112, 'Dune: Part Two', 'Fiksi ilmiah epik tentang kebangkitan mesias dan perang perebutan planet gurun Arrakis.', 'Paul Atreides bersekutu dengan Chani dan suku Fremen sambil menjalani ramalan mistis demi menuntut balas atas kehancuran keluarganya oleh House Harkonnen dan Kaisar.'),
(113, 'Ratatouille', 'Animasi komedi keluarga tentang tikus berbakat memasak di dunia kuliner kelas atas Paris.', 'Remy, seekor tikus dengan indra penciuman luar biasa, bekerja sama dengan pekerja dapur canggung Linguini dengan bersembunyi di balik topi koki untuk menyelamatkan restoran legendaris Gusteau\'s.'),
(114, 'Parasite', 'Thriller komedi gelap Korea Selatan tentang kesenjangan kelas sosial antara dua keluarga.', 'Keluarga miskin Kim menyusup bekerja satu per satu di rumah mewah keluarga kaya Park dengan identitas palsu, hingga penemuan rahasia di bungker bawah tanah memicu kekacauan berdarah.'),
(115, 'Pulp Fiction', 'Drama kriminal neo-noir dengan alur non-linear tentang dunia bawah tanah Los Angeles.', 'Kehidupan dua pembunuh bayaran filosofis, seorang petinju yang melanggar kesepakatan, istri bos mafia, dan pasangan perampok restoran saling bertautan dalam serangkaian insiden brutal dan ironis.'),
(116, 'Free Solo', 'Doku\nmenter olahraga tentang pencapaian bersejarah panjat tebing ekstrem tanpa tali pengaman.', 'Film ini mengikuti persiapan fisik dan mental pemanjat tebing Alex Honnold saat berusaha menaklukkan dinding granit vertikal El Capitan setinggi 900 meter di Taman Nasional Yosemite seorang diri tanpa tali.'),
(117, 'My Octopus Teacher', 'Dokumenter alam tentang ikatan persahabatan tak terduga antara manusia dan gurita liar.', 'Pembuat film Craig Foster menyelam setiap hari selama setahun di hutan rumput laut dingin Afrika Selatan dan mendokumentasikan hubungannya dengan seekor gurita betina yang cerdas.'),
(118, '13th', 'Dokumenter sosial-politik tentang sejarah ketidakadilan rasial dan sistem penjara massal di Amerika Serikat.', 'Sutradara Ava DuVernay bersama para aktivis dan sejarawan mengulas bagaimana celah dalam Amandemen ke-13 Konstitusi AS melanggengkan kriminalisasi dan perbudakan modern terhadap warga kulit hitam.'),
(119, 'Won\'t You Be My Neighbor?', 'Dokumenter biografi tentang kehidupan dan warisan kebaikan pembawa acara anak-anak Fred Rogers.', 'Melalui rekaman arsip dan wawancara keluarga serta rekan kerja, film ini menelusuri bagaimana Fred Rogers menggunakan acara Mister Rogers\' Neighborhood untuk membahas empati, kesetaraan, dan perasaan anak.'),
(120, 'The Act of Killing', 'Dokumenter eksperimental tentang para pelaku pembantaian politik di Indonesia tahun 1965?1966.', 'Para mantan pemimpin regu kematian di Medan yang tidak pernah diadili ditantang untuk menulis dan memeragakan kembali aksi pembunuhan mereka dalam berbagai genre film Hollywood.'),
(121, 'Man on Wire', 'Dokumenter bergaya film perampokan tentang aksi berjalan di atas seutas kawat di menara WTC.', 'Menggunakan cuplikan persiapan rahasia dan wawancara, film ini merekonstruksi aksi seniman akrobat Prancis Philippe Petit yang menyeberangi kabel baja di antara Menara Kembar World Trade Center pada 1974.'),
(122, 'Senna', 'Dokumenter biografi olahraga tentang kehidupan dan tragedi legenda Formula 1 Ayrton Senna.', 'Tersusun sepenuhnya dari rekaman arsip balapan dan video pribadi, dokumenter ini mengisahkan karier gemilang pembalap Brasil Ayrton Senna, rivalitas sengitnya dengan Alain Prost, hingga kecelakaan fatalnya di Imola 1994.'),
(123, 'Hoop Dreams', 'Dokumenter kronik tentang perjuangan dua remaja kulit hitam Chicago mengejar karier basket NBA.', 'Difilmkan selama lima tahun, dokumenter ini mengikuti perjalanan William Gates dan Arthur Agee melewati tekanan akademik, cedera, kemiskinan, dan kerasnya sistem rekrutmen basket SMA di Amerika.'),
(124, 'Searching for Sugar Man', 'Dokumenter musik misteri tentang penelusuran nasib seorang musisi folk yang hilang.', 'Dua penggemar musik asal Cape Town menyelidiki rumor kematian musisi folk Detroit Sixto Rodriguez, yang lagu-lagunya menjadi simbol perlawanan apartheid di Afrika Selatan namun sama sekali tidak dikenal di negaranya sendiri.'),
(125, 'Apollo 11', 'Dokumenter sejarah tentang misi bersejarah pendaratan manusia pertama di Bulan tahun 1969.', 'Menggunakan rekaman arsip 70mm yang baru ditemukan dan ribuan jam rekaman audio NASA tanpa narasi tambahan, film ini menampilkan kronologi peluncuran hingga kepulangan Neil Armstrong, Buzz Aldrin, dan Michael Collins.'),
(126, '20 Days in Mariupol', 'Dokumenter jurnalistik perang tentang pengepungan kota pelabuhan Ukraina pada awal invasi Rusia 2022.', 'Tim jurnalis Ukraina dari Associated Press yang terjebak di kota Mariupol mendokumentasikan kekejaman perang, kehancuran rumah sakit, dan penderitaan warga sipil sambil berjuang menyelamatkan rekaman mereka ke dunia luar.'),
(127, 'Summer of Soul', 'Dokumenter musik dan budaya tentang festival bersejarah yang terlupakan selama 50 tahun.', 'Musisi Questlove menghidupkan kembali rekaman video langka Festival Budaya Harlem tahun 1969 yang menampilkan Stevie Wonder, Nina Simone, dan B.B. King di tengah gejolak gerakan hak sipil Amerika.'),
(128, 'The Incredibles', 'Animasi aksi komedi keluarga tentang keluarga pahlawan super yang hidup menyamar sebagai warga biasa.', 'Setelah pemerintah melarang aktivitas pahlawan super, Bob Parr \"Mr. Incredible\" terjebak dalam perangkap mantan penggemar pendendam Syndrome sehingga istri dan anak-anaknya harus turun tangan menyelamatkannya.'),
(129, 'Zootopia', 'Animasi komedi detektif tentang kerja sama polisi kelinci dan rubah penipu di kota hewan.', 'Polisi kelinci pemula Judy Hopps diberi waktu 48 jam untuk memecahkan kasus hilangnya puluhan penduduk predator di kota metropolitan Zootopia dengan bantuan rubah cerdik Nick Wilde.'),
(130, 'Back to the Future', 'Petualangan fiksi ilmiah komedi tentang perjalanan waktu yang mengancam eksistensi sang tokoh utama.', 'Remaja Marty McFly tidak sengaja terlempar ke tahun 1955 menggunakan mobil DeLorean milik ilmuwan Doc Brown dan harus membuat kedua orang tuanya saling jatuh cinta agar ia tidak lenyap dari sejarah.'),
(131, 'The Sixth Sense', 'Thriller psikologis supranatural tentang seorang bocah yang mampu melihat arwah orang meninggal.', 'Psikolog anak Dr. Malcolm Crowe berusaha menyembuhkan Cole Sear yang ketakutan karena terus didatangi hantu yang belum menyelesaikan urusan mereka, sebelum terungkap kenyataan mengejutkan tentang sang psikolog sendiri.'),
(132, 'Spider-Man: Brand New Day', 'An emotional and action-packed journey as Peter Parker navigates total isolation, striving to protect New York City while keeping his true identity completely hidden from everyone he ever loved.', 'Following the reality-altering spells that erased his existence from the memories of his friends and loved ones, Peter Parker struggles to pay rent, pass his college courses, and maintain his superhero life. When a sinister new syndicate rises from the underworld, Peter must rely solely on his wits, makeshift tech, and sheer resilience to save the city without a safety net.'),
(134, 'Toy Story 5', 'Pixar returns with a heartfelt and hilarious look at what happens when classic toys collide head-on with the modern era of screens, tablets, and digital distractions.', 'Bonnie has grown completely obsessed with her new interactive tech tablet, leaving Woody, Buzz Lightyear, and the rest of the bedroom crew collecting dust in the toy box. Realizing they are losing ground to Wi-Fi and video games, the toys embark on a daring, high-stakes mission to remind Bonnie of the irreplaceable magic of imaginative, hands-on playtime.'),
(135, 'The Super Mario Galaxy Movie', 'Nintendo and Illumination blast off into the cosmos for a dazzling, gravity-defying adventure across colorful alien planets and star-studded galaxies.', 'When Bowser launches a cosmic invasion using stolen Power Stars to kidnap Princess Peach across deep space, Mario and Luigi must team up with the mysterious Princess Rosalina and her energetic Lumas. Utilizing gravity-shifting mechanics and wild new power-ups, the brothers race across the universe to save the cosmos.'),
(136, 'Project Hail Mary', 'Based on the thrilling bestselling novel by Andy Weir, a lone scientist wakes up light-years away from home with the survival of the human race resting entirely on his shoulders.', 'Ryland Grace is the sole survivor on a desperate, last-chance interstellar mission to reverse a catastrophic solar event that is dimming the sun and freezing Earth. Suffering from severe amnesia, Ryland slowly pieces together his identity while forming an extraordinary partnership with an unexpected alien ally in the dark depths of space.'),
(137, 'The Devil Wears Prada 2', 'The iconic high-fashion comedy-drama returns, exploring how the ruthless publishing world adapts?or clashes?with the modern digital landscape.', 'As traditional print media struggles against the digital wave, legendary Runway magazine editor-in-chief Miranda Priestly finds her powerhouse career facing unprecedented threats. To keep her empire afloat, Miranda is forced to go head-to-head with her former junior assistant Emily, who has since climbed the corporate ladder to become a fierce, high-powered luxury group executive.'),
(138, 'Michael', 'A sprawling and intimate cinematic biography chronicling the meteoric rise, extraordinary artistry, and complex personal life of the legendary King of Pop.', 'From his early, grueling days fronting the Jackson 5 alongside his brothers to his groundbreaking solo career that shattered cultural and musical barriers across the globe, this biographical drama delves deep into the creative genius, perfectionism, and immense pressures that defined Michael Jackson\'s historic life in the spotlight.'),
(139, 'Minions & Monsters', 'Illumination?s lovable yellow henchmen stumble into a hidden realm of classic mythical creatures, sparking uproarious, slapstick chaos.', 'When Gru takes the Minions on a seemingly quiet camping trip near an ancient, mist-shrouded mountain, the mischievous creatures accidentally unlock a portal to a hidden subterranean world populated by clumsy ghouls, grumpy dragons, and friendly monsters. Naturally, utter mayhem ensues as the Minions try to befriend?and accidentally terrorize?the local magical wildlife.');

-- --------------------------------------------------------

--
-- Table structure for table `movie_genres`
--

CREATE TABLE `movie_genres` (
  `movie_genres_id` int NOT NULL,
  `movie_id` int NOT NULL,
  `genre_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movie_genres`
--

INSERT INTO `movie_genres` (`movie_genres_id`, `movie_id`, `genre_id`) VALUES
(1, 118, 4),
(2, 126, 4),
(3, 102, 6),
(4, 102, 8),
(5, 106, 4),
(6, 106, 6),
(7, 25, 3),
(8, 25, 4),
(9, 25, 5),
(10, 25, 8),
(11, 98, 2),
(12, 98, 4),
(13, 98, 6),
(14, 43, 3),
(15, 35, 4),
(16, 125, 4),
(17, 54, 2),
(18, 54, 4),
(19, 54, 8),
(20, 110, 2),
(21, 110, 8),
(22, 130, 2),
(23, 130, 3),
(24, 130, 8),
(25, 58, 4),
(26, 58, 5),
(27, 58, 8),
(28, 27, 4),
(29, 27, 5),
(30, 67, 3),
(31, 67, 7),
(32, 67, 8),
(33, 60, 2),
(34, 60, 7),
(35, 60, 8),
(36, 88, 1),
(37, 88, 7),
(38, 88, 8),
(39, 30, 2),
(40, 30, 4),
(41, 77, 2),
(42, 61, 2),
(43, 61, 8),
(44, 44, 3),
(45, 112, 2),
(46, 112, 4),
(47, 112, 8),
(48, 62, 4),
(49, 62, 7),
(50, 62, 8),
(51, 46, 2),
(52, 46, 3),
(53, 46, 4),
(54, 46, 8),
(55, 49, 4),
(56, 94, 1),
(57, 94, 7),
(58, 48, 3),
(59, 48, 4),
(60, 48, 5),
(61, 116, 4),
(62, 99, 4),
(63, 99, 6),
(64, 76, 2),
(65, 76, 4),
(66, 33, 4),
(67, 38, 3),
(68, 38, 5),
(69, 38, 8),
(70, 103, 6),
(71, 52, 4),
(72, 52, 7),
(73, 52, 8),
(74, 65, 7),
(75, 65, 8),
(76, 100, 4),
(77, 100, 6),
(78, 64, 3),
(79, 64, 7),
(80, 123, 4),
(81, 39, 2),
(82, 39, 3),
(83, 72, 4),
(84, 72, 7),
(85, 72, 8),
(86, 107, 2),
(87, 107, 4),
(88, 107, 8),
(92, 108, 4),
(93, 108, 8),
(94, 78, 2),
(95, 109, 2),
(96, 109, 8),
(97, 28, 4),
(98, 28, 5),
(99, 20, 3),
(100, 20, 4),
(101, 20, 5),
(102, 81, 2),
(103, 121, 4),
(104, 69, 3),
(105, 69, 7),
(106, 69, 8),
(107, 40, 3),
(108, 80, 2),
(109, 41, 3),
(110, 41, 8),
(111, 26, 4),
(112, 26, 5),
(113, 117, 4),
(114, 68, 3),
(115, 68, 7),
(116, 68, 8),
(117, 22, 4),
(118, 22, 5),
(119, 63, 3),
(120, 63, 7),
(121, 53, 4),
(122, 53, 8),
(123, 114, 3),
(124, 114, 4),
(125, 29, 4),
(126, 29, 5),
(127, 56, 2),
(128, 56, 7),
(129, 56, 8),
(130, 23, 4),
(131, 23, 5),
(132, 91, 1),
(133, 91, 2),
(134, 91, 8),
(135, 97, 4),
(136, 97, 6),
(137, 115, 4),
(138, 82, 2),
(139, 82, 8),
(140, 113, 1),
(141, 113, 3),
(142, 113, 7),
(143, 34, 4),
(144, 124, 4),
(145, 122, 4),
(146, 42, 3),
(147, 42, 6),
(148, 32, 4),
(149, 92, 1),
(150, 92, 2),
(151, 92, 7),
(152, 92, 8),
(153, 84, 1),
(154, 84, 2),
(155, 84, 7),
(156, 84, 8),
(157, 83, 1),
(158, 83, 7),
(159, 83, 8),
(160, 57, 2),
(161, 57, 5),
(162, 57, 8),
(163, 127, 4),
(164, 24, 3),
(165, 24, 4),
(166, 24, 5),
(167, 21, 4),
(168, 21, 5),
(169, 36, 3),
(170, 79, 2),
(171, 79, 8),
(172, 120, 4),
(173, 47, 3),
(174, 47, 4),
(175, 101, 6),
(176, 95, 6),
(177, 51, 2),
(178, 51, 4),
(179, 51, 8),
(180, 37, 3),
(181, 128, 1),
(182, 128, 2),
(183, 128, 7),
(184, 70, 2),
(185, 70, 4),
(186, 70, 7),
(187, 85, 1),
(188, 85, 4),
(189, 85, 7),
(190, 74, 2),
(191, 74, 8),
(192, 1, 2),
(193, 1, 4),
(194, 1, 8),
(195, 71, 3),
(196, 71, 5),
(197, 71, 7),
(198, 111, 4),
(199, 111, 8),
(200, 55, 3),
(201, 55, 5),
(202, 55, 8),
(203, 75, 2),
(204, 50, 2),
(205, 50, 4),
(206, 50, 8),
(207, 59, 4),
(208, 59, 5),
(209, 59, 8),
(210, 96, 4),
(211, 96, 6),
(212, 104, 4),
(213, 104, 6),
(214, 131, 4),
(215, 131, 6),
(216, 66, 4),
(217, 66, 5),
(218, 66, 7),
(219, 105, 6),
(220, 105, 8),
(221, 73, 4),
(222, 73, 7),
(223, 73, 8),
(224, 19, 4),
(225, 19, 5),
(226, 31, 2),
(227, 31, 4),
(228, 86, 1),
(229, 86, 3),
(230, 86, 7),
(231, 45, 2),
(232, 45, 3),
(233, 93, 1),
(234, 93, 3),
(235, 93, 7),
(236, 87, 1),
(237, 87, 5),
(238, 87, 7),
(239, 119, 4),
(240, 90, 1),
(241, 90, 4),
(242, 90, 5),
(243, 90, 8),
(244, 129, 1),
(245, 129, 3),
(246, 129, 7),
(247, 132, 2),
(248, 132, 8),
(252, 134, 1),
(253, 134, 3),
(254, 134, 7),
(255, 135, 1),
(256, 135, 3),
(257, 135, 7),
(258, 135, 8),
(259, 136, 4),
(260, 136, 8),
(261, 137, 3),
(262, 137, 4),
(263, 138, 4),
(264, 139, 1),
(265, 139, 3),
(266, 139, 7),
(276, 89, 1),
(277, 89, 3),
(278, 89, 7);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `user_id` int NOT NULL,
  `theme` enum('dark','light') NOT NULL DEFAULT 'dark'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`user_id`, `theme`) VALUES
(1, 'dark'),
(2, 'dark'),
(3, 'dark'),
(4, 'dark');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `date_of_birth` date NOT NULL,
  `join_date` date NOT NULL DEFAULT (curdate()),
  `role` enum('member','admin') NOT NULL DEFAULT 'member'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `date_of_birth`, `join_date`, `role`) VALUES
(1, 'Dest', 'des@mail.com', 'Adminpro123', '7777-07-07', '2026-11-13', 'admin'),
(2, 'Destin', 'dest@mail.com', '$2y$10$ZKyqLlyUs0SjkOgnfkccn.pgsmMcdff3/rqR02muMkid8zGdbZhHW', '2010-02-24', '2026-11-29', 'member'),
(3, 'halo', 'halo@mail.com', '$2y$10$jpoJwBhFsTux/weZsD2ODeJD.1j0tqisTyMcdfuLU352TWs81XjKS', '2000-12-12', '2026-11-29', 'member'),
(4, 'Halohalo', 'hi@mail.com', '$2y$10$eaFNf/7KEdqDMPHMGIDYa.rmZv5igrxOhVSynuPerdUykhMZfqt/K', '2000-10-30', '2026-11-29', 'member');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `actors`
--
ALTER TABLE `actors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `movie_id` (`movie_id`);

--
-- Indexes for table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movies_head`
--
ALTER TABLE `movies_head`
  ADD PRIMARY KEY (`movie_id`),
  ADD UNIQUE KEY `cover_path` (`cover_path`);

--
-- Indexes for table `movie_actors`
--
ALTER TABLE `movie_actors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `actor_id` (`actor_id`);

--
-- Indexes for table `movie_categories`
--
ALTER TABLE `movie_categories`
  ADD PRIMARY KEY (`movie_categories_id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `movie_details`
--
ALTER TABLE `movie_details`
  ADD PRIMARY KEY (`head_id`);

--
-- Indexes for table `movie_genres`
--
ALTER TABLE `movie_genres`
  ADD PRIMARY KEY (`movie_genres_id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `genre_id` (`genre_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `actors`
--
ALTER TABLE `actors`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `movies_head`
--
ALTER TABLE `movies_head`
  MODIFY `movie_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- AUTO_INCREMENT for table `movie_actors`
--
ALTER TABLE `movie_actors`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=262;

--
-- AUTO_INCREMENT for table `movie_categories`
--
ALTER TABLE `movie_categories`
  MODIFY `movie_categories_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=244;

--
-- AUTO_INCREMENT for table `movie_genres`
--
ALTER TABLE `movie_genres`
  MODIFY `movie_genres_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=279;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies_head` (`movie_id`);

--
-- Constraints for table `movie_actors`
--
ALTER TABLE `movie_actors`
  ADD CONSTRAINT `movie_actors_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies_head` (`movie_id`),
  ADD CONSTRAINT `movie_actors_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `actors` (`id`);

--
-- Constraints for table `movie_categories`
--
ALTER TABLE `movie_categories`
  ADD CONSTRAINT `movie_categories_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies_head` (`movie_id`),
  ADD CONSTRAINT `movie_categories_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `movie_details`
--
ALTER TABLE `movie_details`
  ADD CONSTRAINT `movie_details_ibfk_1` FOREIGN KEY (`head_id`) REFERENCES `movies_head` (`movie_id`);

--
-- Constraints for table `movie_genres`
--
ALTER TABLE `movie_genres`
  ADD CONSTRAINT `movie_genres_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies_head` (`movie_id`),
  ADD CONSTRAINT `movie_genres_ibfk_2` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`);

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
