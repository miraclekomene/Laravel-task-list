-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2025 at 10:26 AM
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
-- Database: `laravel-10-task-list`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(17, '0001_01_01_000000_create_users_table', 1),
(18, '0001_01_01_000001_create_cache_table', 1),
(19, '0001_01_01_000002_create_jobs_table', 1),
(20, '2025_12_11_200955_create_tasks_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('AjctcwpJrGmlzjZ4jSbJBjxOV10fMdiyf5vUzNXy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0Q2a1NzVUZYVXRySUl2WVpYdkc2dEN0bnlJbEdHRmlxUHlhUldwMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90YXNrcyI7czo1OiJyb3V0ZSI7czoxMDoidGFzay5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1765874554),
('s14zOGT3kWqMuTHUdlltne9nQt9JSPljB8pWxqRh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDRiMFp5TDZIYndKc2ZGSnBsMXpFMDlhcmJOSXFudDNTc21oTUpRMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90YXNrcy8yMyI7czo1OiJyb3V0ZSI7czo5OiJ0YXNrLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765816435);

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `long_description` text DEFAULT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `title`, `description`, `long_description`, `is_completed`, `created_at`, `updated_at`) VALUES
(1, 'Et non maiores est iste aut.', 'Ratione et corporis eum nemo. Ipsum rem at commodi velit vel doloribus natus omnis. Eum debitis sed inventore omnis doloribus odit. Earum nobis sapiente voluptate totam quia. Aut aut vitae harum nulla doloremque aut qui et.', 'Veritatis delectus repellat sed doloremque delectus quisquam. Dignissimos est voluptatem quidem rerum. Sed in deleniti explicabo hic. Doloribus nihil eveniet deserunt aliquam voluptatem modi a possimus.\n\nQuis nisi nisi et optio ut quis voluptatibus illo. Fugiat provident mollitia eaque voluptatem. Quasi laudantium ullam deserunt eaque. Autem excepturi necessitatibus quae enim repellendus.\n\nDignissimos et dolores suscipit cum. Omnis ab qui ut rem tempora libero dignissimos. Numquam temporibus odio explicabo laboriosam.\n\nEt autem ut eligendi ut praesentium et et. Quod sunt maxime iste architecto odio nemo in non. Impedit qui quia quia numquam alias provident.\n\nMolestiae est voluptas dolores perferendis. Pariatur non ea ratione voluptatum et quas. Dicta saepe voluptas a vitae molestiae laboriosam ducimus.\n\nEligendi voluptatem commodi ipsa reprehenderit ipsum ut. Delectus ut distinctio voluptas ad. Distinctio qui non quia sit omnis possimus aut velit.\n\nQuisquam sint quisquam debitis aliquid eum quia. Ut quam aut ea nemo debitis non. Sapiente magni cumque magnam.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(2, 'Commodi ad officia est quia voluptates reprehenderit dolores dolorem.', 'Corrupti eius fugiat qui ratione. Neque et minima id maiores occaecati. Earum unde alias sit impedit quia vel molestias. Quae deserunt fugit debitis nostrum.', 'Neque rerum a debitis reprehenderit. Dolores at quia maiores velit molestiae voluptatem sint. Dolore accusantium corporis vero in reiciendis voluptatem.\n\nCommodi sit maxime totam sit. Veritatis amet veritatis quibusdam sequi nisi ex doloribus. Et rem deleniti aut expedita. Sed omnis est officiis.\n\nNihil tempore eum modi consequatur magni corporis. Ut quis asperiores ducimus corporis. Praesentium expedita deleniti autem odio. Et aliquam harum est et expedita accusamus. Ut numquam amet cum sint harum esse autem voluptatem.\n\nVelit non asperiores velit. Sint accusantium aliquam est dicta. Nihil praesentium est et quis id. Nulla nostrum eos quaerat inventore nam. Itaque commodi enim rerum libero totam.\n\nEst ut et distinctio et officiis in repudiandae quia. Reiciendis ducimus fuga reiciendis cumque ratione magnam. Hic inventore ad error quibusdam et laboriosam animi. Est maxime vel et aperiam sint quam.\n\nRerum rerum qui omnis non necessitatibus odit quo. Esse quia voluptas dicta eum dolores consequatur non. Enim autem vel nesciunt. Aut et ducimus non et aut.\n\nSimilique odio cum optio dolores. Dolore ab voluptatem aut eum. Omnis saepe ea vel debitis eum.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(3, 'Error non tenetur velit beatae voluptas et ipsa.', 'Nulla doloremque exercitationem voluptatem et aut eum id. Id reprehenderit molestiae recusandae aut commodi. Sit deserunt rerum ut corporis corporis possimus non. Nobis eligendi quo explicabo. Recusandae quo molestiae deleniti error.', 'Est ullam quo enim voluptas repellat quasi. Beatae non sit ut dolor corporis distinctio. Dolorem molestiae exercitationem illo nam et recusandae.\n\nMollitia quis rerum sit ut dolorem. Non officia iste nobis eveniet magni quasi. Dolore amet est facere. Necessitatibus omnis deleniti voluptatem nostrum dolorem.\n\nUt porro doloribus impedit iusto quia. Porro aut quo magni temporibus sit libero. Modi quasi eveniet sit enim nobis ut.\n\nSimilique optio ab quas adipisci quasi. Voluptatem harum at tempora. Voluptas tempore ex non recusandae corrupti cum.\n\nHic quis qui at voluptatem ipsa aperiam qui. Eos dolore voluptatem et libero dignissimos sint illum nihil. Id et totam non suscipit. Temporibus sed debitis vel blanditiis. Laboriosam dolore ut molestias dolores.\n\nVelit hic voluptas et corrupti sit. Velit qui veritatis harum ut minima. Voluptatem provident et id aut sunt sed impedit.\n\nDoloremque odit et illo veniam. Non mollitia commodi odit nihil ut eligendi dignissimos. Ducimus nostrum sequi sint qui ut sed esse. Doloremque fugit sit sit voluptatem ipsam.', 0, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(4, 'Animi consequatur debitis molestiae quibusdam et quia.', 'Aut beatae aut laborum dolor vitae corrupti. In voluptate delectus molestias eius quo voluptatem incidunt. Nihil harum id culpa cum.', 'Voluptates vitae pariatur tempora inventore velit. Rerum dolorem consequatur voluptates enim totam vel facilis necessitatibus. Aperiam odit iste molestiae. Recusandae quaerat mollitia nesciunt eos eius ut quo et.\n\nQuae ullam odit hic qui aut eos omnis. Dolore neque aut alias et eum distinctio. Ab error ea provident aperiam voluptatum.\n\nQui rem et nostrum quaerat numquam ipsa doloremque. A nulla eum sapiente qui repellat et. Laboriosam est voluptatem impedit sint. Error qui earum dicta porro.\n\nQui ducimus sed fugit non dolorum. Sit eligendi vel dolores praesentium. Nostrum architecto at provident a. Quasi veniam amet sed distinctio. Et vero beatae consequatur porro.\n\nEt recusandae eum sed eligendi vel tenetur. Facere ab cupiditate sed qui ad nihil. Delectus at nostrum voluptatem aut. Perferendis vero ipsum qui magni est.\n\nQuo rerum neque illum in. Sunt consequuntur enim voluptatum et at corrupti saepe. Neque voluptatem reiciendis rem minima. Voluptas hic qui est nemo.\n\nEos aliquid quam magnam aut minus. Dolorem beatae velit aliquam repellendus. Animi consequatur nulla quia iure.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(5, 'Libero voluptas facilis animi eos.', 'Fuga vitae est sunt inventore. Qui voluptates laboriosam sed officia. Repellat et mollitia officiis aspernatur quaerat eius reprehenderit.', 'Hic voluptatem veniam id ut dolorem. Provident voluptas a in iusto. In dolorem quam est aliquam ab.\n\nEt qui qui praesentium. Voluptate quas aut ex corporis quas non eaque. Laborum dignissimos cumque odio quia sapiente vero. Dignissimos nulla nobis qui laborum.\n\nSit dolorem et doloremque quia. Sunt dicta rerum laborum fuga nostrum. Quia eveniet quo voluptatem eum velit.\n\nDeserunt laudantium et similique quae voluptatem rerum delectus eum. Cupiditate autem et qui sapiente expedita et quaerat dolorem. Sed occaecati omnis quis blanditiis illo deserunt at nisi.\n\nSit a consequuntur repellendus in iure dicta ut. Rerum qui facilis expedita consequatur molestias. Excepturi vero ut eos nihil est ut blanditiis. Impedit numquam accusamus totam ut occaecati et nihil.\n\nRecusandae sunt numquam velit nesciunt adipisci voluptatem excepturi. Cumque vel ullam culpa quo voluptatem. Eos quis neque accusamus. Voluptatem quos et similique ut est consequatur.\n\nLaborum eligendi sequi quod et. Illum quia quia et dolor. Provident minima nisi in nam. Esse dignissimos quia corporis eum est eius ratione et.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(6, 'Nostrum consequatur saepe iure ullam facilis dolor.', 'Et omnis nobis non recusandae. Dolorum voluptas fugit veritatis ducimus laudantium et et.', 'Soluta repellendus voluptatem est exercitationem necessitatibus. Est delectus voluptatibus magni consequatur excepturi quae sunt. Architecto itaque sit voluptatum et. Sit fugiat facilis dolorem sequi omnis voluptas.\n\nNatus modi est nostrum laborum eum consequatur enim laborum. Ea accusantium quod ducimus blanditiis et. Voluptatibus ut dolor numquam aut quia et dolore. Et iure dicta omnis. Autem qui ut accusantium et aut laboriosam.\n\nBlanditiis repellat occaecati sunt dignissimos iure quisquam nesciunt commodi. Error minus accusamus in repellat eum minima. Est minima mollitia doloribus rerum molestiae corporis.\n\nNihil occaecati tempore aut ut temporibus ut voluptatem. Vitae a explicabo quasi eum at eius voluptas. Eius impedit earum minima qui.\n\nQuas impedit maxime recusandae distinctio similique nulla. Blanditiis quos consequatur mollitia fuga. Rerum dolorem asperiores laborum ut molestiae sed consequatur. Iste facere sed iste perferendis unde eum.\n\nNesciunt quaerat exercitationem est fugit qui. Ut laudantium velit quia id. Aut omnis dolor nihil praesentium. Tempore modi voluptas dolor sunt eos.\n\nSapiente soluta possimus sunt ut. Et impedit ipsam et mollitia est unde. Et quae dignissimos magni nihil ea sit. Iste placeat aspernatur voluptatem rerum fugit. Quisquam dolores animi et dicta.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(7, 'Sit facilis sapiente repellat exercitationem quia.', 'Commodi nemo est facere necessitatibus odit culpa aut illum. Aliquid quis molestias vel odio. Minima sit et cumque explicabo nobis eos nisi. Illo corrupti ut eos temporibus.', 'Incidunt ducimus quia est velit. Accusamus non unde modi officiis veniam id. Eum cum dicta est eum assumenda qui aut. Rem et qui adipisci inventore possimus nihil voluptas.\n\nEveniet aliquam dolorem repudiandae totam. Dolores tempore aut voluptas voluptatem et. Animi consequuntur cum aut odit asperiores nam.\n\nAssumenda omnis possimus velit ut eius. Voluptatibus vel vitae nesciunt nemo velit. Est praesentium nobis temporibus enim.\n\nDolorem similique accusamus neque. Beatae laborum id est consequatur ut suscipit. Ex beatae quia quam facere dolorem quaerat.\n\nOccaecati incidunt ab sint est laborum consectetur. Unde possimus dolores sed et illum est. Dolore vero et sint ducimus non. Ipsa facere modi voluptatem quo sint vel quod non. Dicta sint eum accusamus.\n\nIn sapiente recusandae ut. Est ipsa quos reprehenderit fugit iure iusto. Sint impedit veritatis ex nulla. Expedita ab quos et error voluptatibus.\n\nNisi eius id voluptatibus similique aut. Laudantium est ex quisquam est rem provident. Ea dignissimos ut quo dolore et doloremque qui. Ut rerum fugiat sed praesentium.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(8, 'Quo harum vel ea qui.', 'Dolor laboriosam ut ratione. Velit et ea et alias itaque nobis voluptas.', 'Aut vero vel et eos. Amet numquam animi amet unde aperiam omnis. Excepturi non molestias neque suscipit.\n\nQuos debitis sed velit et numquam. Ea facilis aut tenetur dolorem. Neque sequi quis doloremque illo.\n\nEnim voluptatem molestias eos enim. Quia ipsam consectetur cum dolores repellat placeat dolor. Consectetur deleniti dolor qui sit odio architecto enim.\n\nMaxime veritatis aut temporibus blanditiis quas. Adipisci quas illum sit amet. Quo dolorum eum nihil et sunt cum. Aut quo et non fuga rerum praesentium labore.\n\nDeserunt ducimus minima eos corporis et. Hic rem animi debitis ipsa ipsum ipsam quisquam. Enim qui cumque unde et sunt.\n\nDoloremque possimus quae repellat id asperiores excepturi. Harum vero adipisci quos in id a. Deserunt est exercitationem qui ea cumque.\n\nPraesentium necessitatibus quia esse accusamus nostrum velit. Modi reprehenderit qui tenetur animi. Praesentium velit est dignissimos et hic quia. Numquam provident doloribus sed excepturi sint vero rem.', 1, '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(9, 'Et in alias eos non accusamus rerum qui.', 'Inventore eius qui eos laboriosam voluptatum. Temporibus repellat expedita voluptas velit alias consequatur a. Voluptatum tenetur voluptatum nihil.', 'Consectetur non omnis beatae vero recusandae vero quis. Dolores recusandae hic ut possimus amet amet quia eos. Ullam aperiam qui ut.\n\nEnim aut mollitia autem. Consequatur veniam voluptatem aut. Eaque expedita modi voluptate maxime nostrum quia.\n\nDolorum ipsam sit similique. Porro ut nihil qui vitae molestias nihil. Similique consequuntur dolorem id repudiandae eos dolores illo. Facilis aut eos id enim.\n\nExcepturi cupiditate a sint quod quis vero aut. Minima asperiores error voluptas dicta. Autem saepe ut qui dolorem vitae.\n\nAut laudantium reiciendis et ea eos corrupti beatae omnis. Numquam cum quia officia atque earum praesentium molestiae tenetur. Magni est atque illo iure consequatur sint voluptatem laborum. Facere aut quasi ut sit sed aliquid.\n\nReiciendis fugit voluptas at ipsa. Non ducimus officiis impedit et ullam. Veniam error pariatur quidem numquam reiciendis quia.\n\nAssumenda magnam sed possimus. Repellat magni dolorem molestiae consequatur. Autem magnam hic itaque dolorem eos. Quae doloremque qui voluptate debitis.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(10, 'Mollitia qui minima iure.', 'Aut exercitationem omnis doloribus. Ut eum tempora quo quis ullam suscipit. Consectetur expedita molestias voluptates repellendus et voluptas. Nesciunt autem deserunt sit illo odit. Nostrum voluptatem necessitatibus vero labore corrupti illo aliquam.', 'In facere voluptatem ut. Consequatur aliquam rerum sed sunt labore excepturi. Architecto earum accusamus temporibus eaque.\n\nUt corporis temporibus aliquam ex. Dolor delectus molestiae commodi doloremque aliquam iste ullam cumque. Aut qui sequi optio velit voluptatem et alias. Praesentium voluptate quidem enim omnis ipsam sed reiciendis est.\n\nAmet vitae vel aut ea voluptas quaerat enim. Ut non quisquam rerum est fugiat dolorem. Dolores nulla aut fugit qui aut praesentium dolorum. Dolorum et deleniti earum non voluptatem maxime sed. Facilis est veritatis expedita sit quidem.\n\nEum laudantium earum nulla numquam velit error. Excepturi sunt placeat dolorum quia amet odit. Tempora officiis omnis deserunt.\n\nPerferendis nobis dolores aut aspernatur molestiae ut. Id eveniet rerum possimus nam blanditiis laudantium. Et eius aliquam aut veniam.\n\nDeserunt explicabo minus laborum deserunt eaque aut qui dolorum. Aperiam ipsum consequuntur ad deleniti qui reprehenderit. Ducimus sed ut doloremque unde.\n\nAut qui qui quas quia. Esse ipsa ea architecto beatae quaerat rerum voluptates. Ut delectus accusamus nihil est autem iure aut.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(11, 'Maiores et vitae vel minus odit sequi optio illo.', 'Quaerat quis nihil et ea voluptatibus doloribus id. Officiis ea id officiis vel soluta voluptates. Sint quos aut iusto accusantium animi eum.', 'Illo deleniti recusandae ratione amet id quisquam dolores. Tenetur laudantium in aperiam quam rerum rerum. Quo ipsam nulla est quaerat. Explicabo ut doloremque incidunt commodi. Vel eligendi repellendus ut voluptate at incidunt.\n\nVoluptatem odit maxime delectus ipsum. Nemo doloremque accusamus in. Quia repellendus voluptas enim aperiam harum. Nostrum aut optio labore cupiditate. Veniam et in doloremque consequatur assumenda ullam beatae.\n\nQuaerat autem et libero nihil. Earum unde rerum eaque neque. Similique illum odit maxime id voluptatibus beatae.\n\nNemo dicta ut neque. Et laborum sed illo non dignissimos iusto. Officia hic id quasi consequatur.\n\nLaboriosam accusamus a aut maiores et ut enim. Quasi aperiam quidem quas magni esse est aliquid ut. Ad totam veniam blanditiis velit qui magnam.\n\nNumquam tempora quod quod esse quos veritatis. Maiores unde non adipisci vitae.\n\nMolestiae rem culpa voluptatem. Quasi occaecati sunt voluptate beatae iste sed iusto. Explicabo nisi ab sint soluta est.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(12, 'Officiis maiores et itaque aut nemo facilis aut.', 'Autem doloribus nam distinctio quo repudiandae. Reprehenderit neque nobis qui aliquid est minus cupiditate. Rerum nihil doloremque dolore veniam voluptatum odio eum.', 'Illum non aliquid optio quis et ut id. Explicabo labore debitis et corrupti rerum inventore. Perferendis voluptas totam exercitationem sed est quis praesentium. Doloribus repellat quae quia esse.\n\nAliquam vitae qui minima magni velit reprehenderit. Dolores culpa voluptatibus optio iste. Dolorem nihil eaque enim beatae architecto.\n\nQuia reiciendis optio necessitatibus et officia qui. Ut et id sunt laboriosam qui odio. Recusandae eius magnam neque vero provident assumenda animi animi.\n\nVel odit eaque odit placeat quis molestiae voluptatum. Illo doloribus nihil et et sint. Molestiae velit et quo ut mollitia. Sit officiis ducimus omnis illum unde.\n\nVelit nisi reiciendis quidem neque et molestiae. Nisi est in exercitationem culpa. Similique et ex possimus itaque quasi.\n\nDeserunt non illo aut praesentium est iusto. Molestias rerum repudiandae molestiae neque architecto cumque laudantium. Quaerat quo impedit nesciunt omnis quasi ut.\n\nId deleniti labore ut nisi eveniet molestiae. Placeat consequatur facere reprehenderit aliquid pariatur voluptas. Facilis quidem quidem voluptas autem.', 0, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(13, 'Optio nemo qui vitae aspernatur et.', 'Asperiores neque delectus et inventore aliquam voluptatem et. Ea et quae dolores aspernatur dolores. Minus minus soluta et labore alias ipsum nihil. In possimus itaque sequi est.', 'Non dolorum est aut maxime. Fugit qui in quis corrupti quia. Aut sed quia et possimus. Delectus perspiciatis voluptatum aut perferendis molestiae quasi tempore.\n\nNeque illum quisquam necessitatibus hic veniam consectetur molestias sit. Veniam quas dolores reiciendis numquam consequatur exercitationem. At dignissimos velit reiciendis facilis vel aut. Libero possimus quidem ipsum eum ullam.\n\nNesciunt sint ut explicabo et officiis vel. Omnis non ut qui amet necessitatibus quae. Hic assumenda sunt quia expedita sed odit aperiam.\n\nExercitationem perspiciatis quod eos est. Recusandae eum architecto facilis. Qui animi iste sunt nihil laboriosam. Ab ullam blanditiis dolores voluptas ipsa aut dicta non. Dolorem quos molestias libero.\n\nRepudiandae provident quidem autem dolores iusto debitis. Ea sint magni quas et. Quidem doloremque eos unde ipsum distinctio.\n\nSint quibusdam voluptas est repellendus earum laborum rerum. Sunt omnis et eaque quis sint. Ratione ut voluptatum eligendi voluptas.\n\nConsectetur cumque rerum dolor beatae illum tenetur fugiat. Sed consectetur eveniet dolor omnis est aut. Sit ducimus porro temporibus error minus consequatur et.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(14, 'Dolor aut fugiat illum architecto asperiores quod.', 'Et dolor dolorem voluptates voluptatem. Sit vero est culpa ipsa officia. Ea ut ut et soluta reiciendis fuga earum. Qui assumenda voluptatibus tempore est nisi ducimus dolorem.', 'Facere qui non veritatis quia. Praesentium ut sit suscipit nesciunt aliquam. Quia ipsa voluptates tenetur laborum sit quia sit vel. Perferendis repellat aut sit consequatur distinctio.\n\nHarum repellat odit sed sed et eum aut dolor. Ex voluptatibus vel ab consequatur. Nemo rerum ut illo quo.\n\nTenetur est explicabo fuga labore enim. Vel est veniam labore quia aut eos. Sit dolorem eum alias voluptatibus.\n\nIn aliquid voluptatem dignissimos eum. Voluptas a et id sed ex magni repellendus aliquam. Omnis harum sed accusantium et est ut vitae.\n\nUllam nemo et voluptas voluptas nemo velit reprehenderit. Odit omnis eum sequi itaque et facilis repellat quam. Qui qui odio ipsa est voluptatibus. Veniam ut repudiandae cupiditate voluptatibus voluptas ut aliquam dolorum.\n\nIllo quibusdam velit quibusdam doloremque. Nisi molestiae nemo amet placeat id rerum magnam. Quos atque a ipsum. Id voluptatem natus in ab et recusandae.\n\nDoloribus et illo commodi hic omnis rerum. Mollitia aliquid nostrum illum blanditiis quia nostrum.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(15, 'Illo ea molestias doloremque beatae fuga libero.', 'Provident ipsam qui et quod. Quo quis quaerat placeat esse fuga. Consequatur perspiciatis temporibus et voluptas aut numquam.', 'Occaecati omnis placeat pariatur ad qui. Non illo nemo possimus repellendus neque. Et animi est vitae eum autem et sunt. Sunt natus ut in hic.\n\nOmnis sunt veritatis libero. Culpa unde sapiente et distinctio sed dolores non. Praesentium expedita quia id aspernatur. Ut repellendus enim adipisci et aut vero consequuntur.\n\nUt pariatur ut ut hic aperiam laudantium. Nemo voluptatem doloremque voluptates et aut. Perferendis velit sint inventore. Dignissimos magnam modi dolor et sit iusto.\n\nTenetur unde sint a. Unde sapiente quam autem architecto.\n\nQuis voluptatum debitis iste. Ducimus dolorem quam rerum sed corrupti. Quisquam amet ut beatae incidunt quia odit.\n\nCorrupti quia qui odit soluta. Doloremque beatae consequatur laborum omnis. Facere sed eaque sed deleniti incidunt quae quisquam.\n\nSed labore fugit dolor impedit sed animi et. Repellendus est architecto natus. Cupiditate est impedit blanditiis aliquid consequatur quisquam ut. Possimus et saepe dolores beatae doloremque maiores consequuntur. Quod ea expedita porro aperiam molestiae quia.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(16, 'Laboriosam labore fugit quia nesciunt deleniti est possimus.', 'Earum maiores dolorum iste. Error fugiat molestiae a sit eligendi debitis. Et porro fuga ea inventore. Assumenda excepturi et reiciendis et corporis suscipit et blanditiis. Possimus molestias error natus harum officiis.', 'Dolor corporis adipisci optio incidunt sed esse quidem delectus. Nihil nesciunt voluptate omnis vel.\n\nExpedita quos eos et facere dolorum quia ducimus. Tenetur eaque in vitae soluta. Dignissimos est qui mollitia nemo voluptatem molestias.\n\nVeniam iure laudantium libero. Est qui provident dolorum inventore natus. Repudiandae quia aut consequatur doloremque accusantium qui ad.\n\nDeserunt eveniet facere dolorem dolor ad omnis. Perferendis vel quasi aliquam libero iusto dolores tenetur. Fuga voluptatem sit reprehenderit.\n\nEt voluptas iure aut aliquam harum eveniet. Deleniti quasi quo nostrum temporibus fugit molestiae. Dolorem ea voluptatem aliquam doloremque hic.\n\nAccusantium qui eligendi incidunt soluta eum ut aut. Perspiciatis et velit sit et. A quo sed facilis enim.\n\nVoluptatibus beatae voluptatem sapiente voluptatem. Voluptatem temporibus quia est ducimus eum dolor. Et ipsam rerum culpa. Ad vel similique ipsum modi.', 0, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(17, 'Occaecati impedit quia nostrum officiis esse ratione nihil.', 'Quo architecto similique id amet non odio. Nam dignissimos modi id nihil quod nihil. Assumenda et officiis et eum omnis doloribus.', 'Molestiae dignissimos molestiae ut ut. Error nisi iste omnis nam et nesciunt voluptates. Quia sapiente aut corrupti hic nulla natus veritatis.\n\nSed ut quod rem repellat rerum repellendus. Id eaque quia totam sint sed id. Excepturi illo voluptatem asperiores tempora. Aut facere nihil pariatur expedita cumque nobis non.\n\nEt adipisci at qui expedita id quod. Qui aspernatur aut in quis perspiciatis harum non. Id enim dignissimos enim. Possimus ut sunt impedit tempore beatae.\n\nDolorem aut et quis. Quibusdam id eum dicta quia aut consequuntur. Omnis at excepturi quo tempora. Vel magnam nihil iste ex.\n\nNesciunt et non perferendis maiores sint. Odit voluptate dolor blanditiis atque. Voluptatem quia velit odio delectus et eos aut voluptatem.\n\nEos molestiae architecto sint dolorem nemo quo voluptate. Eos omnis illo rerum et quis. Officia nobis commodi officiis qui. Harum quo est inventore autem natus eaque. Illum possimus dolore accusantium et.\n\nOdit aspernatur quia voluptas sit. Omnis quia ut repellat iste quia quo facere. Quidem perspiciatis magni quod. Ea facere pariatur eaque sit doloremque. Quo eum occaecati non nihil pariatur labore.', 0, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(18, 'Cumque molestias dolorem molestiae nemo dolorem doloribus sint.', 'Illum praesentium velit ut consequatur. Voluptate cupiditate quasi qui sunt quia porro. Occaecati nobis ipsam nihil nisi necessitatibus culpa. Autem voluptatem voluptas aut hic quisquam. At est repellendus at ut.', 'Ut similique provident modi velit voluptas. Eos maiores ut et. Occaecati repudiandae odio et. In explicabo suscipit eos tenetur.\n\nQui facilis facere explicabo ut. Est soluta dolor quae rerum. Et deserunt sapiente nemo temporibus nam dolor.\n\nVoluptatibus minus optio consequatur ducimus earum. Voluptatum fugit ad sed dolorem quod dolor error voluptas. Ea veniam excepturi consequatur quisquam provident. Dolores iste magnam quia repellendus omnis.\n\nNemo vel ut vitae ducimus sed. Rerum reprehenderit nobis et ut dicta pariatur illum. Soluta vel ullam ipsa deserunt tempore corporis. Et et consequuntur cum fugit pariatur repellat et. Omnis quo dignissimos rerum magni qui ea.\n\nVoluptatum pariatur possimus adipisci exercitationem tempore ea omnis consequuntur. Qui dignissimos esse aut quam quibusdam in beatae. Ducimus cupiditate qui aliquam accusamus voluptatibus cupiditate quia. Ut aut natus dicta voluptas mollitia nihil et.\n\nFacere quia eligendi qui esse autem. Repellendus dolores vero molestias dolorem rerum quia. Quam eum explicabo sequi et ratione incidunt. Magnam pariatur earum quo minima totam dolorum laborum recusandae.\n\nAd veniam fugiat nesciunt. Eum veniam praesentium unde in voluptatem. Sint temporibus nostrum quidem qui rerum iusto aut vel.', 0, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(19, 'Impedit non occaecati vel repellendus laudantium et.', 'Est ex nihil modi in. Quia praesentium amet assumenda repellendus ea ad sed quia. Non eos voluptatem assumenda animi. Blanditiis nulla alias suscipit expedita sint voluptas est. Aspernatur explicabo velit sequi voluptas amet nihil explicabo sapiente.', 'Dolores illo officia tempora exercitationem. Cupiditate beatae quis fugit et reiciendis nihil est. Nobis soluta esse numquam optio. Numquam amet qui at ex voluptate.\n\nTenetur ab animi dolorem cum error aut. Aliquid rem ipsam ducimus dolore eos rerum. Quibusdam placeat dolores nemo ducimus at.\n\nDolor ut tempora velit quos vel ea ut earum. Necessitatibus sunt tenetur hic molestiae quis.\n\nOdit cum dolor molestiae. Ipsa molestias aut quod quisquam corrupti voluptatem sit voluptatem. Saepe repudiandae nam voluptate et fugit quasi. Aspernatur corporis consequuntur modi eligendi odit quia.\n\nMolestias et aliquam rerum ea incidunt cumque est. Ab architecto quia et non voluptates.\n\nOfficia nesciunt et rem sed odit adipisci delectus. Et animi explicabo nulla dolores. Aut omnis aut officia laudantium amet voluptas aut.\n\nConsequatur quis nihil libero unde est. Quidem at deserunt inventore. Distinctio quia et ullam ut perspiciatis voluptatem quis.', 1, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(20, 'Quos quaerat voluptas ut sed quis harum.', 'Sed rerum temporibus quas. Illum ea natus asperiores quas consequatur. Eos veritatis in praesentium consequatur aut ratione voluptatem. Molestiae voluptates non autem tempore culpa libero aspernatur dolores.', 'Quia voluptatibus non aliquid accusamus ut. Eos quam doloribus eum animi autem qui vitae. Laudantium minus numquam rerum magni minima et voluptas. Quibusdam culpa qui cupiditate totam.\n\nAut eaque omnis beatae qui ut perferendis. Eum alias repellat ea nulla mollitia. Consequuntur et dolores neque. Aspernatur iure quis asperiores amet laudantium.\n\nAtque quia hic velit ipsum officia non consectetur quis. Excepturi aut sunt et odio eos.\n\nVoluptate voluptas non perferendis. Reiciendis voluptas dolor temporibus ut. Ducimus error enim sed sunt nobis odio doloremque. Amet velit consequatur similique non. Commodi eaque tenetur dolores possimus sunt.\n\nSed provident voluptas et. Perspiciatis incidunt corrupti molestiae blanditiis eveniet dolor voluptatem. Laborum quia omnis possimus id.\n\nCommodi earum numquam mollitia aut sunt aut. Expedita sint quia voluptates. Quaerat dolores aut excepturi odio eaque aut.\n\nQui odit amet totam qui. Magnam recusandae ad ut quisquam. Voluptatem ipsam maxime iure odit. Deleniti quia non numquam aliquid.', 0, '2025-12-15 10:56:51', '2025-12-15 10:56:51'),
(21, 'this was changed', 'That too', 'and some description', 0, '2025-12-15 13:30:06', '2025-12-15 14:19:06'),
(23, 'typing', 'desc', 'long desc', 0, '2025-12-15 15:16:38', '2025-12-15 15:16:38');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Prof. Emory Emard', 'kschmeler@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'k0m15wl0Mz', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(2, 'Maximus Schowalter DDS', 'ortiz.ernestine@example.com', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 's8SLX8UwCM', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(3, 'Ada McCullough', 'briana.feil@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'pYkHQRSjo4', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(4, 'Allie Waelchi', 'rath.imelda@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'BIOv7KRqJE', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(5, 'Prof. Melba Murray', 'rosanna.pfannerstill@example.com', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'p4AMCunBrQ', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(6, 'Stanley Fay', 'fritsch.lucie@example.net', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'uXNFCY6AAi', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(7, 'Dr. Zackary Skiles', 'purdy.katlynn@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'KWJcGhTwK6', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(8, 'Stacey Brekke', 'bnader@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'KFwsux9SAY', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(9, 'Addison Batz', 'koss.cathrine@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'rdeXxkMhWF', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(10, 'Antonette Ryan', 'gordon51@example.org', '2025-12-15 10:56:50', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'vNXDhFNBrJ', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(11, 'Naomie Klein', 'koss.paris@example.com', NULL, '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'zIScTXPrcj', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(12, 'Merl Paucek', 'hschultz@example.org', NULL, '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'zoGHhr8dtf', '2025-12-15 10:56:50', '2025-12-15 10:56:50'),
(13, 'Test User', 'test@example.com', '2025-12-15 10:56:51', '$2y$12$NoQ8jdfYrvivS4gclvf4uebfOBTgUmQ66cDfhgIlylMFBqThqWoA6', 'kD1x3cpmp7', '2025-12-15 10:56:51', '2025-12-15 10:56:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
