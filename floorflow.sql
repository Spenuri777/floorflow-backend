-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Maj 09, 2026 at 08:36 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `floorflow`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `data` text DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `created_at`, `data`, `name`, `updated_at`, `user_id`) VALUES
(5, '2026-05-08 22:28:36.000000', '{\"doors\":[],\"tables\":[],\"walls\":[{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":43.36,\"y\":44.99},\"end\":{\"x\":55.06,\"y\":46.19},\"thickness\":0.25,\"length\":11.761377470347599},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":55.06,\"y\":46.19},\"end\":{\"x\":54.62,\"y\":51.21},\"thickness\":0.25,\"length\":5.03924597534195},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":54.62,\"y\":51.21},\"end\":{\"x\":43.02,\"y\":50.77},\"thickness\":0.25,\"length\":11.608341828185448},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":37.74,\"y\":44.15},\"end\":{\"x\":44.1,\"y\":48.73},\"thickness\":0.25,\"length\":7.837474082891756}],\"texts\":[],\"rulers\":[],\"stairs\":[],\"chairs\":[],\"windows\":[],\"beds\":[]}', 'porjektnmowy123', '2026-05-09 12:15:23.000000', 1),
(6, '2026-05-09 12:15:51.000000', '{\"doors\":[{\"name\":\"Drzwi\",\"visible\":true,\"locked\":false,\"start\":{\"x\":47.98289972882408,\"y\":48.68127825204019},\"end\":{\"x\":47.98289972882408,\"y\":49.675817722776216},\"thickness\":0.25,\"side\":true,\"openAngle\":90,\"length\":0.9945394707360293},{\"name\":\"Drzwi\",\"visible\":true,\"locked\":false,\"start\":{\"x\":43.000314100922125,\"y\":48.68127825204019},\"end\":{\"x\":43.000314100922125,\"y\":49.688095987847035},\"thickness\":0.25,\"side\":true,\"openAngle\":90,\"length\":1.0068177358068482},{\"name\":\"Drzwi\",\"visible\":true,\"locked\":false,\"start\":{\"x\":51.51555219616022,\"y\":49.773406601385574},\"end\":{\"x\":51.51555219616022,\"y\":48.77347796989249},\"thickness\":0.25,\"side\":true,\"openAngle\":90,\"length\":0.9999286314930842},{\"name\":\"Drzwi\",\"visible\":true,\"locked\":false,\"start\":{\"x\":51.51555219616022,\"y\":41.7835799115123},\"end\":{\"x\":51.51555219616022,\"y\":42.78226302945355},\"thickness\":0.25,\"side\":true,\"openAngle\":90,\"length\":0.9986831179412547},{\"name\":\"Drzwi\",\"visible\":true,\"locked\":false,\"start\":{\"x\":50.82031726985959,\"y\":39.96993939950158},\"end\":{\"x\":49.82245749615774,\"y\":39.96993939950158},\"thickness\":0.25,\"side\":true,\"openAngle\":90,\"length\":0.9978597737018546},{\"name\":\"Drzwi\",\"visible\":true,\"locked\":false,\"start\":{\"x\":47.98289972882408,\"y\":40.80071932195675},\"end\":{\"x\":47.98289972882408,\"y\":41.79892094552969},\"thickness\":0.25,\"side\":true,\"openAngle\":90,\"length\":0.998201623572939}],\"tables\":[{\"name\":\"Stół\",\"visible\":true,\"locked\":false,\"place\":{\"x\":53.17732233632626,\"y\":48.90104345742446},\"width\":1.5,\"height\":0.9,\"direction\":true},{\"name\":\"Stół\",\"visible\":true,\"locked\":false,\"place\":{\"x\":51.672560431564364,\"y\":43.11056726694826},\"width\":1.5,\"height\":0.9,\"direction\":true},{\"name\":\"Stół\",\"visible\":true,\"locked\":false,\"place\":{\"x\":53.158274717278644,\"y\":41.891519647900644},\"width\":1.5,\"height\":0.9,\"direction\":true},{\"name\":\"Stół\",\"visible\":true,\"locked\":false,\"place\":{\"x\":40.11065566965959,\"y\":44.53913869551969},\"width\":1.5,\"height\":0.9,\"direction\":true}],\"walls\":[{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":39.98485,\"y\":39.9885},\"end\":{\"x\":39.98485,\"y\":49.9806540211558},\"thickness\":0.25,\"length\":9.992154021155798},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":39.98485,\"y\":49.9806540211558},\"end\":{\"x\":54.97464229359608,\"y\":49.9806540211558},\"thickness\":0.25,\"length\":14.989792293596075},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":54.97464229359608,\"y\":49.9806540211558},\"end\":{\"x\":54.97464229359608,\"y\":36.98658495128659},\"thickness\":0.25,\"length\":12.994069069869212},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":54.97464229359608,\"y\":36.98658495128659},\"end\":{\"x\":48.99135002551004,\"y\":36.98658495128659},\"thickness\":0.25,\"length\":5.983292268086039},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":48.99135002551004,\"y\":36.98658495128659},\"end\":{\"x\":48.99135002551004,\"y\":39.96993939950158},\"thickness\":0.25,\"length\":2.983354448214989},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":48.99135002551004,\"y\":39.96993939950158},\"end\":{\"x\":39.98483087517215,\"y\":39.96993939950158},\"thickness\":0.25,\"length\":9.006519150337887},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":47.98289972882408,\"y\":39.96993939950158},\"end\":{\"x\":47.98289972882408,\"y\":49.982144743583724},\"thickness\":0.25,\"length\":10.012205344082147},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":43.000314100922125,\"y\":39.96993939950158},\"end\":{\"x\":43.000314100922125,\"y\":50.0015802257593},\"thickness\":0.25,\"length\":10.031640826257721},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":51.51555219616022,\"y\":36.98658495128659},\"end\":{\"x\":51.51555219616022,\"y\":50.00908206176935},\"thickness\":0.25,\"length\":13.02249711048276},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":51.51555219616022,\"y\":42.94967087727081},\"end\":{\"x\":54.97487356055798,\"y\":42.94967087727081},\"thickness\":0.25,\"length\":3.459321364397759},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":48.99135002551004,\"y\":39.96993939950158},\"end\":{\"x\":51.51586486774029,\"y\":39.96993939950158},\"thickness\":0.25,\"length\":2.5245148422302535},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":47.98289972882408,\"y\":42.94967087727081},\"end\":{\"x\":42.99886927753517,\"y\":42.94967087727081},\"thickness\":0.25,\"length\":4.984030451288909},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":44.43555219616022,\"y\":45.009670877270814},\"end\":{\"x\":46.65699316994278,\"y\":45.009670877270814},\"thickness\":0.1,\"length\":2.2214409737825633},{\"name\":\"Ściana\",\"visible\":true,\"locked\":false,\"start\":{\"x\":41.795552196160216,\"y\":39.96993939950158},\"end\":{\"x\":41.795552196160216,\"y\":41.61015868947084},\"thickness\":0.1,\"length\":1.6402192899692665}],\"texts\":[{\"name\":\"Tekst\",\"visible\":true,\"locked\":false,\"place\":{\"x\":44.65188518995451,\"y\":47.646124726785004},\"text\":\"sypialnia\",\"size\":1.0},{\"name\":\"Tekst\",\"visible\":true,\"locked\":false,\"place\":{\"x\":48.72672518995452,\"y\":44.219554726785},\"text\":\"klatka schodowa\",\"size\":1.0}],\"rulers\":[{\"name\":\"Wymiar\",\"visible\":true,\"locked\":false,\"start\":{\"x\":39.981753032754824,\"y\":35.011871578257775},\"end\":{\"x\":54.99258224776236,\"y\":35.011871578257775},\"thickness\":0.0,\"length\":15.010829215007533},{\"name\":\"Wymiar\",\"visible\":true,\"locked\":false,\"start\":{\"x\":37.982599472816815,\"y\":36.9858426671509},\"end\":{\"x\":37.982599472816815,\"y\":49.97929161662834},\"thickness\":0.0,\"length\":12.99344894947744}],\"stairs\":[{\"name\":\"Schody\",\"visible\":true,\"locked\":false,\"place\":{\"x\":48.0953371908222,\"y\":42.4812255244735},\"width\":1.25,\"height\":5.3999999999999995,\"direction\":true,\"stepsCount\":14}],\"chairs\":[{\"name\":\"Krzesło\",\"visible\":true,\"locked\":false,\"place\":{\"x\":40.70113186013578,\"y\":44.062948219329215},\"width\":0.5,\"height\":0.5,\"direction\":true},{\"name\":\"Krzesło\",\"visible\":true,\"locked\":false,\"place\":{\"x\":40.73922709823102,\"y\":45.73913869551969},\"width\":0.5,\"height\":0.5,\"direction\":true},{\"name\":\"Krzesło\",\"visible\":true,\"locked\":false,\"place\":{\"x\":53.7106556696596,\"y\":48.31056726694826},\"width\":0.5,\"height\":0.5,\"direction\":true},{\"name\":\"Krzesło\",\"visible\":true,\"locked\":false,\"place\":{\"x\":53.69160805061198,\"y\":41.30104345742445},\"width\":0.5,\"height\":0.5,\"direction\":true},{\"name\":\"Krzesło\",\"visible\":true,\"locked\":false,\"place\":{\"x\":52.205893764897695,\"y\":44.15818631456731},\"width\":0.5,\"height\":0.5,\"direction\":true}],\"windows\":[{\"name\":\"Okno\",\"visible\":true,\"locked\":false,\"start\":{\"x\":39.98485,\"y\":49.969670877270815},\"end\":{\"x\":54.97464631731539,\"y\":49.969670877270815},\"thickness\":0.25,\"length\":14.989796317315388},{\"name\":\"Okno\",\"visible\":true,\"locked\":false,\"start\":{\"x\":54.97464631731539,\"y\":49.969670877270815},\"end\":{\"x\":54.97464631731539,\"y\":47.00631898006167},\"thickness\":0.25,\"length\":2.9633518972091437},{\"name\":\"Okno\",\"visible\":true,\"locked\":false,\"start\":{\"x\":44.00885627799901,\"y\":39.96993939950158},\"end\":{\"x\":47.18997251386095,\"y\":39.96993939950158},\"thickness\":0.25,\"length\":3.1811162358619427},{\"name\":\"Okno\",\"visible\":true,\"locked\":false,\"start\":{\"x\":50.324077179734786,\"y\":36.98658495128659},\"end\":{\"x\":51.185955962850095,\"y\":36.98658495128659},\"thickness\":0.25,\"length\":0.8618787831153085},{\"name\":\"Okno\",\"visible\":true,\"locked\":false,\"start\":{\"x\":54.97464229359608,\"y\":39.003612719757},\"end\":{\"x\":54.97464229359608,\"y\":41.51089645245607},\"thickness\":0.25,\"length\":2.5072837326990722},{\"name\":\"Okno\",\"visible\":true,\"locked\":false,\"start\":{\"x\":42.078032132220336,\"y\":39.96993939950158},\"end\":{\"x\":42.592549906616405,\"y\":39.96993939950158},\"thickness\":0.25,\"length\":0.5145177743960687}],\"beds\":[{\"name\":\"Łóżko\",\"visible\":true,\"locked\":false,\"place\":{\"x\":44.9311794791834,\"y\":45.138281552662555},\"width\":1.6,\"height\":2.0,\"direction\":true},{\"name\":\"Łóżko\",\"visible\":true,\"locked\":false,\"place\":{\"x\":53.22617947918341,\"y\":43.18528155266255},\"width\":1.0,\"height\":2.0,\"direction\":true},{\"name\":\"Łóżko\",\"visible\":true,\"locked\":false,\"place\":{\"x\":52.995179479183406,\"y\":37.13728155266255},\"width\":1.6,\"height\":2.0,\"direction\":true}]}', 'projekt pokoju 1234344', '2026-05-09 12:22:29.000000', 1);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `created_at`, `email`, `password`) VALUES
(1, '2026-05-08 10:13:49.000000', 'jankowalski@mail.com', 'Haslo1234');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKhswfwa3ga88vxv1pmboss6jhm` (`user_id`);

--
-- Indeksy dla tabeli `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `FKhswfwa3ga88vxv1pmboss6jhm` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
