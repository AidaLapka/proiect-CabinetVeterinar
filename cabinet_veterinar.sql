-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 12:21 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cabinet_veterinar`
--

-- --------------------------------------------------------

--
-- Table structure for table `accesorii`
--

CREATE TABLE `accesorii` (
  `id_accesoriu` int(11) NOT NULL,
  `denumire` varchar(100) NOT NULL,
  `categorie` varchar(50) NOT NULL,
  `id_furnizor` int(11) NOT NULL,
  `producator` varchar(100) DEFAULT NULL,
  `pret_achizitie` decimal(10,2) NOT NULL,
  `pret_vanzare` decimal(10,2) NOT NULL,
  `stoc_minim` int(11) NOT NULL DEFAULT 3,
  `unitate_masura` varchar(20) NOT NULL DEFAULT 'buc',
  `activ` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accesorii`
--

INSERT INTO `accesorii` (`id_accesoriu`, `denumire`, `categorie`, `id_furnizor`, `producator`, `pret_achizitie`, `pret_vanzare`, `stoc_minim`, `unitate_masura`, `activ`) VALUES
(1, 'Hrana uscata gastrointestinal Royal Canin 2kg', 'Hrana & Diete', 1, 'Royal Canin', 65.00, 110.00, 5, 'buc', 1),
(2, 'Hrana hipoalergenica Hill\'s Prescription Diet 1.5kg', 'Hrana & Diete', 1, 'Hill\'s', 75.00, 125.00, 4, 'buc', 1),
(3, 'Lesa retractabila automata Flexi New Classic 5m', 'Lese & Zgarzi', 3, 'Flexi', 40.00, 75.00, 3, 'buc', 1),
(4, 'Zgarda reglabila din piele naturala marime L', 'Lese & Zgarzi', 3, 'Hunter', 35.00, 65.00, 2, 'buc', 1),
(5, 'Cusca transport animale talie medie Skudo 3', 'Transport & Custi', 5, 'MPS Skudo', 90.00, 160.00, 2, 'buc', 1),
(6, 'Sampon dermatologic antiseptic cu clorhexidina 200ml', 'Igiena & Cosmetica', 2, 'Ceva Sante', 28.00, 52.00, 5, 'buc', 1),
(7, 'Solutie igiena oculara si auriculara Optixcare 100ml', 'Igiena & Cosmetica', 2, 'Aventix', 22.00, 45.00, 4, 'buc', 1),
(8, 'Ansamblu de joaca si sisal zgariat pentru pisici 60cm', 'Jucarii & Confort', 5, 'Trixie', 55.00, 95.00, 2, 'buc', 1),
(9, 'Jucarie interactiva inteligenta KONG Classic L', 'Jucarii & Confort', 3, 'KONG', 32.00, 58.00, 3, 'buc', 1),
(10, 'Perie profesionala pentru descalcit Furminator M/L', 'Igiena & Cosmetica', 5, 'Furminator', 50.00, 95.00, 3, 'buc', 1);

-- --------------------------------------------------------

--
-- Table structure for table `animale`
--

CREATE TABLE `animale` (
  `id_animal` int(11) NOT NULL,
  `id_proprietar` int(11) NOT NULL,
  `nume` varchar(50) NOT NULL,
  `specie` varchar(50) NOT NULL,
  `rasa` varchar(50) DEFAULT NULL,
  `sex` varchar(10) NOT NULL,
  `data_nasterii` date DEFAULT NULL,
  `greutate` decimal(5,2) DEFAULT NULL,
  `microcip` varchar(50) DEFAULT NULL,
  `observatii` text DEFAULT NULL
) ;

--
-- Dumping data for table `animale`
--

INSERT INTO `animale` (`id_animal`, `id_proprietar`, `nume`, `specie`, `rasa`, `sex`, `data_nasterii`, `greutate`, `microcip`, `observatii`) VALUES
(1, 1, 'Max', 'Caine', 'Labrador Retriever', 'Masculin', '2021-04-10', 28.50, '642098100123456', 'Vaccinat la zi, temperament bland'),
(2, 1, 'Bella', 'Pisica', 'British Shorthair', 'Feminin', '2022-08-15', 4.20, '642098100654321', 'Alergie usoara la cereale'),
(3, 2, 'Rex', 'Caine', 'Ciobanesc German', 'Masculin', '2020-02-01', 34.00, '642098100987654', 'Risc de displazie coxofemurala'),
(4, 3, 'Milo', 'Pisica', 'Europeana', 'Masculin', '2023-01-20', 3.80, '642098100456789', 'Castrat'),
(5, 2, 'Luna', 'Pisica', 'Siameza', 'Feminin', '2023-05-14', 3.40, '642098100111222', 'Sterilizata, microcipata'),
(6, 3, 'Rocky', 'Caine', 'Beagle', 'Masculin', '2021-11-20', 14.50, '642098100333444', 'Energic, predispus la alergii'),
(7, 4, 'Oscar', 'Caine', 'Golden Retriever', 'Masculin', '2022-03-10', 31.00, '642098100555666', 'Carnet complet, bland'),
(8, 5, 'Cleo', 'Pisica', 'Persana', 'Feminin', '2020-09-05', 4.10, '642098100777888', 'Blana lunga, necesita toaletaj periodic'),
(9, 5, 'Simba', 'Pisica', 'Birmaneza', 'Masculin', '2023-02-18', 3.90, '642098100888999', 'Vaccinat la zi'),
(10, 6, 'Bruno', 'Caine', 'Boxer', 'Masculin', '2019-07-25', 30.50, '642098100222333', 'Temperament vioi'),
(11, 7, 'Daisy', 'Caine', 'Bichon Maltez', 'Feminin', '2022-12-01', 4.50, '642098100444555', 'Sensibilitate digestiva'),
(12, 7, 'Toby', 'Caine', 'Teckel', 'Masculin', '2021-06-15', 8.20, '642098100666777', 'Risc probleme coloana vertebrala'),
(13, 7, 'Maya', 'Pisica', 'Ragdoll', 'Feminin', '2023-04-12', 3.60, '642098100999000', 'Docila si prietenoasa'),
(14, 8, 'Thor', 'Caine', 'Rottweiler', 'Masculin', '2021-08-08', 42.00, '642098100123789', 'Caine de paza, robust'),
(15, 8, 'Felix', 'Pisica', 'Europeana', 'Masculin', '2022-10-10', 4.00, '642098100987321', 'Castrat');

-- --------------------------------------------------------

--
-- Table structure for table `comenzi_aprovizionare`
--

CREATE TABLE `comenzi_aprovizionare` (
  `id_comanda` int(11) NOT NULL,
  `id_furnizor` int(11) NOT NULL,
  `id_utilizator` int(11) NOT NULL,
  `data_comanda` date NOT NULL,
  `data_receptie` date DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Plasata',
  `observatii` text DEFAULT NULL
) ;

--
-- Dumping data for table `comenzi_aprovizionare`
--

INSERT INTO `comenzi_aprovizionare` (`id_comanda`, `id_furnizor`, `id_utilizator`, `data_comanda`, `data_receptie`, `status`, `observatii`) VALUES
(1, 1, 1, '2026-11-01', '2026-11-04', 'Receptionata', 'Comanda lunara reaprovizionare farmacie'),
(2, 2, 1, '2026-11-11', NULL, 'Plasata', 'Comanda urgenta stoc antiparazitare'),
(3, 3, 1, '2026-10-18', '2026-10-21', 'Receptionata', 'Aprovizionare antibiotice si hemostatice'),
(4, 4, 4, '2026-10-25', '2026-10-28', 'Receptionata', 'Receptie vaccinuri si antiparazitare speciale'),
(5, 1, 1, '2026-11-02', '2026-11-05', 'Receptionata', 'Comanda saptamanala uzuala consumabile'),
(6, 5, 5, '2026-11-07', '2026-11-10', 'Receptionata', 'Livrare medicatie cardiologica si perfuzabile'),
(7, 2, 1, '2026-11-12', '2026-11-15', 'Receptionata', 'Reaprovizionare solutii otice si unguente'),
(8, 3, 4, '2026-11-14', NULL, 'Plasata', 'Comanda transmisa prin email, in asteptare confirmare'),
(9, 4, 1, '2026-11-16', NULL, 'In tranzit', 'Comanda de urgenta pentru Cerenia flacoane (stoc 0)'),
(10, 5, 5, '2026-11-17', NULL, 'Plasata', 'Comanda suplimentara vitamine si antiinflamatoare');

-- --------------------------------------------------------

--
-- Table structure for table `consultatii`
--

CREATE TABLE `consultatii` (
  `id_consultatie` int(11) NOT NULL,
  `id_animal` int(11) NOT NULL,
  `id_medic` int(11) NOT NULL,
  `id_programare` int(11) DEFAULT NULL,
  `data_consultatie` datetime NOT NULL DEFAULT current_timestamp(),
  `simptome` text DEFAULT NULL,
  `observatii` text DEFAULT NULL,
  `greutate` decimal(5,2) DEFAULT NULL,
  `recomandari` text DEFAULT NULL
) ;

--
-- Dumping data for table `consultatii`
--

INSERT INTO `consultatii` (`id_consultatie`, `id_animal`, `id_medic`, `id_programare`, `data_consultatie`, `simptome`, `observatii`, `greutate`, `recomandari`) VALUES
(1, 1, 1, 1, '2026-11-10 10:15:00', 'Prurit auricular marcat, durere la palpare baza urechii', 'Conduct auditiv extern congestionat bilateral, cerumen abundent', 28.60, 'Tratament topic cu Otisan 7 zile, lavaj auricular si revenire'),
(2, 2, 2, 2, '2026-11-10 11:45:00', 'Control profilactic pentru administrare vaccin', 'Stare generala excelenta, mucoase roz, temperatura 38.4C', 4.25, 'Administrat vaccin Tricat, monitorizare 24h impotriva reactiilor'),
(3, 5, 2, 5, '2026-11-11 09:15:00', 'Control periodic si vaccinare', 'Stare generala foarte buna, afebril, mucoase roz', 3.40, 'Administrat vaccin polivalent felin Tricat'),
(4, 7, 1, 6, '2026-11-11 11:20:00', 'Schiopatat membru anterior stang', 'Durere la extensie cot stang, edem discret articular', 31.00, 'Antiinflamator nesteroidian, repaus fizic 10 zile'),
(5, 8, 3, 7, '2026-11-12 10:15:00', 'Tuse uscata, respiratie accelerata, letargie', 'Suflu sistolic grad III/VI la auscultatie cardiaca', 4.10, 'Ecocardiografie efectuata si tratament suportiv cardiac'),
(6, 11, 2, 8, '2026-11-12 14:20:00', 'Prurit marcat, alopecie dorso-lombara', 'Prezenta cruste, leziuni de grataj si semne de purici', 4.50, 'Tratament antiparazitar complet si sampon antiseptic'),
(7, 12, 4, 9, '2026-11-12 16:30:00', 'Cifoza toraco-lombara, refuz deplasare scari', 'Sensibilitate marcata la palpare L2-L4, luxatie patela', 8.20, 'Antiinflamator si condroprotector, evitare sarituri'),
(8, 9, 2, 10, '2026-11-13 09:45:00', 'Control profilactic pentru imunizare', 'Parametri clinici fiziologici, apt pentru imunizare', 3.90, 'Vaccinare polivalenta felina, rapel la 1 an'),
(9, 10, 1, 11, '2026-11-13 15:30:00', 'Halitoza severa, depozite masive de tartru', 'Gingivita marginala, sangerare usoara la sondare', 30.50, 'Detartraj cu ultrasunete si lustruire efectuate cu succes'),
(10, 13, 3, 12, '2026-11-15 11:45:00', 'Evaluare anuala de rasa, murmur cardiac discret', 'Fara aritmii, contractilitate miocardica normala', 3.60, 'Reevaluare periodica peste 6 luni'),
(11, 14, 1, NULL, '2026-11-14 19:20:00', 'URGENTA MAJORA: Ingestie accidentala otrava de soareci (rodenticid), hematemeza si paloare', 'Mucoase palide, timp reumplere capilara prelungit, puls slab', 42.00, 'Terapie intensiva urgenta: perfuzie i.v., spalatura, Vitamina K1 injectabil'),
(12, 6, 4, NULL, '2026-11-16 21:00:00', 'URGENTA: Plaga muscata profunda la nivel cervical in urma unei altercatii', 'Plaga anfractuoasa 5cm, hemoragie activa moderata', 14.50, 'Hemostaza urgenta, toaleta chirurgicala, sutura si antibiotic'),
(13, 1, 1, NULL, '2026-11-20 10:00:00', 'Control periodic post-adoptie. Proprietarul doreste evaluarea starii generale.', 'Examinare clinica completa: cord, pulmon, cavitate orala normale. Animal vioi, normoponderal.', 28.60, 'Animal sanatos clinic. Nu necesita tratament medicamentos. Recomandata hrana premium si miscare zilnica.'),
(14, 8, 2, NULL, '2026-11-21 15:30:00', 'Control de rutina pentru toaletaj unghii si verificare urechi.', 'Canale auriculare curate, fara secretii. Unghii scurtate. Fara semne de patologie.', 4.15, 'Stare generala excelenta. Fara medicatie prescrisa. Se recomanda mentinerea periajului saptamanal.');

-- --------------------------------------------------------

--
-- Table structure for table `consultatii_diagnostice`
--

