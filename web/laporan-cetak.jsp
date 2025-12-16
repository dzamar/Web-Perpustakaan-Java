<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cetak Laporan</title>
    <style>
        body { font-family: 'Times New Roman', serif; background: #555; margin: 0; padding: 20px; }
        
        /* Tampilan Kertas A4 */
        .paper {
            background: white; width: 210mm; min-height: 297mm; margin: 0 auto;
            padding: 20mm; box-shadow: 0 0 10px rgba(0,0,0,0.5); box-sizing: border-box; position: relative;
        }

        /* Header Laporan */
        .header-laporan { text-align: center; border-bottom: 3px double black; padding-bottom: 10px; margin-bottom: 20px; }
        .header-laporan h1 { margin: 0; font-size: 24px; text-transform: uppercase; letter-spacing: 2px; }
        .header-laporan p { margin: 5px 0 0; font-size: 14px; }

        /* Kotak Statistik */
        .stats-box { border: 1px solid black; padding: 10px; margin-bottom: 20px; display: flex; justify-content: space-around; }
        .stats-item { text-align: center; }
        .stats-val { font-weight: bold; font-size: 18px; }

        /* Tabel Laporan */
        .table-laporan { width: 100%; border-collapse: collapse; margin-top: 10px; font-size: 12px; }
        .table-laporan th, .table-laporan td { border: 1px solid black; padding: 5px 8px; }
        .table-laporan th { background-color: #eee; text-align: center; }

        /* Tanda Tangan */
        .footer-sign { float: right; margin-top: 50px; text-align: center; width: 200px; }
        .sign-space { height: 70px; }

        /* Tombol Aksi (Tidak ikut tercetak) */
        .action-bar { text-align: center; margin-bottom: 20px; }
        .btn { padding: 10px 20px; cursor: pointer; border: none; font-weight: bold; border-radius: 4px; }
        .btn-back { background: #e74c3c; color: white; text-decoration: none; margin-right: 10px;}
        .btn-print { background: #27ae60; color: white; }

        /* PENGATURAN CETAK (PRINT CSS) */
        @media print {
            body { background: white; padding: 0; }
            .paper { box-shadow: none; width: 100%; margin: 0; padding: 0; }
            .action-bar { display: none !important; } /* Sembunyikan tombol saat print */
        }
    </style>
</head>
<body>

    <div class="action-bar">
        <a href="laporan?action=menu" class="btn btn-back">Kembali</a>
        <button onclick="window.print()" class="btn btn-print">CETAK PDF / PRINT</button>
    </div>

    <div class="paper">
        
        <div class="header-laporan">
            <h1>PERPUSTAKAAN KAMPUS</h1>
            <p>Jl. Pendidikan No. 123, Kota Pelajar, Indonesia</p>
            <p>Telp: (021) 555-9999 | Email: perpus@kampus.ac.id</p>
        </div>

        <h3 style="text-align: center; text-decoration: underline;">${judulLaporan}</h3>
        <p>Tanggal Cetak: <%= new SimpleDateFormat("dd MMMM yyyy").format(new Date()) %></p>

        <div class="stats-box">
            <div class="stats-item">
                <div>Total Judul Buku</div>
                <div class="stats-val">${stats.total_judul}</div>
            </div>
            <div class="stats-item">
                <div>Stok Tersedia</div>
                <div class="stats-val">${stats.total_stok_tersedia}</div>
            </div>
            <div class="stats-item">
                <div>Sedang Dipinjam</div>
                <div class="stats-val">${stats.total_dipinjam}</div>
            </div>
        </div>

        <h4>Detail Data:</h4>
        <table class="table-laporan">
            <thead>
                <tr>
                    <th width="5%">No</th>
                    <th>Nama Peminjam</th>
                    <th>Judul Buku</th>
                    <th width="15%">Tgl Pinjam</th>
                    <th width="15%">Tgl Kembali</th>
                    <th width="10%">Status</th>
                    <th width="10%">Denda</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="p" items="${listData}" varStatus="status">
                    <tr>
                        <td style="text-align: center;">${status.index + 1}</td>
                        <td>${p.namaUser}</td>
                        <td>${p.judulBuku}</td>
                        <td style="text-align: center;">${p.tanggalPinjam}</td>
                        <td style="text-align: center;">${p.tanggalKembali != null ? p.tanggalKembali : '-'}</td>
                        <td style="text-align: center;">${p.status}</td>
                        <td style="text-align: right;">
                            ${p.denda > 0 ? p.denda : '-'}
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listData}">
                    <tr><td colspan="7" style="text-align:center;">Tidak ada data.</td></tr>
                </c:if>
            </tbody>
        </table>

        <div class="footer-sign">
            <p>Mengetahui,</p>
            <p>Kepala Perpustakaan</p>
            <div class="sign-space"></div>
            <p><b>( ..................................... )</b></p>
            <p>NIP. 1988200021 1 001</p>
        </div>
    </div>

</body>
</html>