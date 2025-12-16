<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Pusat Laporan</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* --- ANIMASI --- */
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .animate-in {
            animation: fadeInUp 0.6s ease-out forwards;
            opacity: 0;
        }

        /* --- CARD CONTAINER --- */
        .report-card-container { 
            display: flex; 
            gap: 30px; 
            justify-content: center; 
            margin-top: 40px; 
            flex-wrap: wrap;
            align-items: stretch; /* PENTING: Agar tinggi card sama rata */
        }

        /* --- CARD STYLE --- */
        .report-card { 
            background: white; 
            flex: 1; /* Agar card mengisi ruang */
            min-width: 280px;
            max-width: 350px;
            padding: 40px 30px; 
            border-radius: 12px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            text-align: center; 
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border-top: 5px solid #e67e22;
            display: flex;
            flex-direction: column; /* Agar isi card tertata vertikal */
            position: relative;
            overflow: hidden;
        }

        .report-card:hover { 
            transform: translateY(-10px); 
            box-shadow: 0 15px 40px rgba(230, 126, 34, 0.15);
        }

        /* Icon dengan Lingkaran */
        .icon-wrapper {
            width: 80px; height: 80px;
            background: #fff5eb;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 20px;
            transition: 0.3s;
        }
        .report-icon { 
            font-size: 35px; 
            color: #e67e22; 
        }
        .report-card:hover .icon-wrapper {
            background: #e67e22;
            transform: scale(1.1);
        }
        .report-card:hover .report-icon {
            color: white;
        }

        .card-title {
            font-size: 20px;
            font-weight: 800;
            margin-bottom: 10px;
            color: #2c3e50;
        }

        .card-desc {
            color: #7f8c8d;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 25px;
            flex-grow: 1; /* PENTING: Mendorong tombol ke bawah agar sejajar */
        }

        /* Tombol Full Width */
        .btn-print { 
            background: #2c3e50; 
            color: white; 
            padding: 12px 20px; 
            text-decoration: none; 
            border-radius: 8px; 
            display: block; /* Tombol memanjang */
            width: 100%;
            font-weight: bold;
            transition: 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 13px;
        }
        .btn-print:hover { 
            background: #e67e22; 
            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.4);
        }
        
        /* Delay Animasi Card */
        .report-card:nth-child(1) { animation-delay: 0.1s; }
        .report-card:nth-child(2) { animation-delay: 0.2s; }
        .report-card:nth-child(3) { animation-delay: 0.3s; }

    </style>
</head>
<body>
    
    <header>
        <div class="logo-area">ADMIN PANEL</div>
        <nav class="nav-links">
            <a href="buku?action=home" target="_blank"><i class="fa fa-globe"></i> LIHAT WEB</a>
            
            <a href="buku?action=list">DATA BUKU</a>
            <a href="peminjaman?action=list">DATA PEMINJAMAN</a>
            
            <a href="laporan?action=menu" style="font-weight:bold; border-bottom: 2px solid #e67e22;">PUSAT LAPORAN</a>
            
            <a href="login?action=logout" style="color:red;"><i class="fa fa-sign-out-alt"></i> LOGOUT</a>
        </nav>
    </header>

    <div class="container animate-in">
        
        <div class="section-title" style="text-align: center; margin-top: 50px; margin-bottom: 40px;">
            <h3 style="font-size: 28px; color: #2c3e50;">Pusat Laporan & Cetak</h3>
            <div style="height: 4px; width: 60px; background: #e67e22; margin: 15px auto;"></div>
            <p style="color: #666; font-size: 16px;">Silakan pilih jenis laporan perpustakaan yang ingin Anda unduh atau cetak.</p>
        </div>

        <div class="report-card-container">
            
            <div class="report-card animate-in">
                <div class="icon-wrapper">
                    <i class="fa fa-clipboard-list report-icon"></i>
                </div>
                <h3 class="card-title">Rekap Keseluruhan</h3>
                <p class="card-desc">
                    Laporan lengkap mencakup seluruh data buku, transaksi peminjaman aktif, dan arsip pengembalian.
                </p>
                <a href="laporan?action=cetak&jenis=all" class="btn-print" target="_blank">
                    <i class="fa fa-print"></i> Preview & Cetak
                </a>
            </div>

            <div class="report-card animate-in">
                <div class="icon-wrapper">
                    <i class="fa fa-book-reader report-icon"></i>
                </div>
                <h3 class="card-title">Sedang Dipinjam</h3>
                <p class="card-desc">
                    Laporan spesifik menampilkan daftar buku yang saat ini masih berada di tangan peminjam (belum kembali).
                </p>
                <a href="laporan?action=cetak&jenis=dipinjam" class="btn-print" target="_blank">
                    <i class="fa fa-file-export"></i> Preview & Cetak
                </a>
            </div>

            <div class="report-card animate-in">
                <div class="icon-wrapper">
                    <i class="fa fa-check-circle report-icon"></i>
                </div>
                <h3 class="card-title">Riwayat Pengembalian</h3>
                <p class="card-desc">
                    Arsip data transaksi peminjaman yang telah selesai (buku sudah dikembalikan ke perpustakaan).
                </p>
                <a href="laporan?action=cetak&jenis=kembali" class="btn-print" target="_blank">
                    <i class="fa fa-history"></i> Preview & Cetak
                </a>
            </div>
            
        </div>
        <br><br><br>
    </div>
</body>
</html>