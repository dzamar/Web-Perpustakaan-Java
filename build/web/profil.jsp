<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Edit Profil - Perpustakaan Kampus</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Layout Grid Dashboard */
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

        /* Form Styling */
        .form-grid { display: grid; gap: 25px; max-width: 700px; }
        
        .form-group label { 
            display: block; margin-bottom: 8px; font-weight: 600; color: #444; font-size: 14px; 
        }
        
        .input-with-icon { position: relative; }
        .input-with-icon i {
            position: absolute; top: 50%; left: 15px; transform: translateY(-50%); color: #aaa;
        }
        .input-with-icon input {
            width: 100%; padding: 12px 12px 12px 45px;
            border: 1px solid #ddd; border-radius: 8px; font-size: 15px; transition: 0.3s;
        }
        .input-with-icon input:focus {
            border-color: var(--primary-orange); outline: none; box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }
        .input-disabled { background-color: #f9f9f9; color: #777; cursor: not-allowed; }

        .btn-save {
            background: var(--primary-orange); color: white; border: none;
            padding: 12px 30px; border-radius: 8px; font-weight: bold; font-size: 15px;
            cursor: pointer; transition: 0.3s; display: inline-flex; align-items: center; gap: 10px;
            width: fit-content; margin-top: 10px;
        }
        .btn-save:hover { background: #d35400; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(230, 126, 34, 0.3); }

        /* Responsive */
        @media (max-width: 768px) {
            .dashboard-container { flex-direction: column; }
            .sidebar { margin-bottom: 20px; }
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
                <a href="user?action=history" class="menu-item">
                    <i class="fa fa-history"></i> Riwayat Peminjaman
                </a>
                <a href="user?action=profile" class="menu-item active">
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
                    <i class="fa fa-user-shield"></i>
                </div>
                <div class="profile-title">
                    <h2>Pengaturan Akun</h2>
                    <p>Perbarui kata sandi Anda secara berkala untuk keamanan akun.</p>
                </div>
            </div>

            <c:if test="${not empty msg}">
                <div style="background:#d4edda; color:#155724; padding:15px; margin-bottom:25px; border-radius:8px; border-left: 5px solid #28a745; display:flex; align-items:center; gap:10px;">
                    <i class="fa fa-check-circle"></i> ${msg}
                </div>
            </c:if>
            <c:if test="${not empty error}">
                <div style="background:#f8d7da; color:#721c24; padding:15px; margin-bottom:25px; border-radius:8px; border-left: 5px solid #dc3545; display:flex; align-items:center; gap:10px;">
                    <i class="fa fa-exclamation-triangle"></i> ${error}
                </div>
            </c:if>

            <form action="user" method="post" class="form-grid">
                <input type="hidden" name="action" value="changePassword">
                
                <div class="form-group">
                    <label>Nama Lengkap</label>
                    <div class="input-with-icon">
                        <i class="fa fa-user"></i>
                        <input type="text" value="${sessionScope.userObj.namaLengkap}" disabled class="input-disabled">
                    </div>
                    <small style="color:#888; margin-top:5px; display:block; font-size:12px;">*Nama tidak dapat diubah. Hubungi admin untuk perubahan data diri.</small>
                </div>

                <div style="border-top: 1px dashed #ddd; margin: 10px 0;"></div>

                <div class="form-group">
                    <label>Password Lama</label>
                    <div class="input-with-icon">
                        <i class="fa fa-lock"></i>
                        <input type="password" name="oldPass" required placeholder="Masukkan password saat ini...">
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Password Baru</label>
                    <div class="input-with-icon">
                        <i class="fa fa-key"></i>
                        <input type="password" name="newPass" required placeholder="Buat password baru...">
                    </div>
                </div>

                <div>
                    <button type="submit" class="btn-save">
                        <i class="fa fa-save"></i> SIMPAN PERUBAHAN
                    </button>
                </div>
            </form>
        </div>
    </div>

</body>
</html>