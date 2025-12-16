<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Login - Perpustakaan Kampus</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="login-body">

    <div class="login-overlay"></div>

    <div class="login-card">
        
        <a href="buku?action=home" class="btn-close-login" title="Kembali ke Home">&times;</a>

        <div class="login-icon-top">
            <i class="fa fa-book-reader"></i>
        </div>

        <div class="login-header">
            <h2>Selamat Datang</h2>
            <p>Silakan login untuk mengakses layanan perpustakaan.</p>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="error-msg">
                <i class="fa fa-exclamation-circle"></i> 
                <span><c:out value="${errorMessage}" /></span>
            </div>
        </c:if>

        <form action="login" method="post">
            
            <div class="input-group">
                <label>Username</label>
                <div class="input-wrapper">
                    <i class="fa fa-user"></i>
                    <input type="text" name="username" placeholder="Masukkan username..." required autocomplete="off">
                </div>
            </div>

            <div class="input-group">
                <label>Password</label>
                <div class="input-wrapper">
                    <i class="fa fa-lock"></i>
                    <input type="password" name="password" placeholder="Masukkan password..." required>
                </div>
            </div>

            <button type="submit" class="btn-login-full">MASUK SEKARANG</button>

            <div style="margin-top: 20px; font-size: 13px; color: #777;">
                Belum punya akun? <a href="#" style="color: var(--primary-orange); text-decoration: none; font-weight: bold;">Hubungi Admin</a>
            </div>
        </form>
    </div>

</body>
</html>