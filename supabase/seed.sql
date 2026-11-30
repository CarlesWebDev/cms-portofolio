

insert into public.now_status (id, coding, learning, listening)
values (1, 'Membangun CMS untuk portofolio ini', 'Next.js dan Supabase', 'Lagi nyari playlist baru')
on conflict (id) do nothing;

insert into public.about (id, headline, body)
values (
  1,
  'Halo, saya Carles Marvin',
  '<p>Web developer yang suka mengubah ide jadi website yang rapi, cepat, dan enak dipakai — dari landing page sampai aplikasi web lengkap.</p>'
)
on conflict (id) do nothing;

insert into public.contact (id, section_title, email, copy_button_label)
values (1, 'Ada ide? Ceritain aja.', 'halo@carlesmarvin.dev', 'Salin email')
on conflict (id) do nothing;

insert into public.site_settings (
  id, site_title, meta_description, hero_greeting, hero_label, hero_cta_text, hero_cta_link, footer_text
)
values (
  1,
  'Carles Marvin — Web Developer',
  'Portofolio Carles Marvin, web developer. Projek, prestasi, dan apa yang sedang dikerjakan.',
  'Halo, saya Carles Marvin',
  'Carles Marvin · Web Developer · Indonesia',
  'Ngobrol yuk',
  '#kontak',
  'Dibuat dengan sepenuh hati di Indonesia.'
)
on conflict (id) do nothing;

insert into public.social_links (platform, url, visible, sort_order) values
  ('github',    'https://github.com/CarlesWebDev', true, 1),
  ('linkedin',  'https://www.linkedin.com/',       true, 2),
  ('instagram', 'https://www.instagram.com/',      true, 3),
  ('whatsapp',  'https://wa.me/',                  true, 4)
on conflict do nothing;

insert into public.projects
  (title, slug, category, year, status, summary, live_url, repo_url, tech_stack, cs_problem, cs_role, cs_result, sort_order)
