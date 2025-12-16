<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Riwayat Peminjaman - Perpustakaan Kampus</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Layout Grid Dashboard (Sama dengan Profil) */
        .dashboard-container { 
            display: flex; 
            max-width: 1200px; 
            margin: 40px auto; 
            gap: 30px; 
            padding: 0 20px;
        }

        /* --- SIDEBAR STYLING --- */
        .sidebar { 
            flex: 1; 
            background: white; 
            border-radius: 12px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); 
            height: fit-content; 
            overflow: hidden;
        }
        .sidebar-header {
            background: var(--primary-orange);
            padding: 30px 20px;
            text-align: center;
            color: white;
        }
        .user-avatar-large {
            width: 80px; height: 80px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            margin: 0 auto 15px;
            display: flex; align-items: center; justify-content: center;
            font-size: 36px; font-weight: bold; border: 2px solid rgba(255,255,255,0.5);
        }
        .sidebar-menu { padding: 10px 0; }
        .menu-item { 
            display: flex; align-items: center;
            padding: 15px 25px; 
            color: #555; 
            text-decoration: none; 
            transition: 0.3s; 
            font-weight: 500;
            border-left: 4px solid transparent;
        }
        .menu-item:hover { background: #fff5eb; color: var(--primary-orange); padding-left: 30px; }
        .menu-item.active { 
            background: #fff5eb; 
            color: var(--primary-orange); 
            border-left-color: var(--primary-orange); 
            font-weight: bold;
        }
        .menu-item i { margin-right: 15px; width: 20px; text-align: center; }

        /* --- CONTENT AREA --- */
        .content { 
            flex: 3; 
            background: white; 
            padding: 40px; 
            border-radius: 12px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); 
        }

        .profile-header {
            display: flex; align-items: center; gap: 20px;
            padding-bottom: 20px; border-bottom: 1px solid #eee; margin-bottom: 30px;
        }
        .profile-icon {
            width: 60px; height: 60px; background: #eef2f5; color: var(--text-dark);
            border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 24px;
        }
        .profile-title h2 { margin: 0; font-size: 24px; color: var(--text-dark); }
        .profile-title p { margin: 5px 0 0; color: #777; font-size: 14px; }

        /* --- TABLE STYLING --- */
        .custom-table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .custom-table th { 
            background: #f8f9fa; color: #666; font-weight: 700; 
            padding: 15px; text-align: left; font-size: 13px; text-transform: uppercase; letter-spacing: 0.5px;
            border-bottom: 2px solid #eee;
        }
        .custom-table td { 
            padding: 15px; border-bottom: 1px solid #eee; color: #333; font-size: 14px; vertical-align: middle;
        }
        .custom-table tr:hover { background-color: #fafafa; }
        
        /* Badges */
        .badge { padding: 6px 12px; border-radius: 20px; font-size: 11px; font-weight: bold; color: white; display: inline-block; letter-spacing: 0.5px;}
        .bg-orange { background-color: var(--primary-orange); box-shadow: 0 2px 5px rgba(230, 126, 34, 0.3); }
        .bg-green { background-color: #27ae60; box-shadow: 0 2px 5px rgba(39, 174, 96, 0.3); }

        /* Responsive */
        @media (max-width: 768px) {
            .dashboard-container { flex-direction: column; }
            .sidebar { margin-bottom: 20px; }
            .custom-table { display: block; overflow-x: auto; }
        }
    </style>
</head>
<body>
    
    <header>
        <div class="logo-area">
            <i class="fa fa-book-reader"></i> PERPUSTAKAAN KAMPUS
        </div>
        <nav class="nav-links">
            <a href="buku?action=home">HOME</a>
            <a href="login?action=logout" style="color:var(--brand-red);">LOGOUT</a>
        </nav>
    </header>

    <div class="dashboard-container">
        
        <div class="sidebar">
            <div class="sidebar-header">
                <div class="user-avatar-large">
                    ${sessionScope.userObj.namaLengkap.charAt(0)}
                </div>
                <h3 style="margin:0; font-size: 18px;">${sessionScope.userObj.namaLengkap}</h3>
                <span style="font-size: 12px; opacity: 0.8;">Member Perpustakaan</span>
            </div>
            
            <div class="sidebar-menu">
                <a href="user?action=history" class="menu-item active">
                    <i class="fa fa-history"></i> Riwayat Peminjaman
                </a>
                <a href="user?action=profile" class="menu-item">
                    <i class="fa fa-user-cog"></i> Edit Profil & Password
                </a>
                <div style="height: 1px; background: #eee; margin: 10px 20px;"></div>
                <a href="buku?action=home" class="menu-item">
                    <i class="fa fa-book"></i> Pinjam Buku Baru
                </a>
                <a href="login?action=logout" class="menu-item" style="color: #c0392b;">
                    <i class="fa fa-sign-out-alt"></i> Keluar Aplikasi
                </a>
            </div>
        </div>

        <div class="content">
            
            <div class="profile-header">
                <div class="profile-icon">
                    <i class="fa fa-list-alt"></i>
                </div>
                <div class="profile-title">
                    <h2>Riwayat Peminjaman</h2>
                    <p>Pantau status buku, tanggal pengembalian, dan denda Anda di sini.</p>
                </div>
            </div>

            <table class="custom-table">
                <thead>
                    <tr>
                        <th width="30%">Judul Buku</th>
                        <th width="20%">Tanggal Pinjam</th>
                        <th width="20%">Estimasi Kembali</th>
                        <th width="15%">Denda</th>
                        <th width="15%">Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${listPinjaman}">
                        <tr>
                            <td style="font-weight:bold; color:#2c3e50;">
                                <i class="fa fa-book" style="color:#aaa; margin-right:5px;"></i> ${p.judulBuku}
                            </td>
                            <td>${p.tanggalPinjam}</td>
                            <td style="color: #777;">
                                <i class="fa fa-calendar-alt"></i> +3 Hari
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.denda > 0}">
                                        <span style="color:#c0392b; font-weight:bold; background: #fadbd8; padding: 2px 8px; border-radius: 4px;">
                                            Rp ${p.denda}
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color:#27ae60;">-</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="badge ${p.status == 'dipinjam' ? 'bg-orange' : 'bg-green'}">
                                    ${p.status == 'dipinjam' ? 'DIPINJAM' : 'KEMBALI'}
                                </span>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty listPinjaman}">
                        <tr>
                            <td colspan="5" style="text-align:center; padding: 50px; color:#999;">
                                <i class="fa fa-folder-open" style="font-size: 40px; display:block; margin-bottom:15px; opacity: 0.5;"></i>
                                <p>Belum ada riwayat peminjaman buku.</p>
                                <a href="buku?action=home" style="color: var(--primary-orange); font-weight: bold; font-size: 13px;">Mulai Pinjam Sekarang &rarr;</a>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>