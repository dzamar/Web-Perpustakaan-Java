package com.perpus.model;

import java.sql.Date;

public class Peminjaman {
    private int id;
    private int userId;
    private int bukuId;
    private String namaUser; // Untuk display di Admin
    private String judulBuku; // Untuk display di Admin
    private Date tanggalPinjam;
    private Date tanggalKembali;
    private String status;
    private int denda;

    public Peminjaman() {}

    public Peminjaman(int id, int userId, int bukuId, String namaUser, String judulBuku, Date tanggalPinjam, Date tanggalKembali, String status, int denda) {
        this.id = id;
        this.userId = userId;
        this.bukuId = bukuId;
        this.namaUser = namaUser;
        this.judulBuku = judulBuku;
        this.tanggalPinjam = tanggalPinjam;
        this.tanggalKembali = tanggalKembali;
        this.status = status;
        this.denda = denda;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getBukuId() { return bukuId; }
    public void setBukuId(int bukuId) { this.bukuId = bukuId; }
    public String getNamaUser() { return namaUser; }
    public void setNamaUser(String namaUser) { this.namaUser = namaUser; }
    public String getJudulBuku() { return judulBuku; }
    public void setJudulBuku(String judulBuku) { this.judulBuku = judulBuku; }
    public Date getTanggalPinjam() { return tanggalPinjam; }
    public void setTanggalPinjam(Date tanggalPinjam) { this.tanggalPinjam = tanggalPinjam; }
    public Date getTanggalKembali() { return tanggalKembali; }
    public void setTanggalKembali(Date tanggalKembali) { this.tanggalKembali = tanggalKembali; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public int getDenda() { return denda; }
    public void setDenda(int denda) { this.denda = denda; }
}