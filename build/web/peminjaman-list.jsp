<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Data Peminjaman</title>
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
            opacity: 0; /* Mulai dari invisible */
        }

        /* Delay animasi tiap baris tabel agar muncul bergantian */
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
            box-shadow: 0 10px 30px rgba(0,0,0,0.08); /* Shadow lebih lembut */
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
        
        /* Badges */
        .badge {
            padding: 6px 12px;
            border-radius: 30px;
            font-size: 11px;
            font-weight: 700;
            color: white;
            display: inline-flex; align-items: center; gap: 5px;
            text-transform: uppercase; letter-spacing: 0.5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .badge-orange { background: linear-gradient(135deg, #e67e22, #d35400); }
        .badge-green { background: linear-gradient(135deg, #27ae60, #2ecc71); }

        /* Buttons */
        .btn-action {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 8px 14px; border-radius: 6px;
            text-decoration: none; font-size: 12px; font-weight: bold;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        .btn-return {
            background-color: #3498db; color: white;
        }
        .btn-return:hover {
            background-color: #2980b9; transform: scale(1.05);
            box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
        }
        .btn-undo {
            background-color: #f1c40f; color: #7f6000;
            margin-left: 8px;
        }
        .btn-undo:hover {
            background-color: #f39c12; color: white; transform: rotate(-10deg);
        }
        
        .denda-text { color: #c0392b; font-weight: bold; background: #fadbd8; padding: 2px 8px; border-radius: 4px; font-size: 12px; }
    </style>
</head>
<body>
    
    <header>
        <div class="logo-area">ADMIN PANEL</div>
        <nav class="nav-links">
            <a href="buku?action=home" target="_blank"><i class="fa fa-globe"></i> LIHAT WEB</a>
            
            <a href="buku?action=list">DATA BUKU</a>
            
            <a href="peminjaman?action=list" style="font-weight:bold; border-bottom: 2px solid #e67e22;">DATA PEMINJAMAN</a>
            
            <a href="laporan?action=menu">PUSAT LAPORAN</a>
            
            <a href="login?action=logout" style="color:red;"><i class="fa fa-sign-out-alt"></i> LOGOUT</a>
        </nav>
    </header>

    <div class="container animate-in">
        
        <div class="section-title" style="text-align: left; margin-top: 30px; display: flex; justify-content: space-between; align-items: center;">
            <div>
                <h3 style="font-size: 24px; color: #2c3e50;">Monitoring Peminjaman</h3>
                <p style="color: #666; font-size: 14px; margin-top:5px;">Kelola status peminjaman, denda, dan pengembalian buku.</p>
            </div>
            <div style="background: white; padding: 10px 20px; border-radius: 30px; font-size: 14px; font-weight: bold; color: #555; box-shadow: 0 4px 10px rgba(0,0,0,0.05); border: 1px solid #eee;">
                <i class="fa fa-exchange-alt" style="color: var(--primary-orange);"></i> Transaksi: ${listPeminjaman.size()}
            </div>
        </div>

        <% if("undo".equals(request.getParameter("msg"))) { %>
            <div style="background: #fff3cd; color: #856404; padding: 10px 15px; border-radius: 6px; margin-bottom: 20px; border-left: 4px solid #ffeeba; animation: fadeInUp 0.5s;">
                <i class="fa fa-undo"></i> Tindakan berhasil dibatalkan. Status buku kembali "Dipinjam".
            </div>
        <% } %>
        
        <table class="admin-table">
            <thead>
                <tr>
                    <th width="5%">ID</th>
                    <th width="20%">Peminjam</th>
                    <th width="25%">Judul Buku</th>
                    <th width="15%">Waktu</th>
                    <th width="15%">Status</th>
                    <th width="10%">Denda</th>
                    <th width="10%">Aksi</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="p" items="${listPeminjaman}">
                    <tr class="animate-in">
                        <td><span style="color:#aaa; font-size:12px;">#${p.id}</span></td>
                        <td style="font-weight: 600; color: #2c3e50;">
                            <div style="display:flex; align-items:center; gap:8px;">
                                <div style="width:25px; height:25px; background:#eee; border-radius:50%; display:flex; align-items:center; justify-content:center; color:#888; font-size:10px;">
                                    <i class="fa fa-user"></i>
                                </div>
                                ${p.namaUser}
                            </div>
                        </td>
                        <td>${p.judulBuku}</td>
                        <td>
                            <div style="font-size: 12px; color: #888; margin-bottom: 2px;">Pinjam: ${p.tanggalPinjam}</div>
                            <div style="font-size: 12px; font-weight: bold; color: ${p.tanggalKembali != null ? '#27ae60' : '#e67e22'};">
                                ${p.tanggalKembali != null ? 'Kembali: ' : 'Batas: '} 
                                ${p.tanggalKembali != null ? p.tanggalKembali : '+3 Hari'}
                            </div>
                        </td>
                        <td>
                            <span class="badge ${p.status == 'dipinjam' ? 'badge-orange' : 'badge-green'}">
                                <i class="fa ${p.status == 'dipinjam' ? 'fa-clock' : 'fa-check'}"></i>
                                ${p.status == 'dipinjam' ? 'DIPINJAM' : 'KEMBALI'}
                            </span>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${p.denda > 0}">
                                    <span class="denda-text">Rp ${p.denda}</span>
                                </c:when>
                                <c:otherwise>
                                    <span style="color:#ccc; font-size: 20px;">-</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${p.status == 'dipinjam'}">
                                    <a href="peminjaman?action=kembali&id=${p.id}&bukuId=${p.bukuId}&denda=${p.denda}" 
                                       onclick="return confirm('Konfirmasi pengembalian buku ini? \n\nNama: ${p.namaUser}\nDenda Final: Rp ${p.denda}')"
                                       class="btn-action btn-return" title="Proses Pengembalian">
                                       <i class="fa fa-check-square"></i> Return
                                    </a>
                                </c:when>
                                <c:when test="${p.status == 'kembali'}">
                                    <div style="display:flex; align-items:center;">
                                        <div style="color: #27ae60; font-weight: bold; font-size: 12px; display: flex; align-items: center; gap: 5px;">
                                            <i class="fa fa-check-circle"></i> Selesai
                                        </div>
                                        
                                        <a href="peminjaman?action=undo&id=${p.id}&bukuId=${p.bukuId}" 
                                           onclick="return confirm('Batalkan pengembalian ini? \nStatus akan kembali menjadi DIPINJAM.')"
                                           class="btn-action btn-undo" title="Batalkan Aksi (Salah Pencet)">
                                           <i class="fa fa-undo-alt"></i>
                                        </a>
                                    </div>
                                </c:when>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                
                <c:if test="${empty listPeminjaman}">
                    <tr>
                        <td colspan="7" style="text-align: center; padding: 60px; color: #999;">
                            <i class="fa fa-folder-open" style="font-size: 50px; margin-bottom: 15px; display: block; opacity: 0.3;"></i>
                            Tidak ada data peminjaman saat ini.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
        <br><br>
    </div>
</body>
</html>