<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Manajemen Buku</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* --- ANIMASI (Sama seperti Peminjaman List) --- */
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .animate-in {
            animation: fadeInUp 0.6s ease-out forwards;
            opacity: 0; 
        }

        /* Delay animasi tiap baris tabel */
        tbody tr:nth-child(1) { animation-delay: 0.1s; }
        tbody tr:nth-child(2) { animation-delay: 0.2s; }
        tbody tr:nth-child(3) { animation-delay: 0.3s; }
        tbody tr:nth-child(4) { animation-delay: 0.4s; }
        tbody tr:nth-child(5) { animation-delay: 0.5s; }

        /* --- TABLE STYLING --- */
        .admin-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border-radius: 12px;
            overflow: hidden;
            margin-top: 20px;
        }
        .admin-table th {
            background-color: #f8f9fa;
            color: #444;
            font-weight: 800;
            text-transform: uppercase;
            font-size: 12px;
            padding: 18px;
            text-align: left;
            border-bottom: 2px solid #e67e22; /* Aksen Orange */
        }
        .admin-table td {
            padding: 18px;
            border-bottom: 1px solid #f0f0f0;
            color: #555;
            font-size: 14px;
            vertical-align: middle;
            transition: background 0.2s;
        }
        .admin-table tr:hover td {
            background-color: #fffbf7; /* Highlight orange tipis saat hover */
        }

        /* --- BUTTONS --- */
        .btn-action {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 8px 12px; border-radius: 6px;
            text-decoration: none; font-size: 12px; font-weight: bold;
            transition: all 0.3s;
        }
        .btn-edit { background-color: #3498db; color: white; }
        .btn-edit:hover { background-color: #2980b9; transform: translateY(-2px); }
        
        .btn-delete { background-color: #e74c3c; color: white; }
        .btn-delete:hover { background-color: #c0392b; transform: translateY(-2px); }

        .toolbar { margin-bottom: 20px; display: flex; gap: 10px; }
        
        .btn-toolbar { 
            padding: 10px 20px; 
            text-decoration: none; 
            border-radius: 30px; 
            display: inline-flex; align-items: center; gap: 8px;
            font-weight: bold; font-size: 13px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        .btn-add { background: linear-gradient(135deg, #2ecc71, #27ae60); color: white; }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 6px 12px rgba(46, 204, 113, 0.4); }

        .btn-report { background: linear-gradient(135deg, #95a5a6, #7f8c8d); color: white; }
        .btn-report:hover { transform: translateY(-2px); box-shadow: 0 6px 12px rgba(127, 140, 141, 0.4); }

        /* Badge Stok */
        .badge-stok {
            padding: 5px 10px; border-radius: 20px; font-size: 11px; font-weight: bold;
        }
        .stok-aman { background: #d4edda; color: #155724; }
        .stok-habis { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
    
    <header>
        <div class="logo-area">ADMIN PANEL</div>
        <nav class="nav-links">
            <a href="buku?action=home" target="_blank"><i class="fa fa-globe"></i> LIHAT WEB</a>
            
            <a href="buku?action=list" style="font-weight:bold; border-bottom: 2px solid #e67e22;">DATA BUKU</a>
            
            <a href="peminjaman?action=list">DATA PEMINJAMAN</a>
            <a href="laporan?action=menu">PUSAT LAPORAN</a>
            
            <a href="login?action=logout" style="color:red;"><i class="fa fa-sign-out-alt"></i> LOGOUT</a>
        </nav>
    </header>

    <div class="container animate-in">
        
        <div class="section-title" style="text-align: left; margin-top: 30px; display: flex; justify-content: space-between; align-items: center;">
            <div>
                <h3 style="font-size: 24px; color: #2c3e50;">Manajemen Koleksi Buku</h3>
                <p style="color: #666; font-size: 14px; margin-top:5px;">Tambah, edit, dan hapus data buku perpustakaan.</p>
            </div>
            <div style="background: white; padding: 10px 20px; border-radius: 30px; font-size: 14px; font-weight: bold; color: #555; box-shadow: 0 4px 10px rgba(0,0,0,0.05); border: 1px solid #eee;">
                <i class="fa fa-book" style="color: var(--primary-orange);"></i> Total Judul: ${listBuku.size()}
            </div>
        </div>

        <div class="toolbar animate-in">
            <a href="buku?action=new" class="btn-toolbar btn-add">
                <i class="fa fa-plus-circle"></i> Tambah Buku Baru
            </a>
            <a href="laporan?action=menu" class="btn-toolbar btn-report">
                <i class="fa fa-print"></i> Pusat Laporan
            </a>
        </div>

        <table class="admin-table">
            <thead>
                <tr>
                    <th width="5%">ID</th>
                    <th width="30%">Judul Buku</th>
                    <th width="20%">Pengarang</th>
                    <th width="15%">Stok</th>
                    <th width="15%">Cover</th>
                    <th width="15%">Aksi</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="buku" items="${listBuku}">
                    <tr class="animate-in">
                        <td><span style="color:#aaa; font-size:12px;">#${buku.id}</span></td>
                        <td style="font-weight: bold; color: #2c3e50;">
                            <i class="fa fa-book" style="color:#ccc; margin-right:8px;"></i>${buku.judul}
                        </td>
                        <td>${buku.pengarang}</td>
                        <td>
                            <span class="badge-stok ${buku.stok > 0 ? 'stok-aman' : 'stok-habis'}">
                                <i class="fa ${buku.stok > 0 ? 'fa-check' : 'fa-times'}"></i> 
                                ${buku.stok} Pcs
                            </span>
                        </td>
                        <td style="font-size: 12px; color: #777;">
                            <i class="fa fa-image" style="margin-right:5px;"></i> ${buku.gambar}
                        </td>
                        <td>
                            <a href="buku?action=edit&id=${buku.id}" class="btn-action btn-edit" title="Edit Data">
                                <i class="fa fa-edit"></i> Edit
                            </a>
                            <a href="buku?action=delete&id=${buku.id}" class="btn-action btn-delete" onclick="return confirm('Yakin ingin menghapus buku ini?');" title="Hapus Data">
                                <i class="fa fa-trash"></i> Hapus
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                
                <c:if test="${empty listBuku}">
                    <tr>
                        <td colspan="6" style="text-align: center; padding: 50px; color: #999;">
                            <i class="fa fa-box-open" style="font-size: 40px; margin-bottom: 15px; display: block; opacity: 0.3;"></i>
                            Tidak ada data buku. Silakan klik "Tambah Buku Baru".
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
        <br><br>
    </div>
</body>
</html>