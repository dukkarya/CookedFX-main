-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Jan 2026 pada 05.04
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_cooked`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `follows`
--

CREATE TABLE `follows` (
  `follow_id` int(11) NOT NULL,
  `follower_id` int(11) NOT NULL,
  `followed_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `follows`
--

INSERT INTO `follows` (`follow_id`, `follower_id`, `followed_id`) VALUES
(2, 8, 11),
(1, 11, 8),
(29, 11, 14),
(28, 11, 15),
(27, 11, 16),
(26, 11, 17),
(25, 11, 18),
(3, 13, 11),
(31, 14, 11),
(4, 14, 15),
(30, 14, 16),
(23, 14, 17),
(24, 14, 18),
(8, 16, 11),
(7, 16, 14),
(6, 16, 15),
(14, 17, 11),
(11, 17, 14),
(10, 17, 15),
(13, 17, 16),
(21, 18, 11),
(19, 18, 14),
(18, 18, 15),
(17, 18, 16),
(15, 18, 17);

-- --------------------------------------------------------

--
-- Struktur dari tabel `likes`
--

CREATE TABLE `likes` (
  `like_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `resep_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `likes`
--

INSERT INTO `likes` (`like_id`, `user_id`, `resep_id`) VALUES
(11, 13, 7),
(16, 14, 14),
(17, 14, 15),
(15, 14, 17),
(14, 14, 20),
(20, 15, 16),
(19, 15, 23),
(18, 15, 26),
(21, 18, 37);

-- --------------------------------------------------------

--
-- Struktur dari tabel `resep`
--

CREATE TABLE `resep` (
  `resep_id` int(11) NOT NULL,
  `user_id_penulis` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `bahan` text DEFAULT NULL,
  `langkah` text DEFAULT NULL,
  `gambar_filename` varchar(255) DEFAULT NULL,
  `jumlahLike` int(11) NOT NULL DEFAULT 0,
  `kategori` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `resep`
--

INSERT INTO `resep` (`resep_id`, `user_id_penulis`, `judul`, `deskripsi`, `bahan`, `langkah`, `gambar_filename`, `jumlahLike`, `kategori`) VALUES
(7, 8, 'nasi lemak la', 'nasi', 'nasi\nlemak', 'kau beli je', '1766921484793_berat.png', 1, 'Makanan Berat'),
(14, 11, 'Udang masak Saus Padang', '\"Bawa cita rasa restoran seafood favorit ke meja makanmu! Resep Udang Saus Padang ini menghadirkan kuah kental yang kaya rasa, tapi tetap praktis dan mudah dibuat di rumah. Solusi tepat untuk kamu yang ingin makan mewah tanpa ribet.\"', '20 ekor udang ukuran sedang\n1 buah jagung, potong jadi 8\n2 lembar daun jeruk\n2 iris jahe geprek\n1 buah bawang bombai ukuran kecil\n2 batang daun bawang\n1 sdt masing-masing garam, lada putih, gula pasir\n2 sdm saus tiram\n1 sdm minyak wijen\n1 sdm tepung Maizena yang diemcerkan dengan 3 sdm air (bisa diganti dengan telur kocok)\n2 sdm sambal tomat(me, 2 buah tomat kupas, buang bijinya, blender)\n2 sdm sambal cabe (me, skip)\n500 ml air matang untuk kuah\nBumbu Halus :\n5 butir bawang merah\n3 siung bawang putih\n3 buah cabe merah besar (me, dibuang bijinya)\n1 buah tomat', '1.Siapkan bumbu halus dan bumbu lainnya, jagung dan udang yang sudah dibersihkan.\n2.Rebus dulu jagungnya sebentar saja. Tiriskan airnya.\n3.Tumis bumbu halus tambahkan daun jeruk dan jahe, aduk-aduk hingga tanak agar ga bau langu, masukkan bawang bombai, daun bawang, garam, lada putih dan gula pasir, saus tiram, tomat blender (sambal tomat).\n4.Masukkan udang, 500 ml air, masak hingga udang berubah warna dan kuah mendidih. Masukkan jagung. Aduk rata. test rasa.\n5.Tambahkan Maizena cair, minyak wijen, aduk rata. Angkat. Sajikan.', 'resep_1767095891611.jpg', 1, 'Makanan Berat'),
(15, 11, 'Soto Kuning Bogor', '\"Gurih, creamy, dan segar! Soto Kuning Bogor dengan bumbu medok yang meresap sempurna ke dalam daging. Resep anti-gagal untuk mengobati rindu jajanan kaki lima Bogor.\"', '1/2 kg fillet paha ayam\n50 ml santan\nBumbu halus\n8 bh bawang merah\n6 bh bawang putih\n4 bh kemiri disangrai\n1 sdm ketumbar sangrai\n1 ruas kunyit dibakar\nBumbu Pelengkap\n1 ruas jahe di geprek\n1 ruas lengkuas di geprek\n2 bh sereh digeprek\n2 lbr daun salam\n4 lbr daun jeruk\n1 buah tomat\n1 btg daun bawang\n1 btg daun seledri\nBahan Pelengkap\n2 bh kentang utk dibuat keripik\nSecukupnya bawang goreng\nSecukupnya jeruk nipis', '1.Cuci bersih ayam kemudian rebus. Air rebusan pertama dibuang kemudian rebus kembali.\n2.Blender semua bahan bumbu halus, tumis hingga wangi kemudian masukkan lengkuas, jahe, daun salam, daun jeruk dan sereh, tumis lagi sampai harum.\n3.Masukkan bumbu yg sudah ditumis ke panci rebusan ayam, masak lagi sebentar supaya bumbu meresap ke ayam, tes rasa. Tiriskan ayam, kemudian suwir2.\n4.Iris2 tipis kentang, cuci bersih. Rendam dalam air garam selama 30 menit, tiriskan. Goreng hingga kuning keemasan.\n5.Siapkan mangkok, masukkan ayam suwir, tuangkan kuah soto, tambahkan tomat, daun bawang seledri dan bawang goreng. Saat mau disantap kucuri jeruk nipis. Nikmati dengan keripik kentang.', 'resep_1767099045101.jpg', 1, 'Makanan Berat'),
(16, 11, 'Semur Telur Kecap', '\"Manis, gurih, dan lezat. Olahan telur dengan bumbu kecap dan rempah pilihan yang meresap sempurna. Menu harian praktis yang disukai semua umur.\"', '4 butir Telur ayam\n3 sdm Kecap Manis Indofood\n4 siung Bawang merah\n2 siung Bawang putih\n250 ml Air\n1/2 sdt Garam\n1/4 sdt Merica bubuk\n1 sdm Minyak goreng', '1.Rebus telur hingga matang, kupas kulitnya, kerat kerat sedikit telur agar bermotif\n2.Ulek bawang merah dan bawang putih, tumis dengan minyak hingga harum.\n3.Masukkan telur rebus, aduk rata dengan bumbu, tuangkan air secukupnya, lalu tuangkan Kecap Manis Indofood\n4.Tambahkan bumbu penyedap, gula dan garam sedikit, beri juga irisan cabai sedikit, masak dengan api kecil hingga kuah menyusut dan bumbu meresap.\n5..Jika sudah matang angkat, matikan api tuangkan semur ke dalam mangkuk\n6.Semur telur siap disajikan😉', 'resep_1767099572834.jpg', 1, 'Makanan Berat'),
(17, 11, 'Es Lumut Cokelat', '\"Definisi segar yang bikin nagih! ✨ Es Lumut Cokelat viral yang super milky dan teksturnya unik. Sekali sruput langsung berasa lumer di mulut. Wajib banget dicoba buat stok di kulkas!\"', '1 bungkus (15 g) bubuk jelly plain (bisa pakai jelly coklat)\n120 gr gula pasir\n50 gr Dark Cooking Chocolate (DCC), potong kecil\n2 sdm cokelat bubuk\n1/2 sdt pasta black forest\n700 ml air\nBahan Lain:\n250 ml susu cair full cream\n120 ml susu kental manis putih (3 sachet)\nSecukupnya es batu', '1.Campur bubuk jelly, gula pasir, DCC dan cokelat bubuk dalam panci. Note: coklat bubuk tidak ke foto.\n2.Tuang air ke dalam panci, aduk rata. Masak di atas api sedang hingga mendidih sambil diaduk sampai DCC dan cokelat bubuk larut sempurna. Tambahkan pasta black forest, koreksi rasa, matikan api, aduk-aduk sampai hilang uap panasnya.\n3.Siapkan wadah berisi es batu. Tuang adonan jelly cokelat panas perlahan di atas es batu hingga membentuk serat seperti lumut. Note: es batu yg saya pakai sebanyak 1 gelas air mineral yg dibekukan ditambah es batu dari 1 papan cetakan es.\n4.Tambahkan susu cair full cream dan susu kental manis ke dalam wadah jelly, aduk rata, koreksi rasa manisnya.\n5.Tuang es lumut cokelat ke dalam gelas saji & sajikan.\n', 'resep_1767100091990.jpg', 1, 'Minuman'),
(18, 11, 'Teh Tarik', '\"Resep Teh Tarik rumahan yang praktis! Kombinasi teh tubruk wangi dan susu kental manis yang legit. Dijamin berbusa tebal dan super creamy.\"', '4-5 sdm daun teh\n400 ml air\n250 ml susu UHT plain\n2 sachet susu kental manis\nSecukupnya es batu', '1.Siapkan panci, masukkan daun teh dan tambahkan air. Aduk rata lalu rebus hingga mendidih. Matikan api kompor, lalu diamkan 5 menit supaya air tehnya cukup pekat.\n2.Saring, dan tambahkan susu kental manis juga susu UHT plain. Aduk rata.\n3.Rebus lagi hingga muncul gelembung-gelembung di permukaan, jangan sampai mendidih. Matikan api kompor. Lalu blend hingga muncul buih-buih ciri khas teh tarik.\n4.Siapkan gelas saji, beri es batu lalu tuang air teh susu yang tadi sudah di blend. Sajikan.\n\nEnjoyy..', 'resep_1767100358438.jpg', 0, 'Minuman'),
(19, 11, 'Klepon Ubi Ungu', '\"Bosan dengan klepon pandan? Cobain kreasi Klepon Ubi Ungu ini. Menggunakan ubi ungu kukus asli yang kaya serat dan antioksidan, membuat tekstur kulit klepon jadi lebih chewy dan legit. Dijamin anti-gagal dan isiannya muncrat di mulut!\"', '250 gram ubi ungu\n75 gram tepung ketan\n1/4 sdt garam\n50 ml air (kurleb)\nPelapis:\n1 mangkuk kecil kelapa parut + sejumput garam\n1 lmbr daun pandan\nIsian:\nSecukupnya gula jawa serut', '1.Campur kelapa parut dengan garam. Lalu kukus bersama daun pandan selama 10 menit. Sisihkan.\n2.Kukus ubi ungu sampai matang lalu haluskan dengan garpu.\n3.Tambahkan tepung ketan dan garam lalu aduk rata.\n4.Ambil adonan kurleb 10 gram, isikan dengan gula merah serut. Lalu bulatkan kembali.\n5.Didihkan air lalu masukkan bola-bola ubi ungu. Masak sampai mengambang lalu tunggu sekitar 5 menit agar lebih tanak. Angkat dan tiriskan. Lalu selagi panas gulingkan dalam kelapa parut yang sudah dikukus tadi.\n6.Siap dinikmati.', 'resep_1767100686545.jpg', 0, 'Makanan Ringan'),
(20, 11, 'Kroket Pisang Isi Coklat', '\"Rasakan sensasi crunchy di luar dan lembut di dalam! Kroket Pisang ini menawarkan perpaduan manis alami pisang dengan kejutan isian coklat lumer yang meledak di mulut pada setiap gigitan. Camilan hangat yang sempurna untuk memanjakan lidah Anda.\"', '300 gram pisang\n100-120 gram tepung terigu\n1/4 sdt garam\n100 gram dcc, potong-potong sesuai selera\nSecukupnya tepung panir\nSecukupnya minyak untuk menggoreng\n', '1.Kukus pisang terlebih dahulu selama 15 menit.\n2.Setelah matang, kupas kulitnya lalu lumatkan pisang. Saya cukup menggunakan garpu. Tidak perlu sampai halus sekali.\n3.Setelah cukup halus, tambahkan tepung dan garam. Lalu aduk rata.\n4.Ambil secukupnya adonan pisang, pipihkan, lalu isi dengan potongan dcc. Tutup dcc dengan adonan sambil dibentuk bulat memanjang seperti bentuk kroket pada umumnya.\n5.Lalu langsung balurkan ke tepung panir sampai seluruh permukaan tertutup. Tidak perlu dicelupkan ke tepung basah karena adonannya sudah lumayan basah dan lengket, jadi tepung panir langsung menempel.\n6.Panaskan minyak lalu goreng hingga matang.\n7.Kroket pisang isi coklat siap disajikan. Mantap dimakan pas lagi hujan nih. Coklatnya lumer banget.', 'resep_1767100904006.jpg', 1, 'Makanan Ringan'),
(21, 14, 'Dimsum Ayam Wortel', '\"Resep Dimsum Ayam Wortel anti-gagal! Teksturnya lembut, rasanya gurih, dan cara buatnya super mudah. Cocok untuk pemula atau stok frozen food di rumah. Yuk, intip resep lengkapnya!\"', '500 gr dada ayam\n2 buah wortel\n1 putih telur\n5 siung bawang putih\n1 siung daun bawang\nsecukupnya Minyak\n1 sdm minyak wijen\n1 sdt saos tiram\n1 sdt merica halus', '1.Potong ayam untuk di haluskan\n2.Siapkan bahan bahan\n3.Campurkan semua bahan ke dalam chopper sampai tercampur rata\n4.Oleskan adonan ke kulit dimsum lalu bentuk sesuai selera\n5.Siapkan kukusan untuk mengukus dimsum\n6.Setelah panas letakkan dimsum yang sudah di bentuk ke dalam kukusan\n7.Lalu kukus hingga matang selama kurang lebih 20 menit\n8.Siap di sajikan dengan saos sambal atau cocolan lainnya.\n', 'resep_1767101191234.jpg', 0, 'Makanan Ringan'),
(22, 14, 'Soto Ayam Kuah Santan Kuning', '\"Definisi comfort food sesungguhnya: Soto Ayam Santan Kuning. Kuahnya kental, gurihnya pas, dan bumbunya meresap sampai ke tulang. Resep anti-gagal untuk menu spesial keluarga hari ini. Yuk, coba buat!\"', '1/2 kg ayam\n1,5 liter air (untuk kuah soto)\n60 ml santan instan\n2 lembar daun salam\n1 batang sereh, geprek\n2 batang daun pre, rajang\n1 sdm kaldu bubuk\n1/4 sdt gula pasir\nBumbu Halus\n6 siung bawang putih\n6 siung bawang merah\n3 buah kemiri\n1 ruas jahe, geprek\n1/2 sdt kunyit bubuk\n1 sdt ketumbar bubuk\n1 sdt merica bubuk\nPelengkap\n1 buah tomat, bagi 8\n1 genggam kecambah, cuci bersih\n1 bungkus soun, rendam air panas sampai empuk\n2 buah jeruk nipis\n2 batang daun seledri, rajang tipis\n1 sdm bawang goreng\nSecukupnya sambal kemiri', '1.Cuci bersih ayam di air mengalir, lalu tiriskan. Rebus ayam +/- 10 menit di air mendidih (+garam), sampai air rebusan berwarna putih dan berbusa. Lalu buang airnya. Bilas ayam di air mengalir. Goreng ayam sampai matang, lalu tiriskan. Suwir2 ayam, sisa tulang bisa dimasukkan ke kuah soto.\n2.Siapkan bumbu yang akan dihaluskan, tumis bumbu halus sampai harum\n3.Tambahkan sereh, daun salam, daun pre, tumis sampai layu dan harum. Tambahkan gula & kaldu bubuk\n4.Tambahkan sereh, daun salam, daun pre, tumis sampai layu dan harum. Tambahkan gula & kaldu bubuk\n5.Pelengkap soto: soun, kecambah, daun seledri, jeruk nipis, tomat, bawang goreng, sambal). Siap disantap \n6.Untuk sambalnya: 3 bawang putih & 3 buah kemiri digoreng sampai matang. Uleg bersama ½ sdt garam.', 'resep_1767101494026.jpg', 0, 'Makanan Berat'),
(23, 14, 'Ayam Bakar Manis Pedas', '\"Bingung mau masak apa hari ini? Cobain resep Ayam Bakar Manis Pedas andalan aku ini, yuk! Rasanya nggak kalah sama restoran bintang lima, tapi cara buatnya tetap simpel. Cocok banget buat makan malam spesial bareng keluarga atau acara kumpul-kumpul di akhir pekan. Siap-siap nambah nasi terus ya!\"', '500 gram ayam\n1 (1/2 sendok teh) bumbu desaku marinasi\nBUMBU HALUS:\n5 siung bawang merah\n2 siung bawang putih\n3 buah cabe merah besar\n1 ruas lengkuas\nBUMBU AROMATIK :\n3 lembar daun jeruk\n2 lembar daun salam\n1 batang serai\n3 sendok makan minyak goreng untuk menumis\nBUMBU PERASA:\n2 sendok makan kecap manis\n1 sendok makan gula pasir\nsecukupnya penyedap rasa A1\n1/4 sendok teh lada halus\n100 ml air', '1.Siapkan bahan yang diperlukan lalu haluskan bumbu-bumbu, panaskan 3 sendok makan minyak goreng.\n2.Tumis bumbu halus lalu masukkan satu setengah sendok makan bumbu desaku marinasi dan bumbu aromatik. Masa hingga bumbu tanak.\n3.Masukkan ayam tambahkan air aduk hingga bumbu merata.\n4.Masukkan kecap manis gula dan lada bubuk\n5.Tambahkan penyedap rasa Masak hingga air menyusut dan bumbu meresap. Jika bumbu sudah meresap matikan api lalu sisihkan.\n6.Panaskan teflon untuk memanggang oles dengan margarin secukupnya. Panggang ayam hingga kecoklatan kemudian balik sisi lainnya lalu matikan api.\n7.Ayam bakar manis pedas siap disajikan.', 'resep_1767101697628.jpg', 1, 'Makanan Berat'),
(24, 14, 'Spring Roll (Simple)', 'Roll Anti Ribet, Renyah Seharian! \"Mau ngemil enak tapi malas masak yang ribet? Cobain resep Spring Roll praktis ini! Cuma butuh bahan sederhana, bikinnya cepat, dan hasilnya dijamin kriuk banget. Cocok buat teman ngeteh sore atau bekal kilat.\"', '1 pack kulit lumpia\n3 buah wortel\n0.5 buah kubis\n100 gr dada ayam\nsecukupnya daun bawang\nsecukupnya jamur kuping\n50 gr toge\n0.5 buah bawang bombay\nsecukupnya gula pasir\n50 gr daun ketumbar\n3 buah cabe merah\n2 siung bawang putih\nsecukupnya daun jeruk\n1 batang sereh\nsecukupnya gula', '1.Tumis ayam, wortel, kubis, jamur kuping, bawang bombay, dan toge hingga matang.\n2.Tambahkan gula pasir dan daun bawang, aduk rata, angkat dan dinginkan.\n3.Ambil selembar kulit lumpia, isi dengan tumisan, lipat bagian samping dua kali agar tidak bocor, lalu gulung rapat.\n4.Goreng spring roll hingga kuning keemasan, tiriskan.\n5.Haluskan semua bahan sauce, tumis sebentar, angkat.\n6.Sajikan spring roll dengan sauce', 'resep_1767102038138.jpg', 0, 'Makanan Ringan'),
(25, 14, 'Es Dawet Siwalan', '\"Resep Es Dawet Siwalan rumahan yang simpel dan segar. Ganti cendol tepung dengan potongan buah siwalan asli untuk sensasi tekstur yang lebih alami. Manis, gurih, dan creamy dalam satu gelas. Yuk, cobain resepnya!\"', '6 buah siwalan\nSecukupnya es batu\n500 ml santan\n100 gram gula merah\n100 ml air\n3 sdm gula pasir', '1.Rebus gula merah, gula pasir, dan air hingga gula merah larut, sisihkan\n2.Rebus santan hingga mendidih\n3.Kupas buah lontar/siwalan lalu iris memanjang\n4.Susun es batu, buah siwalan, sirup gula dan gelas dalam gelas\n5.Sajikan\n', 'resep_1767102303354.jpg', 0, 'Minuman'),
(26, 14, 'Pink Smoothies', '\"Manjakan lidahmu dengan kelembutan Pink Smoothie. Teksturnya yang lembut berpadu dengan manis alami buah-buahan, bikin mood langsung naik seharian. Cocok diminum dingin saat cuaca panas!\"', '1 buah pisang candi uk. kecil\n1 buah buah naga uk. kecil\n200 ml susu UHT\n40 gr yogurt peach\n1 sdm chia seed	', '1.Siapkan bahan- bahan. Potong buah naga & pisang.\n2.Masukkan pisang, buah naga, susu, yogurt, dan chia seed. Blender hingga halus.\n3.Smoothies siap diminum. Dingin lebih nikmat.', 'resep_1767102476379.jpg', 1, 'Minuman'),
(27, 15, 'Donat Kentang', '\"Rahasia donat kentang yang lembutnya tahan lama!, Perpaduan gurihnya kentang dan manisnya topping bikin gak cukup makan satu. Cobain resep praktis ini, pemula pasti bisa!\"', '500 gr terigu protein tinggi\n200 gr kentang (dikukus)\n1 btr kuning telur\n1 btr telur utuh\n50 gr gula pasir\n6 gr ragi instan\n±100 ml susu cair\n80 gr margarin\n¼ sdt garam\n1 ltr minyak goreng', '1.Mikser terigu, gula, telur, susu cair, ragi instan hingga tercampur rata. Lalu masukkan margarin dan garam. Mikser sampai kalis elastis. Istirahatkan adonan selama 30 menit.\n2.Kempiskan adonan. Bagi dan timbang @30-32 gr. Bulat-bulatkan. Baluri tepung.\n3.Setelah mengembang dipipihkan lalu lubangi dengan spuit. Diamkan 30 menit.\n4.Goreng dalam minyak panas dengan api sedang.\n5.Tiriskan. Setelah dingin beri topping sesuai selera.', 'resep_1767102782815.jpg', 0, 'Makanan Ringan'),
(28, 15, 'Bakwan Jagung Thailand', 'Bosan Bakwan Biasa? Cobain Versi Thailand Ini! 🇹🇭 Namanya Tod Man Khao Pod. Rasanya lebih kaya rempah dan teksturnya chewy di dalam tapi garing di luar. Bahannya simpel, bikinnya gampang, tapi rasanya kelas restoran. Yuk, save resepnya buat camilan sore nanti!', '1 buah jagung manis pipil\n1 batang daun bawang iris tipis\n20 gr kelapa parut\n1 sdm biji wijen\n35 gr tepung bakwan instan\n15 gr tepung maizena\n1/4 sdt baking powder\n50 ml air dingin', '1.Dalam wadah siapkan tepung bakwan instan tepung maizena masukan kelapa parut dan biji wijen tambahkan jagung pipil daun bawang aduk rata\n2.Tuangi air dingin aduk hingga tercampur rata panaskan secukupnya minyak goreng bakwan hingga matang kedua sisinya\n3.Angkat dan tiriskan sajikan bakwan jagung thailand untuk camilan sore enakkk banget garing gurih dan renyah\n4.Di tambah cocolan sambel botolan enakk juga', 'resep_1767102925305.jpg', 0, 'Makanan Ringan'),
(29, 15, 'Ayam Bakar Madu', '\"Manis, gurih, dan smoky! Resep Ayam Bakar Madu ini bumbunya meresap sampai ke tulang. Menu istimewa restoran yang kini bisa kamu buat sendiri dengan mudah di rumah.\"', '1/2 ekor ayam\n1 batang sereh, geprek\n3 lembar daun jeruk\n2 sdm madu\n1 sdm gula merah\n3 sdm kecap manis\n1 sdt garam\nBumbu Halus\n6 butir bawang merah\n3 siung bawang putih\n2 butir kemiri\n1 ruas jari jahe\n1/2 sdm ketumbar\nBumbu Oles Bakar\n50 ml kecap manis\n20 gr margarin\n3 sdm saus sambal (resep asli saus tomat)', '1.Giling bumbu hingga halus\n2.Campur semua bahan, masak hingga ayam empuk\n3.Campur semua bahan Olesan, aduk rata\n4.Bakar ayam diatas teflon, oles dengan bumbu bakar hingga matang\n5.Sajikan', 'resep_1767103096900.jpg', 0, 'Makanan Berat'),
(30, 15, 'Nasi Kari Ayam', '\"Nikmati perpaduan sempurna nasi hangat dengan kuah kari ayam yang kental dan kaya rempah. Potongan ayam yang empuk berbalut bumbu autentik dan santan gurih, siap memanjakan lidah di setiap suapan. Menu wajib untuk pecinta makanan kaya rasa!\"', '250 gr filet dada ayam, potong dadu\n500 gr kentang, potong dadu, goreng\n200 ml air\n200 ml santan\n1 sachet bumbu kari instan', '1.Siapkan bahan, goreng kentang\n2.Masukkan ayam ke dalam teflon, masak hingga berubah warna, masukkan air, masak hingga mendidih. Kemudian masukkan kentang goreng\n3.Masukkan bumbu kari instan, tambahkan santan, aduk rata dan masak sampai matang\n4.Goreng chicken katsu sebagai pelengkap sajian. Tata dalam piring saji: nasi, ayam kari dan chicken katsu. Sajikan dengan taburan bawang goreng. Selamat mencoba\n', 'resep_1767103610215.jpg', 0, 'Makanan Berat'),
(31, 15, 'Es Teler |Rasa Susu Melon|', '\"Sensasi baru menikmati Es Teler! Kombinasi buah-buahan segar dengan siraman susu rasa melon yang unik. Warnanya cantik, rasanya creamy, dan pastinya bikin nagih. Wajib coba untuk takjil atau dessert santai.\"', '500 gr Tiga Sapi Susu Evaporasi\n50 ml sirup melon (marjan)\n10 biji nangka matang kupas tanpa biji, potong dadu kecil\nSecukupnya es batu\nSecukupnya keju cheddar parut untuk toping\nBahan jelly :\n1 sachet/10gr Nutrijel Kelapa Muda\n1 sachet/10gr Nutrijel Rasa Melon\n6 sdm gula pasir\n800 ml air\nBahan sago/sagu mutiara :\n50 gr sagu mutiara putih/merah\n3 tetes pewarna makanan merah cabe\n800 ml air\nBahan kuah krimer :\n50 gr krimer bubuk\n50 gr gula pasir\n50 gr kental manis\n250 ml air/susu cair\n50 ml larutan maizena (dari 1sdm tepung maizena+air)\nSejumput garam', '1.JELLY KELAPA MUDA : Aduk rata 400ml air, nutrijel kelapa muda dan 3 sdm gula pasir lalu didihkan. Matikan api.\n2.Tuang kedalam cetakan. Biarkan hingga dingin dan mengeras lalu kerok dengan kerokan kelapa muda. Sisihkan dulu\n3.JELLY MELON : Aduk rata 400ml air, nutrijel melon dan 3 sdm gula pasir lalu didihkan. Matikan api.\n4.Tuang kedalam cetakan. Biarkan hingga dingin dan mengeras lalu potong dadu kecil. Sisihkan dulu.\n5.SAGO/SAGU MUTIARA : Didihkan air dan pewarna merah makanan. Masukkan sagu mutiara. Didihkan 5 menit lalu matikan api dan tutup. Diamkan 30 menit lalu buka tutupnya.\n6.Didihkan lagi kurleb 7 menit atau hingga sagu mutiara matang. Matikan api lalu saring dan bilas dengan air matang. Tiriskan hingga airnya habis. Sisihkan dulu.\n7.KUAH KRIMER : Aduk rata semua bahan kuah krimer (kecuali larutan maizena). Didihkan hingga gula larut sambil diaduk-aduk.\n8.Tuang larutan maizena. Aduk-aduk hingga mendidih dan mengental. Matikan api dan biarkan dingin dulu.\n9.Setelah dingin. Tuang kuah krimer, susu evaporasi dan sirup melon. Kocok dengan mixer hingga tercampur rata kurleb 5 menit. Matikan mixer.\n10.PENYAJIAN : Masukkan jelly, sagu mutiara dan nangka kedalam cup atau mangkok. Beri pecahan es batu lalu tuang kuah es teler.\n11.Beri toping keju parut dan sajikan.', 'resep_1767103896196.jpg', 0, 'Minuman'),
(32, 15, 'Es Kopi Susu Rempah', '	\"Segar, creamy, dan aromatik! Es Kopi Susu Rempah ini adalah solusi buat kamu yang ingin minuman dingin tapi tetap menghangatkan tubuh. Cara buatnya gampang, bahannya simpel, tapi rasanya dijamin premium. Cocok banget buat mood booster di siang hari.\"', 'Sejempol jahe merah (saya pakai jahe biasa), memarkan\n10 butir cengkeh\n5 cm kayu manis\n200 ml air\n2 sdm gula pasir\n4 sdt kopi bubuk\nSusu Santan :\n300 ml santan (100ml santan instan + 200ml air)\n200 ml susu cair full cream\n3 sdm gula pasir\n2 butir cengkeh\n1 lembar daun pandan, ikat\nMachiato Cream :\n2 sdm susu cair full cream dingin\n2 sdm whipping cream dingin\nBahan Pelengkap :\n2 sdm SKM untuk per gelas\nSecukupnya es batu\nSecukupnya kayu manis bubuk, untuk taburan', '1.Siapkan panci. Sangrai jahe, kayu manis, dan cengkeh hingga harum. Tambahkan air dan gula pasir, masak sampai gula larut dan air mendidih.\n2.Siapkan wadah. Tambahkan kopi bubuk, lalu tuang air jahe rempah. Aduk rata.\n3.Membuat susu santan. Siapkan panci, masukan semua bahan. Aduk rata. Masak hanya sampai gula larut. Tidak perlu sampai mendidih. Matikan api.\n4.Membuat machiato cream. Siapkan wadah, masukan semua bahan machiato cream, kocok menggunakan frother sampai menggembang & berbusa.\n5.Penyajian. Siapkan gelas saji. Tuang SKM, es batu dan kopi rempah\n6.Tuang susu santan dan beri machiato cream di atasnya. Lalu taburi dengan kayu manis bubuk. Es kopi rempah siap dinikmati', 'resep_1767104232119.jpg', 0, 'Minuman'),
(33, 16, 'Sate Taichan', '\"Rasakan sensasi pedas, asam, dan gurih yang meledak di mulut! Sate Taichan ini menyajikan potongan daging ayam juicy yang dibakar sempurna, dipadukan dengan sambal rawit super pedas dan kucuran jeruk nipis segar. Menu wajib bagi pecinta pedas yang ingin beda dari sate kacang biasa.\"', '20 siung Bawang putih cincang kasar\n1 buah Jeruk limau\n1/2 sdt Garam\n75 ml Air\n4 siung Bawang putih\n6 sdm Saus sambal\n3 buah Cabe merah keriting\n30 buah Cabe rawit setan\nsecukupnya Minyak goreng\n500 gr Paha ayam fillet\n2 sdt Kaldu bubuk\n1 sdt Lada bubuk\n2 sdm Minyak wijen', '1.Potong ayam dadu, lumuri air jeruk nipis, bilas, lalu marinasi dengan bumbu selama 30 menit.\n2.Tusuk ayam (4 potong per tusuk), panggang di teflon dengan sedikit minyak hingga matang.\n3.Goreng bawang putih cincang hingga golden brown, tiriskan.\n4.Blender bahan sambal, tumis, bumbui, dan koreksi rasa.\n5.Sajikan sate dengan sambal, bawang putih goreng, dan jeruk limau.', 'resep_1767104711218.jpg', 0, 'Makanan Berat'),
(34, 16, 'Tok Aba\'s Hot Chocolate (Minuman Hot Chocolate dari Kartun BoBoiBoy)', '\"Siapa yang tak kenal minuman legendaris dari Kokotiam Tok Aba? Hot Chocolate yang selalu jadi favorit BoBoiBoy ini rasanya super \'nyoklat\', creamy, dan hangat di tenggorokan. Cocok banget dinikmati saat hujan atau sebagai teman santai sore hari. Yuk, rasakan kehangatan dan semangatnya di setiap tegukan!\"', '25 gr bubuk minuman coklat instant\n5 gr maizena\n8 gr kental Manis\n150 gr susu cair, boleh diganti air matang\nSesuai selera gula castor, boleh skip jika tidak suka manis\nBahan topping:\nWhipped cream\nChocolate Shredded\nCoklat Waffer/roll, saya pakai KitK*t', '1.Siapkan bahan\n2.Dalam panci kecil, campur bubuk coklat+maizena, lalu masukkan kental Manis. Tuang air,aduk rata. Masak dengan api sedang sambil dia duk, saya pakai balloon whisk\n3.Masak hingga kekentalan yang dinginkan, jika terlalu kental, boleh ditambah air/susu cair. Gula castor bisa ditambah disini jika ingin lebih manis\n4.Masak hingga kekentalan yang dinginkan, jika terlalu kental, boleh ditambah air/susu cair. Gula castor bisa ditambah disini jika ingin lebih manis', 'resep_1767105101206.jpg', 0, 'Minuman'),
(35, 16, 'Pempek', '\"Nikmati sensasi gurih dan kenyal dari Pempek Ikan Tenggiri buatan sendiri! Perpaduan adonan ikan yang segar dengan siraman kuah Cuko yang pedas, manis, dan asam, dijamin bikin melek dan ketagihan. Cocok banget buat camilan sore bareng keluarga.\"', '250 g Ikan tenggiri fillet\n100 ml Air es\n1 sdt Garam\n1/2 sdt Gula pasir\n1/4 sdt Merica bubuk\n2 siung Bawang putih halus\n200 g Sagu/tapioka\n150 g Gula aren\n1 sdt Asam jawa\n3 siung Bawang putih\n10 buah Cabai rawit\n1 sdt Garam\n500 ml Air\n1 sdm Ebi sangrai (opsional)\n1 buah (potong dadu) Timun\n50 g (rebus) Mie kuning\n', '1.Haluskan ikan tenggiri, air es, garam, gula, merica, dan bawang putih.\n2.Tambahkan sagu sedikit demi sedikit, aduk rata hingga adonan bisa dipulung.\n3.Bentuk adonan sesuai selera (lenjer, kapal selam, dll).\n4.Rebus air hingga mendidih, masukkan pempek hingga mengapung, angkat dan tiriskan.\n5.Goreng pempek hingga kecoklatan. Untuk cuko: Rebus air, masukkan gula aren, asam jawa, bawang putih, cabai, garam, dan ebi. Masak hingga larut dan kental, saring.\n6.Sajikan pempek dengan cuko, timun, dan mie kuning.', 'resep_1767105374350.jpg', 0, 'Makanan Ringan'),
(36, 17, 'Lontong Sayur', '\"Nikmati kehangatan sarapan klasik dengan Lontong Sayur rumahan. Perpaduan kuah santan yang gurih, potongan lontong lembut, dan sayuran segar siap memanjakan lidah keluarga di pagi hari.\"', 'ajang\n5 buah Kacang panjang, potong kecil\n2 potong Tahu, potong kotak kecil\n5 buah Ceker, sudah direbus empuk\n2 lembar Daun salam\n1 batang Serai\n1 ruas jari Lengkuas\n700 ml Air\n110 ml Santan instan\n1 sdt Garam\n1 sdt Gula\nBumbu halus:\n4 buah Cabe merah\n6 siung Bawang merah\n3 siung Bawang putih\n3 butir Kemiri\n3 sdm Minyak goreng\nPelengkap\n2 buah Lontong\nSecukupnya Bawang goreng\nSecukupnya kerupuk', '1.Tumis bumbu halus, daun salam, lengkuas dan serai hingga harum dan matang.\n2.Masukkan kacang panjang, labu siam, dan ceker aduk rata.\n3.Tambahkan air, masak hingga sayuran setengah matang. Masukan tahu goreng.\n4.Tuang santan, beri garam dan gula, aduk rata. Masak sampai sayuran matang. Koreksi rasa.\n5.Sajikan bersama lontong, bawang goreng dan kerupuk.\n', 'resep_1767105799555.jpg', 0, 'Makanan Berat'),
(37, 17, 'Risol Mayo', '\"Perpaduan sempurna antara kulit yang renyah di luar dan isian yang lumer di dalam. Risol Mayo ini berisi potongan smoked beef gurih, telur rebus lembut, dan saus mayones yang creamy. Cocok banget dinikmati hangat-hangat dengan saus sambal!\"', '200 gr tepung terigu\n80 g Tepung tapioka Bola Deli\n1 sdt garam\n500 ml Air\n1 butir Telur\n60 ml minyak goreng\nBahan isi :\n6 lembar Beef slice, potong 4\n4 butir Telur rebus\n200 gr Mayones\n100 gr saus sambal\nSecukupnya Keju slice\nBahan pelapis :\n75 gr tepung bumbu serbaguna\nSecukupnya air\n150 g Tepung panir\nBahan lainnya :\nsecukupnya Minyak goreng', '1.Campur tepung terigu, tepung tapioka, air, telur, dan garam hingga adonan kulit licin.\n2.Buat dadar tipis di teflon/wajan kwalik, angkat dan sisihkan.\n3.Ambil 1 lembar dadar, Letakkan keju, beef slice, telur rebus iris, dan mayones dan saus sambal di atas kulit.\n4.Lipat amplop dan gulung, rekatkan dgn adonan pelapis.\n5.Celupkan ke larutan tepung serbaguna, balur tepung panir. Lakukan hingga adonan habis\n6.Jika ingin difrozen simpan dalam wadah tertutup. Goreng hingga kuning keemasan, jika ingin dinikmati.', 'resep_1767106290305.jpg', 1, 'Makanan Ringan'),
(38, 17, 'Es Kuwut Timun', '\"Cuaca lagi panas-panasnya? Es Kuwut Timun solusinya! 🥒✨ Perpaduan serutan timun yang renyah, manisnya sirup, dan asam segarnya jeruk nipis dijamin bikin tenggorokan langsung lega. Minuman ala Bali ini nggak cuma enak, tapi juga super praktis dibuat di rumah!\"', '3 buah timun, buang bijinya dan serut\n1 sdm selasih, rendam di air\n1 sdm gula pasir rose brand\nSecukupnya perasan lemon\nSecukupnya sirup melon\nSecukupnya air dingin\nSecukupnya es batu', '1.Siapkan gula pasir rose brand\n2.Siapkan bowl. Masukkan timun yang sudah diserut, selasih, dan air lemon.\n3.Tuang sirup lemon, masukkan gula pasir rose brand, air es dan irisan jeruk nipis. Aduk rata.\n4.Siapkan gelas saji. Tuanh es kuwut ke dalam gelas saji. Siap dinikmati.', 'resep_1767106584668.jpg', 0, 'Minuman'),
(39, 18, 'Pesmol Ikan Nila Khas Betawi', '\"Perpaduan rasa gurih, asam, dan pedas yang nendang! Ikan Nila goreng garing diselimuti bumbu kuning pesmol yang kental dan kaya rempah. Ditambah dengan cabai rawit utuh dan irisan wortel/timun yang memberikan tekstur renyah. Lauk nasi hangat yang dijamin bikin boros nasi!\"', '1 ekor ikan nila ukuran besar, belah punggung\n1 bh lemon\n7 bh buncis, potong² (aslinya kacang panjang)\n1 btg sereh, geprek\n3 lbr daun jeruk\n2 btg daun bawang\n1 bh tomat (sy ski karna habis)\n1 ruas lengkuas, geprek\n300 ml air\n1/2 sdt kaldu bubuk\nBumbu Halus :\n3 bh cabe merah keriting, sangrai\n10 bh cabe rawit merah, sangrai\n2 bh kemiri (aslinya 5 bh), sangrai\n1/2 ruas jahe, sangrai\n1/4 sdt kunyit bubuk\n1 sdt garam', '1.Cuci bersih ikan nila, kucuri air perasan lemon, diamkan sebentar, cuci lagi hingga bersih. Panaskan minyak, goreng ikan nila hingga berkulit, angkat.\n2.Panaskan sedikit minyak, tumis bumbu halus beserta sereh, lengkuas dan daun jeruk hingga wangi. Tuang air, beri kaldu bubuk masak hingga mendidih.\n3.Masukkan ikan dan buncis, masak hingga buncis matang dan bumbu meresap. Angkat, sajikan.', 'resep_1767107519263.jpg', 0, 'Makanan Berat'),
(40, 18, 'Siomay Ayam Udang', '\"Perpaduan sempurna antara daging ayam yang juicy dan udang segar! Siomay ini memiliki tekstur yang kenyal namun tetap lembut saat digigit. Disajikan hangat dengan siraman saus kacang yang kental, dijamin bikin nagih dan nggak cukup makan satu!\"', '700 gr ayam fillet\n300 gr udang kupas\n10 siung bawang putih\n12 sdm tepung tapioka\n1 bh labu siam (diparut dan diperas)\n2 putih telur\nBumbu-bumbu dan bahan lainnya:\n10 sdm minyak wijen\n1.5 sdt garam (selera)\n1 sdt gula pasir\n1 sdt kaldu bubuk\n1 sdm saus tiram\n1 sdm kecap ikan\n1 sdm kecap asin\n1/2 sdt lada bubuk\n5 tangkai daun bawang (skip)\nPelengkap:\n1 mangkuk Sambal kacang siomay (lihat resep)\n5', '1.Chopper ayam, udang dan bawang putih hingga setengah halus saja.\n2.Masukkan ayam udang halus tadi ke wadah, tambahkan bumbu-bumbunya, aduk rata. Masukkan labu siam dan tapioka, aduk rata.\n3.Ambil kulit siomay lalu beri isian dan bentuk rapi. Kukus selama 30 menit. Angkat.\n4.Siapkan pelengkap siomay, boleh simpan dalam kukusan. Siapkan bumbu kacang siomay (lihat resep)\n5.Sajikan siomay dengan pelengkapnya, jika suka beri kecap, sambal dan perasan air jeruk sambal.', 'resep_1767107793944.jpg', 0, 'Makanan Ringan'),
(41, 18, 'Bandrek Cappucino', '\"Bosan dengan kopi susu biasa? Cobain Bandrek Cappucino! Perpaduan unik antara creamy-nya cappuccino ala kafe dengan hangatnya rempah jahe dan gula aren khas nusantara. Rasanya unik, bikin badan hangat, dan pastinya bikin melek. Wajib coba untuk teman nugas atau santai sore!\"', '1 sachet cappucino\n50 gram jahe (sy jahe emprit)\n3 sdm gula aren cair\n150-200 ml air\n1 batang daun pandan\n3 cm kayu manis\n5 buah cengkeh', '1.Geprek jahe, siapkan bahan yang lain. campur semua bahan jadi satu kecuali cappucino. didihkan dengan api kecil saja agar rasa dan aroma jahe keluar.\n2.Setelah mendidih, masukkan cappucino, aduk merata dan didihkan sebentar. matikan api\n3.Siapkan gelas, saring bandrek cappucino ke dalam gelas. segera sajikan selagi hangat.', 'resep_1767108061486.jpg', 0, 'Minuman');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `foto_profil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `foto_profil`) VALUES
(1, 'tes_user_db', 'pass123', NULL),
(2, 'ujang', '1234', NULL),
(3, 'Ugi_ban_dalam', '123456', NULL),
(4, 'savva', 'laprak', NULL),
(5, 'uuuu', '12345', NULL),
(6, 'uioi', '12345', NULL),
(7, 'handoko', '6969', NULL),
(8, 'tes_user', '12345', NULL),
(9, 'baru', '123', NULL),
(10, 'harun69', '1234', NULL),
(11, 'harun67', '12345', NULL),
(12, 'nesh', '123', NULL),
(13, 'tes', 'tes', NULL),
(14, 'arya', '1130', NULL),
(15, 'ganesh', '3013', NULL),
(16, 'fathin', '1214 ', NULL),
(17, 'evandri', '2012', NULL),
(18, 'sandy', '5015', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `follows`
--
ALTER TABLE `follows`
  ADD PRIMARY KEY (`follow_id`),
  ADD UNIQUE KEY `unique_follow` (`follower_id`,`followed_id`),
  ADD KEY `followed_id` (`followed_id`);

--
-- Indeks untuk tabel `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`like_id`),
  ADD UNIQUE KEY `user_like_resep_unique` (`user_id`,`resep_id`),
  ADD KEY `fk_likes_user` (`user_id`),
  ADD KEY `fk_likes_resep` (`resep_id`);

--
-- Indeks untuk tabel `resep`
--
ALTER TABLE `resep`
  ADD PRIMARY KEY (`resep_id`),
  ADD KEY `fk_resep_user` (`user_id_penulis`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username_unique` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `follows`
--
ALTER TABLE `follows`
  MODIFY `follow_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT untuk tabel `likes`
--
ALTER TABLE `likes`
  MODIFY `like_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `resep`
--
ALTER TABLE `resep`
  MODIFY `resep_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `follows`
--
ALTER TABLE `follows`
  ADD CONSTRAINT `follows_ibfk_1` FOREIGN KEY (`follower_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `follows_ibfk_2` FOREIGN KEY (`followed_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `fk_likes_resep` FOREIGN KEY (`resep_id`) REFERENCES `resep` (`resep_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_likes_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `resep`
--
ALTER TABLE `resep`
  ADD CONSTRAINT `fk_resep_user` FOREIGN KEY (`user_id_penulis`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
