import 'app_localizations.dart';

class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get serverPlanCert => 'Sertifikat tidak tepercaya';

  @override
  String get serverPlanHostMismatch => 'Domain sertifikat tidak cocok';

  @override
  String get serverPlanCertHelp =>
      'Sertifikat server tidak bisa diverifikasi (kesalahan -5). Jaringan kampus, kantor, atau Wi-Fi publik mungkin menggantinya. Masuk ke jaringan dan periksa waktu sistem serta pengaturan proxy, atau gunakan jaringan tepercaya.';

  @override
  String get serverPlanMismatchHelp =>
      'Sertifikat server tidak cocok dengan domain (kesalahan -5). Halaman masuk jaringan seperti jaringan kampus mungkin mencegat koneksi. Masuk ke jaringan dan periksa pengaturan DNS serta proxy, atau gunakan jaringan tepercaya.';

  @override
  String get serverPlanPortalHelp =>
      'Masuk ke jaringan ini melalui pengaturan jaringan sistem, lalu coba lagi.';

  @override
  String get serverPlanNetworkHelp =>
      'Tidak bisa terhubung ke server. Coba lagi atau ganti rute.';

  @override
  String get serverPlanTryAgain => 'Coba lagi';

  @override
  String get serverPlanRestricted => 'Jaringan ini mungkin dibatasi';

  @override
  String get serverPlanRestrictedBody =>
      'Akselerasi internasional mungkin tidak tersedia di jaringan ini. Masuk ke jaringan atau hubungi admin jaringan.';

  @override
  String get serverPlanUnsafe =>
      'Keamanan koneksi tidak bisa dipastikan. Periksa waktu sistem dan pengaturan sertifikat, atau gunakan jaringan tepercaya.';

  @override
  String get serverPlanVerify => 'Respons server tidak bisa diverifikasi';

  @override
  String get serverPlanRegionMismatch =>
      'Titik keluar jaringan IPv4 dan IPv6 berada di wilayah berbeda.';

  @override
  String get serverPlanLimited => 'Mode jaringan terbatas';

  @override
  String get serverPlanRules => 'Salin domain koneksi langsung';

  @override
  String get serverPlanClosed => 'Tutup';

  @override
  String get serverPlanUnknownDelay => 'Belum ada data';

  @override
  String get networkTestOpen => 'Mulai diagnostik';

  @override
  String get networkTestTesting => 'Mendiagnosis jaringan';

  @override
  String get networkTestComplete => 'Diagnostik selesai';

  @override
  String get networkTestRelaysRunning => 'Menguji simpul relai';

  @override
  String get networkTestChecks => 'Pemeriksaan diagnostik';

  @override
  String get networkTestRetry => 'Ulangi diagnostik';

  @override
  String get networkTestCopy => 'Salin log';

  @override
  String get networkTestCopied => 'Disalin';

  @override
  String get networkTestCopyFailed =>
      'Gagal menyalin. Pilih log dan salin secara manual.';

  @override
  String get networkTestExpandAll => 'Perluas semua';

  @override
  String get networkTestCollapseAll => 'Ciutkan semua';

  @override
  String get networkTestExpand => 'Perluas log';

  @override
  String get networkTestCollapse => 'Ciutkan log';

  @override
  String get networkTestProblems => 'Ada masalah pada beberapa pemeriksaan';

  @override
  String get networkTestHelp =>
      'Perluas pemeriksaan yang gagal untuk melihat detail. Periksa pengaturan jaringan atau proxy lalu coba lagi.';

  @override
  String get networkTestRelayHelp =>
      'Koneksi ke beberapa simpul relai tidak stabil. Perluas simpul untuk melihat detail.';

  @override
  String get networkTestAccess => 'Akses dan izin jaringan';

  @override
  String get networkTestSignal => 'Kekuatan sinyal';

  @override
  String get networkTestDns => 'Resolusi DNS';

  @override
  String get networkTestSecurity => 'Koneksi aman';

  @override
  String get networkTestMainlandLatency =>
      'Akselerasi Tiongkok daratan - Latensi';

  @override
  String get networkTestInternationalLatency =>
      'Akselerasi internasional - Latensi';

  @override
  String get networkTestMainlandHealth =>
      'Akselerasi Tiongkok daratan - Status layanan';

  @override
  String get networkTestInternationalHealth =>
      'Akselerasi internasional - Status layanan';

  @override
  String get networkTestRelays => 'Kandidat simpul relai';

  @override
  String get networkTestAllRelays => 'Simpul relai global';

  @override
  String get networkTestRunGlobal => 'Uji simpul global';

  @override
  String get networkTestRunCandidates => 'Uji simpul kandidat saja';

  @override
  String get networkTestCandidate => 'Kandidat';

  @override
  String get networkTestStop => 'Hentikan pengujian';

  @override
  String get networkTestStopped => 'Dihentikan';

  @override
  String get networkTestConnected => 'Terhubung';

  @override
  String get networkTestOffline => 'Tidak ada internet';

  @override
  String get networkTestPortal => 'Jaringan memerlukan autentikasi';

  @override
  String get networkTestDenied => 'Tidak ada izin akses jaringan';

  @override
  String get networkTestUnknown => 'Tidak disediakan sistem';

  @override
  String get networkTestUnknownRegion => 'Wilayah tidak diketahui';

  @override
  String get networkTestWired => 'Tidak berlaku';

  @override
  String get networkTestPassed => 'Normal';

  @override
  String get networkTestPartial => 'Berhasil sebagian';

  @override
  String get networkTestFailed => 'Gagal';

  @override
  String get networkTestCertificate => 'Masalah sertifikat (-5)';

  @override
  String get networkTestAvailable => 'Tersedia';

  @override
  String get networkTestUnavailable => 'Tidak tersedia';

  @override
  String get networkTestNoReport => 'Status belum diterima';

  @override
  String get networkTestRunning => 'Sedang diuji';

  @override
  String get networkTestDisconnected => 'Tidak terhubung ke server';

  @override
  String get networkTestLogin => 'Masuk terlebih dahulu.';

  @override
  String get networkTestBusy => 'Coba lagi nanti.';

  @override
  String get networkTestTimeout => 'Waktu habis';

  @override
  String get networkTestNoNodes => 'Belum ada simpul yang bisa diuji.';

  @override
  String get networkTestNodeOffline => 'Offline';

  @override
  String get networkTestIneligible => 'Belum bisa diuji';

  @override
  String get networkTestPaused => 'Dijeda';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'bar';

  @override
  String get networkTestReachable => 'Bisa dijangkau';

  @override
  String get networkTestLoginHelp =>
      'Masuk terlebih dahulu untuk menguji simpul global.';

  @override
  String get networkTestDisconnectedHelp =>
      'Simpul relai tidak bisa dimuat. Hubungkan ke server lalu coba lagi.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Pilih rute layanan';

  @override
  String get serverPlanSubtitle =>
      'Kedua rute menggunakan akun dan daftar perangkat yang sama. Anda bisa beralih rute di Pengaturan.';

  @override
  String get serverPlanOptimized => 'Akselerasi Tiongkok daratan';

  @override
  String get serverPlanInternational => 'Akselerasi internasional';

  @override
  String get serverPlanOptimizedDetail =>
      'Tersedia di seluruh dunia, dioptimalkan untuk Tiongkok daratan, Hong Kong, dan Makau.';

  @override
  String get serverPlanInternationalDetail =>
      'Dioptimalkan untuk Taiwan dan wilayah Asia Pasifik lainnya, Amerika Serikat bagian barat, dan Eropa.';

  @override
  String get serverPlanSelect => 'Gunakan rute ini';

  @override
  String get serverPlanCurrent => 'Sedang digunakan';

  @override
  String get serverPlanChange => 'Ganti rute';

  @override
  String get serverPlanCustom => 'Alamat kustom';

  @override
  String get serverPlanCustomTitle => 'Server kustom';

  @override
  String get serverPlanPrivateWarning =>
      'Server ini dikelola pihak ketiga. Gunakan akun terpisah dan jangan gunakan kata sandi akun resmi.';

  @override
  String get serverPlanIdentityError =>
      'Identitas server tidak bisa dikonfirmasi. Periksa alamat dan waktu sistem atau hubungi admin untuk memastikan versi dan kunci server.';

  @override
  String get serverPlanUseHttps => 'Gunakan HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP tidak mengenkripsi informasi masuk. Orang lain di jaringan bisa membaca atau mengubah kata sandi, kode verifikasi, dan informasi perangkat. Gunakan hanya di jaringan tepercaya. Jangan pernah gunakan kata sandi akun resmi.';

  @override
  String get serverPlanCustomHint =>
      'Masukkan domain atau alamat server Anda. Port bisa ditentukan jika perlu.';

  @override
  String get serverPlanInvalidAddress =>
      'Periksa alamat dan port server. Server resmi hanya mendukung HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Wilayah akses CDN';

  @override
  String get serverPlanEdgeCandidate => 'Kandidat simpul CDN';

  @override
  String get serverPlanEdgeIndirect =>
      'Rute saat ini tidak menyediakan alamat publik simpul.';

  @override
  String get serverPlanEdgeUnverified =>
      'Verifikasi simpul CDN gagal. Coba lagi.';

  @override
  String get serverPlanPingNoReply => 'Tidak ada respons';

  @override
  String get serverPlanMetricUnavailable => 'Tidak terukur';

  @override
  String get serverPlanResponse => 'Respons API';

  @override
  String get serverPlanChecking => 'Membandingkan rute';

  @override
  String get serverPlanCheckingShort => 'Menghubungkan';

  @override
  String get serverPlanRetry => 'Bandingkan lagi';

  @override
  String get serverPlanDetails => 'Diagnostik jaringan';

  @override
  String get serverPlanHide => 'Ciutkan diagnostik';

  @override
  String get serverPlanCopy => 'Salin hasil';

  @override
  String get serverPlanCopied => 'Disalin';

  @override
  String get serverPlanSamples => 'Permintaan berhasil';

  @override
  String get serverPlanFirst => 'Respons pertama';

  @override
  String get serverPlanLocal => 'Wilayah jaringan saat ini';

  @override
  String get serverPlanGateway => 'Wilayah keluar rute';

  @override
  String get serverPlanMainland => 'Tiongkok daratan';

  @override
  String get serverPlanHongKongMacau => 'Hong Kong atau Makau';

  @override
  String get serverPlanTaiwan => 'Taiwan';

  @override
  String get serverPlanOther => 'Wilayah lain';

  @override
  String get serverPlanUnknown => 'Tidak diketahui';

  @override
  String get serverPlanDns => 'Resolusi domain gagal';

  @override
  String get serverPlanTimeout => 'Waktu koneksi habis';

  @override
  String get serverPlanTls => 'Masalah sertifikat atau koneksi aman';

  @override
  String get serverPlanRedirect => 'Jaringan mungkin mengharuskan Anda masuk';

  @override
  String get serverPlanDenied => 'Permintaan dibatasi';

  @override
  String get serverPlanService => 'Layanan sementara tidak tersedia';

  @override
  String get serverPlanNetwork => 'Koneksi gagal';

  @override
  String get serverPlanInvalid => 'Respons tidak sesuai';

  @override
  String get serverPlanOffline =>
      'Kedua rute gagal terhubung. Anda bisa mencoba lagi atau menyimpan pilihan terlebih dahulu.';

  @override
  String get serverPlanSplit =>
      'Kedua rute keluar dari wilayah berbeda, mungkin karena pembagian lalu lintas oleh proxy.';

  @override
  String get serverPlanWarnIntl => 'Tetap gunakan akselerasi internasional?';

  @override
  String get serverPlanWarnIntlBody =>
      'Menggunakan akselerasi internasional di Tiongkok daratan bisa memperlambat proses masuk dan membuat koneksi tidak stabil.';

  @override
  String get serverPlanWarnProxy => 'Koneksi mungkin melalui rute memutar';

  @override
  String get serverPlanWarnProxyBody =>
      'Rute ini mungkin melewati luar negeri. Jika Anda menggunakan proxy dengan perutean terpisah, atur api.osmium.org.cn agar terhubung langsung lalu coba lagi.';

  @override
  String get serverPlanWarnSlow => 'Respons rute ini lambat';

  @override
  String get serverPlanWarnSlowBody =>
      'Proses masuk atau pemuatan daftar perangkat mungkin lebih lama.';

  @override
  String get serverPlanWarnUnavailable => 'Belum bisa terhubung';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Anda bisa beralih rute atau menyimpan pilihan dan mencoba lagi nanti.';

  @override
  String get serverPlanProceed => 'Tetap gunakan';

  @override
  String get serverPlanBack => 'Kembali memilih';

  @override
  String get serverPlanCancel => 'Batal';

  @override
  String get serverPlanSaveError =>
      'Pengaturan rute gagal disimpan. Coba lagi.';

  @override
  String get serverPlanBusy =>
      'Akhiri kendali jarak jauh sebelum beralih rute.';

  @override
  String get serverPlanSummary => 'Rute layanan';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Keluar dari akun sistem setelah selesai';

  @override
  String get sessionSignOutConfirm =>
      'Mulai sesi ini, Osmium akan mencoba mengeluarkan Anda dari akun sistem komputer ini setiap kali kendali jarak jauh berakhir. Program yang terbuka akan ditutup dan perubahan yang belum disimpan bisa hilang. Aktifkan?';

  @override
  String get sessionSignOutUnavailable =>
      'Koneksi ini tidak mendukung keluar dari akun sistem setelah sesi berakhir.';

  @override
  String get sessionSignOutPending =>
      'Tunggu konfirmasi komputer jarak jauh sebelum memutuskan koneksi.';

  @override
  String get sessionSignOutFailed =>
      'Gagal keluar dari akun sistem. Periksa izin sistem di perangkat ini.';

  @override
  String get allowSessionClipboard =>
      'Izinkan berbagi papan klip selama kendali jarak jauh';

  @override
  String get sessionClipboardScope =>
      'Berlaku saat perangkat ini mengendalikan atau dikendalikan. Jika dinonaktifkan, sinkronisasi teks, gambar, dan penempelan file akan berhenti. Preferensi tiap perangkat tetap disimpan dan transfer file mandiri tidak terpengaruh.';

  @override
  String get sessionClipboardLocked =>
      'Selama perangkat ini dikendalikan, Anda hanya bisa menonaktifkan berbagi. Aktifkan kembali setelah sesi berakhir.';

  @override
  String get cloudProviderLabel => 'Layanan komputasi awan disediakan oleh';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'dan';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Kunci keamanan fisik';

  @override
  String get hardwareKeyCreate => 'Tambahkan kunci keamanan fisik';

  @override
  String get hardwareKeySignIn => 'Masuk dengan kunci keamanan fisik';

  @override
  String get hardwareKeyPick => 'Pilih kunci keamanan fisik';

  @override
  String get hardwareKeyLabel => 'Nama kunci';

  @override
  String get hardwareKeyCreateHelp =>
      'Masukkan kata sandi masuk lalu ikuti petunjuk sistem untuk membuat kunci di perangkat ini.';

  @override
  String get hardwareKeyNoLocal =>
      'Belum ada kunci di perangkat ini. Masuk dengan cara lain lalu tambahkan kunci keamanan fisik di Akun dan keamanan.';

  @override
  String get hardwareKeyFailed =>
      'Verifikasi kunci keamanan fisik belum selesai. Pastikan perangkat mendukungnya dan kunci layar sudah diatur, atau gunakan metode masuk lain.';

  @override
  String get hardwareKeyAdded =>
      'Kunci keamanan fisik ditambahkan. Kini Anda bisa memakainya untuk masuk cepat.';

  @override
  String get hardwareKeyNameLimit =>
      'Masukkan nama kunci maksimal 40 karakter.';

  @override
  String get termAdmin => 'Minta izin administrator';

  @override
  String get termAdminHost => 'Minta izin administrator di terminal saat ini';

  @override
  String get termAdminPrompt =>
      'Pengendali meminta hak administrator di terminal saat ini. Izinkan hanya jika Anda memercayainya. Otorisasi sistem tetap diperlukan. Ketik exit untuk kembali ke terminal biasa.';

  @override
  String get termAdminInfo =>
      'Anda akan tetap menggunakan terminal ini setelah otorisasi. Di Windows, konfirmasikan izin sistem pada komputer jarak jauh. Di macOS dan Linux, ikuti petunjuk terminal. Ketik exit untuk kembali ke terminal biasa.';

  @override
  String get termAdminDenied =>
      'Izin sistem belum diberikan atau perangkat lain tidak mendukung tindakan ini.';

  @override
  String get termAdminRequested => 'Otorisasi diminta. Ikuti petunjuk sistem.';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'Terminal';

  @override
  String get termList => 'Daftar terminal';

  @override
  String get termLocal => 'Terminal lokal';

  @override
  String get termNew => 'Terminal baru';

  @override
  String get termRefresh => 'Muat ulang';

  @override
  String get termOpen => 'Buka';

  @override
  String get termDetach => 'Biarkan aktif dan kembali';

  @override
  String get termTerminate => 'Hentikan';

  @override
  String get termEndConfirm =>
      'Terminal dan tugas yang berjalan di dalamnya akan segera berakhir dan tidak bisa dipulihkan.';

  @override
  String get termCancel => 'Batal';

  @override
  String get termOK => 'OK';

  @override
  String get termEmpty => 'Belum ada terminal';

  @override
  String get termLoading => 'Mengambil daftar terminal';

  @override
  String get termDefault => 'Terminal default';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Command Prompt';

  @override
  String get termShell => 'Shell sistem';

  @override
  String get termGit => 'Terminal Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'Sedang digunakan';

  @override
  String get termIdle => 'Tetap berjalan';

  @override
  String get termUnavailable =>
      'Terminal belum tersedia. Pastikan enkripsi dan kontrol input aktif.';

  @override
  String get termDenied =>
      'Perangkat jarak jauh tidak mengizinkan tindakan terminal ini.';

  @override
  String get termBusy =>
      'Terminal sedang digunakan atau batas jumlah terminal tercapai.';

  @override
  String get termWait => 'Menunggu konfirmasi perangkat jarak jauh';

  @override
  String get termEnded => 'Terminal ini terputus.';

  @override
  String get termTimeout => 'Waktu konfirmasi habis. Coba lagi.';

  @override
  String get termOld =>
      'Versi perangkat lain hanya mendukung satu koneksi per terminal. Menutup jendela akan mengakhiri terminal ini.';

  @override
  String get termIdleTime => 'Durasi terminal tidak aktif';

  @override
  String get termIdleInfo =>
      'Setelah koneksi terputus, berapa lama terminal boleh tidak aktif sebelum ditutup otomatis? Pilih 1 hingga 10080 menit. Nilai default 1440 menit.';

  @override
  String get termMinutes => 'menit';

  @override
  String get termHours => 'jam';

  @override
  String get termSeconds => 'detik';

  @override
  String get termRetained =>
      'Batas waktu tidak aktif sebelum ditutup otomatis setelah terputus';

  @override
  String get termElapsed => 'Durasi berjalan';

  @override
  String get termLeft => 'Tersisa';

  @override
  String get termManage => 'Kelola terminal';

  @override
  String get termBack => 'Kembali ke daftar';

  @override
  String get termKeys => 'Tindakan cepat';

  @override
  String get termCopy => 'Salin pilihan';

  @override
  String get termPaste => 'Tempel';

  @override
  String get termPasteConfirm =>
      'Papan klip berisi baris baru atau karakter kontrol. Menempelkannya bisa langsung menjalankan perintah. Lanjutkan?';

  @override
  String get termClear => 'Bersihkan layar';

  @override
  String get termInterrupt => 'Interupsi';

  @override
  String get termUp => 'Perintah sebelumnya';

  @override
  String get termDown => 'Perintah berikutnya';

  @override
  String get termFind => 'Cari';

  @override
  String get termZoomIn => 'Perbesar font';

  @override
  String get termZoomOut => 'Perkecil font';

  @override
  String get termResetFont => 'Pulihkan ukuran font';

  @override
  String get termKeyboard => 'Keyboard';

  @override
  String get termExpired => 'Terminal ini sudah ditutup. Muat ulang daftar.';

  @override
  String get termDefaultInfo =>
      'Utamakan PowerShell. Jika tidak tersedia, gunakan cmd.';

  @override
  String get termQuick => 'Tombol yang sering digunakan';

  @override
  String get termAuth =>
      'Izinkan pihak lain mengelola terminal komputer ini? Setelah koneksi terputus, terminal tetap berjalan hingga batas waktu tidak aktif. Hanya perangkat terautentikasi di akun yang sama yang bisa terhubung kembali tanpa konfirmasi.';

  @override
  String get termLocalInfo =>
      'Kelola terminal yang tetap aktif di komputer ini. Menghentikan terminal akan mengakhiri tugas yang berjalan di dalamnya.';

  @override
  String get termMore => 'Tindakan lainnya';

  @override
  String get termCtrl => 'Ctrl';

  @override
  String get termAlt => 'Alt';

  @override
  String get termTab => 'Tab';

  @override
  String get termEsc => 'Esc';

  @override
  String get termHome => 'Home';

  @override
  String get termEnd => 'End';

  @override
  String get termEnter => 'Enter';

  @override
  String get termSwitch => 'Ganti terminal';

  @override
  String get termTooLong => 'Konten melebihi 128 KiB. Tempel secara bertahap.';

  @override
  String get termSession => 'Sesi terminal';

  @override
  String get termLocalOnly => 'Kelola terminal di komputer ini.';

  @override
  String get inkMode => 'Anotasi';

  @override
  String get inkPencil => 'Pensil';

  @override
  String get inkWatercolor => 'Kuas cat air';

  @override
  String get inkCrayon => 'Krayon';

  @override
  String get inkArrow => 'Panah';

  @override
  String get inkRectangle => 'Persegi panjang';

  @override
  String get inkOval => 'Elips';

  @override
  String get inkErase => 'Penghapus';

  @override
  String get inkUndo => 'Urungkan';

  @override
  String get inkRedo => 'Ulangi';

  @override
  String get inkColor => 'Warna';

  @override
  String get inkWidth => 'Ketebalan';

  @override
  String get inkClear => 'Hapus semua anotasi';

  @override
  String get inkClose => 'Akhiri anotasi';

  @override
  String get inkShared => 'Terlihat di perangkat jarak jauh';

  @override
  String get inkPrivate => 'Hanya terlihat oleh saya';

  @override
  String get inkThrough => 'Teruskan klik melalui anotasi';

  @override
  String get inkDraw => 'Lanjutkan menggambar';

  @override
  String get inkMove => 'Pindahkan bilah alat';

  @override
  String get inkTools => 'Kuas dan bentuk';

  @override
  String get inkLocalOnly =>
      'Untuk sementara, anotasi hanya terlihat di perangkat ini.';

  @override
  String get steamAccount => 'Masuk atau ganti akun Steam';

  @override
  String get steamSwitch => 'Pilih akun dan jalankan';

  @override
  String get steamGuest =>
      'Pemilih akun Steam akan dibuka di komputer tujuan. Bila perlu, Steam akan dimulai ulang saat tidak digunakan. Masuk sementara hanya di komputer tepercaya. Pilih “Tambahkan akun”, hapus centang “Ingat saya”, lalu pindai kode QR dengan aplikasi Steam di ponsel. Memutus kendali jarak jauh tidak mengeluarkan Anda dari Steam. Keluar secara manual sebelum mengakhiri sesi.';

  @override
  String get steamLibrary => 'Koleksi Steam';

  @override
  String get steamLibraryHint =>
      'Lihat game dan perangkat lunak Steam yang terinstal di perangkat Windows';

  @override
  String get steamSearch => 'Cari nama atau ID aplikasi Steam';

  @override
  String get steamRefresh => 'Pindai ulang';

  @override
  String get steamInstalled => 'Terinstal';

  @override
  String get steamAdded => 'Ditambahkan';

  @override
  String get steamSelect => 'Pilih aplikasi';

  @override
  String get steamAdd => 'Tambahkan ke peluncuran cepat';

  @override
  String get steamEmpty => 'Tidak ditemukan aplikasi terinstal yang cocok.';

  @override
  String get steamPartial =>
      'Sebagian koleksi tidak bisa diakses. Aplikasi lainnya ditampilkan.';

  @override
  String get steamMissing =>
      'Steam tidak ditemukan. Instal di komputer tujuan terlebih dahulu.';

  @override
  String get steamGameMissing =>
      'Aplikasi tidak ditemukan di komputer tujuan. Pindai ulang koleksi Steam.';

  @override
  String get steamOfflineHost =>
      'Perangkat sedang offline. Koleksi Steam belum bisa dibaca.';

  @override
  String get steamNotSupported =>
      'Perbarui Osmium di komputer Windows tujuan ke versi yang mendukung koleksi Steam.';

  @override
  String get steamUnavailable =>
      'Data Steam belum bisa dibaca. Coba lagi nanti.';

  @override
  String get steamDisabled =>
      'Aktifkan peluncuran cepat di komputer Windows tujuan dan pastikan akun yang digunakan sama.';

  @override
  String get steamBusy =>
      'Ada program yang berjalan atau sedang diperbarui di Steam. Tutup program atau tunggu pembaruan selesai di komputer tujuan sebelum mengganti mode.';

  @override
  String get steamRestart =>
      'Mode Steam tidak bisa diubah dengan aman. Keluar dari Steam seperti biasa di komputer tujuan lalu coba lagi.';

  @override
  String get accountPickerTitle => 'Ganti akun';

  @override
  String get accountPickerAdd => 'Tambahkan akun';

  @override
  String get accountPickerCurrent => 'Akun saat ini';

  @override
  String get accountPickerSwitch => 'Beralih';

  @override
  String get accountPickerRemove => 'Hapus dari perangkat ini';

  @override
  String get accountPickerForget =>
      'Anda perlu masuk lagi setelah akun dihapus dari perangkat ini. Akun dan data cloud tetap tersimpan.';

  @override
  String get accountPickerFailed =>
      'Akun tidak bisa diverifikasi atau informasi masuk tidak bisa disimpan. Coba lagi nanti.';

  @override
  String get accountPickerBusy =>
      'Akhiri kendali jarak jauh atau selesaikan tindakan akun yang sedang berlangsung.';

  @override
  String get accountPickerExpired => 'Sesi tidak lagi valid. Masuk lagi.';

  @override
  String get accountPickerNoEmail => 'Belum ada email tertaut';

  @override
  String get accountPickerEmpty =>
      'Tidak ada akun lain yang tersimpan di perangkat ini.';

  @override
  String get steamOfflineUnavailable =>
      'Mode offline Steam belum terkonfirmasi. Masuk ke Steam di komputer tujuan dan selesaikan pembaruan game.';

  @override
  String get steamInvalidClient =>
      'Tanda tangan Valve pada klien Steam tidak bisa diverifikasi. Peluncuran dibatalkan.';

  @override
  String get steamTitle => 'Mode peluncuran Steam';

  @override
  String get steamGlobal => 'Mode peluncuran global';

  @override
  String get steamSpecific => 'Mode peluncuran aplikasi ini';

  @override
  String get steamInherit => 'Ikuti pengaturan global';

  @override
  String get steamAsk => 'Selalu tanyakan';

  @override
  String get steamOnline => 'Jalankan online';

  @override
  String get steamOffline => 'Jalankan offline';

  @override
  String get steamRemember => 'Ingat pilihan untuk aplikasi ini';

  @override
  String get steamNote =>
      'Berganti mode mungkin memerlukan Steam dimulai ulang. Untuk menjalankan secara offline, masuk dan selesaikan pembaruan terlebih dahulu. Beberapa aplikasi tetap memerlukan verifikasi online.';

  @override
  String get steamPolicyHint =>
      'Berlaku untuk semua perangkat di akun yang sama. Pengaturan setiap aplikasi diutamakan dibanding pengaturan global.';

  @override
  String get steamSettings => 'Pengaturan peluncuran Steam';

  @override
  String get steamOverrides => 'Aplikasi dengan pengaturan khusus';

  @override
  String get steamSaveFailed =>
      'Pengaturan peluncuran Steam tidak bisa disinkronkan. Coba lagi nanti.';

  @override
  String get steamChoose => 'Pilih mode peluncuran';

  @override
  String get steamConfirm => 'Konfirmasi';

  @override
  String get steamCancel => 'Batal';

  @override
  String get steamBack => 'Kembali';

  @override
  String get steamNext => 'Halaman berikutnya';

  @override
  String get steamPrevious => 'Halaman sebelumnya';

  @override
  String get steamManage => 'Kelola';

  @override
  String get steamLaunch => 'Jalankan';

  @override
  String get steamPublisher => 'Penerbit';

  @override
  String get steamVersion => 'Versi file';

  @override
  String get steamBuild => 'Nomor build Steam';

  @override
  String get steamSize => 'Ukuran instalasi';

  @override
  String get steamId => 'ID aplikasi';

  @override
  String get steamAbout => 'Deskripsi';

  @override
  String get steamCommunity => 'Hub komunitas';

  @override
  String get steamWorkshop => 'Workshop';

  @override
  String get steamOpenWorkshop => 'Buka Workshop di Steam';

  @override
  String get steamNoWorkshop => 'Aplikasi ini tidak mendukung Steam Workshop.';

  @override
  String get steamNoDescription =>
      'Deskripsi toko belum tersedia. Anda tetap bisa mencoba menjalankan aplikasi.';

  @override
  String get steamUnknown => 'Belum ada data';

  @override
  String get steamAuthHint =>
      'Jika perlu masuk atau memilih opsi peluncuran, lakukan di jendela Steam pada komputer tujuan.';

  @override
  String get steamTarget => 'Komputer tujuan';

  @override
  String get steamNoHost =>
      'Tidak ada komputer Windows online dengan peluncuran cepat aktif.';

  @override
  String get steamLoading => 'Membaca koleksi Steam';

  @override
  String get steamOpenError => 'Tautan tidak bisa dibuka. Coba lagi nanti.';

  @override
  String get steamDetails => 'Lihat detail';

  @override
  String get steamAlreadyAdded =>
      'Aplikasi ini sudah ditambahkan ke peluncuran cepat komputer ini.';

  @override
  String get steamSaved => 'Disimpan';

  @override
  String get crashReporting => 'Kirim laporan kesalahan dan crash';

  @override
  String get crashReportingHint =>
      'Setelah Anda masuk, UID akun, metode masuk, teks asli pengecualian, tumpukan panggilan, dan lingkungan eksekusi dikirim ke admin. Menonaktifkan opsi ini akan menghapus laporan yang belum dikirim.';

  @override
  String get crashReportingFailed =>
      'Pengaturan laporan tidak bisa disimpan. Periksa izin penyimpanan lokal.';

  @override
  String get factorPassword => 'Kata sandi masuk';

  @override
  String get factorOtp => 'Kode 6 digit dari autentikator';

  @override
  String get factorFailed => 'Verifikasi belum selesai. Coba lagi nanti.';

  @override
  String get factorPhoneTitle => 'Konfirmasi masuk di ponsel';

  @override
  String get factorPhoneDenied => 'Permintaan masuk ditolak.';

  @override
  String get factorPhoneExpired =>
      'Permintaan konfirmasi kedaluwarsa. Mulai proses masuk lagi.';

  @override
  String get factorPhoneDisable => 'Nonaktifkan konfirmasi ponsel';

  @override
  String get factorPhoneDisabled => 'Konfirmasi ponsel dinonaktifkan.';

  @override
  String get factorPhoneConfirm => 'Konfirmasi';

  @override
  String get factorPhoneSeconds => 'Sisa waktu';

  @override
  String get factorPhoneUseCode => 'Gunakan autentikator';

  @override
  String get hardwareKeyCancel => 'Batal';

  @override
  String get hardwareKeyLinuxHint =>
      'Hubungkan kunci keamanan yang mendukung FIDO2. Jika diminta, masukkan PIN dan sentuh kunci. Jika memakai verifikasi sidik jari bawaan, PIN boleh dikosongkan.';

  @override
  String get hardwareKeyLinuxPin => 'PIN kunci keamanan (opsional)';

  @override
  String get hardwareKeyLinuxFailed =>
      'Kunci keamanan tidak bisa digunakan. Pastikan libfido2 terinstal dan hanya satu kunci FIDO2 yang mendukung verifikasi pengguna terhubung, lalu coba lagi.';

  @override
  String get factorPhoneSend => 'Kirim ke ponsel untuk konfirmasi';

  @override
  String get factorPhoneInstructions =>
      'Buka Osmium di ponsel tertaut, periksa perangkat yang meminta masuk, masukkan angka berikut lalu konfirmasikan.';

  @override
  String get factorPhoneWaiting => 'Menunggu konfirmasi ponsel';

  @override
  String get factorEmailSend => 'Dapatkan kode melalui email';

  @override
  String get factorEmailCode => 'Kode verifikasi email';

  @override
  String get factorEmailSent => 'Masukkan kode 6 digit untuk email berikut';

  @override
  String get factorEmailRetry => 'Kirim ulang kode melalui email';

  @override
  String get factorEmailWrong =>
      'Kode email tidak valid atau sudah kedaluwarsa.';

  @override
  String get factorEmailExisting =>
      'Gunakan kode yang sudah diterima melalui email';

  @override
  String get factorPhoneSetupOnMobile =>
      'Tautkan ponsel melalui Akun dan keamanan di aplikasi ponsel.';

  @override
  String get factorPhoneManage => 'Kelola konfirmasi ponsel';

  @override
  String get feedbackTitle => 'Laporkan masalah';

  @override
  String get feedbackSuggest => 'Usulkan fitur';

  @override
  String get feedbackNew => 'Tulis masukan';

  @override
  String get feedbackMine => 'Masukan saya';

  @override
  String get feedbackUpdate => 'Tambahkan informasi ke postingan awal';

  @override
  String get feedbackUpload => 'Unggah dan lanjutkan';

  @override
  String get feedbackLatest => 'Unggah log terakhir';

  @override
  String get feedbackLocal =>
      'Log kendali jarak jauh lokal (maksimal 6, total 10 MB)';

  @override
  String get feedbackHint =>
      'Jika dilanjutkan, log lengkap sesi terpilih akan diunggah. Hanya Anda dan admin yang bisa melihatnya. IP publik akan disembunyikan, sedangkan IP lokal dan konten lainnya tetap disertakan. Tinjau log di halaman masukan sebelum melampirkannya ke postingan baru atau yang sudah ada.';

  @override
  String get feedbackSizeExceeded =>
      'Total log pilihan melebihi 10 MB. Kurangi jumlah log lalu coba lagi.';

  @override
  String get feedbackLegacy => 'Log lama, akun belum diverifikasi';

  @override
  String get feedbackHost => 'Perangkat yang dikendalikan';

  @override
  String get feedbackController => 'Perangkat pengendali';

  @override
  String get feedbackEmpty =>
      'Belum ada log kendali jarak jauh di perangkat ini. Anda bisa langsung menulis masukan.';

  @override
  String get feedbackManual =>
      'Anda bisa masuk ke akun Osmium di halaman masukan. Untuk melampirkan log lokal, masuk terlebih dahulu ke server resmi di aplikasi.';

  @override
  String get feedbackOpenFailed =>
      'Halaman masukan tidak bisa dibuka. Coba lagi atau masuk secara manual untuk mengirim masukan tanpa log.';

  @override
  String get feedbackWeb => 'Masuk secara manual';

  @override
  String get feedbackReadFailed =>
      'Log lokal tidak bisa dibaca. Anda tetap bisa langsung menulis masukan.';

  @override
  String get superScreen => 'Layar Super';

  @override
  String get superScreenStart => 'Aktifkan Layar Super';

  @override
  String get superScreenAdjust => 'Sesuaikan Layar Super';

  @override
  String get superScreenExit => 'Keluar dari Layar Super';

  @override
  String get superScreenHint =>
      'Hanya layar virtual yang digunakan. Layar fisik komputer jarak jauh akan menjadi hitam dan mungkin menyala sesaat saat pengaturan diubah. Tata letak awal dipulihkan saat Anda keluar atau koneksi terputus. Khusus perangkat dengan akun yang sama. Mendukung 30 hingga 240 Hz, maksimal 144 Hz untuk 4K.';

  @override
  String get superScreenLocal => 'Layar perangkat ini';

  @override
  String get superScreenPreset => 'Pilih prasetel atau sesuaikan di bawah';

  @override
  String get superScreenInvalid =>
      'Masukkan ukuran genap 320 hingga 3840 piksel, dengan sisi pendek maksimal 2160. Gunakan 30 hingga 240 Hz tanpa melebihi laju piksel 4K pada 144 Hz.';

  @override
  String get aBXYFaceSwapActive => 'Pertukaran tombol A/B dan X/Y diaktifkan';

  @override
  String get about => 'Tentang';

  @override
  String get absoluteMouseMode => 'Mode mouse absolut';

  @override
  String get accessCode => 'Masukkan kode kendali jarak jauh';

  @override
  String get accessCodeLabel => 'Kode kendali jarak jauh';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'Anda tidak memiliki izin untuk mengakses folder tersebut di komputer tujuan.';

  @override
  String get accessSecurity => 'Akses dan keamanan';

  @override
  String get accessibility => 'Aksesibilitas';

  @override
  String get accessibilityPermissionHint =>
      'Di Pengaturan Sistem → Aksesibilitas, izinkan Osmium mengendalikan keyboard dan mouse.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Folder yang bisa diakses: $folders dan subfoldernya.';
  }

  @override
  String get accessibleRootHint =>
      'Akses mencakup direktori akar dan disk eksternal yang terpasang, kecuali beberapa direktori virtual sistem.';

  @override
  String get account => 'Kelola akun';

  @override
  String accountActionPrompt(Object action) {
    return '$action akun?';
  }

  @override
  String get accountEmail => 'Email akun';

  @override
  String get accountLinkedElsewhere =>
      'Akun ini sudah tertaut ke akun Osmium lain.';

  @override
  String get accountLockedHint =>
      'Kunci keamanan akun ini aktif. Buka kunci akun terlebih dahulu.';

  @override
  String get accountRequiredForSession =>
      'Untuk memulai kendali jarak jauh, Anda harus masuk dengan akun berstatus normal. Perangkat yang dikendalikan tidak perlu masuk.';

  @override
  String get accountSecurity => 'Akun dan keamanan';

  @override
  String get accountSecurityLock => 'Kunci keamanan akun';

  @override
  String get accountServiceUnavailable =>
      'Tidak bisa terhubung ke layanan akun';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionContinue => 'Lanjutkan';

  @override
  String get actionDelete => 'Hapus';

  @override
  String get actionFailedTryAgain => 'Tindakan gagal. Coba lagi.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionRemove => 'Hapus';

  @override
  String get actionRetry => 'Coba lagi';

  @override
  String get actionSave => 'Simpan';

  @override
  String get active => ' (Aktif)';

  @override
  String get activeLabel => 'Status normal';

  @override
  String get activityMonitor => 'Monitor Aktivitas';

  @override
  String get add => 'Tambahkan';

  @override
  String get addAndManage => 'Tambahkan dan kelola';

  @override
  String get addApp => 'Tambahkan program';

  @override
  String get addDisplay => 'Tambahkan layar tambahan';

  @override
  String get addFolder => 'Tambahkan folder';

  @override
  String get addMapping => 'Tambahkan pemetaan port';

  @override
  String get addPermissionHint =>
      'Klik + di bawah daftar izin untuk menambahkan aplikasi. Mulai ulang Osmium agar izin perekaman layar berlaku.';

  @override
  String get addQuickLaunchApp => 'Tambahkan program ke peluncuran cepat';

  @override
  String get addRule => 'Tambahkan aturan';

  @override
  String get advancedOptions => 'Opsi lanjutan';

  @override
  String get afterEachSession => 'Perbarui setelah setiap sesi';

  @override
  String get allComputers => 'Semua komputer';

  @override
  String get allow => 'Izinkan';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Izinkan perubahan pengaturan perekaman saat dikendalikan';

  @override
  String get allowControllerFileTransfers =>
      'Izinkan pengendali mentransfer file';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Izinkan transfer file oleh perangkat di akun yang sama';

  @override
  String get allowKeyboardAndMouseControl =>
      'Izinkan kontrol keyboard dan mouse';

  @override
  String get allowScreenRecording => 'Izinkan perekaman layar';

  @override
  String get macPermissionHelp => 'Sudah diaktifkan tetapi belum berfungsi?';

  @override
  String get macPermissionRepairHint =>
      'Di Pengaturan Sistem → Privasi & Keamanan, pilih “Perekaman Layar & Audio Sistem” untuk merekam layar dan “Aksesibilitas” untuk mengendalikan keyboard dan mouse.\n\nIzin aktif mungkin berlaku untuk salinan lain. Jika aplikasi telah diubah atau ditandatangani ulang, instal aplikasi bertanda tangan asli di Aplikasi terlebih dahulu. Klik “-” untuk menghapus entri Osmium lama, lalu klik “+” untuk menambahkan aplikasi saat ini dan aktifkan izinnya. Tutup sepenuhnya semua salinan lalu buka kembali aplikasi yang baru diizinkan.';

  @override
  String get macPermissionInstallHint =>
      'Salin Osmium ke Aplikasi dan tutup salinan saat ini. Buka Osmium dari Aplikasi lalu berikan izin.';

  @override
  String get revealCurrentApp => 'Tampilkan aplikasi ini di Finder';

  @override
  String get allowLabel => 'Izinkan akses';

  @override
  String get allowMapping => 'Izinkan pemetaan';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Izinkan perangkat di akun yang sama mengakses folder ini';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Izinkan aplikasi dibuka saat masuk di Pengaturan Sistem.';

  @override
  String get allowPortMapping => 'Izinkan pemetaan port?';

  @override
  String get allowPrivacyScreen => 'Izinkan layar privasi';

  @override
  String get allowQuickLaunch => 'Izinkan peluncuran cepat program';

  @override
  String get allowRemoteAssist =>
      'Izinkan orang lain memberikan bantuan jarak jauh';

  @override
  String get allowRemoteInputControl =>
      'Izinkan kontrol jarak jauh dengan keyboard, mouse, dan gamepad';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Izinkan perangkat di akun yang sama menyalakan, mematikan, atau memulai ulang komputer ini dari jarak jauh';

  @override
  String get allowRemoteShellAssistance => 'Izinkan bantuan shell jarak jauh?';

  @override
  String get allowViewingOnly => 'Izinkan hanya lihat';

  @override
  String get alternateSignInHint =>
      'Anda tetap bisa menggunakan email, kode QR, atau kunci masuk.';

  @override
  String get appReadyForRemoteControl =>
      'Jendela program sudah di depan. Memulai kendali jarak jauh…';

  @override
  String get appUpgradeRequired =>
      'Versi klien ini sudah dinonaktifkan. Perbarui ke versi terbaru.';

  @override
  String get appearance => 'Tema';

  @override
  String get audio => 'Suara';

  @override
  String get audioInput => 'Audio dan input';

  @override
  String get audioOn => 'Suara aktif';

  @override
  String get audioPermissions => 'Suara dan izin';

  @override
  String get authenticatingFileChannel => 'Mengautentikasi saluran file';

  @override
  String get authorizationExpired => 'Otorisasi kedaluwarsa';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Waktu otorisasi masuk habis. Coba lagi.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Otorisasi belum selesai. Coba lagi.';

  @override
  String get authorizeRemoteAccess => 'Izinkan koneksi jarak jauh';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Izinkan koneksi jarak jauh (kurang 1 izin)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Izinkan koneksi jarak jauh (kurang 2 izin)';

  @override
  String get auto => 'Otomatis';

  @override
  String get autoAdjustBitrate =>
      'Gunakan bitrate yang disarankan secara otomatis';

  @override
  String get autoGeneratedOrCustomUsername =>
      'Buat nama otomatis atau ketik sendiri';

  @override
  String get autoLabel => 'Pilih otomatis';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 untuk otomatis atau masukkan $min–$max byte';
  }

  @override
  String get automationPermissionHint =>
      'Di izin Automasi pada Pengaturan Sistem, izinkan Osmium mengendalikan System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Mac ini tidak mendukung dekode perangkat keras AV1. Ubah format enkode di Pengaturan.';

  @override
  String get av1Unavailable => 'AV1 (tidak tersedia)';

  @override
  String get avatar => 'Foto profil';

  @override
  String get avatarChangeCooldown =>
      'Foto profil baru saja diubah. Coba lagi nanti.';

  @override
  String avatarRetry(Object remaining) {
    return 'Tunggu $remaining sebelum mengganti foto profil lagi.';
  }

  @override
  String get avatarReviewApproved => 'Foto profil disetujui dan diperbarui.';

  @override
  String get avatarReviewRejected =>
      'Foto profil tidak lolos peninjauan. Periksa pusat pesan.';

  @override
  String get avatarReviewRejectedBody =>
      'Foto profil yang Anda kirim tidak disetujui. Foto sebelumnya tetap digunakan. Pilih gambar statis yang jelas dan mematuhi pedoman komunitas, lalu unggah di pengaturan akun.';

  @override
  String get avatarReviewRejectedTitle => 'Foto profil tidak disetujui';

  @override
  String get avatarReviewUnavailable =>
      'Peninjauan foto profil sedang tidak tersedia. Unggah ulang nanti.';

  @override
  String get avatarSizeOrFormatError =>
      'Foto profil tidak valid atau melebihi batas ukuran.';

  @override
  String get avatarZoom => 'Zoom foto profil';

  @override
  String get back => 'Kembali';

  @override
  String get beingControlled => 'Perangkat lokal sedang dikendalikan';

  @override
  String get blacklistedByHost =>
      'Akun perangkat tujuan memblokir Anda. Kendali jarak jauh tidak bisa dimulai.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Kosongkan untuk memakai nilai default ($defaultValue)';
  }

  @override
  String get block => 'Blokir';

  @override
  String get blockController => 'Blokir pengendali…';

  @override
  String get blockTheCurrentController => 'Blokir pengendali saat ini?';

  @override
  String get blocklist => 'Daftar blokir';

  @override
  String get blocklistIsEmpty => 'Daftar blokir kosong';

  @override
  String get bossKey => 'Pintasan untuk menyembunyikan jendela';

  @override
  String get bossKeyCaptureHint => 'Tekan kombinasi tombol…';

  @override
  String get bossKeyConflict => 'Bertentangan dengan pintasan sesi bawaan';

  @override
  String get bossKeyInvalid =>
      'Gunakan tombol pengubah bersama A-Z, 0-9, atau F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'Pintasan tidak bisa didaftarkan. Pilih kombinasi lain.';

  @override
  String get bossKeyResetDefault => 'Pulihkan default';

  @override
  String get bossKeyShortcutTitle =>
      'Atur pintasan untuk menyembunyikan jendela';

  @override
  String get bounceDockIconOnConnection => 'Beri tahu di Dock saat terhubung';

  @override
  String get browserVerificationHint =>
      'Osmium akan melanjutkan proses masuk setelah Anda menyelesaikan verifikasi di browser.';

  @override
  String get buttonA => 'Tombol A';

  @override
  String get buttonB => 'Tombol B';

  @override
  String get buttonX => 'Tombol X';

  @override
  String get buttonY => 'Tombol Y';

  @override
  String get bypassLocalProxy => 'Lewati proxy lokal';

  @override
  String byteCount(Object count) {
    return '$count byte';
  }

  @override
  String get canTFindOsmiumInTheList => 'Osmium tidak ada dalam daftar?';

  @override
  String get canTStartTheMicrophone => 'Mikrofon tidak bisa diaktifkan.';

  @override
  String get cancel => 'Batalkan deteksi';

  @override
  String get cancelLabel => 'Batalkan koneksi';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'Folder ini tidak bisa diakses. Pilih folder lain.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'Perangkat ini tidak bisa terhubung ke dirinya sendiri.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'Saluran file terenkripsi tidak bisa dibuat.';

  @override
  String get cannotReadFolder => 'Folder ini tidak bisa dibaca.';

  @override
  String get captureEncoding => 'Perekaman dan enkode';

  @override
  String get captureGamepadInBackground =>
      'Tetap terima input gamepad saat jendela kehilangan fokus';

  @override
  String get captureLocalCursor => 'Rekam penunjuk mouse lokal';

  @override
  String get capturePolicy => 'Parameter perekaman';

  @override
  String get captureSecurity => 'Perekaman dan keamanan';

  @override
  String get captureSystemKeys => 'Tangkap pintasan sistem';

  @override
  String get change => 'Ubah';

  @override
  String get changeAvatar => 'Ganti foto profil';

  @override
  String get changeEmail => 'Ubah email';

  @override
  String get changeImage => 'Ganti gambar';

  @override
  String characterLimit(Object max) {
    return 'Maksimal $max karakter';
  }

  @override
  String get checkForUpdates => 'Periksa pembaruan';

  @override
  String get checkRemoteAccessAgain => 'Periksa ulang koneksi jarak jauh';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Periksa informasi masuk sebelum mengonfirmasi.';

  @override
  String get checking => 'Memeriksa…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Pilih perangkat untuk digunakan sebagai layar tambahan.';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'Gambar tidak bisa diimpor. Pilih JPG, PNG, atau BMP maksimal 64 MB.';

  @override
  String get chooseAppOrFolder =>
      'Pilih atau masukkan folder tujuan dan jalur program terlebih dahulu.';

  @override
  String get chooseFolder => 'Pilih folder';

  @override
  String get chooseImage => 'Pilih gambar';

  @override
  String get chooseSaveLocation => 'Pilih lokasi penyimpanan';

  @override
  String get clear => 'Hapus riwayat';

  @override
  String get clearBinding => 'Hapus penetapan tombol';

  @override
  String get clearRecentConnections => 'Hapus riwayat koneksi terbaru?';

  @override
  String get clientUpdateRequired => 'Klien perlu diperbarui';

  @override
  String get clipboard => 'Papan klip';

  @override
  String get clipboardFileDirection => 'Arah transfer file papan klip';

  @override
  String get clipboardLimitMib => 'Batas ukuran papan klip (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'File siap ditempel: $name';
  }

  @override
  String get clipboardSizeLimit => 'Batas ukuran papan klip';

  @override
  String get clipboardSync => 'Status sinkronisasi papan klip';

  @override
  String get clipboardSyncCanceled => 'Sinkronisasi papan klip dibatalkan';

  @override
  String get clipboardSyncDenied =>
      'Perangkat jarak jauh tidak mengizinkan sinkronisasi papan klip.';

  @override
  String get clipboardSyncDisabled => 'Papan klip nonaktif';

  @override
  String get clipboardSyncEnabled => 'Sinkronisasi papan klip aktif';

  @override
  String get clipboardSyncFailed => 'Sinkronisasi papan klip gagal';

  @override
  String get clipboardSyncHint =>
      'Teks, gambar, dan konten selain file tidak bisa ditempel jika melebihi batas.';

  @override
  String get clipboardSyncPaused => 'Sinkronisasi papan klip dijeda';

  @override
  String get clipboardSyncPending =>
      'Aktif di sini, menunggu konfirmasi perangkat lain';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '${prefix}Tampilkan status sinkronisasi papan klip';
  }

  @override
  String get clipboardSyncedFromHost =>
      'Papan klip disinkronkan dari perangkat jarak jauh';

  @override
  String get clipboardSyncedToHost =>
      'Papan klip disinkronkan ke perangkat jarak jauh';

  @override
  String get clipboardTooLargeToPaste =>
      'Isi papan klip terlalu besar untuk ditempel.';

  @override
  String get clipboardTransferFailed => 'Papan klip belum disinkronkan';

  @override
  String get closeAndDisconnect => 'Tutup dan putuskan';

  @override
  String get closeRemoteWindowPrompt =>
      'Menutup jendela akan memutuskan koneksi jarak jauh ini.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'Jendela transfer file tidak bisa dibuka. Tutup lalu coba lagi.';

  @override
  String get closeTheRemoteWindow => 'Tutup jendela kendali jarak jauh?';

  @override
  String get cloudRelayConnectionTimedOut => 'Waktu koneksi relai cloud habis';

  @override
  String get cloudRelayOnly => 'Hanya gunakan relai cloud';

  @override
  String get code => 'Kode verifikasi:';

  @override
  String get codeConfirmation => 'Kode dan konfirmasi di perangkat ini';

  @override
  String get commandKeyMapping => 'Pemetaan tombol Command';

  @override
  String get compact => 'Ringkas';

  @override
  String get completeYourAccountSecuritySetup =>
      'Lengkapi informasi keamanan akun';

  @override
  String get confirm => 'Konfirmasi dan tambahkan';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Minta konfirmasi sebelum menutup jendela kendali jarak jauh';

  @override
  String get confirmPassword => 'Konfirmasi kata sandi';

  @override
  String get confirmPasswordLabel => 'Konfirmasi kata sandi akun';

  @override
  String get confirmRecoveryEmail => 'Konfirmasi email pemulihan';

  @override
  String get confirmSignInOnYourPhone =>
      'Konfirmasikan proses masuk di ponsel.';

  @override
  String get confirmUpload => 'Konfirmasi dan unggah';

  @override
  String get confirmationTimedOut => 'Waktu konfirmasi habis.';

  @override
  String get connect => 'Hubungkan';

  @override
  String get connectADeviceToAddAMapping =>
      'Hubungkan ke perangkat untuk menambahkan aturan pemetaan port.';

  @override
  String get connectAsDisplay => 'Hubungkan sebagai layar tambahan';

  @override
  String get connectDevice => 'Mulai bantuan';

  @override
  String get connectToADeviceToEnableMappings =>
      'Hubungkan ke perangkat sebelum mengaktifkan pemetaan.';

  @override
  String get connected => 'Terhubung';

  @override
  String connectedCount(Object count) {
    return '$count layar terhubung';
  }

  @override
  String get connecting => ' - Menghubungkan…';

  @override
  String get connectingLabel => 'Menghubungkan…';

  @override
  String connectingTo(Object device) {
    return 'Menghubungkan - $device';
  }

  @override
  String get connectingToTheCloudRelay => 'Menghubungkan ke relai cloud';

  @override
  String connectionException(Object error) {
    return 'Masalah koneksi: $error';
  }

  @override
  String get connectionFailed => 'Koneksi gagal';

  @override
  String get connectionLost => 'Koneksi terputus';

  @override
  String get connectionPromptsOff => 'Pop-up konfirmasi akses dinonaktifkan';

  @override
  String get connectionPromptsOn => 'Pop-up konfirmasi akses diaktifkan';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Koneksi ditolak - $reason';
  }

  @override
  String get ipv6Direct => 'Koneksi langsung IPv6';

  @override
  String get ipv6DirectHint =>
      'Untuk koneksi langsung IPv6 yang baru, aktifkan opsi ini di kedua perangkat. Secara default, koneksi menggunakan P2P IPv4. Jaringan lokal selalu menggunakan IPv4.';

  @override
  String get conservativeNatPunch => 'Mode hole punching konservatif';

  @override
  String get constantFrameRateHint =>
      'Tetap kirim sesuai target laju frame meski gambar diam.';

  @override
  String get contactingTheHost => 'Menghubungi host tujuan';

  @override
  String get continueLabel => 'Berikutnya';

  @override
  String get controlling => 'Sedang mengendalikan';

  @override
  String get controlCenter => 'Pusat kontrol';

  @override
  String get controlPartnerDevice =>
      'Kendalikan perangkat lain dari jarak jauh';

  @override
  String get controlThisDevice => 'Kendalikan komputer ini dari jarak jauh';

  @override
  String get controller => 'Pilih pengontrol';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller sedang mengendalikan $host dari jarak jauh';
  }

  @override
  String get controllerBehavior => 'Perilaku gamepad';

  @override
  String get controllerHostOnly =>
      'Hanya pengendali → perangkat yang dikendalikan';

  @override
  String get copied => 'Disalin ✓';

  @override
  String get copyAndPasteBothWays => 'Salin dan tempel dua arah';

  @override
  String get copyClose => 'Salin dan tutup';

  @override
  String get copyDeviceId => 'Salin kode identifikasi';

  @override
  String get copySetupKey => 'Salin kunci penyiapan';

  @override
  String get copyShare => 'Salin dan bagikan';

  @override
  String get couldNotChangeThisMacosSetting =>
      'Pengaturan macOS ini tidak bisa diubah.';

  @override
  String get couldNotCheckForUpdates => 'Tidak bisa memeriksa pembaruan.';

  @override
  String get couldNotConnectToCloudRelay => 'Koneksi ke relai cloud gagal';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'Koneksi kendali jarak jauh tidak bisa dibuat.';

  @override
  String get couldNotGenerateQrCode => 'Kode QR tidak bisa dibuat.';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'Kunci verifikasi dua langkah tidak bisa diperoleh.';

  @override
  String get couldNotLoadHistory => 'Catatan tidak bisa diambil.';

  @override
  String get couldNotLoadTheNativeEngine =>
      'Komponen kendali jarak jauh gagal dimuat. Buka kembali Osmium lalu coba lagi.';

  @override
  String get couldNotOpenBrowser => 'Browser tidak bisa dibuka.';

  @override
  String get couldNotOpenFileTransfer =>
      'Jendela transfer file tidak bisa dibuka.';

  @override
  String get couldNotOpenSessionWindow =>
      'Jendela kendali jarak jauh tidak bisa dibuka.';

  @override
  String get couldNotOpenSystemSettings =>
      'Pengaturan sistem tidak bisa dibuka.';

  @override
  String get couldNotOpenTheFolderPicker =>
      'Jendela pemilihan folder tidak bisa dibuka.';

  @override
  String get couldNotOpenTheLink => 'Tautan tidak bisa dibuka.';

  @override
  String get couldNotReadAppVersion =>
      'Versi perangkat lunak tidak bisa dibaca.';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'Izin kendali jarak jauh belum bisa dibaca. Coba lagi.';

  @override
  String get couldNotReadImage => 'Gambar tidak bisa dibaca.';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'Gambar yang dipilih tidak bisa dibaca. Pilih gambar lain lalu coba lagi.';

  @override
  String get couldNotSignOutThisDevice => 'Gagal keluar di perangkat';

  @override
  String get couldNotStartLinking => 'Penautan tidak bisa dimulai.';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'Host gagal memulai streaming layar tambahan.';

  @override
  String get couldnTCreateTheLoginKey => 'Kunci masuk gagal dibuat';

  @override
  String get couldnTFindTheAccount => 'Pencarian akun gagal';

  @override
  String get couldnTGetTheLoginKey => 'Kunci masuk gagal diperoleh';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Gagal mengambil informasi penautan akun pihak ketiga';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Gagal mengambil daftar peluncuran cepat';

  @override
  String get couldnTLoadTheAccount => 'Gagal mengambil informasi akun';

  @override
  String get couldnTLoadTheDeviceList => 'Gagal mengambil daftar perangkat';

  @override
  String get couldnTRemoveTheLoginKey => 'Kunci masuk gagal dihapus';

  @override
  String get couldnTRemoveTheRecoveryEmail => 'Email pemulihan gagal dihapus';

  @override
  String get couldnTSend => 'Gagal mengirim';

  @override
  String get couldnTSendTheCode => 'Kode verifikasi gagal dikirim';

  @override
  String get couldnTSetThePassword => 'Kata sandi gagal diatur';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Penautan gagal dimulai. Coba lagi.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Proses masuk gagal dimulai. Coba lagi.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Gagal membatalkan tautan. Coba lagi.';

  @override
  String get couldnTUpdateTheEmail => 'Email gagal diperbarui';

  @override
  String get couldnTUpdateTheProfile => 'Profil gagal diperbarui';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Email pemulihan gagal diperbarui';

  @override
  String get create => 'Buat';

  @override
  String get createAccount => 'Buat akun baru';

  @override
  String get cropAvatar => 'Pangkas foto profil';

  @override
  String get cropAvatarReset => 'Atur ulang';

  @override
  String get cropAvatarRotate => 'Putar';

  @override
  String get currentEmail => 'Email saat ini';

  @override
  String get custom => 'Kustom';

  @override
  String get customFrameRate => 'Laju frame kustom';

  @override
  String get customResolution => 'Resolusi kustom';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Kustom - $width×$height';
  }

  @override
  String get dPadDown => 'D-pad ↓';

  @override
  String get dPadLeft => 'D-pad ←';

  @override
  String get dPadRight => 'D-pad →';

  @override
  String get dPadUp => 'D-pad ↑';

  @override
  String get dailySessionLimit =>
      'Jumlah sesi jarak jauh hari ini sudah mencapai ambang verifikasi keamanan. Selesaikan verifikasi manusia terlebih dahulu.';

  @override
  String get dark => 'Gelap';

  @override
  String defaultServerName(Object server) {
    return 'Server resmi default ($server)';
  }

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String deleteItemPrompt(Object name) {
    return 'Hapus “$name”?';
  }

  @override
  String get deny => 'Tolak';

  @override
  String get destinationExistsOrFolderChanged =>
      'File tujuan sudah ada atau folder berubah.';

  @override
  String get destinationFolderChanged => 'Folder tujuan berubah.';

  @override
  String get detailsMode => 'Terperinci';

  @override
  String get detectedNetworkAdapter => 'Adaptor jaringan fisik terdeteksi';

  @override
  String get device => 'Perangkat';

  @override
  String get deviceAnnotationsSaveFailed => 'Gagal menyimpan. Coba lagi nanti.';

  @override
  String get deviceConfirmationTimedOut =>
      'Waktu menunggu konfirmasi perangkat tujuan habis';

  @override
  String get deviceDisplayName => 'Nama tampilan perangkat ini';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Sidik jari perangkat: $fingerprint';
  }

  @override
  String get deviceId => 'ID perangkat ini';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Konflik ID perangkat. Coba lagi.';

  @override
  String get deviceNameUpdated => 'Nama perangkat diperbarui';

  @override
  String get deviceNote => 'Catatan perangkat';

  @override
  String get deviceOperationFailed =>
      'Tindakan belum selesai. Periksa jaringan dan status komputer tujuan lalu coba lagi.';

  @override
  String get deviceRemoved => 'Perangkat dihapus';

  @override
  String get deviceSignedOut => 'Perangkat sudah keluar dari akun';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'Status perangkat berubah. Muat ulang lalu coba lagi.';

  @override
  String get deviceTagBlue => 'Biru';

  @override
  String get deviceTagColor => 'Warna label';

  @override
  String get deviceTagGreen => 'Hijau';

  @override
  String get deviceTagNone => 'Warna default';

  @override
  String get deviceTagOrange => 'Oranye';

  @override
  String get deviceTagPurple => 'Ungu';

  @override
  String get deviceTagRed => 'Merah';

  @override
  String get deviceUnavailable => 'Perangkat sedang tidak tersedia';

  @override
  String get devices => 'Kelola perangkat';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Koneksi gagal ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Mencoba lagi koneksi langsung ($attempt dari $total)...';
  }

  @override
  String get directP2PConnectionFailed =>
      'Percobaan koneksi langsung atau P2P gagal';

  @override
  String get directVideoUdpPacketSize =>
      'Ukuran paket UDP video koneksi langsung';

  @override
  String get directoryListingExpired =>
      'Folder jarak jauh berubah atau daftar sudah usang. Muat ulang.';

  @override
  String get disablePrivacyScreen => 'Nonaktifkan layar privasi';

  @override
  String get disabled => 'Belum aktif';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get disconnectAndBlockHint =>
      'Sesi kendali jarak jauh ini akan berakhir dan akun tersebut tidak akan bisa mengendalikan perangkat di akun Anda.';

  @override
  String get disconnectDisplay => 'Putuskan layar tambahan';

  @override
  String get disconnectLabel => 'Putuskan koneksi jarak jauh';

  @override
  String get disconnectRemoteControl => 'Putuskan kendali jarak jauh';

  @override
  String get displayAlreadyConnected =>
      'Perangkat ini sudah terhubung sebagai layar tambahan.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '“$device” sudah terhubung sebagai layar tambahan.';
  }

  @override
  String get displayDeviceBusy =>
      'Perangkat tujuan sedang sibuk dan tidak bisa digunakan sebagai layar tambahan.';

  @override
  String get displayInvitationDeclined =>
      'Perangkat lain menolak koneksi sebagai layar tambahan.';

  @override
  String displayInviteAccepted(Object device) {
    return '“$device” menyetujui. Menyiapkan layar tambahan…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Undangan gagal dikirim: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Undangan layar tambahan dikirim ke “$device”. Konfirmasikan di perangkat tujuan…';
  }

  @override
  String get displayMenu => 'Monitor';

  @override
  String get displayName => 'Nama tampilan';

  @override
  String get displayNameChangeCooldown =>
      'Nama baru saja diubah. Coba lagi nanti.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Tunggu $remaining sebelum mengubah nama lagi.';
  }

  @override
  String get displaySettings => 'Pengaturan tampilan sistem';

  @override
  String get download => 'Unduh';

  @override
  String get downloadComplete => 'Unduhan selesai';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Unduhan belum selesai atau file tujuan sudah ada';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Seret untuk mengatur posisi. Gunakan roda mouse atau penggeser untuk mengatur zoom.';

  @override
  String get drives => 'Daftar drive';

  @override
  String get duplicateFilename => 'Nama file duplikat';

  @override
  String durationHours(Object hours) {
    return '$hours jam';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours jam $minutes menit';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes menit';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes menit $seconds detik';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds detik';
  }

  @override
  String get edit => 'Edit';

  @override
  String get editDeviceAnnotations => 'Catatan dan label warna';

  @override
  String get editMapping => 'Edit pemetaan port';

  @override
  String get editMappingText => 'Edit teks pemetaan';

  @override
  String get editText => 'Edit teks';

  @override
  String get email => 'Email';

  @override
  String get emailAddress => 'Email';

  @override
  String get emailAddressDoesNotMatch => 'Alamat email tidak cocok.';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Email hanya bisa diubah sekali dalam 24 jam. Coba lagi dalam $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Email hanya bisa diubah sekali dalam 24 jam. Coba lagi nanti.';

  @override
  String get emailNotLinked => 'Belum ada email tertaut';

  @override
  String get emailVerificationCode => 'Kode verifikasi email';

  @override
  String get emailCodeSpamHint =>
      'Jika Anda sudah meminta kode tetapi belum menerima email, periksa folder spam.';

  @override
  String get enable2Fa => 'Aktifkan 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Aktifkan penempelan file dari papan klip secara default';

  @override
  String get enableFixedSecurityCode => 'Aktifkan kode keamanan tetap';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Aktifkan pemetaan $mapping';
  }

  @override
  String get enableInput => 'Aktifkan input';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Aktifkan mikrofon (suara mungkin terdengar di perangkat jarak jauh)';

  @override
  String get enablePrivacyScreen => 'Aktifkan layar privasi';

  @override
  String get enableSharedClipboardByDefault =>
      'Bagikan papan klip secara default';

  @override
  String get enableTargetFileTransfer =>
      'Aktifkan transfer file mandiri di perangkat tujuan. Jika sudah aktif, pastikan perangkat dan server mendukung transfer file saat kendali jarak jauh nonaktif.';

  @override
  String get enableWindowsFileTransfer =>
      'Transfer file mandiri belum aktif. Aktifkan di “Pengaturan → Transfer file mandiri” pada perangkat Windows tujuan.';

  @override
  String get encoderMode => 'Mode enkode';

  @override
  String get encodingScaleHint =>
      'Hanya membatasi resolusi video yang dienkode. Jika melebihi batas, gambar diperkecil secara proporsional tanpa mengubah resolusi fisik monitor.';

  @override
  String get encodingSizeHint =>
      'Batasi resolusi video yang dienkode. Jika melebihi batas, gambar diperkecil secara proporsional tanpa mengubah resolusi monitor jarak jauh.';

  @override
  String get encryptedTransport => 'Transmisi terenkripsi';

  @override
  String get encryptionScopeHint =>
      'Jika server mewajibkan enkripsi, koneksi tetap dienkripsi meski opsi ini dinonaktifkan.';

  @override
  String get engineIsnTReady => 'Mesin belum siap';

  @override
  String get enter065535 => 'Masukkan nilai 0–65535';

  @override
  String get enter6DigitCode => 'Masukkan kode 6 digit.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Masukkan jalur folder atau aplikasi (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Masukkan nama, alamat tujuan yang valid, dan port antara 1 dan 65535.';

  @override
  String get enterAValidEmailAddress => 'Masukkan email yang valid.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Masukkan jalur absolut folder lokal.';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Masukkan ID 9 digit perangkat lain.';

  @override
  String get enterAtLeast8Characters =>
      'Masukkan kata sandi minimal 8 karakter';

  @override
  String get enterDeviceId => 'Masukkan ID perangkat';

  @override
  String get enterEmailAddress => 'Masukkan alamat email';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Masukkan $min–$max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Masukkan kunci masuk yang diawali osmk_';

  @override
  String get enterPassword => 'Masukkan kata sandi.';

  @override
  String enterRangeFromOne(Object max) {
    return 'Masukkan nilai 1–$max';
  }

  @override
  String get enterRecoveryEmail => 'Masukkan email pemulihan.';

  @override
  String get enterText => 'Masukkan teks';

  @override
  String get enterTextLabel => 'Masukkan teks…';

  @override
  String get enterThe6DigitEmailCode => 'Masukkan kode 6 digit dari email.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Masukkan kode yang ditampilkan autentikator.';

  @override
  String get enterYourLoginKey => 'Masukkan kunci masuk.';

  @override
  String get escReleasesTheMouse => 'Esc untuk melepas mouse';

  @override
  String get establishingADirectConnection => 'Membuat koneksi langsung';

  @override
  String get exitFullscreen => 'Keluar dari layar penuh';

  @override
  String get exitPrivacyModeShortcut =>
      'Tekan ⌃⌥⇧P di komputer ini untuk keluar dari layar privasi dan memutuskan koneksi.';

  @override
  String get extendThisScreen => 'Gunakan sebagai layar tambahan komputer ini';

  @override
  String get extendedDisplay => 'Layar tambahan';

  @override
  String get extendedDisplayChange => 'Ubah';

  @override
  String get extendedDisplaySameAccount =>
      'Layar tambahan nirkabel hanya tersedia untuk perangkat di akun yang sama.';

  @override
  String get externalQr => ' - Pindai dengan aplikasi lain';

  @override
  String get failedToInitializeTheTransport =>
      'Transmisi jaringan gagal dimulai';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'Layar jarak jauh tidak bisa ditampilkan. Hubungkan kembali.';

  @override
  String get failedToStartTheDecoder => 'Sesi dekode gagal dimulai';

  @override
  String get fileAccess => 'Akses file';

  @override
  String get fileAccessRevoked => 'Izin transfer file dicabut';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'File dengan nama yang sama sudah ada di komputer ini. Pilih folder lain.';

  @override
  String get fileChangedBeforeTransfer => 'File berubah sebelum ditransfer.';

  @override
  String get fileChannelConnected => 'Saluran file terhubung';

  @override
  String get fileChannelDisconnected => 'Saluran file terputus';

  @override
  String get fileDirectConnectionFailed =>
      'Koneksi langsung P2P gagal dibuat. Transfer file hanya mendukung P2P.';

  @override
  String get fileOperationTimedOut => 'Waktu operasi file habis';

  @override
  String get fileProviderSettingsHint =>
      'Aktifkan penyedia file Osmium di “Item Masuk & Ekstensi” untuk melihat progres transfer di Finder.';

  @override
  String get fileReadyToPaste => 'File siap ditempel';

  @override
  String get fileSaveConflict =>
      'File tidak bisa disimpan. Tujuan sudah ada atau disk tidak tersedia.';

  @override
  String get fileTooLarge => 'File terlalu besar';

  @override
  String get fileTransfer => 'Transfer file';

  @override
  String get fileTransferComplete => 'Transfer file selesai';

  @override
  String get fileTransferDisconnected => 'Koneksi transfer file terputus';

  @override
  String get fileTransferFailed => 'Transfer file gagal';

  @override
  String fileTransferTitle(Object device) {
    return 'Transfer file - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'Kode keamanan tetap harus berisi minimal 4 karakter.';

  @override
  String get fixedFrameRate => 'Kirim dengan laju frame tetap';

  @override
  String get fixedSecurityCode => 'Gunakan kode keamanan tetap';

  @override
  String get fixedSecurityCodeLabel => 'Kode keamanan tetap';

  @override
  String get folderPath => 'Jalur folder';

  @override
  String get folderUnavailable => 'Folder tidak tersedia';

  @override
  String get frameRateLimit => 'Batas laju frame';

  @override
  String get fullControl => 'Kontrol keyboard dan mouse aktif';

  @override
  String get fullscreen => 'Layar penuh';

  @override
  String get fullscreenLabel => 'Tampilan layar penuh';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] ditetapkan ke $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Penetapan [$button] dihapus';
  }

  @override
  String gamepadListening(Object button) {
    return 'Menunggu [$button] - Tekan tombol atau gerakkan stik pada gamepad fisik...';
  }

  @override
  String get gamepadMapper => 'Pemetaan gamepad';

  @override
  String get gamepadTestHint =>
      'Klik tombol atau stik pada gambar gamepad untuk menyesuaikan pemetaan.';

  @override
  String get general => 'Umum';

  @override
  String get generate => 'Buat secara acak';

  @override
  String get generatedMapping => 'Pratinjau pemetaan';

  @override
  String get grantAccess => 'Berikan izin';

  @override
  String get grantFileAccess => 'Izinkan akses file';

  @override
  String get grantMicrophoneAccess => 'Izinkan akses mikrofon.';

  @override
  String get granted => 'Diizinkan';

  @override
  String get guide => 'Guide - Beranda';

  @override
  String get hardwareEncoderUnavailable =>
      'Enkode perangkat keras tidak tersedia di perangkat jarak jauh. Gunakan enkode otomatis atau periksa driver kartu grafis.';

  @override
  String get hardwareEncoding => 'Enkode perangkat keras';

  @override
  String get hdrStreaming => 'Streaming HDR';

  @override
  String get hdrStreamingHint =>
      'Jika HDR aktif di perangkat jarak jauh, gunakan streaming PQ 10 bit dan pemetaan rona otomatis.';

  @override
  String get hideCode => 'Sembunyikan kode verifikasi';

  @override
  String get hidePerformanceStats => 'Sembunyikan statistik performa';

  @override
  String get holdStartForGamepadMouse =>
      'Tahan Start untuk menggunakan gamepad sebagai mouse';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'Perangkat jarak jauh tidak mendukung mode enkode $codec saat ini.';
  }

  @override
  String get hostControllerOnly =>
      'Hanya perangkat yang dikendalikan → pengendali';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Ukuran paket UDP video koneksi langsung perangkat jarak jauh';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Enkoder video $codec perangkat jarak jauh gagal dimulai';
  }

  @override
  String get hostEncoderStopped =>
      'Enkoder video jarak jauh berhenti merespons. Koneksi diakhiri. Hubungkan kembali.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'Perangkat jarak jauh tidak mendukung atau gagal memulai enkode perangkat keras $codec. Ganti format atau gunakan enkode otomatis.';
  }

  @override
  String get hostEncryptionMismatch =>
      'Pengaturan enkripsi berbeda. Aktifkan atau nonaktifkan enkripsi transmisi di kedua perangkat.';

  @override
  String get hostEndedTheSession => 'Perangkat jarak jauh memutuskan koneksi.';

  @override
  String get hostEngineUnavailable =>
      'Mesin penerima kendali jarak jauh tidak tersedia.';

  @override
  String get hostPermissionsExpired =>
      'Izin kendali jarak jauh tidak lagi valid. Klik “Izinkan koneksi jarak jauh”.';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Perekaman layar gagal dimulai di perangkat jarak jauh';

  @override
  String get hostTimedOut => 'Waktu respons host habis';

  @override
  String get hostTransferPermissionHint =>
      'Transfer file mandiri belum diaktifkan di perangkat tujuan. Periksa izin di pengaturan perangkat tersebut.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Enkoder video perangkat jarak jauh gagal dimulai';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'Tidak bisa diaktifkan karena driver audio virtual perangkat jarak jauh belum siap.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Kendali jarak jauh atas Mac ini memerlukan macOS 12.3 atau lebih baru.';

  @override
  String get imagesMustBe20MbOrSmaller =>
      'Ukuran gambar tidak boleh melebihi 20 MB.';

  @override
  String get inProgress => 'Berlangsung';

  @override
  String get inReview => 'Sedang ditinjau';

  @override
  String get inUse => 'Sedang dikendalikan';

  @override
  String get incoming => 'Dikendalikan';

  @override
  String get incomingConnectionAlerts => 'Pemberitahuan koneksi kendali masuk';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'Perangkat “$device” - $deviceId meminta $action.\nIP asal: $ip\n\nIzinkan koneksi?';
  }

  @override
  String get incomingRemoteControlRequest => 'Permintaan kendali jarak jauh';

  @override
  String get incompatibleRemoteVersions =>
      'Versi Osmium di kedua perangkat tidak kompatibel. Perbarui Osmium di keduanya lalu coba lagi.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Kode sekali pakai salah. Coba lagi.';

  @override
  String get incorrectAccessCode =>
      'Kode kendali jarak jauh salah. Pihak lain menolak akses.';

  @override
  String get incorrectCode => 'Kode verifikasi salah';

  @override
  String get incorrectEmailOrPassword => 'Email atau kata sandi salah.';

  @override
  String get inputControlNotAllowed =>
      'Perangkat tujuan belum mengizinkan kontrol keyboard dan mouse.';

  @override
  String get interfaceLanguage => 'Bahasa antarmuka';

  @override
  String get invalidAccessCode => 'Kode akses tidak valid';

  @override
  String get invalidAuthorizationSession => 'Sesi otorisasi tidak valid';

  @override
  String get invalidDeviceId =>
      'Kode identifikasi perangkat tujuan tidak valid';

  @override
  String get invalidOrRevokedLoginKey =>
      'Kunci masuk tidak valid atau sudah dihapus.';

  @override
  String get invalidQrSession => 'Sesi pemindaian tidak valid';

  @override
  String get invalidResumeRequest =>
      'Permintaan melanjutkan transfer tidak valid';

  @override
  String get invalidServerAddress =>
      'Masukkan alamat server yang valid atau kosongkan untuk memakai server resmi default.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Sesi tidak valid atau Anda tidak memiliki izin untuk mengendalikan perangkat ini.';

  @override
  String get invalidSignInQrCode =>
      'Kode QR masuk tidak ditemukan atau tidak lagi valid.';

  @override
  String invertedAxis(Object axis) {
    return '$axis (terbalik)';
  }

  @override
  String get inviting => 'Mengirim undangan…';

  @override
  String itemCount(Object count) {
    return '$count item';
  }

  @override
  String get keyGenerationFailed => 'Pembuatan kunci gagal';

  @override
  String get keyNegotiationFailed => 'Negosiasi kunci gagal';

  @override
  String get keyboardAndMouse => 'Kontrol keyboard dan mouse';

  @override
  String get keyboardMousePermissionHint =>
      'Izinkan kontrol keyboard dan mouse di dialog sistem.';

  @override
  String get lanAddress => 'Alamat IPv4 lokal komputer';

  @override
  String get lanAllow => 'Kode cocok, izinkan penyandingan';

  @override
  String get lanAllowControl =>
      'Izinkan perangkat di jaringan lokal mengendalikan komputer ini';

  @override
  String get lanAuthorized => 'Perangkat pengendali yang diizinkan';

  @override
  String get lanBusy => 'Perangkat sibuk. Coba lagi nanti.';

  @override
  String get lanPairingRateLimited =>
      'Terlalu banyak permintaan penyandingan. Coba lagi nanti.';

  @override
  String get lanInvalidPairingCode =>
      'Kode QR penyandingan tidak lagi valid. Pindai ulang kode yang muncul di komputer.';

  @override
  String get lanConnected => 'Terhubung ke jaringan lokal';

  @override
  String get lanConnecting => 'Membuat koneksi langsung melalui jaringan lokal';

  @override
  String get lanControlHint =>
      'Jika diaktifkan, perangkat di sekitar bisa meminta penyandingan. Koneksi hanya diizinkan setelah Anda memeriksa kode dan menyetujui permintaan.';

  @override
  String get lanDenied => 'Penyandingan atau koneksi dibatalkan.';

  @override
  String get lanDirectHint => 'Tidak ditemukan. Coba koneksi langsung.';

  @override
  String get lanDisconnected => 'Koneksi jaringan lokal terputus';

  @override
  String get lanEnableHostFirst =>
      'Aktifkan kendali jarak jauh di komputer ini dan berikan izin sistem terlebih dahulu.';

  @override
  String get lanForgetHint =>
      'Anda perlu menyandingkan ulang saat terhubung lagi.';

  @override
  String get lanFull =>
      'Daftar penyandingan penuh. Hapus perangkat yang tidak lagi digunakan.';

  @override
  String get lanHostOnly => 'Hanya izinkan kendali atas komputer ini';

  @override
  String get lanShowPairingQr => 'Sandingkan dengan memindai kode QR di ponsel';

  @override
  String get lanHidePairingQr => 'Sembunyikan kode QR';

  @override
  String get lanPairingQrHint =>
      'Buka pemindai Osmium di ponsel pada jaringan lokal yang sama. Memindai kode langsung mengizinkan penyandingan. Tunjukkan hanya kepada perangkat tepercaya. Kode diperbarui setiap menit dan tidak berlaku setelah dipakai sekali atau disembunyikan.';

  @override
  String get lanPairingQrNoNetwork =>
      'Alamat IPv4 lokal yang bisa digunakan tidak ditemukan. Hubungkan ke jaringan lokal.';

  @override
  String get lanIdentityMismatch =>
      'Sertifikat perangkat tidak cocok. Periksa identitas perangkat lain.';

  @override
  String get lanIncoming => 'Permintaan penyandingan jaringan lokal';

  @override
  String get lanIncomingHint =>
      'Setelah disandingkan, perangkat ini bisa mengakses komputer melalui jaringan lokal. Izinkan hanya jika perangkat pengendali menampilkan kode yang sama.';

  @override
  String get lanInvalidAddress =>
      'Gunakan alamat IPv4 di jaringan lokal yang sama dan port antara 1024 dan 65535.';

  @override
  String get lanMedia =>
      'Streaming terenkripsi melalui jaringan lokal gagal dibuat.';

  @override
  String get lanNearbyAndPaired => 'Komputer di sekitar dan yang tersanding';

  @override
  String get lanNoPeers =>
      'Komputer tidak ditemukan. Aktifkan kendali jaringan lokal di komputer lain atau masukkan alamat lokalnya secara manual.';

  @override
  String get lanNotPaired => 'Belum disandingkan';

  @override
  String get lanPair => 'Sandingkan';

  @override
  String get lanPairClosed =>
      'Izinkan penyandingan perangkat baru di komputer jarak jauh versi lama atau perbarui klien.';

  @override
  String get lanPort => 'Port';

  @override
  String get lanProbe => 'Deteksi';

  @override
  String get lanReject => 'Batalkan penyandingan';

  @override
  String get lanRevoke => 'Cabut izin';

  @override
  String get lanRevoked =>
      'Perangkat tidak diizinkan. Hapus penyandingan lama lalu sandingkan ulang.';

  @override
  String get lanSaved => 'Tersanding';

  @override
  String get lanScanning => 'Mendeteksi';

  @override
  String get lanSearch => 'Deteksi ulang';

  @override
  String get lanSearchFailed =>
      'Pencarian gagal. Periksa izin jaringan lokal dan koneksi jaringan.';

  @override
  String get lanStorage =>
      'Informasi penyandingan tidak bisa dibaca atau disimpan. Periksa penyimpanan kunci sistem.';

  @override
  String get lanSuccess => 'Penyandingan berhasil';

  @override
  String get lanTimeout => 'Waktu permintaan jaringan lokal habis.';

  @override
  String get lanUnavailable =>
      'Koneksi gagal. Periksa izin jaringan lokal dan pengaturan jaringan lokal perangkat lain.';

  @override
  String get lanVerify => 'Menunggu konfirmasi penyandingan di komputer';

  @override
  String get lanVerifyHint =>
      'Periksa kode di komputer jarak jauh lalu izinkan penyandingan. Batalkan jika kode tidak cocok.';

  @override
  String get lanVerifying => 'Memverifikasi perangkat jaringan lokal';

  @override
  String get lanWaiting =>
      'Menunggu perangkat tersanding kembali ke jaringan lokal…';

  @override
  String get languageName => 'Bahasa Indonesia';

  @override
  String get languageSystem => 'Ikuti sistem';

  @override
  String largeFolderLimit(Object count) {
    return 'Folder besar. Maksimal $count item ditampilkan.';
  }

  @override
  String get lastActiveTime => 'Aktivitas terakhir';

  @override
  String get lastLoginIp => 'IP saat terakhir masuk';

  @override
  String get launchAtStartup => 'Jalankan otomatis saat komputer menyala';

  @override
  String get launchAtStartupDescription =>
      'Jalankan Osmium otomatis saat masuk ke sistem.';

  @override
  String get launchExitedEarly => 'Program berhenti sebelum jendela terbuka.';

  @override
  String get launchLocally => 'Jalankan di komputer ini';

  @override
  String get launchRemoteControl => 'Jalankan dan kendalikan dari jarak jauh';

  @override
  String get launchTargetNotFound =>
      'Tidak ditemukan file yang bisa dijalankan di folder tujuan.';

  @override
  String get launchVerifying =>
      'Memeriksa status online perangkat tujuan, izin, dan folder program…';

  @override
  String get launchWaitingForWindow =>
      'Verifikasi berhasil. Menjalankan program dan menunggu jendela tampil di depan…';

  @override
  String get launchWindowTimeout =>
      'Waktu tunggu untuk menampilkan jendela di depan habis. Periksa status komputer tujuan.';

  @override
  String launchingApp(Object app) {
    return 'Menjalankan $app';
  }

  @override
  String get layoutExchangeMore => 'Halaman berikutnya';

  @override
  String get layoutExchangePrevious => 'Halaman sebelumnya';

  @override
  String get layoutIconRejectedBody =>
      'Ikon tata letak kontrol yang Anda kirim tidak disetujui. Perubahan tidak dipublikasikan. Di riwayat publikasi, ganti dengan ikon yang mematuhi pedoman komunitas dan kirim ulang.';

  @override
  String get layoutIconRejectedTitle =>
      'Ikon tata letak kontrol tidak disetujui';

  @override
  String get layoutShareMessageTitle => 'Tata letak kontrol baru diterima';

  @override
  String get layoutShareSender => 'Dibagikan oleh';

  @override
  String get leftBumperLb => 'LB - Tombol bahu kiri';

  @override
  String get leftStickClickL3 => 'L3 - Tekan stik kiri';

  @override
  String get leftStickXAxis => 'Stik kiri - Sumbu X';

  @override
  String get leftStickYAxis => 'Stik kiri - Sumbu Y';

  @override
  String get leftTriggerLt => 'LT - Pelatuk kiri';

  @override
  String get light => 'Terang';

  @override
  String get limitFrameRateAndBitrate => 'Batasi laju frame dan bitrate';

  @override
  String get link => 'Tautkan';

  @override
  String get linkEmail => 'Tautkan email';

  @override
  String get linkEmailAndPasswordHint =>
      'Tautkan email dan atur kata sandi masuk sebelum melanjutkan.';

  @override
  String get linked => 'Tertaut';

  @override
  String get linkedAccountsLoadFailed =>
      'Status penautan akun pihak ketiga belum bisa diperoleh. Coba lagi nanti.';

  @override
  String get linkingIncomplete => 'Penautan belum selesai';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'Resolusi asli melebihi batas dekode Linux. Streaming diminta pada $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Desktop ini tidak mendukung kendali jarak jauh. Gunakan X11 atau desktop Wayland yang mendukung portal kendali jarak jauh.';

  @override
  String loadMoreCount(Object count) {
    return 'Muat lainnya ($count item ditampilkan)';
  }

  @override
  String get loadingApps => 'Memuat daftar program…';

  @override
  String get loadingLinkedAccounts =>
      'Memeriksa status penautan akun pihak ketiga…';

  @override
  String get local => 'Lokal';

  @override
  String localDeviceLabel(Object device) {
    return '$device (lokal)';
  }

  @override
  String get localListenerClosed => 'Pemantauan lokal dihentikan.';

  @override
  String get localListenerFailed => 'Pemantauan lokal gagal.';

  @override
  String get localNetworkDevices => 'Perangkat jaringan lokal';

  @override
  String get localPort => 'Port lokal';

  @override
  String get localPortListenFailed =>
      'Port lokal tidak bisa dipantau. Periksa apakah port sedang digunakan.';

  @override
  String get lock => 'Kunci';

  @override
  String get lockAccount => 'Kunci akun';

  @override
  String get lockAppWindowWhileControlled =>
      'Kunci jendela aplikasi saat dikendalikan';

  @override
  String get lockLabel => 'Kunci layar';

  @override
  String get lockMouse => 'Kunci mouse';

  @override
  String get lockOnDisconnectHint =>
      'Kunci layar lokal setelah streaming kendali jarak jauh berakhir. Osmium memerlukan izin aksesibilitas.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Kunci layar otomatis setelah streaming berakhir';

  @override
  String get locked => 'Terkunci';

  @override
  String get loggedInDevices => 'Perangkat yang sudah masuk';

  @override
  String get loginHistoryPastYear => 'Riwayat masuk setahun terakhir';

  @override
  String get loginKey => 'Kunci masuk';

  @override
  String get loginPassword => 'Kata sandi masuk';

  @override
  String get loginPasswordAlreadySet =>
      'Kata sandi masuk untuk akun ini sudah diatur.';

  @override
  String get manageBlacklist => 'Kelola daftar blokir';

  @override
  String get manageKeys => 'Kelola kunci';

  @override
  String get manualOnly => 'Hanya secara manual';

  @override
  String get mappingPairHint =>
      'Pisahkan pasangan “output:input” dengan koma. Output tidak boleh berulang.';

  @override
  String get maximumCaptureFrameRate => 'Laju frame perekaman maksimum';

  @override
  String get maximumCaptureResolution => 'Resolusi perekaman maksimum';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Batas 10 kunci masuk sudah tercapai.';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Batas 100 program untuk peluncuran cepat sudah tercapai.';

  @override
  String get maximumVideoBitrate => 'Bitrate video maksimum';

  @override
  String get menuStart => 'Menu - Menu';

  @override
  String get messageCenter => 'Pusat pesan';

  @override
  String get messageCenterDelete => 'Hapus pesan';

  @override
  String get messageCenterDeleteBody =>
      'Pesan ini akan dihapus dari pusat pesan cloud dan semua perangkat yang sudah masuk. Pesan tidak bisa dipulihkan.';

  @override
  String get messageCenterDeleteFailed =>
      'Pesan gagal dihapus. Muat ulang lalu coba lagi.';

  @override
  String get messageCenterDeleteSignIn => 'Masuk sebelum menghapus pesan.';

  @override
  String get messageCenterDeleteTitle => 'Hapus pesan ini secara permanen?';

  @override
  String get messageCenterEmpty => 'Belum ada pesan.';

  @override
  String get messageCenterLoadFailed => 'Pesan gagal dimuat. Coba lagi.';

  @override
  String get messageCenterMarkAllRead => 'Tandai semua sudah dibaca';

  @override
  String get messageCenterMore => 'Muat lainnya';

  @override
  String get messageNoEmail => 'Belum ada email tertaut';

  @override
  String get microphone => 'Mikrofon';

  @override
  String get microphonePassthrough => 'Penerusan mikrofon';

  @override
  String get min4Characters => 'Minimal 4 karakter';

  @override
  String get missingLoginCredentials => 'Kredensial masuk tidak tersedia';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Kredensial masuk tidak tersedia. Coba lagi.';

  @override
  String get more => 'Lainnya';

  @override
  String get mouseInput => 'Mouse dan kontrol';

  @override
  String get multiControllerSupport => 'Izinkan beberapa gamepad';

  @override
  String get muteHostFailed =>
      'Gagal mengubah status bisu perangkat jarak jauh. Coba lagi.';

  @override
  String get muteHostSpeakers => 'Bisukan speaker perangkat jarak jauh';

  @override
  String get muteHostSpeakersOnConnection =>
      'Bisukan speaker perangkat jarak jauh saat terhubung';

  @override
  String get muteWhenUnfocused => 'Bisukan saat kehilangan fokus';

  @override
  String get muted => 'Suara nonaktif';

  @override
  String get mutedLabel => 'Bisukan';

  @override
  String get myDevice => 'Perangkat ini';

  @override
  String get myDevices => 'Perangkat saya';

  @override
  String get name => 'Nama';

  @override
  String get navigationBack => 'Sebelumnya';

  @override
  String get network => 'Jaringan';

  @override
  String get networkOsd => 'Panel pemantauan jaringan';

  @override
  String get networkOsdLarge => 'Besar';

  @override
  String get networkOsdMedium => 'Sedang';

  @override
  String get networkOsdSize => 'Ukuran panel jaringan';

  @override
  String get networkOsdSmall => 'Kecil';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Pensinyalan $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Relai $protocol';
  }

  @override
  String get networkOsdTitle => 'Jaringan';

  @override
  String osdLossPercent(Object percent) {
    return 'Paket hilang $percent%';
  }

  @override
  String get osdPositionLocked => 'Kunci posisi panel';

  @override
  String get osdPositionReset => 'Atur ulang posisi panel';

  @override
  String get performanceOverlay => 'Panel performa mengambang';

  @override
  String get networkAdapterWakeEnvironment =>
      'Adaptor jaringan dan kondisi pengaktifan';

  @override
  String networkException(Object error) {
    return 'Koneksi jaringan gagal: $error';
  }

  @override
  String get networkInterrupted => 'Koneksi jaringan terputus';

  @override
  String get networkReconnecting => 'Jaringan terputus. Menghubungkan kembali…';

  @override
  String get newLoginKey => 'Kunci masuk baru';

  @override
  String get newPassword => 'Kata sandi baru';

  @override
  String get newPasswordLabel => 'Atur kata sandi baru';

  @override
  String newVersionAvailable(Object version) {
    return 'Versi baru tersedia: $version';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'Tidak ada akun yang terhubung dengan email ini.';

  @override
  String get noAppsAddedYet => 'Belum ada program yang ditambahkan.';

  @override
  String get noControllerDetected => 'Tidak ada gamepad terhubung';

  @override
  String get noDisplaysAvailable =>
      'Belum ada perangkat yang bisa digunakan sebagai layar tambahan.';

  @override
  String get noDownloadLinkAvailable =>
      'Tidak ada tautan unduhan yang tersedia.';

  @override
  String get noFoldersAvailable => 'Tidak ada folder yang tersedia.';

  @override
  String get noLoginKeys => 'Belum ada kunci masuk.';

  @override
  String get noLoginRecordsInThePastYear =>
      'Tidak ada riwayat masuk dalam setahun terakhir.';

  @override
  String get noRecentConnections => 'Belum ada riwayat koneksi.';

  @override
  String get noRecoveryEmailSet => 'Email pemulihan belum diatur.';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'Tidak ada riwayat kendali jarak jauh dalam setahun terakhir.';

  @override
  String get noVideoReceived =>
      'Gambar streaming belum diterima. Periksa jaringan atau ganti enkode video lalu coba lagi.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'Belum bisa terhubung ke server. Coba lagi nanti.';

  @override
  String get notGranted => 'Belum diizinkan';

  @override
  String get notLinked => 'Belum tertaut';

  @override
  String get notSet => 'Belum diatur';

  @override
  String get notSignedIn => 'Anda belum masuk';

  @override
  String get notSignedInLabel => 'Belum masuk';

  @override
  String noteCharacterLimit(Object max) {
    return 'Catatan maksimal $max karakter';
  }

  @override
  String get off => 'Tutup';

  @override
  String get offLabel => 'Nonaktif';

  @override
  String get offline => 'Offline';

  @override
  String get onStartupAndAfterSessions =>
      'Perbarui setiap kali aplikasi dibuka dan sesi berakhir';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'Perangkat tujuan belum mengizinkan transfer file mandiri. Di Mac tujuan, pilih folder di “Perekaman dan keamanan → Akses file”, lalu aktifkan transfer file mandiri.';

  @override
  String get online => 'Online';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Hanya file biasa yang bisa diunggah.';

  @override
  String get open => 'Buka';

  @override
  String get openLabel => 'Masuk';

  @override
  String get openRemoteAssist => 'Buka bantuan jarak jauh';

  @override
  String get openSystemSettings => 'Buka Pengaturan Sistem';

  @override
  String get openVerificationPage => 'Buka halaman verifikasi';

  @override
  String get operatingSystem => 'Sistem operasi';

  @override
  String get operationFailed => 'Tindakan gagal';

  @override
  String get option0ForAuto => '0: otomatis';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Waktu verifikasi dua langkah habis. Masuk lagi.';

  @override
  String get option6DigitCode => 'Kode sekali pakai';

  @override
  String get option6DigitVerificationCode => 'Kode 6 digit';

  @override
  String get orContinueWith => 'Cara masuk lainnya';

  @override
  String get outgoing => 'Pengendali';

  @override
  String get p2PDirect => 'Koneksi langsung P2P';

  @override
  String get parentFolder => 'Folder induk';

  @override
  String get partialFileExpired => 'File sementara sudah kedaluwarsa.';

  @override
  String get partnerDeviceId => 'ID perangkat lain';

  @override
  String get password => 'Kata sandi akun';

  @override
  String get passwordLabel => 'Verifikasi kata sandi';

  @override
  String get passwordMatchesAccount =>
      'Kata sandi tidak boleh sama dengan nama pengguna atau email.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'Panjang kata sandi harus 8 hingga 128 karakter.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Kata sandi hanya bisa diatur ulang sekali dalam 24 jam. Coba lagi dalam $remaining.';
  }

  @override
  String get passwordResetFailed => 'Gagal mengatur ulang kata sandi';

  @override
  String get passwordResetLimit =>
      'Kata sandi hanya bisa diatur ulang sekali dalam 24 jam. Coba lagi nanti.';

  @override
  String get passwordResetSuccess =>
      'Kata sandi diatur ulang. Masuk dengan kata sandi baru.';

  @override
  String get passwordsDoNotMatch => 'Kata sandi tidak cocok.';

  @override
  String get passwordsDoNotMatchLabel => 'Kata sandi tidak cocok.';

  @override
  String get pasteFilesInFinder => 'Tempel file di Finder';

  @override
  String get peerResponseTimeout =>
      'Waktu menunggu konfirmasi perangkat jarak jauh habis';

  @override
  String get permanentlyDeleteAccount => 'Hapus akun secara permanen?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Aktif';

  @override
  String get pickExecutable =>
      'Folder ini berisi beberapa program. Pilih program yang ingin dijalankan.';

  @override
  String get playHostAudio => 'Putar audio perangkat jarak jauh';

  @override
  String get playMicrophoneAudioOnHost =>
      'Putar suara mikrofon di perangkat jarak jauh';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Masukkan alamat email yang valid.';

  @override
  String get pleaseEnterAValidUsername => 'Masukkan nama pengguna yang valid.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Masukkan kode sekali pakai 6 digit.';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'Tautkan email terlebih dahulu';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'Perangkat “$device” meminta izin mengakses $target melalui komputer ini.';
  }

  @override
  String get portEnabled => 'Aktif';

  @override
  String get portMapping => 'Pemetaan port';

  @override
  String get portMappingRequirements =>
      'Pemetaan memerlukan sesi jarak jauh terenkripsi yang mengizinkan kontrol.';

  @override
  String get portMappingUnavailable =>
      'Perangkat jarak jauh belum bisa mengaktifkan pemetaan ini.';

  @override
  String get portMappingUnsupported =>
      'Perangkat lain tidak mendukung pemetaan port atau saluran transmisi tidak tersedia.';

  @override
  String get portPending => 'Menunggu konfirmasi';

  @override
  String get portRuleAlreadyExists =>
      'Sudah ada aturan yang menggunakan port lokal ini di perangkat ini.';

  @override
  String get powerCommandRateLimit =>
      'Perintah daya terlalu sering dikirim. Tunggu beberapa detik lalu coba lagi.';

  @override
  String get powerRestart => 'Mulai ulang dari jarak jauh';

  @override
  String get powerTargetOffline =>
      'Komputer tujuan sedang offline sehingga tidak bisa dimatikan atau dimulai ulang.';

  @override
  String get preferredDisplay => 'Monitor pilihan';

  @override
  String get preparingFileTransfer => 'Menyiapkan transfer file…';

  @override
  String get preparingRemoteConnection => 'Menyiapkan koneksi jarak jauh…';

  @override
  String get preventSleepWhileStreaming => 'Cegah mode tidur selama streaming';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'Asli $width×$height pada $refreshRate Hz';
  }

  @override
  String get primary => ' (Utama)';

  @override
  String get primaryDisplay => 'Monitor utama';

  @override
  String get privacyScreen => 'Layar privasi';

  @override
  String get privacyScreenWallpaper => 'Wallpaper layar privasi';

  @override
  String get probingForADirectConnection => 'Memeriksa koneksi langsung';

  @override
  String get profileSecurity => 'Profil dan keamanan';

  @override
  String get profileUpdated => 'Profil diperbarui';

  @override
  String get qr => ' - Pindai kode QR';

  @override
  String get qrCodeExpired => 'Kode QR tidak lagi valid.';

  @override
  String get qrCodeExpiredLabel =>
      'Kode QR sudah kedaluwarsa. Muat ulang di komputer lalu pindai ulang.';

  @override
  String get qrCodeSignIn => 'Masuk dengan kode QR';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Verifikasi tanda tangan kode QR gagal';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Gagal masuk dengan kode QR. Muat ulang kode.';

  @override
  String get qrSignInHint =>
      'Pastikan Osmium terbuka di ponsel atau tablet dengan akun yang sama dan perangkat tersebut online.';

  @override
  String get qrSignInLocked =>
      'Akun terkunci. Proses masuk dengan kode QR tidak bisa diizinkan.';

  @override
  String get quality => 'Kualitas gambar';

  @override
  String get quickLaunch => 'Mulai cepat';

  @override
  String get quickLaunchFailed =>
      'Gagal menjalankan. Periksa jaringan dan status komputer tujuan lalu coba lagi.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'Peluncuran cepat belum diaktifkan di komputer tujuan.';

  @override
  String get quickLaunchNoDevices =>
      'Tidak ada komputer online di akun yang sama dengan peluncuran cepat aktif. Aktifkan “Izinkan peluncuran cepat program” di atas atau di pengaturan komputer lain.';

  @override
  String get quickLaunchSignIn =>
      'Masuk dengan akun yang sama sebelum menggunakan peluncuran cepat.';

  @override
  String get reEnterPassword => 'Masukkan kembali kata sandi';

  @override
  String get received => 'Diterima';

  @override
  String receivedFilesCount(Object count) {
    return '$count file diterima';
  }

  @override
  String get receiverFailedToSaveFile =>
      'Perangkat penerima gagal menyimpan file.';

  @override
  String get recentConnections => 'Koneksi terbaru';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Disarankan $mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Terlalu banyak percobaan. Tunggu $seconds detik lalu coba lagi.';
  }

  @override
  String get reconnectDevice => 'Hubungkan kembali perangkat';

  @override
  String get recoveryEmail => 'Email pemulihan';

  @override
  String get recoveryEmailChangeLimit =>
      'Email pemulihan hanya bisa diubah sekali dalam 24 jam.';

  @override
  String get recoveryEmailCode => 'Kode email pemulihan';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'Email pemulihan harus berbeda dari email utama.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Tunggu $remaining sebelum mengubah email pemulihan.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'Jika router sering terputus atau tersendat, aktifkan opsi ini untuk mengurangi pemeriksaan P2P serentak.';

  @override
  String get refresh => 'Muat ulang';

  @override
  String get refreshCode => 'Perbarui kode verifikasi';

  @override
  String get refreshDevicesAfterFailure =>
      'Tindakan gagal. Muat ulang daftar perangkat lalu coba lagi.';

  @override
  String get refreshFolder => 'Muat ulang folder';

  @override
  String get refreshLabel => 'Muat ulang kode QR';

  @override
  String get refreshRemoteFolderHint =>
      'Folder jarak jauh berubah atau daftar tidak valid. Muat ulang.';

  @override
  String get refreshingSignInState => 'Memperbarui status masuk';

  @override
  String get registerSignIn => 'Selesaikan pendaftaran dan masuk';

  @override
  String get relay => 'Relai';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Relai penuh. Posisi antrean $position dari $total.';
  }

  @override
  String get releaseMouse => 'Lepas mouse';

  @override
  String get rememberRemoteAccessPermission => 'Ingat izin kendali jarak jauh';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Kendali jarak jauh belum tersedia. Periksa lagi.';

  @override
  String get remoteAssist => 'Bantuan jarak jauh';

  @override
  String get remoteClipboardUnchanged =>
      'Belum dikirim ke papan klip jarak jauh';

  @override
  String remoteCommandSent(Object command) {
    return 'Perintah “$command” dikirim';
  }

  @override
  String get remoteControl => 'Kendali jarak jauh';

  @override
  String get remoteControlBlacklist => 'Daftar blokir kendali jarak jauh';

  @override
  String get remoteControlDisabled =>
      'Komputer tujuan tidak mengizinkan kendali jarak jauh.';

  @override
  String get remoteDevice => 'Perangkat jarak jauh';

  @override
  String get remoteDirectoryMissing =>
      'Folder tidak ada di komputer tujuan. Periksa jalurnya.';

  @override
  String get remoteFileLimitReached =>
      'Batas tampilan daftar file jarak jauh tercapai.';

  @override
  String get remoteHistoryPastYear =>
      'Riwayat kendali jarak jauh setahun terakhir';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Izinkan koneksi jarak jauh (kurang $count izin - $permissions)';
  }

  @override
  String get remotePower => 'Kontrol daya jarak jauh';

  @override
  String get remotePowerActionFailed => 'Kontrol daya jarak jauh gagal';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'Daya perangkat ini tidak bisa dikontrol dari jarak jauh.';

  @override
  String get remotePowerDisabled =>
      'Fitur daya jarak jauh belum aktif di komputer tujuan.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Kontrol daya jarak jauh gagal ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Akun terkunci. Kontrol daya jarak jauh tidak tersedia.';

  @override
  String get remotePowerSameAccount =>
      'Kontrol daya jarak jauh hanya tersedia untuk komputer di akun yang sama.';

  @override
  String get remotePowerSignIn =>
      'Masuk dengan akun yang sama sebelum menggunakan kontrol daya jarak jauh.';

  @override
  String get remotePowerUnsupported =>
      'Perangkat tujuan belum mendukung kontrol daya jarak jauh atau alamat MAC adaptor jaringan belum diperoleh.';

  @override
  String get remoteUpdate => 'Pembaruan jarak jauh';

  @override
  String get remoteUpdateBusy =>
      'Perangkat tujuan sedang digunakan. Coba lagi saat perangkat tidak digunakan.';

  @override
  String get remoteUpdateCurrent =>
      'Perangkat tujuan sudah menggunakan versi terbaru.';

  @override
  String get remoteUpdateFailed =>
      'Pembaruan jarak jauh tidak bisa dimulai. Coba lagi nanti.';

  @override
  String remoteUpdatePrompt(Object device) {
    return 'Izinkan $device memeriksa dan menginstal versi terbaru yang tersedia? Perangkat akan offline sementara selama pembaruan.';
  }

  @override
  String get remoteUpdateStarted =>
      'Perangkat tujuan mulai memperbarui aplikasi.';

  @override
  String get remoteUpdateUnavailable =>
      'Perangkat tujuan sedang offline atau belum mendukung pembaruan jarak jauh.';

  @override
  String get remoteUpdateUnconfirmed =>
      'Belum ada konfirmasi dari perangkat tujuan. Periksa statusnya nanti.';

  @override
  String get remoteUser => 'Pengguna kendali jarak jauh';

  @override
  String get remoteWakeNotes => 'Cara menyalakan komputer dari jarak jauh';

  @override
  String get removalFailed => 'Gagal menghapus';

  @override
  String get remove2Fa => 'Nonaktifkan 2FA';

  @override
  String get removeDevice => 'Hapus perangkat';

  @override
  String get removeFromBlocklist => 'Hapus dari daftar blokir?';

  @override
  String removeItemPrompt(Object name) {
    return 'Hapus “$name”?';
  }

  @override
  String get removeQuickLaunchApp => 'Hapus item peluncuran cepat';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return 'Hapus $app? File program di komputer tujuan tidak akan dihapus.';
  }

  @override
  String get removeRecoveryEmail => 'Hapus email pemulihan?';

  @override
  String get rename => 'Ganti nama';

  @override
  String get renameDevice => 'Ganti nama perangkat';

  @override
  String get renameFailed => 'Gagal mengganti nama';

  @override
  String requestFailure(Object reason) {
    return 'Permintaan gagal ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Meminta relai cloud';

  @override
  String get resend => 'Minta lagi';

  @override
  String get resetPassword => 'Pulihkan dan atur ulang kata sandi';

  @override
  String get resetPasswordLabel => 'Konfirmasi pengaturan ulang kata sandi';

  @override
  String get resetToBlack => 'Pulihkan layar hitam';

  @override
  String get resetToStandardControllerLayout =>
      'Tata letak default gamepad standar dipulihkan';

  @override
  String get resolution => 'Resolusi';

  @override
  String get resolutionLimitHint =>
      'Batas dekode Linux terlampaui. Kurangi jumlah piksel menjadi maksimal 16.777.216.';

  @override
  String get restart => 'Mulai ulang';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Perintah mulai ulang dikirim ke “$device”. Komputer akan dimulai ulang dalam sekitar $seconds detik.';
  }

  @override
  String get restore => 'Pulihkan';

  @override
  String get restoreAccessibilityHint =>
      'Kunci otomatis belum tersedia. Pulihkan izin aksesibilitas Osmium.';

  @override
  String get restoreDefaults => 'Pulihkan tata letak default';

  @override
  String get restoreHostSpeakers =>
      'Aktifkan kembali speaker perangkat jarak jauh';

  @override
  String get restoreTheDefaultLayout => 'Pulihkan tata letak default?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Pulihkan koneksi terakhir yang terputus - $target';
  }

  @override
  String get resumeEnterCode => 'Masukkan kembali kode kendali jarak jauh.';

  @override
  String get resumeTransferFailed =>
      'Transfer sebelumnya tidak bisa dilanjutkan.';

  @override
  String get reuseHostPermissions =>
      'Utamakan izin yang ada saat mengaktifkan kembali kendali jarak jauh';

  @override
  String get reverseControlPrompt =>
      'Tidak bisa terhubung ke perangkat yang sedang mengendalikan perangkat ini. Putuskan sesi tersebut terlebih dahulu.';

  @override
  String get reverseScrollDirection => 'Balik arah gulir mouse';

  @override
  String get revoke => 'Urungkan';

  @override
  String get revokeLoginKey => 'Cabut kunci masuk?';

  @override
  String get rightBumperRb => 'RB - Tombol bahu kanan';

  @override
  String get rightStickClickR3 => 'R3 - Tekan stik kanan';

  @override
  String get rightStickXAxis => 'Stik kanan - Sumbu X';

  @override
  String get rightStickYAxis => 'Stik kanan - Sumbu Y';

  @override
  String get rightTriggerRt => 'RT - Pelatuk kanan';

  @override
  String get sameAccount => 'Akun yang sama';

  @override
  String get sameAccountControlOnly =>
      'Hanya perangkat yang masuk dengan akun yang sama yang bisa mengendalikan komputer tujuan.';

  @override
  String get saveLoginKey => 'Simpan kunci masuk';

  @override
  String get scanWithOsmiumMobileApp =>
      'Pindai kode QR dengan Osmium di ponsel.';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Kode dipindai. Selesaikan verifikasi keamanan di ponsel.';

  @override
  String get screenCaptureTimedOut => 'Waktu perekaman layar habis.';

  @override
  String get screenLockFailed =>
      'Layar gagal dikunci otomatis. Periksa izin aksesibilitas Osmium.';

  @override
  String get screenLocked => 'Layar terkunci';

  @override
  String get screenRecording => 'Perekaman layar';

  @override
  String get screenRecordingPermissionHint =>
      'Izinkan Osmium merekam layar di Pengaturan Sistem.';

  @override
  String get screenRecordingSettingsHint =>
      'Salinan Osmium ini belum diizinkan merekam layar. Jika “Perekaman Layar & Audio Sistem” sudah aktif, tutup sepenuhnya lalu buka kembali Osmium atau lihat bantuan izin.';

  @override
  String get screenSharing => 'Berbagi layar';

  @override
  String get screenSharingCancelled =>
      'Izin berbagi dibatalkan. Klik “Izinkan koneksi jarak jauh” untuk meminta lagi.';

  @override
  String get screenSharingFailed =>
      'Layar tidak bisa dibagikan. Periksa koneksi monitor serta izin perekaman layar dan aksesibilitas.';

  @override
  String get screenSharingStopped =>
      'Berbagi layar dihentikan. Periksa izin atau aktifkan kembali “Izinkan kendali jarak jauh”.';

  @override
  String screenSharingWith(Object controller) {
    return 'Berbagi layar - $controller';
  }

  @override
  String get secureAccountHint =>
      'Tautkan email dan atur kata sandi masuk di “Saya” untuk menggunakan kontrol daya jarak jauh.';

  @override
  String get securityCheckCancelled => 'Verifikasi manusia dibatalkan';

  @override
  String get securityVerification => 'Verifikasi keamanan';

  @override
  String get selectPc => 'Pilih komputer';

  @override
  String get sendClipboard => 'Kirim isi papan klip';

  @override
  String get sendCodeAndContinue => 'Minta kode dan lanjutkan';

  @override
  String get sendFile => 'Kirim file';

  @override
  String get sendInvite => 'Kirim undangan';

  @override
  String get sent => 'Dikirim';

  @override
  String get sentToRemoteClipboard => 'Dikirim ke papan klip jarak jauh';

  @override
  String get serverUnreachableTitle => 'Tidak bisa terhubung ke server';

  @override
  String get serviceTemporarilyUnavailable =>
      'Layanan sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get sessionAccount => 'Masuk dan akun';

  @override
  String get sessionActionsPaused =>
      'Komputer ini sedang dikendalikan. Tindakan jarak jauh dijeda.';

  @override
  String sessionConnected(Object device) {
    return 'Terhubung - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'Pengaturan enkripsi berbeda. Aktifkan atau nonaktifkan transmisi terenkripsi di host dan pengendali.';

  @override
  String get sessionEnded => 'Sesi berakhir';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'Sesi tidak lagi valid. Masuk lagi.';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'Verifikasi sudah kedaluwarsa. Coba lagi.';

  @override
  String get sessionLoadFailed =>
      'Jendela kendali jarak jauh gagal memperoleh informasi koneksi. Tutup lalu hubungkan kembali.';

  @override
  String get sessionNoLongerActive =>
      'Kendali jarak jauh telah berakhir atau pengendali berubah. Periksa sesi saat ini.';

  @override
  String get sessionResponseTimeout =>
      'Hasil belum diterima. Periksa status sesi saat ini.';

  @override
  String get sessionStartUnavailable =>
      'Perangkat ini belum bisa memulai kendali jarak jauh.';

  @override
  String get sessionWindowAlreadyOpen =>
      'Jendela kendali jarak jauh perangkat ini sudah terbuka.';

  @override
  String get setEmail => 'Atur email';

  @override
  String get setPassword => 'Atur kata sandi';

  @override
  String get setRecoveryEmail => 'Atur email pemulihan';

  @override
  String get setUpTwoStepVerification => 'Atur verifikasi dua langkah';

  @override
  String get settings => 'Pengaturan';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID perangkat Osmium: $deviceId | Kode kendali jarak jauh: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Perangkat di akun yang sama bisa menelusuri, mengunggah, dan mengunduh file sesuai izin sistem. Jika diaktifkan manual, transfer file tetap tersedia meski kendali jarak jauh dinonaktifkan. Menonaktifkan opsi ini memutus koneksi file mandiri yang ada dan mencegah koneksi baru.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'Seseorang membagikan tata letak kontrol “$layout” kepada Anda.';
  }

  @override
  String get sharingThisPc => 'Perangkat ini sedang dikendalikan';

  @override
  String get showCode => 'Tampilkan kode verifikasi';

  @override
  String get showMenuBarIcon => 'Tampilkan ikon di bilah menu';

  @override
  String get showNotificationOnConnection =>
      'Tampilkan notifikasi sistem saat terhubung';

  @override
  String get showPerformanceHudByDefault =>
      'Tampilkan panel performa mengambang secara default';

  @override
  String get showPerformanceStats => 'Tampilkan statistik performa';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Tampilkan perangkat dengan akun yang sama di bilah sisi';

  @override
  String showSidebarItem(Object item) {
    return '$item Tampilkan di bilah sisi';
  }

  @override
  String get showThisDeviceInSidebar => 'Tampilkan perangkat ini di bilah sisi';

  @override
  String get shutDown => 'Matikan';

  @override
  String get shutDownLabel => 'Matikan dari jarak jauh';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Perintah matikan dikirim ke “$device”. Komputer akan mati dalam sekitar $seconds detik.';
  }

  @override
  String get sidebar => 'Tampilkan di bilah sisi';

  @override
  String get signIn => 'Buka halaman masuk';

  @override
  String get signInCancelled => 'Proses masuk dengan kode QR dibatalkan.';

  @override
  String get signInFailed => 'Gagal masuk';

  @override
  String get signInLabel => 'Masuk dengan akun yang ada';

  @override
  String get signInMethodAlreadyLinked =>
      'Akun ini sudah tertaut ke platform tersebut.';

  @override
  String get signInMethodUnavailable =>
      'Metode masuk ini belum tersedia. Coba lagi nanti atau masuk dengan email.';

  @override
  String get signInNow => 'Masuk sekarang';

  @override
  String get signInRequired => 'Masuk ke akun terlebih dahulu.';

  @override
  String get signInToInitiateRemoteControl =>
      'Masuk sebelum memulai kendali jarak jauh.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Masuk dengan akun yang sama sebelum mengaktifkan transfer file.';

  @override
  String get signInToTheSameAccountToUse =>
      'Masuk dengan akun yang sama untuk menggunakan layar tambahan nirkabel.';

  @override
  String get signInToUseWirelessDisplays =>
      'Masuk sebelum menggunakan layar tambahan nirkabel.';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'Masuk ke akun Osmium terlebih dahulu.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Otorisasi masuk belum selesai. Coba lagi.';

  @override
  String get signInWithLoginKey => 'Masuk dengan kunci masuk';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'Dalam 30 hari, gunakan akun yang sama untuk membuka Saya - Workshop kontrol - Kotak masuk di ponsel atau Templat kontrol - Kelola templat - Kotak masuk di Windows. Periksa tombol lalu pilih Konfirmasi penerimaan.';

  @override
  String get signOut => 'Keluar';

  @override
  String get signOutLabel => 'Keluar di perangkat';

  @override
  String get signOutOfThisAccount => 'Keluar dari akun ini?';

  @override
  String signOutPrompt(Object account) {
    return 'Keluar dari “$account”?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Koneksi ke server terputus. Coba lagi.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'Belum bisa terhubung ke server. Coba lagi nanti.';

  @override
  String get signalingServer => 'Server pensinyalan';

  @override
  String get signalingServerDisconnected => 'Tidak terhubung ke server';

  @override
  String get signalingUnavailable =>
      'Tidak bisa terhubung ke server. Periksa jaringan lalu coba lagi.';

  @override
  String get signalingUnavailableTryAgain =>
      'Tidak bisa terhubung ke server. Coba lagi.';

  @override
  String get signedInAccountDevices =>
      'Perangkat yang masuk dengan akun yang sama';

  @override
  String get signingIn => 'Sedang masuk…';

  @override
  String get softwareEncoding => 'Enkode perangkat lunak';

  @override
  String get softwareUpdate => 'Pembaruan perangkat lunak';

  @override
  String get sourceFileChanged => 'File sumber berubah';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'File sumber berubah. Muat ulang lalu coba lagi.';

  @override
  String get standaloneFileTransfer => 'Transfer file mandiri';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'Transfer file mandiri hanya mendukung perangkat di akun yang sama.';

  @override
  String get standardMode => 'Standar';

  @override
  String startFolder(Object path) {
    return 'Folder awal: $path';
  }

  @override
  String get startRemoteAssist => 'Mulai bantuan jarak jauh';

  @override
  String get startRemoteControl => 'Mulai kendali jarak jauh';

  @override
  String get startViewing => 'Mulai melihat';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Memulai dekode perangkat keras berlatensi rendah';

  @override
  String get startingVideoDecoder => 'Memulai dekode video';

  @override
  String stepProgress(Object current, Object total) {
    return 'Langkah $current dari $total';
  }

  @override
  String get streamAuthenticationFailed => 'Autentikasi streaming gagal';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Paket hilang $lossPercent% - Dekode $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Kirim suara sistem';

  @override
  String get streamWindowMode => 'Mode jendela streaming';

  @override
  String get stunPort => 'Port STUN';

  @override
  String get swapABAndXYFaceButtons => 'Tukar tombol A/B dan X/Y pada gamepad';

  @override
  String get smartMouseMode => 'Mouse cerdas';

  @override
  String get swapMouseButtons => 'Tukar tombol mouse kiri dan kanan';

  @override
  String switchingDisplay(Object display) {
    return 'Beralih ke monitor $display';
  }

  @override
  String get syncThisClipboard => 'Izinkan sinkronisasi papan klip lokal';

  @override
  String get syncingClipboard => 'Menyinkronkan papan klip';

  @override
  String get systemScreenPickerHint =>
      'Pilih layar yang ingin dibagikan di dialog sistem.';

  @override
  String get systemService => 'Layanan sistem untuk akses tanpa pengawasan';

  @override
  String get systemServiceActionFailed => 'Layanan sistem gagal diperbarui';

  @override
  String get systemServiceActive => 'Terinstal';

  @override
  String get systemServiceCredentialHint =>
      'Masuk ke akun atau aktifkan kode keamanan tetap agar bisa terhubung sebelum masuk ke sistem.';

  @override
  String get systemServiceDescription =>
      'Setelah komputer menyala atau Anda keluar, Osmium berjalan di latar belakang agar Anda bisa terhubung ke layar masuk macOS dari jarak jauh. Jika FileVault aktif, buka kunci disk terlebih dahulu.';

  @override
  String get systemServiceInactive => 'Belum terinstal';

  @override
  String get systemServiceInstall => 'Instal';

  @override
  String get systemServiceInstalledToast => 'Layanan sistem terinstal';

  @override
  String get systemServiceMoveToApplications =>
      'Pindahkan Osmium ke folder Aplikasi terlebih dahulu.';

  @override
  String get systemServiceNeedsRepair => 'Perlu diperbaiki';

  @override
  String get systemServiceNeedsRepairHint =>
      'Jalur layanan berbeda dengan aplikasi saat ini. Perbaiki layanan.';

  @override
  String get systemServiceReinstall => 'Instal ulang';

  @override
  String get systemServiceRepair => 'Perbaiki';

  @override
  String get systemServiceUninstall => 'Uninstal';

  @override
  String get systemServiceUninstallMessage =>
      'Jika layanan dihapus, Anda tidak bisa terhubung ke Mac ini dari jarak jauh sebelum masuk ke macOS.';

  @override
  String get systemServiceUninstallTitle => 'Uninstal layanan sistem?';

  @override
  String get systemServiceUninstalledToast => 'Layanan sistem dihapus';

  @override
  String get systemSettings => 'Pengaturan Sistem';

  @override
  String get targetAddress => 'Alamat tujuan';

  @override
  String get targetAlreadyControlled =>
      'Perangkat tujuan sedang dikendalikan dari jarak jauh oleh perangkat lain.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'Perangkat tujuan bukan milik akun saat ini. Tindakan tidak bisa dilakukan.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'Komputer tujuan sedang offline. Program tidak bisa diverifikasi atau dijalankan.';

  @override
  String get targetConnectionTimeout =>
      'Waktu koneksi habis. Pastikan perangkat tujuan online.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'Kendali jarak jauh dinonaktifkan di perangkat tujuan.';

  @override
  String get targetOffline => 'Perangkat tujuan sudah offline.';

  @override
  String get targetPort => 'Port tujuan';

  @override
  String get targetSessionBusy =>
      'Ada sesi jarak jauh lain yang berlangsung di komputer tujuan. Coba lagi nanti.';

  @override
  String get taskManager => 'Pengelola Tugas';

  @override
  String get temporaryCode => 'Koneksi langsung dengan kode sementara';

  @override
  String get temporaryCodeRefreshPolicy => 'Pembaruan kode sementara';

  @override
  String terminalAccessPrompt(Object device) {
    return 'Perangkat $device meminta izin membuka terminal di komputer ini. Jika diizinkan, pihak lain bisa menjalankan perintah dengan hak pengguna lokal.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Akun terkunci. Buka kunci terlebih dahulu.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'Kode sudah kedaluwarsa. Minta kode baru.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'Perangkat tujuan tidak menerima saluran file.';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'Perangkat tujuan sedang memproses file lain.';

  @override
  String get theHostDeclinedTheConnection => 'Host tujuan menolak koneksi.';

  @override
  String get theHostRefusedTheTransfer => 'Host menolak penerimaan.';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Waktu respons server email habis. Coba lagi nanti.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'Pihak lain menolak koneksi ini.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'Status kode QR berubah. Pindai ulang.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'Perangkat jarak jauh menolak pemetaan ini.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'Perangkat tujuan tidak mengizinkan tindakan ini.';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'Perangkat tujuan sedang offline.';

  @override
  String get themeColorReset => 'Pulihkan default';

  @override
  String get thirdPartySignInAccounts => 'Akun pihak ketiga tertaut';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Metode masuk pihak ketiga belum bisa diperoleh.';

  @override
  String get thisActionCannotBeUndone => 'Tindakan ini tidak bisa diurungkan.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'Program ada di komputer ini. Komputer tidak bisa mengendalikan dirinya sendiri dari jarak jauh. Gunakan ikon ini di ponsel atau komputer lain dengan akun yang sama untuk menjalankan program dari jarak jauh, atau buka langsung di sini.';

  @override
  String get thisDevice => 'Perangkat ini';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'Perangkat tujuan tidak bisa memproses jalur file ini.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Lokal';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'Perangkat tujuan tidak mendukung layar tambahan nirkabel.';

  @override
  String get thisDeviceHasNoMappings =>
      'Belum ada pemetaan port untuk perangkat ini.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (lokal)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Alamat email ini sudah terdaftar.';

  @override
  String get thisEmailIsAlreadyInUse => 'Alamat email ini sudah digunakan.';

  @override
  String get thisPcRemotePower => 'Kontrol daya jarak jauh komputer ini';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Pendaftaran belum dibuka di server ini.';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'Layanan pengiriman kode email belum diatur di server.';

  @override
  String get thisSignInRequestWasCancelled => 'Permintaan masuk dibatalkan';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Sisa waktu $seconds detik';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'Batas pendaftaran pengguna hari ini sudah tercapai.';

  @override
  String get toggleConfirmationPrompt =>
      'Aktifkan atau nonaktifkan pop-up konfirmasi akses';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Terlalu banyak percobaan. Coba lagi nanti.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Terlalu sering memasukkan email yang salah. Coba lagi nanti.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Terlalu banyak kesalahan saat memasukkan kode. Minta kode baru.';

  @override
  String get tooManyItemsInFolder => 'Folder berisi terlalu banyak item.';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Terlalu banyak permintaan. Coba lagi nanti.';

  @override
  String get tools => 'Alat';

  @override
  String get transferFailed => 'Transfer gagal';

  @override
  String get transferTimedOut => 'Waktu transfer habis';

  @override
  String get transferringClipboardFiles => 'Mentransfer file papan klip';

  @override
  String get turnOffEndToEndEncryption => 'Nonaktifkan enkripsi menyeluruh?';

  @override
  String get turnOffMicrophone => 'Nonaktifkan mikrofon';

  @override
  String get turnOffTwoStepVerification =>
      'Nonaktifkan verifikasi dua langkah?';

  @override
  String get twoFactorAuthentication2Fa => 'Verifikasi dua langkah (2FA)';

  @override
  String get unableToOpenTheDownloadLink => 'Tautan unduhan tidak bisa dibuka.';

  @override
  String get unexpectedVerificationDomain =>
      'Permintaan ditolak karena domain alamat verifikasi tidak valid.';

  @override
  String get unknown => 'Tidak diketahui';

  @override
  String get unknownLocation => 'Lokasi tidak diketahui';

  @override
  String get unlink => 'Batalkan tautan';

  @override
  String unlinkAccountPrompt(Object provider) {
    return 'Batalkan tautan $provider?';
  }

  @override
  String get unlock => 'Buka kunci';

  @override
  String get unlockAccount => 'Buka kunci akun';

  @override
  String get unlockUltraBitrate => 'Izinkan bitrate sangat tinggi';

  @override
  String get unmute => 'Aktifkan suara';

  @override
  String get unsafeDestinationVolume =>
      'Disk tujuan tidak mendukung penyimpanan file yang aman. Pilih disk lain.';

  @override
  String get unsafeFileDestination =>
      'Disk lokal tidak mendukung penyimpanan file yang aman. Pilih disk lain.';

  @override
  String get unsupportedEncoderConfig =>
      'Perangkat jarak jauh tidak mendukung konfigurasi enkode saat ini.';

  @override
  String get unsupportedSignInMethod => 'Metode masuk tidak didukung';

  @override
  String get up => 'Naik satu tingkat';

  @override
  String get upToDate => 'Anda sudah menggunakan versi terbaru';

  @override
  String get update => 'Perbarui';

  @override
  String get upload => 'Unggah';

  @override
  String get uploadComplete => 'Unggahan selesai';

  @override
  String get uploadIncomplete => 'Unggahan belum selesai';

  @override
  String get useAsExtendedDisplay => 'Gunakan sebagai layar tambahan';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Masukkan resolusi yang valid dengan dimensi genap, misalnya 1920×1080.';

  @override
  String get username => 'Nama pengguna';

  @override
  String get verification => 'Verifikasi email';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Masukkan kode 6 digit untuk $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Email berisi kode gagal dikirim. Coba lagi nanti.';

  @override
  String get mailRejected =>
      'Server penerima menolak email. Periksa alamat email atau pilih metode verifikasi lain.';

  @override
  String get errorCodeReference => 'Tabel kode kesalahan';

  @override
  String get errorCodeReferenceOpen => 'Lihat tabel';

  @override
  String get errorCodeReferenceUnavailable =>
      'Tabel kode kesalahan lokal tidak bisa dibaca.';

  @override
  String get verificationExpired => 'Verifikasi tidak lagi valid.';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'Verifikasi tidak lagi valid. Coba lagi.';

  @override
  String get verificationFailed => 'Verifikasi gagal';

  @override
  String get verificationLabel => 'Metode verifikasi:';

  @override
  String get verificationRateLimit =>
      'Kode terlalu sering dikirim. Coba lagi nanti.';

  @override
  String get verifySignIn => 'Verifikasi dan masuk';

  @override
  String get verifyingTheSecurityKey => 'Memverifikasi kunci keamanan';

  @override
  String get version => 'Versi perangkat lunak';

  @override
  String get video => 'Gambar';

  @override
  String get videoBitrate => 'Bitrate video';

  @override
  String get videoChangesHint =>
      'Kualitas gambar, laju frame, dan enkode bisa diubah untuk koneksi berikutnya. Putuskan koneksi sebelum mengubah izin akses dan pengaturan keamanan.';

  @override
  String get videoCodec => 'Format enkode video';

  @override
  String get viewBack => 'View - Tampilan';

  @override
  String get viewOnly => 'Hanya lihat';

  @override
  String get viewOnlyLabel => 'Hanya lihat';

  @override
  String get viewOnlyMode => 'Mode tampilan';

  @override
  String get viewOnlyReconnectForInput =>
      'Hanya lihat (hubungkan kembali untuk meminta kontrol)';

  @override
  String get viewRequest => 'Permintaan melihat layar diterima';

  @override
  String get viewThisScreen => 'Lihat layar komputer ini';

  @override
  String get virtualAudioAttachFailed =>
      'Perangkat audio virtual gagal dipasang di perangkat jarak jauh. Coba lagi.';

  @override
  String get virtualDisplayCreationFailed =>
      'Host gagal membuat layar tambahan virtual. Coba lagi.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Layar virtual #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'Driver layar tambahan virtual belum diinstal di host atau izin perekaman layar belum diberikan.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Versi macOS ini tidak mendukung layar tambahan virtual. Diperlukan macOS 12.3 atau lebih baru.';

  @override
  String get visualControllerMapperLiveTester =>
      'Pemetaan tombol visual dan pengujian langsung';

  @override
  String waitSeconds(Object seconds) {
    return 'Tunggu $seconds detik';
  }

  @override
  String get waitingForBrowserAuthorization => 'Menunggu otorisasi di browser';

  @override
  String get waitingForRelayPeer => 'Menunggu perangkat lain di relai';

  @override
  String get waitingForSystemPermission => 'Menunggu otorisasi sistem…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'Menunggu pihak lain menempel file';

  @override
  String wakeAlreadyOnline(Object device) {
    return '“$device” sudah online. Perangkat tidak perlu dibangunkan.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Untuk membangunkan perangkat melalui jaringan, gunakan jaringan kabel dan aktifkan “Bangun untuk akses jaringan” di Pengaturan Sistem macOS.';

  @override
  String get wakeUpWol => 'Nyalakan dari jarak jauh';

  @override
  String wakeViaLan(Object device) {
    return 'Sinyal penyalaan dikirim ke “$device” melalui jaringan lokal. Jika Wi-Fi atau jaringan lokal berbeda, diperlukan komputer online dengan akun yang sama di jaringan tujuan.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Sinyal penyalaan dikirim ke “$device” melalui jaringan lokal dan bantuan $count perangkat online. Tunggu 15 hingga 60 detik.';
  }

  @override
  String get waylandPortalHint =>
      'Berbagi layar Wayland tidak bisa diaktifkan. Periksa portal kendali jarak jauh desktop saat ini lalu coba lagi.';

  @override
  String get dismissForSession => 'Jangan ingatkan lagi dalam sesi ini';

  @override
  String get showNetworkQualityWarnings =>
      'Tampilkan peringatan kualitas jaringan';

  @override
  String get weakNetworkNotice =>
      'Jaringan tidak stabil. Gambar dan respons kontrol mungkin terlambat.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Jendela';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'Laju frame streaming disetel ke $requested fps, melebihi batas $limit fps pada perangkat Windows jarak jauh.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Hanya ponsel, tablet, atau perangkat macOS di akun yang sama yang bisa digunakan sebagai layar tambahan nirkabel.';

  @override
  String get wirelessDisplayInvitation => 'Undangan layar tambahan nirkabel';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'Perangkat “$device” ($deviceId) di akun yang sama meminta untuk menggunakan Mac ini sebagai layar tambahan nirkabel.\n\nJika disetujui, desktop tambahan perangkat tersebut akan ditampilkan dalam layar penuh atau jendela. Izinkan?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Batas $limit layar tambahan nirkabel sudah tercapai.';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Gunakan ponsel atau tablet di akun yang sama sebagai layar tambahan nirkabel komputer ini (maksimal 8)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Layar tambahan nirkabel terhubung';

  @override
  String get wirelessExtendedDisplays => 'Layar tambahan nirkabel';

  @override
  String get working => 'Memproses…';

  @override
  String get youAcceptedThisLayout => 'Anda sudah menerima tata letak ini.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'Perangkat ini tidak bisa dikendalikan dari sini.';

  @override
  String get yourSignInCredentialsExpired =>
      'Kredensial masuk tidak lagi valid.';

  @override
  String get hostDisplaySettings =>
      'Pengaturan tampilan Windows di perangkat jarak jauh';

  @override
  String get hostDisplayScale => 'Skala sistem';

  @override
  String get hostDisplayRefreshRate => 'Laju refresh monitor';

  @override
  String get hostDisplayOrientation => 'Orientasi layar jarak jauh';

  @override
  String get hostDisplayHdr => 'HDR sistem';

  @override
  String get hostDisplayUpdated => 'Pengaturan layar jarak jauh diperbarui';

  @override
  String get hostDisplayFailed =>
      'Pengaturan layar jarak jauh tidak bisa diubah.';

  @override
  String get rotateDefault => 'Orientasi default';

  @override
  String get rotateClockwise => '90° searah jarum jam';

  @override
  String get rotateHalfTurn => 'Putar 180°';

  @override
  String get rotateCounterclockwise => '90° berlawanan arah jarum jam';

  @override
  String get sessionVirtualDisplay => 'Layar virtual';

  @override
  String get createVirtualDisplay => 'Buat layar virtual';

  @override
  String get configureVirtualDisplay => 'Sesuaikan layar virtual';

  @override
  String get removeVirtualDisplay => 'Tutup layar virtual';

  @override
  String get virtualDisplayWidth => 'Lebar (piksel)';

  @override
  String get virtualDisplayHeight => 'Tinggi (piksel)';

  @override
  String get virtualDisplayRefresh => 'Laju refresh (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Maksimal 3840×2160 dan 240 Hz. Streaming bergantung pada performa perangkat jarak jauh dan kondisi koneksi.';

  @override
  String get virtualDisplayAdjustHint =>
      'Layar virtual akan disambungkan ulang saat disesuaikan. Windows mungkin memindahkan aplikasi yang terbuka ke layar lain.';

  @override
  String get virtualDisplayInvalidMode =>
      'Lebar dan tinggi harus berupa bilangan genap minimal 320 piksel. Sisi panjang maksimal 3840 piksel dan sisi pendek maksimal 2160 piksel. Laju refresh harus berupa bilangan bulat 30 hingga 240 Hz.';

  @override
  String get virtualDisplayDriverRequired =>
      'Instal driver layar tambahan virtual di pengaturan perangkat Windows jarak jauh lalu coba lagi.';

  @override
  String get virtualDisplayApplying => 'Menyiapkan layar virtual…';

  @override
  String get virtualDisplayRemoving => 'Menutup layar virtual…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Layar virtual siap: $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Layar virtual ditutup';

  @override
  String get virtualDisplayFailed =>
      'Perangkat jarak jauh gagal menerapkan perubahan layar virtual.';

  @override
  String get virtualDisplayStreamFailed =>
      'Streaming layar virtual gagal dimulai. Tampilan kembali ke monitor lain.';

  @override
  String get virtualDisplayRestricted =>
      'Untuk mengoperasikan layar virtual, kedua perangkat harus masuk ke akun yang sama dan perangkat Windows jarak jauh harus tidak terkunci.';

  @override
  String get virtualDisplayTimedOut =>
      'Perangkat jarak jauh belum mengonfirmasi perubahan layar virtual. Periksa daftar monitor lalu coba lagi.';

  @override
  String get mainBackground => 'Gambar latar jendela utama';

  @override
  String get chooseBackground => 'Pilih gambar';

  @override
  String get changeBackground => 'Ganti gambar';

  @override
  String get backgroundFile => 'Pilih gambar lokal';

  @override
  String get backgroundUrl => 'Gunakan tautan gambar';

  @override
  String get backgroundUrlHint =>
      'Masukkan tautan langsung gambar yang diawali https:// atau http://';

  @override
  String get backgroundRemove => 'Hapus';

  @override
  String get backgroundError =>
      'Gambar latar tidak bisa dimuat. Periksa gambar atau tautan. Ukuran file maksimal 64 MB.';

  @override
  String get backgroundDeleteError =>
      'Salinan gambar latar tidak bisa dihapus. Periksa izin file lalu coba lagi.';

  @override
  String get backgroundAccent =>
      'Ambil warna dari gambar latar secara otomatis';

  @override
  String get backgroundAccentNeutral =>
      'Warna dominan tidak ditemukan. Warna tema saat ini tetap digunakan.';

  @override
  String get accentColor => 'Warna tema';

  @override
  String get accentReset => 'Pulihkan default';

  @override
  String get accentPresets => 'Warna prasetel';

  @override
  String get accentHex => 'Kode warna heksadesimal';

  @override
  String get shellAssistance => 'Bantuan shell';

  @override
  String shellWindowTitle(Object device) {
    return 'Shell jarak jauh - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'Menunggu perangkat tujuan mengonfirmasi permintaan shell jarak jauh…';

  @override
  String shellConnected(Object device) {
    return 'Jarak jauh - $device';
  }

  @override
  String get shellDisconnected => 'Shell jarak jauh terputus';

  @override
  String get shellConnectionFailed => 'Shell jarak jauh gagal dibuka';

  @override
  String get shellTerminalLabel => 'Terminal jarak jauh';

  @override
  String get shellErrorSessionEnded => 'Sesi jarak jauh berakhir';

  @override
  String get shellErrorUnavailable =>
      'Perangkat lain tidak mendukung bantuan shell atau saluran transmisi tidak tersedia.';

  @override
  String get shellErrorDenied => 'Perangkat jarak jauh menolak bantuan shell.';

  @override
  String get shellErrorBusy =>
      'Perangkat jarak jauh belum bisa menerima bantuan shell.';

  @override
  String get shellErrorApprovalTimeout =>
      'Waktu menunggu konfirmasi perangkat jarak jauh habis';

  @override
  String get shellCredentials => 'Kredensial masuk shell';

  @override
  String get shellManageCredentials => 'Kelola';

  @override
  String get shellDeleteSelectedCredential => 'Hapus arsip terpilih';

  @override
  String get shellSelectedCredentialDeleted => 'Arsip terpilih dihapus';

  @override
  String get shellCredentialDeleteFailed => 'Gagal menghapus';

  @override
  String get shellCloudCredential => 'Cloud';

  @override
  String get shellLocalCredential => 'Lokal';

  @override
  String get shellCloudLoadFailed => 'Arsip cloud tidak bisa dimuat.';

  @override
  String get shellNoCredentials => 'Belum ada arsip';

  @override
  String get actionClose => 'Tutup';

  @override
  String get layoutsTitle => 'Templat kontrol';

  @override
  String get layoutsManage => 'Kelola templat';

  @override
  String get layoutsMy => 'Templat saya';

  @override
  String get layoutsInbox => 'Kotak masuk';

  @override
  String get layoutsMarket => 'Toko templat';

  @override
  String get layoutsMine => 'Riwayat publikasi';

  @override
  String get layoutsGame => 'Cari game';

  @override
  String get layoutsAllGames => 'Semua game';

  @override
  String get layoutsSearch => 'Cari nama atau ID';

  @override
  String get layoutsSearchButton => 'Cari';

  @override
  String get layoutsName => 'Nama templat';

  @override
  String get layoutsSelectButton => 'Pilih tombol';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Nama tombol';

  @override
  String get layoutsButtonNameInvalid =>
      'Panjang nama tombol harus 1 hingga 32 karakter.';

  @override
  String get layoutsButtonTextRejected =>
      'Teks tombol tidak lolos peninjauan. Ubah lalu coba lagi.';

  @override
  String get layoutsBack => 'Kembali ke daftar';

  @override
  String get layoutsDelete => 'Hapus templat';

  @override
  String get layoutsDeletePrompt => 'Hapus templat ini dari akun Anda?';

  @override
  String get layoutsPublished => 'Dipublikasikan';

  @override
  String get layoutsRejected => 'Tidak disetujui';

  @override
  String get layoutsIconPending =>
      'Ikon sedang ditinjau. Setelah disetujui, ikon akan dipublikasikan otomatis.';

  @override
  String get layoutsIconUnavailable =>
      'Peninjauan ikon sedang tidak tersedia. Kirim ulang nanti.';

  @override
  String get layoutsIconUpdateRejected =>
      'Ikon baru tidak lolos peninjauan. Tata letak awal tetap digunakan.';

  @override
  String get layoutsDeleteListing => 'Hapus publikasi';

  @override
  String get layoutsDeleteListingPrompt =>
      'Hapus tata letak yang diajukan untuk dipublikasikan?';

  @override
  String get layoutsListingDeleted => 'Tata letak publik dihapus.';

  @override
  String get layoutsAccept => 'Konfirmasi penerimaan';

  @override
  String get layoutsAcceptPrompt =>
      'Terima templat kontrol ini dan tambahkan ke Templat saya?';

  @override
  String get layoutsAdd => 'Tambahkan ke Templat saya';

  @override
  String get layoutsImported => 'Ditambahkan ke Templat saya.';

  @override
  String get layoutsEmpty => 'Tidak ada templat yang cocok.';

  @override
  String get layoutsConflict => 'Templat berubah. Muat ulang lalu coba lagi.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID templat - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - $uses pengguna - Dibagikan kepada $shares orang';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Masukkan 0 atau nilai antara $min dan $max.';
  }

  @override
  String get lockPinMenu => 'PIN layar kunci…';

  @override
  String get lockPinTitle => 'PIN layar kunci Windows';

  @override
  String get lockPinPausedHint =>
      'Buka kunci otomatis terakhir belum selesai. Isi otomatis dijeda. Simpan kembali PIN untuk melanjutkan.';

  @override
  String get lockPinSavedHint =>
      'PIN layar kunci Windows perangkat ini disimpan terenkripsi dan akan diisi otomatis saat layar terkunci.';

  @override
  String get lockPinEmptyHint =>
      'PIN disimpan terenkripsi hanya di Rantai Kunci lokal untuk membuka kunci otomatis saat terhubung ke perangkat Windows terkunci dengan akun yang sama.';

  @override
  String get lockPinPlaceholder => 'Masukkan PIN 4 hingga 127 digit';

  @override
  String get lockPinInvalid =>
      'Masukkan PIN 4 hingga 127 digit yang hanya berisi angka.';

  @override
  String get lockPinRemoved => 'PIN layar kunci perangkat ini dihapus';

  @override
  String get lockPinSaved => 'PIN layar kunci perangkat ini disimpan';

  @override
  String get lockPinKeychainError =>
      'Rantai Kunci lokal tidak bisa diakses untuk menyimpan PIN layar kunci.';

  @override
  String get lockPinOpenInputFailed =>
      'Kolom PIN layar kunci Windows tidak bisa dibuka. Buka kunci secara manual.';

  @override
  String get lockPinAutofillFailed =>
      'PIN layar kunci gagal diisi otomatis. Masukkan secara manual.';

  @override
  String get lockPinAutofillPausedNotice =>
      'Buka kunci otomatis terakhir belum selesai. Isi otomatis PIN layar kunci dijeda. Simpan kembali untuk melanjutkan.';

  @override
  String get lockPinStateUpdateFailed =>
      'Status PIN layar kunci lokal tidak bisa diperbarui.';

  @override
  String get yuv444FallbackSuffix => ' (Beralih ke 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'Dekoder tidak mendukung YUV 4:4:4. Otomatis beralih ke YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Pertahankan semua detail warna agar teks dan kode lebih tajam. Memerlukan bitrate lebih tinggi. Jika dekoder tidak mendukungnya, otomatis beralih ke 4:2:0.';

  @override
  String get outputVolume => 'Volume output';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (asli)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS (asli)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => 'Masuk dengan tautan masuk dari browser?';

  @override
  String get uiQrExternal => 'Masuk dengan kode QR eksternal';

  @override
  String uiQrLocation(String location) {
    return 'Lokasi: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Perangkat: $id';
  }

  @override
  String get uiTrayShow => 'Tampilkan Osmium';

  @override
  String get uiTrayQuit => 'Keluar dari Osmium';

  @override
  String get uiShareFolder =>
      'Izinkan perangkat di akun yang sama mengakses folder ini';

  @override
  String get uiFolderAllow => 'Izinkan';

  @override
  String get uiRemoteJoined => 'Koneksi kendali jarak jauh masuk';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer terhubung ke Mac ini.';
  }

  @override
  String get uiPasteChoose => 'Pilih lokasi untuk menempel';

  @override
  String get uiPasteHere => 'Tempel di sini';

  @override
  String get uiPasteCancel => 'Batal';

  @override
  String get uiTextureFailure => 'Tekstur video tidak bisa dibuat.';
}