values
  ('Corelev Digital','corelev-digital','Website Agensi',2026,'published',
   'Agensi butuh website utama yang bisa nyambung langsung dengan calon klien tanpa bikin mereka repot.',
   'https://www.corelevdigital.web.id/', null, array['Go (Gin)','Next.js','Tailwind CSS','PostgreSQL'],
   'Agensi butuh website utama yang bisa nyambung langsung dengan calon klien tanpa bikin mereka repot.',
   'Saya desain halamannya, pasang live chat, dan tombol WhatsApp yang jalan mulus di HP Android.',
   'Website agensi live dengan live chat aktif dan tombol WhatsApp yang bisa diklik langsung dari HP Android — calon klien nyambung tanpa lewat form panjang.', 1),

  ('Kaspro','kaspro','Tools Internal',2026,'published',
   'Mencatat pengeluaran dari struk fisik itu ribet: struk hilang, angka lupa, catatan nggak konsisten.',
   'https://financial-app.corelevdigital.web.id/', null, array['Go (Gin)','Next.js','Tailwind CSS','PostgreSQL'],
   'Mencatat pengeluaran dari struk fisik itu ribet: struk hilang, angka lupa, catatan nggak konsisten.',
   'Saya bikin tools internal: scan struk pakai OCR jadi data transaksi otomatis, lengkap dengan dashboard, riwayat, dan login JWT.',
   'Satu foto struk langsung jadi baris data transaksi — kategori, nominal, tanggal — tanpa diketik manual. Dashboard dan riwayat bisa dibuka rapi dari HP.', 2),

  ('Coffee Shop Templates','coffee-shop-templates','Template',2024,'published',
   'Kedai kopi kecil butuh landing page yang bagus tapi nggak punya developer dan nggak mau ribet dengan build step.',
   null, null, array['HTML','Tailwind CDN','JavaScript'],
   'Kedai kopi kecil butuh landing page yang bagus tapi nggak punya developer dan nggak mau ribet dengan build step.',
   'Saya bikin beberapa template landing page kedai kopi dalam satu file, dengan animasi SVG dan efek scroll.',
   'Beberapa landing page kedai kopi siap pakai dalam satu file — dibuka langsung jalan di browser, animasi SVG dan efek scroll ikut tanpa install apa pun.', 3),

  ('EduSavings','edusavings','Web Application',2025,'published',
   'Pencatatan tabungan siswa masih manual dan nggak ada rekap statistik yang gampang dibaca.',
   null, 'https://github.com/CarlesWebDev/Tabungan', array['Laravel 11','Node.js','MySQL'],
   'Pencatatan tabungan siswa masih manual dan nggak ada rekap statistik yang gampang dibaca.',
   'Saya bangun platform pengelolaan tabungan siswa dengan pencatatan transaksi real-time dan dashboard statistik.',
   'Setiap transaksi tabungan tercatat saat itu juga, dan pihak sekolah bisa lihat rekap statistiknya tanpa hitung manual.', 4),

  ('Bloggers App','bloggers-app','Web Platform',2025,'published',
   'Proses bikin dan mengelola artikel blog butuh satu tempat yang sederhana dan langsung jalan.',
   null, 'https://gitlab.com/oo5832246/blogger', array['Laravel 11','Bootstrap','MySQL'],
   'Proses bikin dan mengelola artikel blog butuh satu tempat yang sederhana dan langsung jalan.',
   'Saya bangun aplikasi web lengkap untuk membuat, membaca, mengedit, dan menghapus artikel secara interaktif.',
   'Artikel bisa dibuat, diedit, dan dihapus penuh dari satu aplikasi — kode sumbernya bisa dilihat publik di GitLab.', 5),

  ('STI','sti','Corporate Website',2025,'published',
   'Perusahaan sistem integrasi butuh website yang bisa menjelaskan layanannya dengan jelas ke calon klien.',
   'https://stintegrasi.com/', null, array['React','Tailwind CSS','Spring Boot'],
   'Perusahaan sistem integrasi butuh website yang bisa menjelaskan layanannya dengan jelas ke calon klien.',
   'Saya bangun website perusahaan penyedia solusi sistem integrasi dan layanan digital untuk transformasi bisnis.',
   'Website perusahaan dengan halaman layanan yang menjelaskan tiap solusi secara konkret — dari integrasi sistem sampai transformasi digital.', 6),

  ('AAP','aap','Business Solution',2025,'published',
   'Bisnis butuh satu sistem terpadu untuk pembayaran digital dan komunikasi pelanggannya.',
   'https://ardiartapratama.com/', null, array['React','Tailwind CSS','Spring Boot'],
   'Bisnis butuh satu sistem terpadu untuk pembayaran digital dan komunikasi pelanggannya.',
   'Saya kembangkan solusi pembayaran digital, layanan komunikasi mobile, dan pengembangan sistem bisnis terintegrasi.',
   'Pembayaran digital dan layanan komunikasi pelanggan berjalan dari satu sistem yang sama, bukan tersebar di beberapa tools.', 7),

  ('TIM','tim','Fintech Platform',2025,'published',
   'Lembaga keuangan butuh proses pinjaman yang terpadu dan terlacak dari awal sampai akhir.',
   'https://timandiri.com/', null, array['React','Tailwind CSS','Zustand'],
   'Lembaga keuangan butuh proses pinjaman yang terpadu dan terlacak dari awal sampai akhir.',
   'Saya bangun platform teknologi finansial dengan sistem terpadu proses pinjaman bagi lembaga keuangan.',
   'Alur pinjaman — dari pengajuan sampai pencairan — terlacak dalam satu platform, jadi tidak ada tahap yang hilang di tengah jalan.', 8),

  ('Sales App','sales-app','Mobile App',2025,'published',
   'Tim penjualan butuh cara memantau prospek dan aktivitas tanpa laporan manual yang lewat.',
   null, null, array['React Native','Expo','SpringBoot'],
   'Tim penjualan butuh cara memantau prospek dan aktivitas tanpa laporan manual yang lewat.',
   'Saya buat aplikasi mobile untuk tim penjualan mengelola prospek dan melacak aktivitas secara real-time.',
   'Tim penjualan update prospek dan aktivitas langsung dari HP, jadi laporan tidak lagi numpuk di akhir minggu.', 9),

  ('SIPASAR','sipasar','Management System',2026,'published',
   'Keluhan sarana prasarana sekolah masuk lewat banyak jalur, jadi susah ditindaklanjuti petugas.',
   null, 'https://github.com/CarlesWebDev/SIPASAR', array['Laravel','Bootstrap','MySQL','Tailwind CSS'],
   'Keluhan sarana prasarana sekolah masuk lewat banyak jalur, jadi susah ditindaklanjuti petugas.',
   'Saya bangun sistem informasi pengaduan sarana prasarana sekolah untuk membantu petugas mengelola keluhan secara efisien.',
   'Semua keluhan masuk ke satu antrean terpusat dengan status jelas dan petugas tahu mana yang belum ditangani.', 10),

  ('Campus Lost and Found','campus-lost-and-found','Web Application',2026,'published',
   'Platform web untuk melaporkan dan menemukan barang hilang di area kampus.',
   'https://findku-isc.vercel.app/', 'https://github.com/CarlesWebDev/Findku-isc', array['HTML','CSS','JavaScript'],
   'Mahasiswa kesulitan melacak dan melaporkan barang hilang di lingkungan kampus karena informasi tersebar.',
   'Saya bangun platform web untuk melaporkan barang hilang dan ditemukan lengkap dengan alur pencarian yang ringan.',
   'Mahasiswa bisa langsung melaporkan atau mencari barang hilang di satu tempat yang sudah live di Vercel.', 11),

  ('Automated Video Gen','automated-video-gen','Tools Internal',2026,'published',
   'Aplikasi otomasi pembuatan konten video menggunakan script programming.',
   null, 'https://github.com/CarlesWebDev/createdvidwithcoding', array['Remotion','TypeScript','JavaScript','Tailwind CSS'],
   'Membuat konten video berulang secara manual di editor memakan banyak waktu dan sulit diotomatisasi.',
   'Saya kembangkan script otomasi render video berbasis kode menggunakan Remotion dan TypeScript.',
   'Konten video bisa di-generate secara terprogram dan konsisten langsung dari script.', 12),

  ('ParentalApps','parental-apps','Mobile App',2026,'published',
   'Aplikasi monitoring anak dengan fitur WebRTC audio streaming dan location tracking.',
   null, 'https://github.com/CarlesWebDev/Parental-App-mobile-', array['React Native','Expo','NativeWind','WebRTC','PostgreSQL (Supabase)'],
   'Orang tua butuh cara memantau lokasi dan audio secara real-time tanpa aplikasi yang berat di perangkat anak.',
   'Saya bangun backend dan aplikasi mobile monitoring anak dengan WebRTC audio streaming serta location tracking.',
   'Pemantauan lokasi dan streaming audio real-time berjalan langsung lewat React Native dan Supabase.', 13),

  ('Music Player (PWA)','music-player','Web Application',2026,'published',
   'Aplikasi pemutar musik berbasis web (PWA) dengan antarmuka pengguna yang responsif.',
   'https://music-player-ochre-six.vercel.app', null, array['PWA','JavaScript','CSS'],
   'Pemutar musik ringan di browser sering tidak responsif di mobile atau tidak mendukung pengalaman ala aplikasi native.',
   'Saya buat aplikasi pemutar musik berbasis Progressive Web App (PWA) dengan kontrol pemutaran yang responsif.',
   'Bisa diakses langsung lewat browser maupun di-install sebagai PWA di perangkat mobile dan desktop.', 14),

  ('Battery Health Check','battery-health-check','Tools Internal',2026,'published',
   'Aplikasi utilitas berbasis PWA untuk memantau status persentase dan kesehatan baterai pada perangkat.',
   'https://scratch-brown-six.vercel.app/', null, array['PWA','JavaScript'],
   'Pengguna ingin mengecek status persentase dan kondisi baterai perangkat dengan cepat tanpa install aplikasi tambahan.',
   'Saya bangun utilitas web berbasis PWA yang membaca dan memvisualisasikan status baterai perangkat.',
   'Status baterai tampil instan di browser dan mendukung instalasi PWA.', 15),

  ('Socratic Study Riset','socratic-study-riset','Web Platform',2026,'published',
   'Platform belajar sejarah interaktif berbasis AI (dengan persona Socratic AI) yang mengintegrasikan Google Gemini API.',
   null, 'https://github.com/CarlesWebDev/socratic-study-riset', array['Express.js','Google Gemini API','Node.js'],
   'Belajar sejarah sering terasa satu arah dan membosankan kalau hanya membaca rangkuman statis.',
   'Saya bangun platform belajar sejarah interaktif berbasis AI dengan persona Socratic yang memandu diskusi lewat Google Gemini API.',
   'Pengguna diajak berpikir kritis lewat tanya-jawab terarah dengan AI yang terhubung ke Express.js.', 16),

  ('CMS Portofolio','cms-porto','Web Platform',2025,'published',
   'Sistem manajemen konten (CMS) berbasis web untuk mengelola halaman, proyek, dan pembaruan konten portofolio secara dinamis.',
   null, null, array['Next.js','Tailwind CSS','PostgreSQL','Supabase'],
   'Update proyek, sertifikat, dan konten portofolio harus mengedit kode dan deploy ulang setiap kali ada perubahan.',
   'Saya bangun sistem manajemen konten berbasis Next.js dan PostgreSQL (Supabase) untuk mengelola seluruh konten portofolio secara dinamis.',
   'Proyek, prestasi, media, dan pengaturan situs bisa diubah langsung dari dashboard admin dengan validasi dan sanitasi.', 17),

  ('CMS TIM','cms-tim','Management System',2025,'published',
   'Sistem manajemen konten (CMS) berbasis web untuk mengelola halaman, berita, dan informasi produk perusahaan secara dinamis.',
   null, null, array['Java (Spring Boot)','React','Tailwind CSS','PostgreSQL'],
   'Tim perusahaan kesulitan memperbarui halaman, berita, dan informasi produk di website company profile tanpa bantuan developer.',
   'Saya kembangkan CMS berbasis web dengan backend Spring Boot dan frontend React untuk mengelola konten perusahaan.',
   'Halaman, berita, dan katalog layanan perusahaan bisa diperbarui secara dinamis dari satu dashboard.', 18),

  ('Cekin.Gu','cekin-gu','Web Application',2024,'published',
   'Aplikasi manajemen jadwal guru untuk memantau jam mengajar dan status kelas kosong, dilengkapi ekspor data laporan.',
   null, 'https://gitlab.com/kelas-industri-tim-1', array['Laravel','Vue.js','Tailwind CSS','MySQL'],
   'Pemantauan jam mengajar guru dan status kelas kosong di sekolah masih dilakukan manual sehingga rawan terlewat.',
   'Saya bangun aplikasi manajemen jadwal guru lengkap dengan pemantauan kelas kosong dan ekspor laporan.',
   'Jadwal mengajar dan laporan kelas kosong terekap otomatis serta siap diekspor oleh pihak sekolah.', 19),

  ('3D Interactive Portfolio (ISC)','isc-frontend-v2','Web Application',2026,'published',
   'Portofolio interaktif dengan objek laptop holografik 3D di Three.js, Framer Motion, dan smooth scroll Lenis.',
   null, null, array['React 19','Three.js','React Three Fiber','Tailwind CSS','Lenis'],
   'Portofolio statis sering terasa datar dan belum menampilkan eksplorasi grafis 3D langsung di browser.',
   'Saya rancang layout editorial dark/light, komponen 3D di Three.js, serta integrasi animasi scroll dan loader.',
   'Halaman portofolio dengan objek 3D interaktif yang bisa diputar langsung di desktop, lengkap dengan fallback responsif untuk layar mobile.', 20)
on conflict (slug) do update set
  title = excluded.title,
  category = excluded.category,
  year = excluded.year,
  summary = excluded.summary,
  live_url = coalesce(excluded.live_url, public.projects.live_url),
  repo_url = coalesce(excluded.repo_url, public.projects.repo_url),
  tech_stack = excluded.tech_stack,
  cs_problem = excluded.cs_problem,
  cs_role = excluded.cs_role,
  cs_result = excluded.cs_result,
  sort_order = excluded.sort_order;

insert into public.achievements (title, issuer, year, status, sort_order) values
  ('Kelas Industri Batch 1','WellMagic',2024,'published',1),
  ('Sertifikat Penyelesaian IoT','Cisco',2026,'published',2),
  ('AI Productivity & AI API Integration for Developer','Hacktiv8',2026,'published',3)
on conflict do nothing;
