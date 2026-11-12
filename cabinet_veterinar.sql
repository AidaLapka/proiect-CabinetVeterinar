-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 12, 2026 at 08:51 PM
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
(4, 3, 'Milo', 'Pisica', 'Europeana', 'Masculin', '2023-01-20', 3.80, '642098100456789', 'Castrat');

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
(2, 2, 1, '2026-11-11', NULL, 'Plasata', 'Comanda urgenta stoc antiparazitare');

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
(2, 2, 2, 2, '2026-11-10 11:45:00', 'Control profilactic pentru administrare vaccin', 'Stare generala excelenta, mucoase roz, temperatura 38.4C', 4.25, 'Administrat vaccin Tricat, monitorizare 24h impotriva reactiilor');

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
(2, 4, 'Pacient perfect apt pentru imunizare');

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
(1, 2, 'Prescris', 1.00, '4 picaturi / ureche', 'De 2 ori / zi', '7 zile', 'A se curata urechea inainte de instilare');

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
(2, 1, 1, 100.00, 'Consultatie clinica pre-vaccinare');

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
(3, 2, 6, 15, 110.00);

-- --------------------------------------------------------

--
-- Table structure for table `detalii_factura`
--

CREATE TABLE `detalii_factura` (
  `id_detaliu_factura` int(11) NOT NULL,
  `id_factura` int(11) NOT NULL,
  `id_serviciu` int(11) DEFAULT NULL,
  `id_medicament` int(11) DEFAULT NULL,
  `descriere` varchar(255) NOT NULL,
  `cantitate` decimal(8,2) NOT NULL DEFAULT 1.00,
  `pret_unitar` decimal(10,2) NOT NULL,
  `valoare` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `detalii_factura`
--

INSERT INTO `detalii_factura` (`id_detaliu_factura`, `id_factura`, `id_serviciu`, `id_medicament`, `descriere`, `cantitate`, `pret_unitar`, `valoare`) VALUES
(1, 1, 1, NULL, 'Serviciu: Consultatie generala', 1.00, 100.00, 100.00),
(2, 1, 6, NULL, 'Serviciu: Toaletaj auricular si curatare', 1.00, 50.00, 50.00),
(3, 1, NULL, 2, 'Medicament: Otisan Solutie Otica 20ml', 1.00, 45.00, 45.00),
(4, 2, 1, NULL, 'Serviciu: Consultatie generala', 1.00, 100.00, 100.00);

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
(5, 'Tartru dentar gradul 2', 'Depozite moderate de tartru supra si subgingival cu gingivita usoara');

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
(2, 2, 2, 2, '2026-11-10', 100.00, 'Achitata');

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
(2, 'PharmaPet Distribution SRL', '0219876543', 'vanzari@pharmapet.ro', 'Soseaua Odaii 22, Bucuresti', 'RO24567890');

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
(7, 'Simparica Trio 10-20kg', 'Antiparazitar complet cu spectru larg', 'Zoetis', 'Tableta masticabila', 'buc', 60.00, 10, 1);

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
(2, 3, '0732333444', 'Dermatologie si Profilaxie', 'CMV-CJ-1088');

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
(3, 2, 2, NULL, 'Iesire', 1.00, '2026-11-10 10:20:00', 'Consum medical / eliberare tratament consultatia #1');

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
(2, 2, '2026-11-10 12:10:00', 100.00, 'Numerar', 'Bon fiscal emis #5581');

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
(4, 4, 2, '2026-11-16', '16:00:00', 'Control de rutina post-operator sterilizare', 'Programata', 'Inregistrata prin dispecerat');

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
(3, 'Muresan', 'Cristian', '0744556677', 'cristian.muresan@example.com', 'Bvd. 21 Decembrie 1989, Cluj-Napoca');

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
(7, 'Microcipare si inregistrare RECS', 'Implantare transponder ISO si inregistrare in registrul national', 'Identificare', 80.00, 1);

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
(7, 7, 15.00, '2026-11-12 17:19:54');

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
(1, 1, 'Schema terapeutica otita externa cu Otisan picaturi', '2026-11-10', '2026-11-17', 'Revenire la recontrol la finalizarea celor 7 zile');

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
(3, 2, 'Dumitrescu', 'Ana', 'ana.dumitrescu@cabinetvet.ro', '$2y$10$a1b2c3d4emedichash2demo1234567890', '2026-11-12 17:19:54', 1);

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
(1, 2, 2, 2, 'Nobivac Tricat Trio', '2026-11-10', '2027-11-10', 'Administrat subcutanat, lot 44521/2026, rapel la 1 an');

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
-- Structure for view `vw_activitate_medici`
--
DROP TABLE IF EXISTS `vw_activitate_medici`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_activitate_medici`  AS SELECT `m`.`id_medic` AS `id_medic`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `m`.`specializare` AS `specializare`, `m`.`numar_autorizatie` AS `numar_autorizatie`, count(distinct `c`.`id_consultatie`) AS `total_consultatii_efectuate`, count(distinct `pr`.`id_programare`) AS `total_programari_alocate`, count(distinct `v`.`id_vaccinare`) AS `total_vaccinari_administrate` FROM ((((`medici_veterinari` `m` join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `consultatii` `c` on(`m`.`id_medic` = `c`.`id_medic`)) left join `programari` `pr` on(`m`.`id_medic` = `pr`.`id_medic`)) left join `vaccinari` `v` on(`m`.`id_medic` = `v`.`id_medic`)) GROUP BY `m`.`id_medic`, `u`.`nume`, `u`.`prenume`, `m`.`specializare`, `m`.`numar_autorizatie` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_facturi_plati`
--
DROP TABLE IF EXISTS `vw_facturi_plati`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_facturi_plati`  AS SELECT `f`.`id_factura` AS `id_factura`, `f`.`data_facturii` AS `data_facturii`, `f`.`id_proprietar` AS `id_proprietar`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `a`.`nume` AS `nume_pacient`, `f`.`valoare_totala` AS `total_factura`, coalesce(sum(`pl`.`suma`),0.00) AS `total_achitat`, `f`.`valoare_totala`- coalesce(sum(`pl`.`suma`),0.00) AS `rest_de_plata`, CASE WHEN coalesce(sum(`pl`.`suma`),0.00) >= `f`.`valoare_totala` AND `f`.`valoare_totala` > 0 THEN 'Achitata integral' WHEN coalesce(sum(`pl`.`suma`),0.00) > 0 THEN 'Achitata partial' ELSE 'Neachitata' END AS `stare_financiara_reala`, `f`.`status` AS `status_document` FROM (((`facturi` `f` join `proprietari` `p` on(`f`.`id_proprietar` = `p`.`id_proprietar`)) left join `animale` `a` on(`f`.`id_animal` = `a`.`id_animal`)) left join `plati` `pl` on(`f`.`id_factura` = `pl`.`id_factura`)) GROUP BY `f`.`id_factura`, `f`.`data_facturii`, `f`.`id_proprietar`, `p`.`nume`, `p`.`prenume`, `p`.`telefon`, `a`.`nume`, `f`.`valoare_totala`, `f`.`status` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_istoric_medical_animale`
--
DROP TABLE IF EXISTS `vw_istoric_medical_animale`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_istoric_medical_animale`  AS SELECT `c`.`id_consultatie` AS `id_consultatie`, `c`.`data_consultatie` AS `data_consultatie`, `a`.`id_animal` AS `id_animal`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `c`.`simptome` AS `simptome`, `c`.`observatii` AS `observatii_consultatie`, `c`.`greutate` AS `greutate_la_consultatie`, group_concat(distinct `d`.`denumire` separator '; ') AS `diagnostice_stabilite`, group_concat(distinct `t`.`descriere` separator '; ') AS `tratamente_prescrise`, `c`.`recomandari` AS `recomandari` FROM (((((((`consultatii` `c` join `animale` `a` on(`c`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`c`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) left join `consultatii_diagnostice` `cd` on(`c`.`id_consultatie` = `cd`.`id_consultatie`)) left join `diagnostice` `d` on(`cd`.`id_diagnostic` = `d`.`id_diagnostic`)) left join `tratamente` `t` on(`c`.`id_consultatie` = `t`.`id_consultatie`)) GROUP BY `c`.`id_consultatie`, `c`.`data_consultatie`, `a`.`id_animal`, `a`.`nume`, `a`.`specie`, `p`.`nume`, `p`.`prenume`, `u`.`nume`, `u`.`prenume`, `c`.`simptome`, `c`.`observatii`, `c`.`greutate`, `c`.`recomandari` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_programari_detaliate`
--
DROP TABLE IF EXISTS `vw_programari_detaliate`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_programari_detaliate`  AS SELECT `pr`.`id_programare` AS `id_programare`, `pr`.`data_programare` AS `data_programare`, `pr`.`ora_programare` AS `ora_programare`, `pr`.`status` AS `status_programare`, `pr`.`motiv` AS `motiv`, `a`.`id_animal` AS `id_animal`, `a`.`nume` AS `nume_animal`, `a`.`specie` AS `specie`, `a`.`rasa` AS `rasa`, `p`.`id_proprietar` AS `id_proprietar`, concat(`p`.`nume`,' ',`p`.`prenume`) AS `nume_proprietar`, `p`.`telefon` AS `telefon_proprietar`, `m`.`id_medic` AS `id_medic`, concat(`u`.`nume`,' ',`u`.`prenume`) AS `nume_medic`, `m`.`specializare` AS `specializare` FROM ((((`programari` `pr` join `animale` `a` on(`pr`.`id_animal` = `a`.`id_animal`)) join `proprietari` `p` on(`a`.`id_proprietar` = `p`.`id_proprietar`)) join `medici_veterinari` `m` on(`pr`.`id_medic` = `m`.`id_medic`)) join `utilizatori` `u` on(`m`.`id_utilizator` = `u`.`id_utilizator`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_stocuri_medicamentoase`
--
DROP TABLE IF EXISTS `vw_stocuri_medicamentoase`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_stocuri_medicamentoase`  AS SELECT `m`.`id_medicament` AS `id_medicament`, `m`.`denumire` AS `nume_medicament`, `m`.`categorie` AS `categorie`, `m`.`forma` AS `forma`, `m`.`unitate_masura` AS `unitate_masura`, `m`.`pret` AS `pret_vanzare`, `m`.`stoc_minim` AS `stoc_minim`, coalesce(`s`.`cantitate_disponibila`,0) AS `stoc_curent`, CASE WHEN coalesce(`s`.`cantitate_disponibila`,0) <= 0 THEN 'STOC EPUIZAT' WHEN coalesce(`s`.`cantitate_disponibila`,0) <= `m`.`stoc_minim` THEN 'NECESITA REAPROVIZIONARE' ELSE 'STOC OPTIM' END AS `status_stoc`, `s`.`data_actualizarii` AS `data_actualizarii` FROM (`medicamente` `m` left join `stocuri` `s` on(`m`.`id_medicament` = `s`.`id_medicament`)) WHERE `m`.`activ` = 1 ;

--
-- Indexes for dumped tables
--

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
  MODIFY `id_diagnostic` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `facturi`
--
ALTER TABLE `facturi`
  MODIFY `id_factura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `furnizori`
--
ALTER TABLE `furnizori`
  MODIFY `id_furnizor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `medicamente`
--
ALTER TABLE `medicamente`
  MODIFY `id_medicament` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medici_veterinari`
--
ALTER TABLE `medici_veterinari`
  MODIFY `id_medic` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `miscari_stoc`
--
ALTER TABLE `miscari_stoc`
  MODIFY `id_miscare` int(11) NOT NULL AUTO_INCREMENT;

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
  MODIFY `id_proprietar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
-- AUTO_INCREMENT for table `tratamente`
--
ALTER TABLE `tratamente`
  MODIFY `id_tratament` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `utilizatori`
--
ALTER TABLE `utilizatori`
  MODIFY `id_utilizator` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `vaccinari`
--
ALTER TABLE `vaccinari`
  MODIFY `id_vaccinare` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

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
