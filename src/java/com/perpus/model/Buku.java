package com.perpus.model;

public class Buku {
    private int id;
    private String judul;
    private String pengarang;
    private int stok;
    private String gambar;

    public Buku() {}

    public Buku(int id, String judul, String pengarang, int stok, String gambar) {
        this.id = id;
        this.judul = judul;
        this.pengarang = pengarang;
        this.stok = stok;
        this.gambar = gambar;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getJudul() { return judul; }
    public void setJudul(String judul) { this.judul = judul; }
    public String getPengarang() { return pengarang; }
    public void setPengarang(String pengarang) { this.pengarang = pengarang; }
    public int getStok() { return stok; }
    public void setStok(int stok) { this.stok = stok; }
    public String getGambar() { return gambar; }
    public void setGambar(String gambar) { this.gambar = gambar; }
}