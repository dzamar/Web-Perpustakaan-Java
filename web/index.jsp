<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${empty listBuku and param.action == null}">
    <c:redirect url="buku?action=home"/>
</c:if>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Perpustakaan Kampus</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <header>
        <div class="logo-area">
            <i class="fa fa-book-reader"></i> PERPUSTAKAAN KAMPUS
        </div>
        <nav class="nav-links">
            <c:choose>
                <c:when test="${sessionScope.userObj == null}">
                    <a href="login.jsp" class="login-btn"><i class="fa fa-user"></i> LOGIN</a>
                </c:when>
                <c:when test="${sessionScope.userObj.role == 'admin'}">
                    <a href="buku?action=list">DASHBOARD ADMIN</a>
                    <a href="peminjaman?action=list">DATA PEMINJAMAN</a>
                    <a href="login?action=logout" style="color:red;">LOGOUT</a>
                </c:when>
                <c:otherwise>
                    <a href="user?action=history">PROFIL SAYA</a>
                    <a href="login?action=logout" style="color:red;">LOGOUT</a>
                </c:otherwise>
            </c:choose>
        </nav>
    </header>

    <div class="hero-container">
        
        <div class="slider-nav">
            <button class="nav-btn" onclick="prevSlide()"><i class="fa fa-chevron-left"></i></button>
            <button class="nav-btn" onclick="nextSlide()"><i class="fa fa-chevron-right"></i></button>
        </div>
        <div class="hero-slide active" style="background-image: url('assets/hero1.jpg');"></div>
        <div class="hero-slide" style="background-image: url('assets/hero2.jpg');"></div>
        <div class="hero-slide" style="background-image: url('assets/hero3.jpg');"></div>
        <div class="hero-slide" style="background-image: url('assets/hero4.jpg');"></div>
        <div class="hero-slide active" style="background-image: url('https://images.unsplash.com/photo-1507842217121-9e9f1479b03d?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');"></div>
        <div class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');"></div>
        <div class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1481627834876-b7833e8f5570?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');"></div>
        <div class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1521587760476-6c12a4b040da?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');"></div>
        
        <div class="hero-overlay"></div>

        <div class="hero-content">
            <c:choose>
                <c:when test="${sessionScope.userObj != null}">
                    <h1 class="hero-text-anim">Selamat Datang, ${sessionScope.userObj.namaLengkap}</h1>
                    <p>Siap menjelajahi dunia pengetahuan hari ini?</p>
                </c:when>
                <c:otherwise>
                    <h1 id="hero-title" class="hero-text-anim">PERBANYAK LITERASI MEMBACA</h1>
                    <p id="hero-subtitle">Temukan ribuan koleksi buku dan jurnal terbaik hanya disini.</p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="search-section reveal">
        <div class="search-box">
            <input type="text" placeholder="Cari judul buku, penulis, atau topik...">
            <button>CARI</button>
        </div>
    </div>

    <div class="container" style="margin-top:20px; margin-bottom:0;">
        <% 
            String msg = request.getParameter("msg");
            String err = request.getParameter("err");
            if(msg != null && msg.equals("success")) {
        %>
            <div style="background: #d4edda; color: #155724; padding: 15px; border-radius: 5px; text-align:center;">
                <i class="fa fa-check-circle"></i> Berhasil! Buku berhasil dipinjam. Cek di Profil.
            </div>
        <% } else if (err != null) { %>
            <div style="background: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; text-align:center;">
                <i class="fa fa-exclamation-circle"></i> Gagal: <%= err %>
            </div>
        <% } %>
    </div>

    <section class="container reveal">
        <div class="section-header">
            <h3>KOLEKSI TERBARU</h3>
            <a href="#" class="btn-outline">LIHAT BUKU LAINNYA <i class="fa fa-arrow-right"></i></a>
        </div>

        <div class="book-grid">
            <c:forEach var="buku" items="${listBuku}">
                <div class="book-card" 
                     onclick="openModal('${buku.id}', '${buku.judul}', '${buku.pengarang}', '${buku.stok}', '${buku.gambar != null ? buku.gambar : 'default.jpg'}')">
                    
                    <div class="status-badge" style="background: ${buku.stok > 0 ? '#e67e22' : '#c0392b'};">
                        ${buku.stok > 0 ? 'AVAILABLE' : 'KOSONG'}
                    </div>

                    <img src="assets/${buku.gambar != null ? buku.gambar : 'default.jpg'}" class="book-cover">
                    
                    <div class="book-info">
                        <div class="book-title">${buku.judul}</div>
                        <div class="book-author">${buku.pengarang}</div>
                    </div>
                </div>
            </c:forEach>
            
            <c:if test="${empty listBuku}">
                <p style="text-align:center; width:100%;">Data buku tidak ditemukan.</p>
            </c:if>
        </div>
    </section>

    <section class="container reveal">
        <div class="library-feature">
            <img src="https://images.unsplash.com/photo-1568667256549-094345857637?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" class="feature-img">
            <div class="feature-text">
                <h2>Fasilitas & Layanan</h2>
                <p>Nikmati ruang baca yang nyaman, akses internet kecepatan tinggi, dan layanan peminjaman mandiri. Perpustakaan kami didesain untuk kenyamanan literasi Anda.</p>
                <br>
                <a href="#" class="btn-outline" style="width:fit-content;">LIHAT LAYANAN</a>
            </div>
        </div>
    </section>

    <section class="quote-section reveal">
        <div class="container">
            <i class="fa fa-quote-left" style="font-size: 30px; opacity: 0.6; margin-bottom: 20px;"></i>
            
            <div class="quote-slider-container">
                <div class="quote-item active">
                    <p class="quote-text">"Buku adalah jendela dunia, dan membaca adalah kuncinya."</p>
                    <p style="margin-top:10px; opacity:0.8;">- Anonim</p>
                </div>
                <div class="quote-item">
                    <p class="quote-text">"Ada lebih banyak harta di dalam buku daripada di semua jarahan bajak laut di Pulau Harta."</p>
                    <p style="margin-top:10px; opacity:0.8;">- Walt Disney</p>
                </div>
                <div class="quote-item">
                    <p class="quote-text">"Hal-hal yang ingin kutahu ada di dalam buku, sahabat terbaik adalah orang yang memberiku sebuah buku yang belum pernah kubaca."</p>
                    <p style="margin-top:10px; opacity:0.8;">- Abraham Lincoln</p>
                </div>
                <div class="quote-item">
                    <p class="quote-text">"Membaca adalah alat paling dasar untuk meraih hidup yang baik."</p>
                    <p style="margin-top:10px; opacity:0.8;">- Mortimer J. Adler</p>
                </div>
                <div class="quote-item">
                    <p class="quote-text">"Kamar tanpa buku ibarat tubuh tanpa jiwa."</p>
                    <p style="margin-top:10px; opacity:0.8;">- Marcus Tullius Cicero</p>
                </div>
            </div>
        </div>
    </section>

    <footer>
        <p>&copy; 2025 Perpustakaan Kampus. All Rights Reserved.</p>
    </footer>

    <div id="bookModal" class="modal">
        <div class="modal-content">
            <span class="close-modal" onclick="closeModal()">&times;</span>
            <div class="modal-img-area">
                <img id="modalImg" src="" alt="Book Cover">
            </div>
            <div class="modal-info-area">
                <h2 id="modalTitle" class="modal-title">Judul Buku</h2>
                <span id="modalMeta" class="modal-meta">Pengarang | Stok: 0</span>
                <p class="modal-desc">
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.
                </p>
                <div id="modalAction"></div>
            </div>
        </div>
    </div>

    <script>

        window.addEventListener('scroll', reveal);
        function reveal() {
            var reveals = document.querySelectorAll('.reveal');
            for (var i = 0; i < reveals.length; i++) {
                var windowHeight = window.innerHeight;
                var elementTop = reveals[i].getBoundingClientRect().top;
                var elementVisible = 150;
                if (elementTop < windowHeight - elementVisible) {
                    reveals[i].classList.add("active");
                }
            }
        }
        reveal();

        let slides = document.querySelectorAll('.hero-slide');
        let currentSlide = 0;
        let slideInterval;

        function showSlide(index) {
            slides.forEach(slide => slide.classList.remove('active'));
            currentSlide = (index + slides.length) % slides.length; // Handle index negatif/overflow
            slides[currentSlide].classList.add('active');
        }

        function nextSlide() {
            showSlide(currentSlide + 1);
            resetSlideTimer(); // Reset
        }

        function prevSlide() {
            showSlide(currentSlide - 1);
            resetSlideTimer();
        }

        function startSlideTimer() {
            slideInterval = setInterval(() => showSlide(currentSlide + 1), 5000);
        }

        function resetSlideTimer() {
            clearInterval(slideInterval);
            startSlideTimer();
        }
        
        startSlideTimer(); 

        const heroTitle = document.getElementById('hero-title');
        if(heroTitle) {
            const heroQuotes = [
                { title: "PERBANYAK LITERASI MEMBACA", sub: "Temukan ribuan koleksi buku dan jurnal terbaik hanya disini." },
                { title: "BUKU ADALAH JENDELA DUNIA", sub: "Jelajahi pengetahuan tanpa batas dengan satu klik." },
                { title: "MEMBACA UNTUK MASA DEPAN", sub: "Investasi terbaik adalah mengisi pikiran dengan ilmu." }
            ];
            let quoteIndex = 0;
            const heroSubtitle = document.getElementById('hero-subtitle');

            setInterval(() => {
                quoteIndex = (quoteIndex + 1) % heroQuotes.length;
                heroTitle.style.opacity = 0;
                heroSubtitle.style.opacity = 0;
                
                setTimeout(() => {
                    heroTitle.innerText = heroQuotes[quoteIndex].title;
                    heroSubtitle.innerText = heroQuotes[quoteIndex].sub;
                    heroTitle.style.opacity = 1;
                    heroSubtitle.style.opacity = 1;
                }, 500); // Ganti teks setelah 0.5 detik (tunggu fade out)
            }, 4000); // Ganti setiap 4 detik
        }

        let footerQuotes = document.querySelectorAll('.quote-item');
        let fQuoteIndex = 0;

        setInterval(() => {
            footerQuotes[fQuoteIndex].classList.remove('active');
            fQuoteIndex = (fQuoteIndex + 1) % footerQuotes.length;
            footerQuotes[fQuoteIndex].classList.add('active');
        }, 6000); 


        const modal = document.getElementById("bookModal");
        const modalImg = document.getElementById("modalImg");
        const modalTitle = document.getElementById("modalTitle");
        const modalMeta = document.getElementById("modalMeta");
        const modalAction = document.getElementById("modalAction");
        const userRole = "${sessionScope.userObj != null ? sessionScope.userObj.role : 'guest'}";
        
        function openModal(id, judul, pengarang, stok, gambar) {
            modalImg.src = "assets/" + gambar;
            modalTitle.innerText = judul;
            modalMeta.innerText = pengarang + " | Stok Tersedia: " + stok;
            let btnHtml = "";
            if (userRole === 'guest') {
                btnHtml = '<a href="login.jsp" class="btn-pesan" style="background:#ddd; color:#333;">LOGIN UNTUK PESAN</a>';
            } else if (userRole === 'admin') {
                btnHtml = '<span class="btn-pesan btn-disabled">MODE ADMIN</span>';
            } else {
                if (parseInt(stok) > 0) {
                    btnHtml = `<a href="peminjaman?action=pinjam&bukuId=` + id + `" class="btn-pesan" onclick="return confirm('Yakin ingin meminjam ` + judul + `?');">PESAN BUKU SEKARANG</a>`;
                } else {
                    btnHtml = '<span class="btn-pesan btn-disabled">STOK HABIS</span>';
                }
            }
            modalAction.innerHTML = btnHtml;
            modal.style.display = "flex";
        }

        function closeModal() { modal.style.display = "none"; }
        window.onclick = function(event) { if (event.target == modal) closeModal(); }
    </script>
</body>
</html>