CREATE TABLE `consultatii_diagnostice` (
  `id_consultatie` int(11) NOT NULL,
  `id_diagnostic` int(11) NOT NULL,
  `observatii` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultatii_diagnostice`
--

INSERT INTO `consultatii_diagnostice` (`id_consultatie`, `id_diagnostic`, `observatii`) VALUES
(1, 1, 'Forma eritemato-ceruminoasa acuta'),
(2, 4, 'Pacient perfect apt pentru imunizare'),
(3, 4, 'Stare sanatoasa constatata la evaluarea pre-vaccinare'),
(4, 12, 'Luxatie patelara gradul 2 asociata cu durere la efort'),
(5, 8, 'Suflu sistolic asociat cu sindrom brahicefalic'),
(6, 3, 'Dermatita alergica severa la muscatura de purice (DAP)'),
(6, 11, 'Pododermatita secundara pruritului si linsului excesiv'),
(7, 12, 'Luxatie de patela gradul 2 cu jena dureroasa acuta'),
(8, 4, 'Pacient sanatos clinic apt de imunizare'),
(9, 5, 'Tartru dentar gradul 2 insotit de gingivita'),
(10, 4, 'Cord compensat, fara anomalii structurale semnificative'),
(11, 9, 'DIAGNOSTIC DE URGENTA: Intoxicatie acuta cu rodenticid cumarinic'),
(12, 1, 'Plaga traumatica muscata cu risc de suprainfectie');

-- --------------------------------------------------------

--
-- Table structure for table `consultatii_medicamente`
--

CREATE TABLE `consultatii_medicamente` (
  `id_consultatie` int(11) NOT NULL,
  `id_medicament` int(11) NOT NULL,
  `tip_utilizare` varchar(30) NOT NULL DEFAULT 'Prescris',
  `cantitate` decimal(8,2) NOT NULL,
  `doza` varchar(50) DEFAULT NULL,
  `frecventa` varchar(50) DEFAULT NULL,
  `durata` varchar(50) DEFAULT NULL,
  `observatii` text DEFAULT NULL
) ;

--
-- Dumping data for table `consultatii_medicamente`
--

INSERT INTO `consultatii_medicamente` (`id_consultatie`, `id_medicament`, `tip_utilizare`, `cantitate`, `doza`, `frecventa`, `durata`, `observatii`) VALUES
(1, 2, 'Prescris', 1.00, '4 picaturi / ureche', 'De 2 ori / zi', '7 zile', 'A se curata urechea inainte de instilare'),
(3, 5, 'Administrat', 1.00, '1 doza s.c.', 'Doza unica', '1 zi', 'Vaccin Nobivac Tricat Trio administrat'),
(4, 11, 'Prescris', 1.00, '1 comprimat / zi', 'O data / zi', '10 zile', 'Rimadyl administrat dupa hrana'),
(5, 13, 'Prescris', 1.00, '1 capsula de 2 ori/zi', 'De 2 ori / zi', '30 zile', 'Vetmedin pe stomacul gol'),
(6, 7, 'Administrat', 1.00, '1 tableta', 'Doza unica', '1 luna', 'Simparica Trio protectie purici'),
(6, 12, 'Prescris', 1.00, '1 pipeta', 'Doza unica', '1 luna', 'Advocate spot-on'),
(7, 3, 'Prescris', 1.00, '0.5ml suspensie', 'O data / zi', '7 zile', 'Meloxidyl suspensie orala'),
(8, 4, 'Administrat', 1.00, '1 doza s.c.', 'Doza unica', '1 zi', 'Nobivac Tricat imunizare'),
(10, 14, 'Prescris', 1.00, '1 comprimat', 'Doza unica', '1 zi', 'Cestal Plus deparazitare preventiva'),
(11, 9, 'Administrat', 3.00, '2 fiole initial + 1 fiola', 'La 12 ore', '3 zile', 'Vitamina K1 antidot intoxicatie'),
(11, 10, 'Administrat', 1.00, '1ml injectabil', 'La nevoie', '1 zi', 'Cerenia antiemetic injectat'),
(12, 1, 'Prescris', 1.00, '1 comprimat / 12h', 'De 2 ori / zi', '7 zile', 'Amoxicilina rezerva'),
(12, 6, 'Prescris', 1.00, '1 tableta', 'Doza unica', '3 luni', 'Bravecto antiparazitar extern'),
(12, 8, 'Prescris', 1.00, '1 comprimat de 2 ori/zi', 'De 2 ori / zi', '14 zile', 'Synulox antibiotic post-operator'),
(12, 15, 'Administrat', 1.00, '0.5ml injectabil', 'Doza unica', '1 zi', 'Dexamed antiinflamator');

-- --------------------------------------------------------

--
-- Table structure for table `consultatii_servicii`
--

CREATE TABLE `consultatii_servicii` (
  `id_consultatie` int(11) NOT NULL,
  `id_serviciu` int(11) NOT NULL,
  `cantitate` int(11) NOT NULL DEFAULT 1,
  `pret_aplicat` decimal(10,2) NOT NULL,
  `observatii` varchar(255) DEFAULT NULL
) ;

--
-- Dumping data for table `consultatii_servicii`
--

INSERT INTO `consultatii_servicii` (`id_consultatie`, `id_serviciu`, `cantitate`, `pret_aplicat`, `observatii`) VALUES
(1, 1, 1, 100.00, 'Consultatie generala efectuata'),
(1, 6, 1, 50.00, 'Toaletaj auricular complet'),
(2, 1, 1, 100.00, 'Consultatie clinica pre-vaccinare'),
(3, 4, 1, 110.00, 'Vaccinare felina polivalenta'),
(3, 7, 1, 80.00, 'Microcipare si emitere carnet sanatate'),
(4, 1, 1, 100.00, 'Consultatie generala ortopedica'),
(4, 11, 1, 30.00, 'Administrare analgezic injectabil'),
(5, 1, 1, 100.00, 'Consultatie cardiologica specializata'),
(5, 8, 1, 150.00, 'Ecografie cardiaca si abdominala'),
(5, 9, 1, 140.00, 'Profil biochimic complet pre-terapie'),
(6, 1, 1, 100.00, 'Consultatie generala dermatologica'),
(7, 1, 1, 100.00, 'Consultatie ortopedie si evaluare patela'),
(8, 4, 1, 110.00, 'Vaccinare polivalenta felina'),
(9, 5, 1, 250.00, 'Detartraj ultrasonic si polizare dentara'),
(10, 8, 1, 150.00, 'Ecografie de control si evaluare cavitate toracica'),
(11, 2, 1, 180.00, 'Consultatie de urgenta majora (triaj critic)'),
(11, 9, 1, 140.00, 'Coagulograma si profil hemostaza de urgenta'),
(11, 10, 1, 120.00, 'Terapie intensiva si perfuzie reechilibrare i.v.'),
(11, 11, 2, 60.00, 'Administrare injectabila antidot Vitamina K1'),
(12, 2, 1, 180.00, 'Consultatie de urgenta traumatologie'),
(12, 11, 1, 30.00, 'Administrare antibiotic injectabil post-operator'),
(13, 1, 1, 80.00, 'Control general post-adoptie'),
(14, 1, 1, 80.00, 'Evaluare de rutina'),
(14, 7, 1, 70.00, 'Toaletaj auricular si scurtat unghii');

-- --------------------------------------------------------

--
-- Table structure for table `detalii_comanda`
--

CREATE TABLE `detalii_comanda` (
  `id_detaliu_comanda` int(11) NOT NULL,
  `id_comanda` int(11) NOT NULL,
  `id_medicament` int(11) NOT NULL,
  `cantitate` int(11) NOT NULL,
  `pret_unitar` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `detalii_comanda`
--

INSERT INTO `detalii_comanda` (`id_detaliu_comanda`, `id_comanda`, `id_medicament`, `cantitate`, `pret_unitar`) VALUES
(1, 1, 1, 20, 50.00),
(2, 1, 4, 25, 40.00),
(3, 2, 6, 15, 110.00),
(4, 3, 8, 25, 42.00),
(5, 3, 9, 10, 68.00),
(6, 4, 11, 20, 75.00),
(7, 4, 12, 30, 52.00),
(8, 5, 1, 15, 50.00),
(9, 5, 3, 10, 58.00),
(10, 6, 13, 15, 115.00),
(11, 6, 15, 10, 48.00),
(12, 7, 2, 12, 35.00),
(13, 7, 7, 15, 46.00),
(14, 8, 8, 20, 42.00),
(15, 8, 14, 30, 30.00),
(16, 9, 10, 15, 125.00),
(17, 10, 9, 10, 68.00),
(18, 10, 11, 15, 75.00);

-- --------------------------------------------------------

--
-- Table structure for table `detalii_factura`
--

CREATE TABLE `detalii_factura` (
  `id_detaliu_factura` int(11) NOT NULL,
  `id_factura` int(11) NOT NULL,
  `id_serviciu` int(11) DEFAULT NULL,
  `id_medicament` int(11) DEFAULT NULL,
  `id_accesoriu` int(11) DEFAULT NULL,
  `descriere` varchar(255) NOT NULL,
  `cantitate` decimal(8,2) NOT NULL DEFAULT 1.00,
  `pret_unitar` decimal(10,2) NOT NULL,
  `valoare` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `detalii_factura`
--

INSERT INTO `detalii_factura` (`id_detaliu_factura`, `id_factura`, `id_serviciu`, `id_medicament`, `id_accesoriu`, `descriere`, `cantitate`, `pret_unitar`, `valoare`) VALUES
(1, 1, 1, NULL, NULL, 'Serviciu: Consultatie generala', 1.00, 100.00, 100.00),
(2, 1, 6, NULL, NULL, 'Serviciu: Toaletaj auricular si curatare', 1.00, 50.00, 50.00),
(3, 1, NULL, 2, NULL, 'Medicament: Otisan Solutie Otica 20ml', 1.00, 45.00, 45.00),
(4, 2, 1, NULL, NULL, 'Serviciu: Consultatie generala', 1.00, 100.00, 100.00),
(5, 3, 4, NULL, NULL, 'Serviciu: Vaccinare polivalenta felina', 1.00, 110.00, 110.00),
(6, 3, 7, NULL, NULL, 'Serviciu: Microcipare si emitere carnet', 1.00, 80.00, 80.00),
(7, 4, 1, NULL, NULL, 'Serviciu: Consultatie generala ortopedica', 1.00, 100.00, 100.00),
(8, 4, 11, NULL, NULL, 'Serviciu: Manopera administrare tratament injectabil', 1.00, 30.00, 30.00),
(9, 4, NULL, 11, NULL, 'Medicament: Rimadyl 50mg comprimate', 1.00, 95.00, 95.00),
(10, 5, 1, NULL, NULL, 'Serviciu: Consultatie cardiologica specializata', 1.00, 100.00, 100.00),
(11, 5, 8, NULL, NULL, 'Serviciu: Ecografie cardiaca si abdominala', 1.00, 150.00, 150.00),
(12, 5, 9, NULL, NULL, 'Serviciu: Profil biochimic complet laborator', 1.00, 140.00, 140.00),
(13, 5, NULL, 13, NULL, 'Medicament: Vetmedin 2.5mg capsule', 1.00, 145.00, 145.00),
(14, 6, 1, NULL, NULL, 'Serviciu: Consultatie generala dermatologica', 1.00, 100.00, 100.00),
(15, 6, NULL, 7, NULL, 'Medicament: Simparica Trio 10-20kg', 1.00, 60.00, 60.00),
(16, 6, NULL, 12, NULL, 'Medicament: Advocate Solutie Spot-on', 1.00, 70.00, 70.00),
(17, 7, 1, NULL, NULL, 'Serviciu: Consultatie generala', 1.00, 100.00, 100.00),
(18, 7, NULL, 3, NULL, 'Medicament: Meloxidyl 1.5mg/ml suspensie', 1.00, 75.00, 75.00),
(19, 8, 4, NULL, NULL, 'Serviciu: Vaccinare polivalenta felina', 1.00, 110.00, 110.00),
(20, 9, 5, NULL, NULL, 'Serviciu: Detartraj cu ultrasunete', 1.00, 250.00, 250.00),
(21, 10, 8, NULL, NULL, 'Serviciu: Ecografie de control', 1.00, 150.00, 150.00),
(22, 10, NULL, 14, NULL, 'Medicament: Cestal Plus comprimate', 1.00, 40.00, 40.00),
(23, 11, 2, NULL, NULL, 'Serviciu: Consultatie de urgenta (triaj critic)', 1.00, 180.00, 180.00),
(24, 11, 10, NULL, NULL, 'Serviciu: Terapie intensiva si perfuzie urgenta', 1.00, 120.00, 120.00),
(25, 11, 9, NULL, NULL, 'Serviciu: Coagulograma si profil hemostaza', 1.00, 140.00, 140.00),
(26, 11, 11, NULL, NULL, 'Serviciu: Manopera administrare tratament injectabil', 2.00, 30.00, 60.00),
(27, 11, NULL, 9, NULL, 'Medicament: Vitamina K1 injectabila (3 fiole)', 3.00, 85.00, 255.00),
(28, 11, NULL, 10, NULL, 'Medicament: Cerenia 10mg/ml solutie urgenta', 1.00, 160.00, 160.00),
(29, 12, 2, NULL, NULL, 'Serviciu: Consultatie de urgenta traumatologie', 1.00, 180.00, 180.00),
(30, 12, 11, NULL, NULL, 'Serviciu: Manopera injectabila si hemostaza', 1.00, 30.00, 30.00),
(31, 12, NULL, 8, NULL, 'Medicament: Synulox 50mg comprimate', 1.00, 55.00, 55.00),
(32, 12, NULL, 15, NULL, 'Medicament: Dexamed 4mg/ml injectabil', 1.00, 65.00, 65.00);

-- --------------------------------------------------------

--
-- Table structure for table `diagnostice`
--

CREATE TABLE `diagnostice` (
  `id_diagnostic` int(11) NOT NULL,
  `denumire` varchar(100) NOT NULL,
  `descriere` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diagnostice`
--

INSERT INTO `diagnostice` (`id_diagnostic`, `denumire`, `descriere`) VALUES
(1, 'Otita externa bacteriana', 'Inflamatie a conductului auditiv extern insotita de secretii si prurit intens'),
(2, 'Gastroenterita acuta', 'Inflamatie gastrointestinala acuta manifestata prin voma, diaree si apatie'),
(3, 'Dermatita alergica la purici (DAP)', 'Reactie cutanata de hipersensibilitate la muscatura de purice'),
(4, 'Stare clinica sanatoasa', 'Control periodic fara modificari morfologice sau fiziologice patologice'),
(5, 'Tartru dentar gradul 2', 'Depozite moderate de tartru supra si subgingival cu gingivita usoara'),
(6, 'Insuficienta renala cronica felina', 'Afectare progresiva a functiei de filtrare renala la pisicile senioare'),
(7, 'Parvoviroza canina', 'Infectie virala acuta cu tropism digestiv si miocardic la tineret'),
(8, 'Sindrom obstructiv respirator brahicefalic', 'Malformatii anatomice ale cailor aeriene superioare la rasele brahicefalice'),
(9, 'Intoxicatie acuta cu rodenticid anticoagulant', 'Ingestie accidentala de substante cumarinice cu risc hemoragic sever'),
(10, 'Conjunctivita foliculara bilaterala', 'Inflamatie a conjunctivei palpebrale cu hipertrofie a foliculilor limfatici'),
(11, 'Pododermatita interdigitala', 'Leziuni eritematoase si pustuloase la nivelul spatiilor interdigitale'),
(12, 'Luxatie de patela gradul 2', 'Deplasare intermitenta a rotulei din santul trohleean femural'),
(13, 'Dermatofitoza felina', 'Infectie fungica cutanata cauzata de Microsporum canis'),
(14, 'Cistita idiopatica felina', 'Inflamatie non-bacteriana a vezicii urinare declansata frecvent de stres'),
(15, 'Giardioza intestinala canina', 'Parazitoza protozoara manifestata prin scaune moi si malabsorbtie');

-- --------------------------------------------------------

--
-- Table structure for table `facturi`
--

CREATE TABLE `facturi` (
  `id_factura` int(11) NOT NULL,
  `id_proprietar` int(11) NOT NULL,
  `id_animal` int(11) DEFAULT NULL,
  `id_consultatie` int(11) DEFAULT NULL,
  `data_facturii` date NOT NULL,
  `valoare_totala` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(30) NOT NULL DEFAULT 'Emisa'
) ;

--
-- Dumping data for table `facturi`
--

INSERT INTO `facturi` (`id_factura`, `id_proprietar`, `id_animal`, `id_consultatie`, `data_facturii`, `valoare_totala`, `status`) VALUES
(1, 1, 1, 1, '2026-11-10', 195.00, 'Achitata'),
(2, 2, 2, 2, '2026-11-10', 100.00, 'Achitata'),
(3, 2, 5, 3, '2026-11-11', 190.00, 'Achitata'),
(4, 4, 7, 4, '2026-11-11', 225.00, 'Achitata'),
(5, 5, 8, 5, '2026-11-12', 535.00, 'Achitata'),
(6, 7, 11, 6, '2026-11-12', 230.00, 'Achitata'),
(7, 7, 12, 7, '2026-11-12', 175.00, 'Achitata'),
(8, 5, 9, 8, '2026-11-13', 110.00, 'Achitata'),
(9, 6, 10, 9, '2026-11-13', 250.00, 'Achitata'),
(10, 7, 13, 10, '2026-11-15', 190.00, 'Achitata'),
(11, 8, 14, 11, '2026-11-14', 915.00, 'Achitata partial'),
(12, 3, 6, 12, '2026-11-16', 330.00, 'Achitata');

-- --------------------------------------------------------

--
-- Table structure for table `furnizori`
--

CREATE TABLE `furnizori` (
  `id_furnizor` int(11) NOT NULL,
  `denumire` varchar(100) NOT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `adresa` varchar(255) DEFAULT NULL,
  `cod_fiscal` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `furnizori`
--

INSERT INTO `furnizori` (`id_furnizor`, `denumire`, `telefon`, `email`, `adresa`, `cod_fiscal`) VALUES
(1, 'VetDistribution Transilvania SRL', '0264123456', 'comenzi@vetdistrib.ro', 'Str. Muncii 80, Cluj-Napoca', 'RO18293041'),
(2, 'PharmaPet Distribution SRL', '0219876543', 'vanzari@pharmapet.ro', 'Soseaua Odaii 22, Bucuresti', 'RO24567890'),
(3, 'AltiVet Distribution SRL', '0256112233', 'comenzi@altivet.ro', 'Str. Industriei 14, Timisoara', 'RO31456980'),
(4, 'Bioveta Romania SRL', '0268445566', 'vanzari@bioveta.ro', 'Str. Lunga 89, Brasov', 'RO28741235'),
(5, 'Maravet Pharma SA', '0262211990', 'office@maravet.com', 'Str. Marasesti 12, Baia Mare', 'RO14253689');

-- --------------------------------------------------------

--
-- Table structure for table `medicamente`
--

CREATE TABLE `medicamente` (
  `id_medicament` int(11) NOT NULL,
  `denumire` varchar(100) NOT NULL,
  `categorie` varchar(50) DEFAULT NULL,
  `producator` varchar(100) DEFAULT NULL,
  `forma` varchar(50) DEFAULT NULL,
  `unitate_masura` varchar(20) NOT NULL,
  `pret` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stoc_minim` int(11) NOT NULL DEFAULT 0,
  `activ` tinyint(1) NOT NULL DEFAULT 1
) ;

--
-- Dumping data for table `medicamente`
--

INSERT INTO `medicamente` (`id_medicament`, `denumire`, `categorie`, `producator`, `forma`, `unitate_masura`, `pret`, `stoc_minim`, `activ`) VALUES
(1, 'Amoxicilina + Acid Clavulanic 250mg', 'Antibiotic', 'Zoetis', 'Comprimate', 'cutie', 65.00, 10, 1),
(2, 'Otisan Solutie Otica', 'Antibacterian si Antifungic', 'Ceva Sante', 'Flacon 20ml', 'flacon', 45.00, 5, 1),
(3, 'Meloxidyl 1.5mg/ml', 'Antiinflamator nesteroidian', 'Ceva Sante', 'Suspensie orala', 'flacon', 75.00, 8, 1),
(4, 'Nobivac DHPPi', 'Vaccin canin', 'MSD Animal Health', 'Flacon monodozat', 'doza', 55.00, 15, 1),
(5, 'Nobivac Tricat Trio', 'Vaccin felin', 'MSD Animal Health', 'Flacon monodozat', 'doza', 50.00, 15, 1),
(6, 'Bravecto Canin 20-40kg', 'Antiparazitar intern si extern', 'MSD Animal Health', 'Tableta masticabila', 'buc', 135.00, 12, 1),
(7, 'Simparica Trio 10-20kg', 'Antiparazitar complet cu spectru larg', 'Zoetis', 'Tableta masticabila', 'buc', 60.00, 10, 1),
(8, 'Synulox 50mg comprimate palatabile', 'Antibiotic', 'Zoetis', 'Comprimate', 'cutie', 55.00, 10, 1),
(9, 'Vitamina K1 injectabila 10mg/ml', 'Antidot / Hemostatic', 'Richter Pharma', 'Fiole', 'cutie', 85.00, 5, 1),
(10, 'Cerenia 10mg/ml solutie injectabila', 'Antiemetic', 'Zoetis', 'Flacon 20ml', 'flacon', 160.00, 4, 1),
(11, 'Rimadyl 50mg comprimate masticabile', 'Antiinflamator', 'Zoetis', 'Comprimate', 'cutie', 95.00, 8, 1),
(12, 'Advocate Solutie Spot-on Pisici', 'Antiparazitar', 'Bayer / Elanco', 'Pipete', 'cutie', 70.00, 12, 1),
(13, 'Vetmedin 2.5mg capsule', 'Cardiologie', 'Boehringer Ingelheim', 'Capsule', 'cutie', 145.00, 6, 1),
(14, 'Cestal Plus comprimate', 'Antiparazitar intern', 'Ceva Sante', 'Comprimate', 'cutie', 40.00, 15, 1),
(15, 'Dexamed 4mg/ml solutie injectabila', 'Corticosteroid', 'Medochemie', 'Flacon 50ml', 'flacon', 65.00, 5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `medici_veterinari`
--

CREATE TABLE `medici_veterinari` (
  `id_medic` int(11) NOT NULL,
  `id_utilizator` int(11) NOT NULL,
  `numar_telefon` varchar(20) DEFAULT NULL,
  `specializare` varchar(100) DEFAULT NULL,
  `numar_autorizatie` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medici_veterinari`
--

INSERT INTO `medici_veterinari` (`id_medic`, `id_utilizator`, `numar_telefon`, `specializare`, `numar_autorizatie`) VALUES
(1, 2, '0721111222', 'Chirurgie si Medicina Interna', 'CMV-CJ-1042'),
(2, 3, '0732333444', 'Dermatologie si Profilaxie', 'CMV-CJ-1088'),
(3, 6, '0745112233', 'Cardiologie si Ecografie Veterinara', 'CMV-CJ-1120'),
(4, 7, '0756334455', 'Ortopedie si Traumatologie Veterinara', 'CMV-CJ-1155');

-- --------------------------------------------------------

--
-- Table structure for table `miscari_stoc`
--

CREATE TABLE `miscari_stoc` (
  `id_miscare` int(11) NOT NULL,
  `id_medicament` int(11) NOT NULL,
  `id_utilizator` int(11) NOT NULL,
  `id_detaliu_comanda` int(11) DEFAULT NULL,
  `tip_miscare` varchar(20) NOT NULL,
  `cantitate` decimal(10,2) NOT NULL,
  `data_miscarii` datetime NOT NULL DEFAULT current_timestamp(),
  `motiv` varchar(255) DEFAULT NULL
) ;

--
-- Dumping data for table `miscari_stoc`
--

INSERT INTO `miscari_stoc` (`id_miscare`, `id_medicament`, `id_utilizator`, `id_detaliu_comanda`, `tip_miscare`, `cantitate`, `data_miscarii`, `motiv`) VALUES
(1, 1, 1, 1, 'Intrare', 20.00, '2026-11-04 14:30:00', 'Receptie marfa comanda aprovizionare #1'),
(2, 4, 1, 2, 'Intrare', 25.00, '2026-11-04 14:35:00', 'Receptie marfa comanda aprovizionare #1'),
(3, 2, 2, NULL, 'Iesire', 1.00, '2026-11-10 10:20:00', 'Consum medical / eliberare tratament consultatia #1'),
(4, 8, 1, 4, 'Intrare', 25.00, '2026-10-21 11:30:00', 'Receptie marfa comanda aprovizionare #3'),
(5, 9, 1, 5, 'Intrare', 10.00, '2026-10-21 11:35:00', 'Receptie marfa comanda aprovizionare #3'),
(6, 11, 4, 6, 'Intrare', 20.00, '2026-10-28 10:15:00', 'Receptie marfa comanda aprovizionare #4'),
(7, 12, 4, 7, 'Intrare', 30.00, '2026-10-28 10:20:00', 'Receptie marfa comanda aprovizionare #4'),
(8, 13, 5, 10, 'Intrare', 15.00, '2026-11-10 14:00:00', 'Receptie marfa comanda aprovizionare #6'),
(9, 11, 2, NULL, 'Iesire', 1.00, '2026-11-11 11:45:00', 'Eliberare reteta consultatia #4 (Rimadyl)'),
(10, 13, 2, NULL, 'Iesire', 1.00, '2026-11-12 10:45:00', 'Consum consultatia cardiologica #5 (Vetmedin)'),
(11, 9, 1, NULL, 'Iesire', 3.00, '2026-11-14 20:00:00', 'Consum protocol urgenta intoxicatie #11 (Vit K1)'),
(12, 8, 4, NULL, 'Iesire', 1.00, '2026-11-16 21:40:00', 'Eliberare antibiotic plaga #12 (Synulox)'),
(13, 14, 1, NULL, 'Ajustare', 1.00, '2026-11-15 17:00:00', 'Casare / tableta deteriorata la inventar');

-- --------------------------------------------------------

--
-- Table structure for table `operatii`
--

CREATE TABLE `operatii` (
  `id_operatie` int(11) NOT NULL,
  `id_animal` int(11) NOT NULL,
  `id_medic` int(11) NOT NULL,
  `id_consultatie` int(11) DEFAULT NULL,
  `denumire_operatie` varchar(100) NOT NULL,
  `tip_operatie` varchar(50) NOT NULL DEFAULT 'Planificata',
  `data_operatie` date NOT NULL,
  `ora_inceput` time DEFAULT NULL,
  `durata_minute` int(11) DEFAULT NULL,
  `tip_anestezie` varchar(50) DEFAULT NULL,
  `rezultat` varchar(50) NOT NULL DEFAULT 'Reusita',
  `observatii` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `operatii`
--

INSERT INTO `operatii` (`id_operatie`, `id_animal`, `id_medic`, `id_consultatie`, `denumire_operatie`, `tip_operatie`, `data_operatie`, `ora_inceput`, `durata_minute`, `tip_anestezie`, `rezultat`, `observatii`) VALUES
(1, 1, 1, 1, 'Detartraj cu ultrasunete si lustruire', 'Planificata', '2026-11-12', '09:00:00', 45, 'Inhalatorie (Isofluran)', 'Reusita', 'Fara complicatii. Recomandata igiena orala saptamanala.'),
(2, 4, 1, NULL, 'Castrare motan (orhidectomie)', 'Planificata', '2026-11-13', '10:30:00', 30, 'Generala injectabila', 'Reusita', 'Recuperare rapida post-anestezica. Purtare guler de protectie 5 zile.'),
(3, 7, 4, 5, 'Osteosinteza fractura diafizara femur drept', 'Planificata', '2026-11-13', '12:00:00', 110, 'Inhalatorie cu monitorizare ATI', 'Reusita', 'Fixare cu placa si 6 suruburi din titan. Control radiologic la 30 zile.'),
(4, 14, 1, 10, 'Laparotomie exploratorie si gastropexie (torsiune)', 'Urgenta', '2026-11-15', '22:15:00', 135, 'Inhalatorie de urgenta + suport volemic', 'Reusita', 'Stomac repozitionat, fara necroza splenica. Pacient stabilizat la ATI.'),
(5, 5, 2, 3, 'Ovariohisterectomie felina (sterilizare)', 'Planificata', '2026-11-16', '11:00:00', 50, 'Generala injectabila', 'Reusita', 'Incizie pe linia mediana alba. Sutura intradermica resorbabila.'),
(6, 10, 4, NULL, 'Artrocentaza si lavaj articular genunchi drept', 'Planificata', '2026-11-17', '14:00:00', 40, 'Sedare profunda + analgezie locala', 'Reusita', 'Lichid sinovial trimis la citologie. Inflamatie serofibrinoasa.'),
(7, 3, 1, NULL, 'Sutura plaga traumatica sfasiata flanc stang', 'Urgenta', '2026-11-18', '19:30:00', 60, 'Sedare + anestezie infiltrativa', 'Reusita', 'Toaletare chirurgicala, debridare si sutura in dublu plan. Dren Penrose 48h.'),
(8, 15, 2, NULL, 'Excizie papilom cutanat regiune cervicala', 'Planificata', '2026-11-19', '10:00:00', 25, 'Anestezie locala cu infiltratie', 'Reusita', 'Margini de siguranta curate. Formatiune trimisa la examen histopatologic.');

-- --------------------------------------------------------

--
-- Table structure for table `permisiuni`
--

CREATE TABLE `permisiuni` (
  `id_permisiune` int(11) NOT NULL,
  `denumire` varchar(100) NOT NULL,
  `descriere` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permisiuni`
--

INSERT INTO `permisiuni` (`id_permisiune`, `denumire`, `descriere`) VALUES
(1, 'vizualizare_proprietari', 'Permite vizualizarea listei de proprietari'),
(2, 'adaugare_animale', 'Permite inregistrarea unui nou pacient'),
(3, 'gestionare_programari', 'Permite crearea, modificarea si anularea programarilor'),
(4, 'inregistrare_consultatii', 'Permite desfasurarea si consemnarea actului medical'),
(5, 'modificare_informatii_medicale', 'Permite editarea tratamentelor si diagnosticelor'),
(6, 'gestionare_medicamente', 'Permite administrarea catalogului farmaceutic'),
(7, 'gestionare_stocuri', 'Permite receptia si miscarea stocurilor'),
(8, 'inregistrare_plati', 'Permite emiterea de facturi si incasarea platilor'),
(9, 'administrare_conturi', 'Permite crearea si modificarea conturilor de utilizatori');

-- --------------------------------------------------------

--
-- Table structure for table `plati`
--

CREATE TABLE `plati` (
  `id_plata` int(11) NOT NULL,
  `id_factura` int(11) NOT NULL,
  `data_platii` datetime NOT NULL DEFAULT current_timestamp(),
  `suma` decimal(10,2) NOT NULL,
  `metoda_plata` varchar(30) NOT NULL,
  `observatii` text DEFAULT NULL
) ;

--
-- Dumping data for table `plati`
--

INSERT INTO `plati` (`id_plata`, `id_factura`, `data_platii`, `suma`, `metoda_plata`, `observatii`) VALUES
(1, 1, '2026-11-10 10:45:00', 195.00, 'Card', 'Plata POS confirmata chitanta #1042'),
(2, 2, '2026-11-10 12:10:00', 100.00, 'Numerar', 'Bon fiscal emis #5581'),
(3, 3, '2026-11-11 09:40:00', 190.00, 'Card', 'Plata POS confirmata #1105'),
(4, 4, '2026-11-11 11:55:00', 225.00, 'Numerar', 'Bon fiscal emis #5601'),
(5, 5, '2026-11-12 11:15:00', 535.00, 'Card', 'Plata POS confirmata #1108'),
(6, 6, '2026-11-12 15:00:00', 230.00, 'Transfer bancar', 'OP confirmat extras banca'),
(7, 7, '2026-11-12 17:05:00', 175.00, 'Numerar', 'Bon fiscal emis #5620'),
(8, 8, '2026-11-13 10:10:00', 110.00, 'Card', 'Plata POS confirmata #1115'),
(9, 9, '2026-11-13 16:15:00', 250.00, 'Card', 'Plata POS confirmata #1120'),
(10, 10, '2026-11-15 12:20:00', 190.00, 'Numerar', 'Bon fiscal emis #5655'),
(11, 11, '2026-11-14 21:00:00', 600.00, 'Card', 'Avans urgenta achitat cu cardul (Rest de plata: 315.00 RON)'),
(12, 12, '2026-11-16 22:15:00', 330.00, 'Numerar', 'Bon fiscal emis regim de garda #5680');

-- --------------------------------------------------------

--
-- Table structure for table `programari`
--

CREATE TABLE `programari` (
  `id_programare` int(11) NOT NULL,
  `id_animal` int(11) NOT NULL,
  `id_medic` int(11) NOT NULL,
  `data_programare` date NOT NULL,
  `ora_programare` time NOT NULL,
  `motiv` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Programata',
  `observatii` text DEFAULT NULL
) ;

--
-- Dumping data for table `programari`
--

INSERT INTO `programari` (`id_programare`, `id_animal`, `id_medic`, `data_programare`, `ora_programare`, `motiv`, `status`, `observatii`) VALUES
(1, 1, 1, '2026-11-10', '10:00:00', 'Scutura capul si manifesta prurit intens la urechea dreapta', 'Finalizata', 'Proprietarul a sosit punctual'),
(2, 2, 2, '2026-11-10', '11:30:00', 'Imunizare anuala polivalenta felina si evaluare de rutina', 'Finalizata', 'Pacient cooperant'),
(3, 3, 1, '2026-11-15', '09:30:00', 'Schiopatat intermitent membru posterior drept', 'Confirmata', 'Solicita evaluare ortopedica'),
(4, 4, 2, '2026-11-16', '16:00:00', 'Control de rutina post-operator sterilizare', 'Programata', 'Inregistrata prin dispecerat'),
(5, 5, 2, '2026-11-11', '09:00:00', 'Control periodic si vaccinare', 'Finalizata', 'Fara complicatii'),
(6, 7, 1, '2026-11-11', '11:00:00', 'Schiopatat membru anterior stang', 'Finalizata', 'Diagnostic stabilit'),
(7, 8, 3, '2026-11-12', '10:00:00', 'Respiratie zgomotoasa si apatie', 'Finalizata', 'Evaluat cardiac'),
(8, 11, 2, '2026-11-12', '14:00:00', 'Scarpinat excesiv si leziuni piele', 'Finalizata', 'Recoltat raclat'),
(9, 12, 4, '2026-11-12', '16:00:00', 'Dificultate la mers si durere lombara', 'Finalizata', 'Prescris repaus'),
(10, 9, 2, '2026-11-13', '09:30:00', 'Vaccinare anuala polivalenta', 'Finalizata', 'Carnet completat'),
(11, 10, 1, '2026-11-13', '15:00:00', 'Detartraj si igienizare cavitate orala', 'Finalizata', 'Efectuat cu ultrasunete'),
(12, 13, 3, '2026-11-15', '11:30:00', 'Evaluare cardiologica de rutina', 'Finalizata', 'Ecocardiografie normala'),
(13, 15, 2, '2026-11-15', '16:30:00', 'Control parazitologic si deparazitare', 'Finalizata', 'Deparazitat intern'),
(14, 5, 4, '2026-11-16', '10:00:00', 'Control post-operator si scoatere fire', 'Finalizata', 'Vindecare completa'),
(15, 7, 1, '2026-11-16', '14:30:00', 'Reevaluare articulatie membru anterior', 'Finalizata', 'Evolutie favorabila'),
(16, 1, 2, '2026-11-17', '09:00:00', 'Recontrol dermatologic si toaletaj', 'Confirmata', 'Asteptat la receptie'),
(17, 10, 4, '2026-11-17', '11:00:00', 'Consultatie ortopedica si radiografie', 'Confirmata', 'Pacient programat'),
(18, 8, 3, '2026-11-17', '15:00:00', 'Control tensiune si ecocardiografie', 'Confirmata', 'Dosar pregatit'),
(19, 2, 2, '2026-11-18', '10:00:00', 'Control stomatologic periodic', 'Confirmata', 'Reconfirmat telefonic'),
(20, 12, 4, '2026-11-18', '14:00:00', 'Sedinta fizioterapie vertebrala', 'Confirmata', 'Sedinta #1'),
(21, 13, 1, '2026-11-18', '16:30:00', 'Vaccinare polivalenta felina', 'Confirmata', 'Lot vaccin rezervat'),
(22, 3, 1, '2026-11-19', '09:00:00', 'Evaluare anuala senior canin', 'Programata', 'Inregistrat online'),
(23, 15, 2, '2026-11-19', '11:00:00', 'Vaccinare antirabica si carnet', 'Programata', 'Inregistrat la receptie'),
(24, 9, 3, '2026-11-19', '15:30:00', 'Ecocardiografie doppler', 'Programata', 'Necesita post alimentar'),
(25, 11, 2, '2026-11-21', '10:30:00', 'Evaluare alergologica si dieta', 'Programata', 'Adus mostre hrana'),
(26, 6, 1, '2026-11-21', '16:00:00', 'Control greutate si profil metabolic', 'Programata', 'Recomandat analize sange');

-- --------------------------------------------------------

--
-- Table structure for table `proprietari`
--

CREATE TABLE `proprietari` (
  `id_proprietar` int(11) NOT NULL,
  `nume` varchar(50) NOT NULL,
  `prenume` varchar(50) NOT NULL,
  `telefon` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `adresa` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `proprietari`
--

INSERT INTO `proprietari` (`id_proprietar`, `nume`, `prenume`, `telefon`, `email`, `adresa`) VALUES
(1, 'Popescu', 'Andrei', '0712345678', 'andrei.popescu@example.com', 'Str. Memorandumului 15, Cluj-Napoca'),
(2, 'Vasilescu', 'Maria', '0723456789', 'maria.vasilescu@example.com', 'Str. Republicii 42, Cluj-Napoca'),
(3, 'Muresan', 'Cristian', '0744556677', 'cristian.muresan@example.com', 'Bvd. 21 Decembrie 1989, Cluj-Napoca'),
(4, 'Stan', 'Gheorghe', '0751234567', 'gheorghe.stan@example.com', 'Str. Horea 12, Cluj-Napoca'),
(5, 'Iliescu', 'Elena', '0762345678', 'elena.iliescu@example.com', 'Str. Bucegi 4, Cluj-Napoca'),
(6, 'Costea', 'Victor', '0733445566', 'victor.costea@example.com', 'Str. Primaverii 22, Cluj-Napoca'),
(7, 'Enache', 'Alina', '0745678901', 'alina.enache@example.com', 'Bvd. Muncii 10, Cluj-Napoca'),
(8, 'Dumitru', 'Bogdan', '0722114455', 'bogdan.dumitru@example.com', 'Str. Observatorului 33, Cluj-Napoca');

-- --------------------------------------------------------

--
-- Table structure for table `roluri`
--

CREATE TABLE `roluri` (
  `id_rol` int(11) NOT NULL,
  `denumire` varchar(50) NOT NULL,
  `descriere` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roluri`
--

INSERT INTO `roluri` (`id_rol`, `denumire`, `descriere`) VALUES
(1, 'Administrator', 'Acces complet la modulele administrative, stocuri, facturare si gestiune utilizatori'),
(2, 'Medic Veterinar', 'Acces la fisele clinice ale pacientilor, consultatii, diagnostice, tratamente si vaccinari');

-- --------------------------------------------------------

--
-- Table structure for table `roluri_permisiuni`
--

CREATE TABLE `roluri_permisiuni` (
  `id_rol` int(11) NOT NULL,
  `id_permisiune` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roluri_permisiuni`
--

INSERT INTO `roluri_permisiuni` (`id_rol`, `id_permisiune`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6);

-- --------------------------------------------------------

--
-- Table structure for table `servicii`
--

CREATE TABLE `servicii` (
  `id_serviciu` int(11) NOT NULL,
  `denumire` varchar(100) NOT NULL,
  `descriere` text DEFAULT NULL,
  `categorie` varchar(50) DEFAULT NULL,
  `pret` decimal(10,2) NOT NULL DEFAULT 0.00,
  `activ` tinyint(1) NOT NULL DEFAULT 1
) ;

--
-- Dumping data for table `servicii`
--

INSERT INTO `servicii` (`id_serviciu`, `denumire`, `descriere`, `categorie`, `pret`, `activ`) VALUES
(1, 'Consultatie generala', 'Examinare clinica amanuntita a starii generale de sanatate', 'Consultatii', 100.00, 1),
(2, 'Consultatie de urgenta', 'Triaj si stabilizare clinica in regim de urgenta', 'Consultatii', 180.00, 1),
(3, 'Vaccinare polivalenta canina', 'Administrare vaccin DHPPi + manopera examinare', 'Profilaxie', 120.00, 1),
(4, 'Vaccinare polivalenta felina', 'Administrare vaccin tricat + manopera examinare', 'Profilaxie', 110.00, 1),
(5, 'Detartraj cu ultrasunete', 'Igienizare dentara completa sub anestezie usoara', 'Stomatologie', 250.00, 1),
(6, 'Toaletaj auricular si curatare', 'Curatare si lavaj local al conductului auditiv extern', 'Tratamente', 50.00, 1),
(7, 'Microcipare si inregistrare RECS', 'Implantare transponder ISO si inregistrare in registrul national', 'Identificare', 80.00, 1),
(8, 'Ecografie abdominala generala', 'Examinare ultrasonografica detaliata a organelor interne', 'Imagistica', 150.00, 1),
(9, 'Profil biochimic complet si hemoleucograma', 'Analize de laborator complete pentru evaluarea functiei organice', 'Laborator', 140.00, 1),
(10, 'Terapie intensiva si perfuzie i.v. urgenta', 'Montare cateter intravenos, fluide si stabilizare hemodinamica', 'Terapie intensiva', 120.00, 1),
(11, 'Manopera administrare tratament injectabil', 'Administrare injectabila subcutanata, intramusculara sau i.v.', 'Tratamente', 30.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `stocuri`
--

CREATE TABLE `stocuri` (
  `id_stoc` int(11) NOT NULL,
  `id_medicament` int(11) NOT NULL,
  `cantitate_disponibila` decimal(10,2) NOT NULL DEFAULT 0.00,
  `data_actualizarii` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `stocuri`
--

INSERT INTO `stocuri` (`id_stoc`, `id_medicament`, `cantitate_disponibila`, `data_actualizarii`) VALUES
(1, 1, 24.00, '2026-11-12 17:19:54'),
(2, 2, 8.00, '2026-11-12 17:19:54'),
(3, 3, 14.00, '2026-11-12 17:19:54'),
(4, 4, 30.00, '2026-11-12 17:19:54'),
(5, 5, 20.00, '2026-11-12 17:19:54'),
(6, 6, 18.00, '2026-11-12 17:19:54'),
(7, 7, 15.00, '2026-11-12 17:19:54'),
(8, 8, 16.00, '2026-11-17 01:32:07'),
(9, 9, 3.00, '2026-11-17 01:32:07'),
(10, 10, 0.00, '2026-11-17 01:32:07'),
(11, 11, 22.00, '2026-11-17 01:32:07'),
(12, 12, 35.00, '2026-11-17 01:32:07'),
(13, 13, 12.00, '2026-11-17 01:32:07'),
(14, 14, 45.00, '2026-11-17 01:32:07'),
(15, 15, 2.00, '2026-11-17 01:32:07');

-- --------------------------------------------------------

--
-- Table structure for table `stocuri_accesorii`
--

CREATE TABLE `stocuri_accesorii` (
  `id_stoc_accesoriu` int(11) NOT NULL,
  `id_accesoriu` int(11) NOT NULL,
  `cantitate_disponibila` int(11) NOT NULL DEFAULT 0,
  `locatie_raft` varchar(30) DEFAULT NULL,
  `data_actualizarii` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stocuri_accesorii`
--

INSERT INTO `stocuri_accesorii` (`id_stoc_accesoriu`, `id_accesoriu`, `cantitate_disponibila`, `locatie_raft`, `data_actualizarii`) VALUES
(1, 1, 12, 'Raft A-1 (Diete)', '2026-11-26 22:32:39'),
(2, 2, 2, 'Raft A-2 (Diete)', '2026-11-26 22:32:39'),
(3, 3, 7, 'Raft B-1 (Accesorii)', '2026-11-26 22:32:39'),
(4, 4, 0, 'Raft B-2 (Accesorii)', '2026-11-26 22:32:39'),
(5, 5, 1, 'Raft D-1 (Transport)', '2026-11-26 22:32:39'),
(6, 6, 14, 'Raft C-1 (Igiena)', '2026-11-26 22:32:39'),
(7, 7, 3, 'Raft C-2 (Igiena)', '2026-11-26 22:32:39'),
(8, 8, 0, 'Raft E-1 (Confort)', '2026-11-26 22:32:39'),
(9, 9, 8, 'Raft E-2 (Jucarii)', '2026-11-26 22:32:39'),
(10, 10, 5, 'Raft C-3 (Igiena)', '2026-11-26 22:32:39');

-- --------------------------------------------------------

--
-- Table structure for table `tratamente`
--

CREATE TABLE `tratamente` (
  `id_tratament` int(11) NOT NULL,
  `id_consultatie` int(11) NOT NULL,
  `descriere` text NOT NULL,
  `data_inceput` date NOT NULL,
  `data_sfarsit` date DEFAULT NULL,
  `recomandari` text DEFAULT NULL
) ;

--
-- Dumping data for table `tratamente`
--

INSERT INTO `tratamente` (`id_tratament`, `id_consultatie`, `descriere`, `data_inceput`, `data_sfarsit`, `recomandari`) VALUES
(1, 1, 'Schema terapeutica otita externa cu Otisan picaturi', '2026-11-10', '2026-11-17', 'Revenire la recontrol la finalizarea celor 7 zile'),
(2, 3, 'Protocol imunizare anuala felina Nobivac Tricat Trio', '2026-11-11', '2026-11-11', 'Repaus fizic 24h post-vaccinare'),
(3, 4, 'Tratament antiinflamator Rimadyl 50mg + repaus fizic', '2026-11-11', '2026-11-21', 'Revenire la recontrol daca schiopatatul persista peste 10 zile'),
(4, 5, 'Tratament suportiv cardiac Vetmedin 2.5mg de 2 ori pe zi', '2026-11-12', '2026-12-12', 'Control tensiune si ecocardiografie peste 1 luna'),
(5, 6, 'Deparazitare Simparica Trio + sampon antiseptic', '2026-11-12', '2026-11-26', 'Dezinfectarea riguroasa a culcusului si mediului ambiant'),
(6, 7, 'Protocol analgezic Meloxidyl si imobilizare relativa', '2026-11-12', '2026-11-22', 'Evitarea sariturilor si a urcatului pe scari'),
(7, 8, 'Administrare vaccin profilactic felin', '2026-11-13', '2026-11-13', 'Rapel anual programat pentru noiembrie 2027'),
(8, 9, 'Tratament post-detartraj cu gel antiseptic gingival', '2026-11-13', '2026-11-20', 'Aplicare pe gingii dupa mese timp de 7 zile'),
(9, 10, 'Dieta cardiaca si monitorizarea frecventei respiratorii', '2026-11-15', '2027-02-15', 'Numarare respiratii pe minut in somn'),
(10, 11, 'PROTOCOL DE URGENTA: Vitamina K1 injectabil la 12 ore timp de 21 zile + perfuzie i.v.', '2026-11-14', '2026-12-05', 'Repaus strict, monitorizare sangerari gingivale, recontrol la 5 zile'),
(11, 12, 'Protocol post-operator plaga: Synulox comprimate 14 zile + toaleta zilnica plaga', '2026-11-16', '2026-11-30', 'Scoaterea firelor de sutura peste 12 zile la cabinet');

-- --------------------------------------------------------

--
-- Table structure for table `utilizatori`
--

CREATE TABLE `utilizatori` (
  `id_utilizator` int(11) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `nume` varchar(50) NOT NULL,
  `prenume` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `parola_hash` varchar(255) NOT NULL,
  `data_crearii` datetime NOT NULL DEFAULT current_timestamp(),
  `activ` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `utilizatori`
--

INSERT INTO `utilizatori` (`id_utilizator`, `id_rol`, `nume`, `prenume`, `email`, `parola_hash`, `data_crearii`, `activ`) VALUES
(1, 1, 'Popescu', 'Elena', 'elena.popescu@cabinetvet.ro', '$2y$10$e8wZ3kQ8yadminhashdemo1234567890', '2026-11-12 17:19:54', 1),
(2, 2, 'Ionescu', 'Radu', 'radu.ionescu@cabinetvet.ro', '$2y$10$v4uN1mP9zmedichashdemo1234567890', '2026-11-12 17:19:54', 1),
(3, 2, 'Dumitrescu', 'Ana', 'ana.dumitrescu@cabinetvet.ro', '$2y$10$a1b2c3d4emedichash2demo1234567890', '2026-11-12 17:19:54', 1),
(4, 1, 'Pop', 'Andrei', 'andrei.pop@cabinetvet.ro', '$2y$10$w7kQ9pL2xadminhash2demo1234567890', '2026-11-17 01:26:45', 1),
(5, 1, 'Radulescu', 'Mihaela', 'mihaela.radulescu@cabinetvet.ro', '$2y$10$t8rV4mB1yadminhash3demo1234567890', '2026-11-17 01:26:45', 1),
(6, 2, 'Marinescu', 'Laura', 'laura.marinescu@cabinetvet.ro', '$2y$10$q2wE4rT6ymedichash3demo1234567890', '2026-11-17 01:26:45', 1),
(7, 2, 'Dan', 'Cristian', 'cristian.dan@cabinetvet.ro', '$2y$10$z5xC8vB2nmedichash4demo1234567890', '2026-11-17 01:26:45', 1);

-- --------------------------------------------------------

--
-- Table structure for table `vaccinari`
--

CREATE TABLE `vaccinari` (
  `id_vaccinare` int(11) NOT NULL,
  `id_animal` int(11) NOT NULL,
  `id_medic` int(11) NOT NULL,
  `id_consultatie` int(11) DEFAULT NULL,
  `denumire_vaccin` varchar(100) NOT NULL,
  `data_vaccinarii` date NOT NULL,
  `data_recomandata_repetare` date DEFAULT NULL,
  `observatii` text DEFAULT NULL
) ;

--
-- Dumping data for table `vaccinari`
--

INSERT INTO `vaccinari` (`id_vaccinare`, `id_animal`, `id_medic`, `id_consultatie`, `denumire_vaccin`, `data_vaccinarii`, `data_recomandata_repetare`, `observatii`) VALUES
(1, 2, 2, 2, 'Nobivac Tricat Trio', '2026-11-10', '2027-11-10', 'Administrat subcutanat, lot 44521/2026, rapel la 1 an'),
(2, 5, 2, 3, 'Nobivac Tricat Trio', '2026-11-11', '2027-11-11', 'Administrat subcutanat, lot 55102, toleranta excelenta'),
(3, 7, 1, 4, 'Nobivac DHPPi + L4', '2026-11-11', '2027-11-11', 'Vaccinare polivalenta canina + leptospiroza'),
(4, 9, 2, 8, 'Nobivac Tricat Trio', '2026-11-13', '2027-11-13', 'Imunizare anuala efectuata, rapel la 12 luni'),
(5, 11, 2, 6, 'Nobivac Puppy DP', '2026-11-12', '2027-11-12', 'Profilaxie anuala completa'),
(6, 3, 1, NULL, 'Nobivac Rabies (Antirabic)', '2025-11-25', '2026-11-25', 'Rapel anual scadent ASTAZI! Notificare proprietar.'),
(7, 6, 2, NULL, 'Nobivac DHPPI + L4', '2025-11-26', '2026-11-26', 'Rapel scadent maine (in 1 zi). SMS transmis.'),
(8, 8, 2, NULL, 'Nobivac Tricat Trio', '2025-11-28', '2026-11-28', 'Rapel scadent in 3 zile.'),
(9, 10, 1, NULL, 'Versican Plus DHPPi', '2025-11-30', '2026-11-30', 'Rapel scadent in 5 zile.'),
(10, 12, 2, NULL, 'Nobivac Puppy DP', '2025-12-01', '2026-12-01', 'Rapel scadent in 6 zile.'),
(11, 13, 3, NULL, 'Purevax RCP FeLV', '2025-12-02', '2026-12-02', 'Rapel scadent in 7 zile.');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_activitate_medici`
-- (See below for the actual view)
--
CREATE TABLE `vw_activitate_medici` (
`id_medic` int(11)
,`nume_medic` varchar(101)
,`specializare` varchar(100)
,`numar_autorizatie` varchar(50)
,`total_consultatii_efectuate` bigint(21)
,`total_programari_alocate` bigint(21)
,`total_vaccinari_administrate` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_alerte_stoc_scazut`
-- (See below for the actual view)
--
CREATE TABLE `vw_alerte_stoc_scazut` (
`id_medicament` int(11)
,`nume_medicament` varchar(100)
,`categorie` varchar(50)
,`forma` varchar(50)
,`unitate_masura` varchar(20)
,`pret_vanzare` decimal(10,2)
,`stoc_minim` int(11)
,`stoc_curent` decimal(10,2)
,`stare_stoc` varchar(12)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_alerte_vaccinari_rapel`
-- (See below for the actual view)
--
CREATE TABLE `vw_alerte_vaccinari_rapel` (
`id_vaccinare` int(11)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`microcip` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`denumire_vaccin` varchar(100)
,`data_vaccinarii` date
,`data_recomandata_repetare` date
,`zile_pana_la_rapel` int(7)
,`interval_alerta` varchar(18)
,`medic_veterinar` varchar(101)
,`observatii` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_consultatii_fara_prescriptie`
-- (See below for the actual view)
--
CREATE TABLE `vw_consultatii_fara_prescriptie` (
`id_consultatie` int(11)
,`data_consultatie` datetime
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`nume_medic` varchar(101)
,`motiv_prezentare` text
,`evaluare_clinica` text
,`recomandari_post_consult` text
,`tip_consultatie` varchar(46)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_consum_medicamente_tratamente`
-- (See below for the actual view)
--
CREATE TABLE `vw_consum_medicamente_tratamente` (
`id_medicament` int(11)
,`nume_medicament` varchar(100)
,`categorie` varchar(50)
,`forma` varchar(50)
,`unitate_masura` varchar(20)
,`numar_prescrieri` bigint(21)
,`cantitate_totala_utilizata` decimal(30,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_facturi_cu_sold_restant`
-- (See below for the actual view)
--
CREATE TABLE `vw_facturi_cu_sold_restant` (
`id_factura` int(11)
,`data_facturii` date
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`nume_animal` varchar(50)
,`total_facturat` decimal(10,2)
,`total_achitat` decimal(32,2)
,`rest_de_plata` decimal(33,2)
,`status_factura` varchar(30)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_facturi_plati`
-- (See below for the actual view)
--
CREATE TABLE `vw_facturi_plati` (
`id_factura` int(11)
,`data_facturii` date
,`id_proprietar` int(11)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`nume_pacient` varchar(50)
,`total_factura` decimal(10,2)
,`total_achitat` decimal(32,2)
,`rest_de_plata` decimal(33,2)
,`stare_financiara_reala` varchar(17)
,`status_document` varchar(30)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_frecventa_patologii`
-- (See below for the actual view)
--
CREATE TABLE `vw_frecventa_patologii` (
`id_diagnostic` int(11)
,`diagnostic` varchar(100)
,`specie` varchar(50)
,`numar_cazuri_inregistrate` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_istoric_medical_animale`
-- (See below for the actual view)
--
CREATE TABLE `vw_istoric_medical_animale` (
`id_consultatie` int(11)
,`data_consultatie` datetime
,`id_animal` int(11)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`nume_proprietar` varchar(101)
,`nume_medic` varchar(101)
,`simptome` text
,`observatii_consultatie` text
,`greutate_la_consultatie` decimal(5,2)
,`diagnostice_stabilite` mediumtext
,`tratamente_prescrise` mediumtext
,`recomandari` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_jurnal_intrari_recente_stoc`
-- (See below for the actual view)
--
CREATE TABLE `vw_jurnal_intrari_recente_stoc` (
`id_miscare` int(11)
,`data_miscarii` datetime
,`nume_medicament` varchar(100)
,`forma` varchar(50)
,`cantitate` decimal(10,2)
,`unitate_masura` varchar(20)
,`receptionat_de` varchar(101)
,`motiv` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_jurnal_operatii_chirurgicale`
-- (See below for the actual view)
--
CREATE TABLE `vw_jurnal_operatii_chirurgicale` (
`id_operatie` int(11)
,`data_operatie` date
,`ora_inceput` time
,`denumire_operatie` varchar(100)
,`tip_operatie` varchar(50)
,`durata_minute` int(11)
,`tip_anestezie` varchar(50)
,`rezultat` varchar(50)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`rasa` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`chirurg_responsabil` varchar(101)
,`specializare_chirurg` varchar(100)
,`observatii_operatorii` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_programari_detaliate`
-- (See below for the actual view)
--
CREATE TABLE `vw_programari_detaliate` (
`id_programare` int(11)
,`data_programare` date
,`ora_programare` time
,`status_programare` varchar(30)
,`motiv` varchar(255)
,`id_animal` int(11)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`rasa` varchar(50)
,`id_proprietar` int(11)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`id_medic` int(11)
,`nume_medic` varchar(101)
,`specializare` varchar(100)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_programari_viitoare_confirmate`
-- (See below for the actual view)
--
CREATE TABLE `vw_programari_viitoare_confirmate` (
`id_programare` int(11)
,`data_programare` date
,`ora_programare` time
,`status` varchar(30)
,`motiv` varchar(255)
,`id_animal` int(11)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`rasa` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`nume_medic` varchar(101)
,`specializare` varchar(100)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_proprietari_fideli_animale_multiple`
-- (See below for the actual view)
--
CREATE TABLE `vw_proprietari_fideli_animale_multiple` (
`id_proprietar` int(11)
,`nume_proprietar` varchar(101)
,`telefon` varchar(20)
,`email` varchar(100)
,`adresa` varchar(255)
,`numar_animale_inregistrate` bigint(21)
,`lista_animale` mediumtext
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_raport_vaccinari_animale`
-- (See below for the actual view)
--
CREATE TABLE `vw_raport_vaccinari_animale` (
`id_vaccinare` int(11)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`microcip` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`denumire_vaccin` varchar(100)
,`data_vaccinarii` date
,`data_recomandata_repetare` date
,`medic_veterinar` varchar(101)
,`observatii` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_situatie_comenzi_in_asteptare`
-- (See below for the actual view)
--
CREATE TABLE `vw_situatie_comenzi_in_asteptare` (
`id_comanda` int(11)
,`furnizor` varchar(100)
,`telefon_furnizor` varchar(20)
,`data_comanda` date
,`status_comanda` varchar(30)
,`numar_articole_comandate` bigint(21)
,`valoare_estimata_comanda` decimal(42,2)
,`plasat_de_utilizator` varchar(101)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_statistica_programari_status`
-- (See below for the actual view)
--
CREATE TABLE `vw_statistica_programari_status` (
`id_medic` int(11)
,`nume_medic` varchar(101)
,`status_programare` varchar(30)
,`numar_programari` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_stocuri_accesorii_furnizori`
-- (See below for the actual view)
--
CREATE TABLE `vw_stocuri_accesorii_furnizori` (
`id_accesoriu` int(11)
,`nume_accesoriu` varchar(100)
,`categorie` varchar(50)
,`producator` varchar(100)
,`pret_achizitie` decimal(10,2)
,`pret_vanzare` decimal(10,2)
,`stoc_minim` int(11)
,`stoc_curent` int(11)
,`unitate_masura` varchar(20)
,`status_stoc` varchar(12)
,`locatie_raft` varchar(30)
,`furnizor_recomandat` varchar(100)
,`telefon_furnizor` varchar(20)
,`email_furnizor` varchar(100)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_stocuri_medicamentoase`
-- (See below for the actual view)
--
CREATE TABLE `vw_stocuri_medicamentoase` (
`id_medicament` int(11)
,`nume_medicament` varchar(100)
,`categorie` varchar(50)
,`forma` varchar(50)
,`unitate_masura` varchar(20)
,`pret_vanzare` decimal(10,2)
,`stoc_minim` int(11)
,`stoc_curent` decimal(10,2)
,`status_stoc` varchar(24)
,`data_actualizarii` datetime
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_top_servicii_profitabile`
-- (See below for the actual view)
--
CREATE TABLE `vw_top_servicii_profitabile` (
`id_serviciu` int(11)
,`serviciu` varchar(100)
,`categorie` varchar(50)
,`pret_unitar_standard` decimal(10,2)
,`frecventa_prestare` bigint(21)
,`venit_total_generat` decimal(42,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_total_cheltuieli_per_pacient`
-- (See below for the actual view)
--
CREATE TABLE `vw_total_cheltuieli_per_pacient` (
`id_animal` int(11)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`rasa` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`numar_facturi` bigint(21)
,`total_cheltuit_pacient` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_tratamente_in_desfasurare`
-- (See below for the actual view)
--
CREATE TABLE `vw_tratamente_in_desfasurare` (
`id_tratament` int(11)
,`schema_tratament` text
,`data_inceput` date
,`data_sfarsit` date
,`zile_ramase` int(7)
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`medic_curant` varchar(101)
,`recomandari` text
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_urgente_medicale`
-- (See below for the actual view)
--
CREATE TABLE `vw_urgente_medicale` (
`id_consultatie` int(11)
,`data_consultatie` datetime
,`nume_animal` varchar(50)
,`specie` varchar(50)
,`nume_proprietar` varchar(101)
,`telefon_proprietar` varchar(20)
,`simptome` text
,`observatii` text
,`recomandari` text
,`nume_medic` varchar(101)
,`total_facturat` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_venituri_per_medic`
-- (See below for the actual view)
--
CREATE TABLE `vw_venituri_per_medic` (
`id_medic` int(11)
,`nume_medic` varchar(101)
,`specializare` varchar(100)
,`total_consultatii_efectuate` bigint(21)
,`total_facturi_emise` bigint(21)
,`total_incasari_realizate` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_activitate_medici`
--
DROP TABLE IF EXISTS `vw_activitate_medici`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_activitate_medici`  AS SELECT `m`.`id_medic` AS `id_medic`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `m`.`specializare` AS `specializare`, `m`.`numar_autorizatie` AS `numar_autorizatie`, count(distinct `c`.`id_consultatie`) AS `total_consultatii_efectuate`, count(distinct `pr`.`id_programare`) AS `total_programari_alocate`, count(distinct `v`.`id_vaccinare`) AS `total_vaccinari_administrate` FROM ((((`medici_veterinari` `m` join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `consultatii` `c` on(`m`.`id_medic` = `c`.`id_medic`)) left join `programari` `pr` on(`m`.`id_medic` = `pr`.`id_medic`)) left join `vaccinari` `v` on(`m`.`id_medic` = `v`.`id_medic`)) GROUP BY `m`.`id_medic`, `u`.`nume`, `u`.`prenume`, `m`.`specializare`, `m`.`numar_autorizatie` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_alerte_stoc_scazut`
--
DROP TABLE IF EXISTS `vw_alerte_stoc_scazut`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_alerte_stoc_scazut`  AS SELECT `m`.`id_medicament` AS `id_medicament`, `m`.`denumire` AS `nume_medicament`, `m`.`categorie` AS `categorie`, `m`.`forma` AS `forma`, `m`.`unitate_masura` AS `unitate_masura`, `m`.`pret` AS `pret_vanzare`, `m`.`stoc_minim` AS `stoc_minim`, coalesce(`s`.`cantitate_disponibila`,0.00) AS `stoc_curent`, CASE WHEN coalesce(`s`.`cantitate_disponibila`,0.00) = 0 THEN 'STOC EPUIZAT' ELSE 'STOC CRITIC' END AS `stare_stoc` FROM (`medicamente` `m` left join `stocuri` `s` on(`m`.`id_medicament` = `s`.`id_medicament`)) WHERE `m`.`activ` = 1 AND (`s`.`cantitate_disponibila` is null OR `s`.`cantitate_disponibila` <= `m`.`stoc_minim`) ORDER BY `s`.`cantitate_disponibila` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_alerte_vaccinari_rapel`
--
DROP TABLE IF EXISTS `vw_alerte_vaccinari_rapel`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_alerte_vaccinari_rapel`  AS SELECT `v`.`id_vaccinare` AS `id_vaccinare`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`microcip` AS `microcip`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `v`.`denumire_vaccin` AS `denumire_vaccin`, `v`.`data_vaccinarii` AS `data_vaccinarii`, `v`.`data_recomandata_repetare` AS `data_recomandata_repetare`, to_days(`v`.`data_recomandata_repetare`) - to_days(curdate()) AS `zile_pana_la_rapel`, CASE WHEN `v`.`data_recomandata_repetare` = curdate() THEN 'Astazi' WHEN to_days(`v`.`data_recomandata_repetare`) - to_days(curdate()) between 1 and 3 THEN 'Urmatoarele 3 zile' WHEN to_days(`v`.`data_recomandata_repetare`) - to_days(curdate()) between 4 and 7 THEN 'Urmatoarele 7 zile' WHEN to_days(`v`.`data_recomandata_repetare`) - to_days(curdate()) < 0 THEN 'Termen depasit' ELSE 'Peste 7 zile' END AS `interval_alerta`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `medic_veterinar`, `v`.`observatii` AS `observatii` FROM ((((`vaccinari` `v` join `animale` `a` on(`v`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`v`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) WHERE `v`.`data_recomandata_repetare` is not null AND to_days(`v`.`data_recomandata_repetare`) - to_days(curdate()) between 0 and 7 ORDER BY `v`.`data_recomandata_repetare` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_consultatii_fara_prescriptie`
--
DROP TABLE IF EXISTS `vw_consultatii_fara_prescriptie`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_consultatii_fara_prescriptie`  AS SELECT `c`.`id_consultatie` AS `id_consultatie`, `c`.`data_consultatie` AS `data_consultatie`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `c`.`simptome` AS `motiv_prezentare`, `c`.`observatii` AS `evaluare_clinica`, `c`.`recomandari` AS `recomandari_post_consult`, 'Fara medicatie (Control de rutina / Preventiv)' AS `tip_consultatie` FROM (((((`consultatii` `c` join `animale` `a` on(`c`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`c`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `consultatii_medicamente` `cm` on(`c`.`id_consultatie` = `cm`.`id_consultatie`)) WHERE `cm`.`id_consultatie` is null ORDER BY `c`.`data_consultatie` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_consum_medicamente_tratamente`
--
DROP TABLE IF EXISTS `vw_consum_medicamente_tratamente`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_consum_medicamente_tratamente`  AS SELECT `m`.`id_medicament` AS `id_medicament`, `m`.`denumire` AS `nume_medicament`, `m`.`categorie` AS `categorie`, `m`.`forma` AS `forma`, `m`.`unitate_masura` AS `unitate_masura`, count(`cm`.`id_consultatie`) AS `numar_prescrieri`, sum(`cm`.`cantitate`) AS `cantitate_totala_utilizata` FROM (`medicamente` `m` join `consultatii_medicamente` `cm` on(`m`.`id_medicament` = `cm`.`id_medicament`)) GROUP BY `m`.`id_medicament`, `m`.`denumire`, `m`.`categorie`, `m`.`forma`, `m`.`unitate_masura` HAVING `cantitate_totala_utilizata` > 0 ORDER BY sum(`cm`.`cantitate`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_facturi_cu_sold_restant`
--
DROP TABLE IF EXISTS `vw_facturi_cu_sold_restant`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_facturi_cu_sold_restant`  AS SELECT `f`.`id_factura` AS `id_factura`, `f`.`data_facturii` AS `data_facturii`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `a`.`nume` AS `nume_animal`, `f`.`valoare_totala` AS `total_facturat`, coalesce(`t_plati`.`total_achitat`,0.00) AS `total_achitat`, `f`.`valoare_totala`- coalesce(`t_plati`.`total_achitat`,0.00) AS `rest_de_plata`, `f`.`status` AS `status_factura` FROM (((`facturi` `f` join `proprietari` `p` on(`f`.`id_proprietar` = `p`.`id_proprietar`)) left join `animale` `a` on(`f`.`id_animal` = `a`.`id_animal`)) left join (select `plati`.`id_factura` AS `id_factura`,sum(`plati`.`suma`) AS `total_achitat` from `plati` group by `plati`.`id_factura`) `t_plati` on(`f`.`id_factura` = `t_plati`.`id_factura`)) WHERE `f`.`valoare_totala` - coalesce(`t_plati`.`total_achitat`,0.00) > 0 ORDER BY `f`.`valoare_totala`- coalesce(`t_plati`.`total_achitat`,0.00) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_facturi_plati`
--
DROP TABLE IF EXISTS `vw_facturi_plati`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_facturi_plati`  AS SELECT `f`.`id_factura` AS `id_factura`, `f`.`data_facturii` AS `data_facturii`, `f`.`id_proprietar` AS `id_proprietar`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `a`.`nume` AS `nume_pacient`, `f`.`valoare_totala` AS `total_factura`, coalesce(sum(`pl`.`suma`),0.00) AS `total_achitat`, `f`.`valoare_totala`- coalesce(sum(`pl`.`suma`),0.00) AS `rest_de_plata`, CASE WHEN coalesce(sum(`pl`.`suma`),0.00) >= `f`.`valoare_totala` AND `f`.`valoare_totala` > 0 THEN 'Achitata integral' WHEN coalesce(sum(`pl`.`suma`),0.00) > 0 THEN 'Achitata partial' ELSE 'Neachitata' END AS `stare_financiara_reala`, `f`.`status` AS `status_document` FROM (((`facturi` `f` join `proprietari` `p` on(`f`.`id_proprietar` = `p`.`id_proprietar`)) left join `animale` `a` on(`f`.`id_animal` = `a`.`id_animal`)) left join `plati` `pl` on(`f`.`id_factura` = `pl`.`id_factura`)) GROUP BY `f`.`id_factura`, `f`.`data_facturii`, `f`.`id_proprietar`, `p`.`nume`, `p`.`prenume`, `p`.`telefon`, `a`.`nume`, `f`.`valoare_totala`, `f`.`status` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_frecventa_patologii`
--
DROP TABLE IF EXISTS `vw_frecventa_patologii`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_frecventa_patologii`  AS SELECT `d`.`id_diagnostic` AS `id_diagnostic`, `d`.`denumire` AS `diagnostic`, `a`.`specie` AS `specie`, count(`cd`.`id_consultatie`) AS `numar_cazuri_inregistrate` FROM (((`diagnostice` `d` join `consultatii_diagnostice` `cd` on(`d`.`id_diagnostic` = `cd`.`id_diagnostic`)) join `consultatii` `c` on(`cd`.`id_consultatie` = `c`.`id_consultatie`)) join `animale` `a` on(`c`.`id_animal` = `a`.`id_animal`)) GROUP BY `d`.`id_diagnostic`, `d`.`denumire`, `a`.`specie` HAVING `numar_cazuri_inregistrate` >= 1 ORDER BY count(`cd`.`id_consultatie`) DESC, `d`.`denumire` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_istoric_medical_animale`
--
DROP TABLE IF EXISTS `vw_istoric_medical_animale`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_istoric_medical_animale`  AS SELECT `c`.`id_consultatie` AS `id_consultatie`, `c`.`data_consultatie` AS `data_consultatie`, `a`.`id_animal` AS `id_animal`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `c`.`simptome` AS `simptome`, `c`.`observatii` AS `observatii_consultatie`, `c`.`greutate` AS `greutate_la_consultatie`, group_concat(distinct `d`.`denumire` separator '; ') AS `diagnostice_stabilite`, group_concat(distinct `t`.`descriere` separator '; ') AS `tratamente_prescrise`, `c`.`recomandari` AS `recomandari` FROM (((((((`consultatii` `c` join `animale` `a` on(`c`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`c`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `consultatii_diagnostice` `cd` on(`c`.`id_consultatie` = `cd`.`id_consultatie`)) left join `diagnostice` `d` on(`cd`.`id_diagnostic` = `d`.`id_diagnostic`)) left join `tratamente` `t` on(`c`.`id_consultatie` = `t`.`id_consultatie`)) GROUP BY `c`.`id_consultatie`, `c`.`data_consultatie`, `a`.`id_animal`, `a`.`nume`, `a`.`specie`, `p`.`nume`, `p`.`prenume`, `u`.`nume`, `u`.`prenume`, `c`.`simptome`, `c`.`observatii`, `c`.`greutate`, `c`.`recomandari` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_jurnal_intrari_recente_stoc`
--
DROP TABLE IF EXISTS `vw_jurnal_intrari_recente_stoc`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_jurnal_intrari_recente_stoc`  AS SELECT `ms`.`id_miscare` AS `id_miscare`, `ms`.`data_miscarii` AS `data_miscarii`, `m`.`denumire` AS `nume_medicament`, `m`.`forma` AS `forma`, `ms`.`cantitate` AS `cantitate`, `m`.`unitate_masura` AS `unitate_masura`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `receptionat_de`, `ms`.`motiv` AS `motiv` FROM ((`miscari_stoc` `ms` join `medicamente` `m` on(`ms`.`id_medicament` = `m`.`id_medicament`)) join `utilizatori` `u` on(`ms`.`id_utilizator` = `u`.`id_utilizator`)) WHERE `ms`.`tip_miscare` = 'Intrare' ORDER BY `ms`.`data_miscarii` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_jurnal_operatii_chirurgicale`
--
DROP TABLE IF EXISTS `vw_jurnal_operatii_chirurgicale`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_jurnal_operatii_chirurgicale`  AS SELECT `op`.`id_operatie` AS `id_operatie`, `op`.`data_operatie` AS `data_operatie`, `op`.`ora_inceput` AS `ora_inceput`, `op`.`denumire_operatie` AS `denumire_operatie`, `op`.`tip_operatie` AS `tip_operatie`, `op`.`durata_minute` AS `durata_minute`, `op`.`tip_anestezie` AS `tip_anestezie`, `op`.`rezultat` AS `rezultat`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`rasa` AS `rasa`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `chirurg_responsabil`, `m`.`specializare` AS `specializare_chirurg`, `op`.`observatii` AS `observatii_operatorii` FROM ((((`operatii` `op` join `animale` `a` on(`op`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`op`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) ORDER BY `op`.`data_operatie` DESC, `op`.`ora_inceput` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_programari_detaliate`
--
DROP TABLE IF EXISTS `vw_programari_detaliate`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_programari_detaliate`  AS SELECT `pr`.`id_programare` AS `id_programare`, `pr`.`data_programare` AS `data_programare`, `pr`.`ora_programare` AS `ora_programare`, `pr`.`status` AS `status_programare`, `pr`.`motiv` AS `motiv`, `a`.`id_animal` AS `id_animal`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`rasa` AS `rasa`, `p`.`id_proprietar` AS `id_proprietar`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `m`.`id_medic` AS `id_medic`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `m`.`specializare` AS `specializare` FROM ((((`programari` `pr` join `animale` `a` on(`pr`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`pr`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_programari_viitoare_confirmate`
--
DROP TABLE IF EXISTS `vw_programari_viitoare_confirmate`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_programari_viitoare_confirmate`  AS SELECT `pr`.`id_programare` AS `id_programare`, `pr`.`data_programare` AS `data_programare`, `pr`.`ora_programare` AS `ora_programare`, `pr`.`status` AS `status`, `pr`.`motiv` AS `motiv`, `a`.`id_animal` AS `id_animal`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`rasa` AS `rasa`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `m`.`specializare` AS `specializare` FROM ((((`programari` `pr` join `animale` `a` on(`pr`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`pr`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) WHERE `pr`.`data_programare` >= '2026-11-17' AND `pr`.`status` = 'Confirmata' ORDER BY `pr`.`data_programare` ASC, `pr`.`ora_programare` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_proprietari_fideli_animale_multiple`
--
DROP TABLE IF EXISTS `vw_proprietari_fideli_animale_multiple`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_proprietari_fideli_animale_multiple`  AS SELECT `p`.`id_proprietar` AS `id_proprietar`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon`, `p`.`email` AS `email`, `p`.`adresa` AS `adresa`, count(`a`.`id_animal`) AS `numar_animale_inregistrate`, group_concat(distinct concat(`a`.`nume`,' (',`a`.`specie`,')') separator ', ') AS `lista_animale` FROM (`proprietari` `p` join `animale` `a` on(`p`.`id_proprietar` = `a`.`id_proprietar`)) GROUP BY `p`.`id_proprietar`, `p`.`nume`, `p`.`prenume`, `p`.`telefon`, `p`.`email`, `p`.`adresa` HAVING `numar_animale_inregistrate` > 1 ORDER BY count(`a`.`id_animal`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_raport_vaccinari_animale`
--
DROP TABLE IF EXISTS `vw_raport_vaccinari_animale`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_raport_vaccinari_animale`  AS SELECT `v`.`id_vaccinare` AS `id_vaccinare`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`microcip` AS `microcip`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `v`.`denumire_vaccin` AS `denumire_vaccin`, `v`.`data_vaccinarii` AS `data_vaccinarii`, `v`.`data_recomandata_repetare` AS `data_recomandata_repetare`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `medic_veterinar`, `v`.`observatii` AS `observatii` FROM ((((`vaccinari` `v` join `animale` `a` on(`v`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`v`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) ORDER BY `v`.`data_recomandata_repetare` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_situatie_comenzi_in_asteptare`
--
DROP TABLE IF EXISTS `vw_situatie_comenzi_in_asteptare`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_situatie_comenzi_in_asteptare`  AS SELECT `ca`.`id_comanda` AS `id_comanda`, `fur`.`denumire` AS `furnizor`, `fur`.`telefon` AS `telefon_furnizor`, `ca`.`data_comanda` AS `data_comanda`, `ca`.`status` AS `status_comanda`, count(`dc`.`id_detaliu_comanda`) AS `numar_articole_comandate`, coalesce(sum(`dc`.`cantitate` * `dc`.`pret_unitar`),0.00) AS `valoare_estimata_comanda`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `plasat_de_utilizator` FROM (((`comenzi_aprovizionare` `ca` join `furnizori` `fur` on(`ca`.`id_furnizor` = `fur`.`id_furnizor`)) join `utilizatori` `u` on(`ca`.`id_utilizator` = `u`.`id_utilizator`)) left join `detalii_comanda` `dc` on(`ca`.`id_comanda` = `dc`.`id_comanda`)) WHERE `ca`.`status` in ('Plasata','In tranzit') GROUP BY `ca`.`id_comanda`, `fur`.`denumire`, `fur`.`telefon`, `ca`.`data_comanda`, `ca`.`status`, `u`.`nume`, `u`.`prenume` ORDER BY `ca`.`data_comanda` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_statistica_programari_status`
--
DROP TABLE IF EXISTS `vw_statistica_programari_status`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_statistica_programari_status`  AS SELECT `m`.`id_medic` AS `id_medic`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `pr`.`status` AS `status_programare`, count(`pr`.`id_programare`) AS `numar_programari` FROM ((`medici_veterinari` `m` join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) join `programari` `pr` on(`m`.`id_medic` = `pr`.`id_medic`)) GROUP BY `m`.`id_medic`, `u`.`nume`, `u`.`prenume`, `pr`.`status` ORDER BY `u`.`nume` ASC, count(`pr`.`id_programare`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_stocuri_accesorii_furnizori`
--
DROP TABLE IF EXISTS `vw_stocuri_accesorii_furnizori`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_stocuri_accesorii_furnizori`  AS SELECT `acc`.`id_accesoriu` AS `id_accesoriu`, `acc`.`denumire` AS `nume_accesoriu`, `acc`.`categorie` AS `categorie`, `acc`.`producator` AS `producator`, `acc`.`pret_achizitie` AS `pret_achizitie`, `acc`.`pret_vanzare` AS `pret_vanzare`, `acc`.`stoc_minim` AS `stoc_minim`, coalesce(`st`.`cantitate_disponibila`,0) AS `stoc_curent`, `acc`.`unitate_masura` AS `unitate_masura`, CASE WHEN coalesce(`st`.`cantitate_disponibila`,0) = 0 THEN 'STOC EPUIZAT' WHEN coalesce(`st`.`cantitate_disponibila`,0) <= `acc`.`stoc_minim` THEN 'STOC CRITIC' ELSE 'STOC OPTIM' END AS `status_stoc`, `st`.`locatie_raft` AS `locatie_raft`, `fur`.`denumire` AS `furnizor_recomandat`, `fur`.`telefon` AS `telefon_furnizor`, `fur`.`email` AS `email_furnizor` FROM ((`accesorii` `acc` left join `stocuri_accesorii` `st` on(`acc`.`id_accesoriu` = `st`.`id_accesoriu`)) join `furnizori` `fur` on(`acc`.`id_furnizor` = `fur`.`id_furnizor`)) WHERE `acc`.`activ` = 1 ORDER BY coalesce(`st`.`cantitate_disponibila`,0) ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_stocuri_medicamentoase`
--
DROP TABLE IF EXISTS `vw_stocuri_medicamentoase`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_stocuri_medicamentoase`  AS SELECT `m`.`id_medicament` AS `id_medicament`, `m`.`denumire` AS `nume_medicament`, `m`.`categorie` AS `categorie`, `m`.`forma` AS `forma`, `m`.`unitate_masura` AS `unitate_masura`, `m`.`pret` AS `pret_vanzare`, `m`.`stoc_minim` AS `stoc_minim`, coalesce(`s`.`cantitate_disponibila`,0) AS `stoc_curent`, CASE WHEN coalesce(`s`.`cantitate_disponibila`,0) <= 0 THEN 'STOC EPUIZAT' WHEN coalesce(`s`.`cantitate_disponibila`,0) <= `m`.`stoc_minim` THEN 'NECESITA REAPROVIZIONARE' ELSE 'STOC OPTIM' END AS `status_stoc`, `s`.`data_actualizarii` AS `data_actualizarii` FROM (`medicamente` `m` left join `stocuri` `s` on(`m`.`id_medicament` = `s`.`id_medicament`)) WHERE `m`.`activ` = 1 ;

-- --------------------------------------------------------

--
-- Structure for view `vw_top_servicii_profitabile`
--
DROP TABLE IF EXISTS `vw_top_servicii_profitabile`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_top_servicii_profitabile`  AS SELECT `s`.`id_serviciu` AS `id_serviciu`, `s`.`denumire` AS `serviciu`, `s`.`categorie` AS `categorie`, `s`.`pret` AS `pret_unitar_standard`, count(`cs`.`id_consultatie`) AS `frecventa_prestare`, coalesce(sum(`cs`.`cantitate` * `cs`.`pret_aplicat`),0.00) AS `venit_total_generat` FROM (`servicii` `s` join `consultatii_servicii` `cs` on(`s`.`id_serviciu` = `cs`.`id_serviciu`)) GROUP BY `s`.`id_serviciu`, `s`.`denumire`, `s`.`categorie`, `s`.`pret` HAVING `frecventa_prestare` >= 1 ORDER BY coalesce(sum(`cs`.`cantitate` * `cs`.`pret_aplicat`),0.00) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_total_cheltuieli_per_pacient`
--
DROP TABLE IF EXISTS `vw_total_cheltuieli_per_pacient`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_total_cheltuieli_per_pacient`  AS SELECT `a`.`id_animal` AS `id_animal`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`rasa` AS `rasa`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, count(`f`.`id_factura`) AS `numar_facturi`, coalesce(sum(`f`.`valoare_totala`),0.00) AS `total_cheltuit_pacient` FROM ((`animale` `a` join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `facturi` `f` on(`a`.`id_animal` = `f`.`id_animal`)) GROUP BY `a`.`id_animal`, `a`.`nume`, `a`.`specie`, `a`.`rasa`, `p`.`nume`, `p`.`prenume`, `p`.`telefon` HAVING `total_cheltuit_pacient` > 0 ORDER BY coalesce(sum(`f`.`valoare_totala`),0.00) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_tratamente_in_desfasurare`
--
DROP TABLE IF EXISTS `vw_tratamente_in_desfasurare`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_tratamente_in_desfasurare`  AS SELECT `t`.`id_tratament` AS `id_tratament`, `t`.`descriere` AS `schema_tratament`, `t`.`data_inceput` AS `data_inceput`, `t`.`data_sfarsit` AS `data_sfarsit`, to_days(`t`.`data_sfarsit`) - to_days('2026-11-17') AS `zile_ramase`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `medic_curant`, `t`.`recomandari` AS `recomandari` FROM (((((`tratamente` `t` join `consultatii` `c` on(`t`.`id_consultatie` = `c`.`id_consultatie`)) join `animale` `a` on(`c`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`c`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) WHERE `t`.`data_sfarsit` >= '2026-11-17' ORDER BY `t`.`data_sfarsit` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_urgente_medicale`
--
DROP TABLE IF EXISTS `vw_urgente_medicale`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_urgente_medicale`  AS SELECT `c`.`id_consultatie` AS `id_consultatie`, `c`.`data_consultatie` AS `data_consultatie`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `c`.`simptome` AS `simptome`, `c`.`observatii` AS `observatii`, `c`.`recomandari` AS `recomandari`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `f`.`valoare_totala` AS `total_facturat` FROM (((((`consultatii` `c` join `animale` `a` on(`c`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`c`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `facturi` `f` on(`c`.`id_consultatie` = `f`.`id_consultatie`)) WHERE `c`.`id_programare` is null OR `c`.`simptome` like '%URGENTA%' ORDER BY `c`.`data_consultatie` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_venituri_per_medic`
--
DROP TABLE IF EXISTS `vw_venituri_per_medic`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_venituri_per_medic`  AS SELECT `m`.`id_medic` AS `id_medic`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `m`.`specializare` AS `specializare`, count(distinct `c`.`id_consultatie`) AS `total_consultatii_efectuate`, count(distinct `f`.`id_factura`) AS `total_facturi_emise`, coalesce(sum(`pl`.`suma`),0.00) AS `total_incasari_realizate` FROM ((((`medici_veterinari` `m` join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `consultatii` `c` on(`m`.`id_medic` = `c`.`id_medic`)) left join `facturi` `f` on(`c`.`id_consultatie` = `f`.`id_consultatie`)) left join `plati` `pl` on(`f`.`id_factura` = `pl`.`id_factura`)) GROUP BY `m`.`id_medic`, `u`.`nume`, `u`.`prenume`, `m`.`specializare` HAVING `total_incasari_realizate` > 0 ORDER BY coalesce(sum(`pl`.`suma`),0.00) DESC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accesorii`
--
ALTER TABLE `accesorii`
  ADD PRIMARY KEY (`id_accesoriu`),
  ADD KEY `idx_accesorii_furnizor` (`id_furnizor`);

--
-- Indexes for table `animale`
--
ALTER TABLE `animale`
  ADD PRIMARY KEY (`id_animal`),
  ADD UNIQUE KEY `uq_animale_microcip` (`microcip`),
  ADD KEY `idx_animale_proprietar` (`id_proprietar`);

--
-- Indexes for table `comenzi_aprovizionare`
--
ALTER TABLE `comenzi_aprovizionare`
  ADD PRIMARY KEY (`id_comanda`),
  ADD KEY `fk_comenzi_furnizor` (`id_furnizor`),
  ADD KEY `fk_comenzi_utilizator` (`id_utilizator`);

--
-- Indexes for table `consultatii`
--
ALTER TABLE `consultatii`
  ADD PRIMARY KEY (`id_consultatie`),
  ADD UNIQUE KEY `uq_consultatii_programare` (`id_programare`),
  ADD KEY `idx_consultatii_data` (`data_consultatie`),
  ADD KEY `idx_consultatii_animal` (`id_animal`),
  ADD KEY `idx_consultatii_medic` (`id_medic`);

--
-- Indexes for table `consultatii_diagnostice`
--
ALTER TABLE `consultatii_diagnostice`
  ADD PRIMARY KEY (`id_consultatie`,`id_diagnostic`),
  ADD KEY `fk_cd_diagnostic` (`id_diagnostic`);

--
-- Indexes for table `consultatii_medicamente`
--
ALTER TABLE `consultatii_medicamente`
  ADD PRIMARY KEY (`id_consultatie`,`id_medicament`),
  ADD KEY `fk_cm_medicament` (`id_medicament`);

--
-- Indexes for table `consultatii_servicii`
--
ALTER TABLE `consultatii_servicii`
  ADD PRIMARY KEY (`id_consultatie`,`id_serviciu`),
  ADD KEY `fk_cs_serviciu` (`id_serviciu`);

--
-- Indexes for table `detalii_comanda`
--
ALTER TABLE `detalii_comanda`
  ADD PRIMARY KEY (`id_detaliu_comanda`),
  ADD KEY `fk_dc_comanda` (`id_comanda`),
  ADD KEY `fk_dc_medicament` (`id_medicament`);

--
-- Indexes for table `detalii_factura`
--
ALTER TABLE `detalii_factura`
  ADD PRIMARY KEY (`id_detaliu_factura`),
  ADD KEY `fk_df_factura` (`id_factura`),
  ADD KEY `fk_df_serviciu` (`id_serviciu`),
  ADD KEY `fk_df_medicament` (`id_medicament`);

--
-- Indexes for table `diagnostice`
--
ALTER TABLE `diagnostice`
  ADD PRIMARY KEY (`id_diagnostic`),
  ADD UNIQUE KEY `uq_diagnostice_denumire` (`denumire`);

--
-- Indexes for table `facturi`
--
ALTER TABLE `facturi`
  ADD PRIMARY KEY (`id_factura`),
  ADD KEY `fk_facturi_animal` (`id_animal`),
  ADD KEY `fk_facturi_consultatie` (`id_consultatie`),
  ADD KEY `idx_facturi_proprietar` (`id_proprietar`),
  ADD KEY `idx_facturi_status` (`status`);

--
-- Indexes for table `furnizori`
--
ALTER TABLE `furnizori`
  ADD PRIMARY KEY (`id_furnizor`),
  ADD UNIQUE KEY `uq_furnizori_cod_fiscal` (`cod_fiscal`);

--
-- Indexes for table `medicamente`
--
ALTER TABLE `medicamente`
  ADD PRIMARY KEY (`id_medicament`);

--
-- Indexes for table `medici_veterinari`
--
ALTER TABLE `medici_veterinari`
  ADD PRIMARY KEY (`id_medic`),
  ADD UNIQUE KEY `uq_medici_utilizator` (`id_utilizator`),
  ADD UNIQUE KEY `uq_medici_autorizatie` (`numar_autorizatie`);

--
-- Indexes for table `miscari_stoc`
--
ALTER TABLE `miscari_stoc`
  ADD PRIMARY KEY (`id_miscare`),
  ADD KEY `fk_ms_utilizator` (`id_utilizator`),
  ADD KEY `fk_ms_detaliu_comanda` (`id_detaliu_comanda`),
  ADD KEY `idx_miscari_medicament` (`id_medicament`);

--
-- Indexes for table `operatii`
--
ALTER TABLE `operatii`
  ADD PRIMARY KEY (`id_operatie`),
  ADD KEY `idx_operatii_animal` (`id_animal`),
  ADD KEY `idx_operatii_medic` (`id_medic`),
  ADD KEY `idx_operatii_consultatie` (`id_consultatie`);

--
-- Indexes for table `permisiuni`
--
ALTER TABLE `permisiuni`
  ADD PRIMARY KEY (`id_permisiune`),
  ADD UNIQUE KEY `uq_permisiuni_denumire` (`denumire`);

--
-- Indexes for table `plati`
--
ALTER TABLE `plati`
  ADD PRIMARY KEY (`id_plata`),
  ADD KEY `idx_plati_factura` (`id_factura`);

--
-- Indexes for table `programari`
--
ALTER TABLE `programari`
  ADD PRIMARY KEY (`id_programare`),
  ADD KEY `idx_programari_data` (`data_programare`,`ora_programare`),
  ADD KEY `idx_programari_medic` (`id_medic`),
  ADD KEY `idx_programari_animal` (`id_animal`);

--
-- Indexes for table `proprietari`
--
ALTER TABLE `proprietari`
  ADD PRIMARY KEY (`id_proprietar`);

--
-- Indexes for table `roluri`
--
ALTER TABLE `roluri`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `uq_roluri_denumire` (`denumire`);

--
-- Indexes for table `roluri_permisiuni`
--
ALTER TABLE `roluri_permisiuni`
  ADD PRIMARY KEY (`id_rol`,`id_permisiune`),
  ADD KEY `fk_rp_permisiune` (`id_permisiune`);

--
-- Indexes for table `servicii`
--
ALTER TABLE `servicii`
  ADD PRIMARY KEY (`id_serviciu`);

--
-- Indexes for table `stocuri`
--
ALTER TABLE `stocuri`
  ADD PRIMARY KEY (`id_stoc`),
  ADD UNIQUE KEY `uq_stocuri_medicament` (`id_medicament`);

--
-- Indexes for table `stocuri_accesorii`
--
ALTER TABLE `stocuri_accesorii`
  ADD PRIMARY KEY (`id_stoc_accesoriu`),
  ADD UNIQUE KEY `uq_stocuri_accesoriu` (`id_accesoriu`);

--
-- Indexes for table `tratamente`
--
ALTER TABLE `tratamente`
  ADD PRIMARY KEY (`id_tratament`),
  ADD KEY `fk_tratamente_consultatie` (`id_consultatie`);

--
-- Indexes for table `utilizatori`
--
ALTER TABLE `utilizatori`
  ADD PRIMARY KEY (`id_utilizator`),
  ADD UNIQUE KEY `uq_utilizatori_email` (`email`),
  ADD KEY `idx_utilizatori_rol` (`id_rol`);

--
-- Indexes for table `vaccinari`
--
ALTER TABLE `vaccinari`
  ADD PRIMARY KEY (`id_vaccinare`),
  ADD KEY `fk_vaccinari_medic` (`id_medic`),
  ADD KEY `fk_vaccinari_consultatie` (`id_consultatie`),
  ADD KEY `idx_vaccinari_animal` (`id_animal`),
  ADD KEY `idx_vaccinari_rapel` (`data_recomandata_repetare`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accesorii`
--
ALTER TABLE `accesorii`
  MODIFY `id_accesoriu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `animale`
--
ALTER TABLE `animale`
  MODIFY `id_animal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comenzi_aprovizionare`
--
ALTER TABLE `comenzi_aprovizionare`
  MODIFY `id_comanda` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consultatii`
--
ALTER TABLE `consultatii`
  MODIFY `id_consultatie` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detalii_comanda`
--
ALTER TABLE `detalii_comanda`
  MODIFY `id_detaliu_comanda` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detalii_factura`
--
ALTER TABLE `detalii_factura`
  MODIFY `id_detaliu_factura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `diagnostice`
--
ALTER TABLE `diagnostice`
  MODIFY `id_diagnostic` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `facturi`
--
ALTER TABLE `facturi`
  MODIFY `id_factura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `furnizori`
--
ALTER TABLE `furnizori`
  MODIFY `id_furnizor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `medicamente`
--
ALTER TABLE `medicamente`
  MODIFY `id_medicament` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medici_veterinari`
--
ALTER TABLE `medici_veterinari`
  MODIFY `id_medic` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `miscari_stoc`
--
ALTER TABLE `miscari_stoc`
  MODIFY `id_miscare` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `operatii`
--
ALTER TABLE `operatii`
  MODIFY `id_operatie` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `permisiuni`
--
ALTER TABLE `permisiuni`
  MODIFY `id_permisiune` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `plati`
--
ALTER TABLE `plati`
  MODIFY `id_plata` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `programari`
--
ALTER TABLE `programari`
  MODIFY `id_programare` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `proprietari`
--
ALTER TABLE `proprietari`
  MODIFY `id_proprietar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `roluri`
--
ALTER TABLE `roluri`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `servicii`
--
ALTER TABLE `servicii`
  MODIFY `id_serviciu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stocuri`
--
ALTER TABLE `stocuri`
  MODIFY `id_stoc` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stocuri_accesorii`
--
ALTER TABLE `stocuri_accesorii`
  MODIFY `id_stoc_accesoriu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tratamente`
--
ALTER TABLE `tratamente`
  MODIFY `id_tratament` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `utilizatori`
--
ALTER TABLE `utilizatori`
  MODIFY `id_utilizator` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `vaccinari`
--
ALTER TABLE `vaccinari`
  MODIFY `id_vaccinare` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accesorii`
--
ALTER TABLE `accesorii`
  ADD CONSTRAINT `fk_accesorii_furnizor` FOREIGN KEY (`id_furnizor`) REFERENCES `furnizori` (`id_furnizor`) ON UPDATE CASCADE;

--
-- Constraints for table `animale`
--
ALTER TABLE `animale`
  ADD CONSTRAINT `fk_animale_proprietar` FOREIGN KEY (`id_proprietar`) REFERENCES `proprietari` (`id_proprietar`) ON UPDATE CASCADE;

--
-- Constraints for table `comenzi_aprovizionare`
--
ALTER TABLE `comenzi_aprovizionare`
  ADD CONSTRAINT `fk_comenzi_furnizor` FOREIGN KEY (`id_furnizor`) REFERENCES `furnizori` (`id_furnizor`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comenzi_utilizator` FOREIGN KEY (`id_utilizator`) REFERENCES `utilizatori` (`id_utilizator`) ON UPDATE CASCADE;

--
-- Constraints for table `consultatii`
--
ALTER TABLE `consultatii`
  ADD CONSTRAINT `fk_consultatii_animal` FOREIGN KEY (`id_animal`) REFERENCES `animale` (`id_animal`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_consultatii_medic` FOREIGN KEY (`id_medic`) REFERENCES `medici_veterinari` (`id_medic`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_consultatii_programare` FOREIGN KEY (`id_programare`) REFERENCES `programari` (`id_programare`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `consultatii_diagnostice`
--
ALTER TABLE `consultatii_diagnostice`
  ADD CONSTRAINT `fk_cd_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cd_diagnostic` FOREIGN KEY (`id_diagnostic`) REFERENCES `diagnostice` (`id_diagnostic`) ON UPDATE CASCADE;

--
-- Constraints for table `consultatii_medicamente`
--
ALTER TABLE `consultatii_medicamente`
  ADD CONSTRAINT `fk_cm_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cm_medicament` FOREIGN KEY (`id_medicament`) REFERENCES `medicamente` (`id_medicament`) ON UPDATE CASCADE;

--
-- Constraints for table `consultatii_servicii`
--
ALTER TABLE `consultatii_servicii`
  ADD CONSTRAINT `fk_cs_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cs_serviciu` FOREIGN KEY (`id_serviciu`) REFERENCES `servicii` (`id_serviciu`) ON UPDATE CASCADE;

--
-- Constraints for table `detalii_comanda`
--
ALTER TABLE `detalii_comanda`
  ADD CONSTRAINT `fk_dc_comanda` FOREIGN KEY (`id_comanda`) REFERENCES `comenzi_aprovizionare` (`id_comanda`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_dc_medicament` FOREIGN KEY (`id_medicament`) REFERENCES `medicamente` (`id_medicament`) ON UPDATE CASCADE;

--
-- Constraints for table `detalii_factura`
--
ALTER TABLE `detalii_factura`
  ADD CONSTRAINT `fk_df_factura` FOREIGN KEY (`id_factura`) REFERENCES `facturi` (`id_factura`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_df_medicament` FOREIGN KEY (`id_medicament`) REFERENCES `medicamente` (`id_medicament`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_df_serviciu` FOREIGN KEY (`id_serviciu`) REFERENCES `servicii` (`id_serviciu`) ON UPDATE CASCADE;

--
-- Constraints for table `facturi`
--
ALTER TABLE `facturi`
  ADD CONSTRAINT `fk_facturi_animal` FOREIGN KEY (`id_animal`) REFERENCES `animale` (`id_animal`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_facturi_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_facturi_proprietar` FOREIGN KEY (`id_proprietar`) REFERENCES `proprietari` (`id_proprietar`) ON UPDATE CASCADE;

--
-- Constraints for table `medici_veterinari`
--
ALTER TABLE `medici_veterinari`
  ADD CONSTRAINT `fk_medici_utilizator` FOREIGN KEY (`id_utilizator`) REFERENCES `utilizatori` (`id_utilizator`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `miscari_stoc`
--
ALTER TABLE `miscari_stoc`
  ADD CONSTRAINT `fk_ms_detaliu_comanda` FOREIGN KEY (`id_detaliu_comanda`) REFERENCES `detalii_comanda` (`id_detaliu_comanda`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ms_medicament` FOREIGN KEY (`id_medicament`) REFERENCES `medicamente` (`id_medicament`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ms_utilizator` FOREIGN KEY (`id_utilizator`) REFERENCES `utilizatori` (`id_utilizator`) ON UPDATE CASCADE;

--
-- Constraints for table `operatii`
--
ALTER TABLE `operatii`
  ADD CONSTRAINT `fk_operatii_animal` FOREIGN KEY (`id_animal`) REFERENCES `animale` (`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_operatii_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_operatii_medic` FOREIGN KEY (`id_medic`) REFERENCES `medici_veterinari` (`id_medic`) ON UPDATE CASCADE;

--
-- Constraints for table `plati`
--
ALTER TABLE `plati`
  ADD CONSTRAINT `fk_plati_factura` FOREIGN KEY (`id_factura`) REFERENCES `facturi` (`id_factura`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `programari`
--
ALTER TABLE `programari`
  ADD CONSTRAINT `fk_programari_animal` FOREIGN KEY (`id_animal`) REFERENCES `animale` (`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_programari_medic` FOREIGN KEY (`id_medic`) REFERENCES `medici_veterinari` (`id_medic`) ON UPDATE CASCADE;

--
-- Constraints for table `roluri_permisiuni`
--
ALTER TABLE `roluri_permisiuni`
  ADD CONSTRAINT `fk_rp_permisiune` FOREIGN KEY (`id_permisiune`) REFERENCES `permisiuni` (`id_permisiune`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rp_rol` FOREIGN KEY (`id_rol`) REFERENCES `roluri` (`id_rol`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stocuri`
--
ALTER TABLE `stocuri`
  ADD CONSTRAINT `fk_stocuri_medicament` FOREIGN KEY (`id_medicament`) REFERENCES `medicamente` (`id_medicament`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stocuri_accesorii`
--
ALTER TABLE `stocuri_accesorii`
  ADD CONSTRAINT `fk_stocuri_accesoriu` FOREIGN KEY (`id_accesoriu`) REFERENCES `accesorii` (`id_accesoriu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tratamente`
--
ALTER TABLE `tratamente`
  ADD CONSTRAINT `fk_tratamente_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `utilizatori`
--
ALTER TABLE `utilizatori`
  ADD CONSTRAINT `fk_utilizatori_rol` FOREIGN KEY (`id_rol`) REFERENCES `roluri` (`id_rol`) ON UPDATE CASCADE;

--
-- Constraints for table `vaccinari`
--
ALTER TABLE `vaccinari`
  ADD CONSTRAINT `fk_vaccinari_animal` FOREIGN KEY (`id_animal`) REFERENCES `animale` (`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vaccinari_consultatie` FOREIGN KEY (`id_consultatie`) REFERENCES `consultatii` (`id_consultatie`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vaccinari_medic` FOREIGN KEY (`id_medic`) REFERENCES `medici_veterinari` (`id_medic`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
