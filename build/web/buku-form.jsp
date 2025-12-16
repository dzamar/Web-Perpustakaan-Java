<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Form Buku</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f4f4; /* Fallback color */
            /* Kita pakai background image dashboard agar terasa "di atasnya" */
            background-image: url('assets/background_dashboard_blur.jpg'); 
            background-size: cover;
            background-position: center;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }

        .overlay-blur {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(8px); /* Efek Kaca Buram */
            -webkit-backdrop-filter: blur(8px);
            z-index: 1;
        }

        /* --- FORM CARD STYLE --- */
        .form-card {
            position: relative;
            z-index: 2;
            background: white;
            width: 100%;
            max-width: 500px;
            border-radius: 12px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            animation: zoomIn 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            overflow: hidden;
        }

        @keyframes zoomIn {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        .form-header {
            background: linear-gradient(135deg, #e67e22, #d35400);
            padding: 20px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .form-header h2 { margin: 0; font-size: 20px; text-transform: uppercase; letter-spacing: 1px; }
        .close-btn { color: white; font-size: 24px; text-decoration: none; transition: 0.3s; }
        .close-btn:hover { transform: rotate(90deg); color: #f1c40f; }

        .form-body { padding: 30px; }

        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #555; font-size: 14px; }
        
        .input-wrapper { position: relative; }
        .input-wrapper i { position: absolute; top: 50%; left: 15px; transform: translateY(-50%); color: #aaa; }
        .input-wrapper input {
            width: 100%; padding: 12px 12px 12px 40px;
            border: 1px solid #ddd; border-radius: 6px; font-size: 14px; transition: 0.3s;
        }
        .input-wrapper input:focus {
            border-color: #e67e22; outline: none; box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }

        .btn-submit {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            color: white; border: none; border-radius: 6px;
            font-size: 16px; font-weight: bold; cursor: pointer;
            transition: 0.3s; margin-top: 10px;
            display: flex; align-items: center; justify-content: center; gap: 10px;
        }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(39, 174, 96, 0.4); }

    </style>
</head>
<body>

    <div class="overlay-blur"></div>

    <div class="form-card">
        
        <div class="form-header">
            <h2>
                <c:if test="${buku != null}"><i class="fa fa-edit"></i> Edit Buku</c:if>
                <c:if test="${buku == null}"><i class="fa fa-plus-circle"></i> Tambah Buku</c:if>
            </h2>
            <a href="buku?action=list" class="close-btn" title="Batal">&times;</a>
        </div>

        <div class="form-body">
            <form action="buku" method="post">
                <c:if test="${buku != null}">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="${buku.id}">
                </c:if>
                <c:if test="${buku == null}">
                    <input type="hidden" name="action" value="insert">
                </c:if>

                <div class="form-group">
                    <label>Judul Buku</label>
                    <div class="input-wrapper">
                        <i class="fa fa-book"></i>
                        <input type="text" name="judul" value="${buku.judul}" required placeholder="Masukkan judul buku...">
                    </div>
                </div>

                <div class="form-group">
                    <label>Pengarang</label>
                    <div class="input-wrapper">
                        <i class="fa fa-user-edit"></i>
                        <input type="text" name="pengarang" value="${buku.pengarang}" required placeholder="Nama pengarang...">
                    </div>
                </div>

                <div class="form-group">
                    <label>Stok Tersedia</label>
                    <div class="input-wrapper">
                        <i class="fa fa-cubes"></i>
                        <input type="number" name="stok" value="${buku.stok}" required min="0" placeholder="Jumlah stok...">
                    </div>
                </div>

                <div class="form-group">
                    <label>Nama File Gambar (Opsional)</label>
                    <div class="input-wrapper">
                        <i class="fa fa-image"></i>
                        <input type="text" name="gambar" value="${buku.gambar}" placeholder="Contoh: laskar.jpg">
                    </div>
                    <small style="color:#888; font-size:11px; margin-top:5px; display:block;">*Pastikan file gambar sudah ada di folder <b>assets</b>.</small>
                </div>

                <button type="submit" class="btn-submit">
                    <i class="fa fa-save"></i> SIMPAN DATA
                </button>
            </form>
        </div>
    </div>

</body>
</html>