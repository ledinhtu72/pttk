package model;

import java.sql.Date;

public class Match {

    private int maTran;
    private String doiNha;
    private String doiKhach;
    private Date ngayThiDau;
    private String sanThiDau;
    private String vongDau;
    private String loaiTran;

    public Match() {
    }

    public Match(int maTran, String doiNha, String doiKhach, Date ngayThiDau,
                 String sanThiDau, String vongDau, String loaiTran) {
        this.maTran = maTran;
        this.doiNha = doiNha;
        this.doiKhach = doiKhach;
        this.ngayThiDau = ngayThiDau;
        this.sanThiDau = sanThiDau;
        this.vongDau = vongDau;
        this.loaiTran = loaiTran;
    }

    public int getMaTran() {
        return maTran;
    }

    public void setMaTran(int maTran) {
        this.maTran = maTran;
    }

    public String getDoiNha() {
        return doiNha;
    }

    public void setDoiNha(String doiNha) {
        this.doiNha = doiNha;
    }

    public String getDoiKhach() {
        return doiKhach;
    }

    public void setDoiKhach(String doiKhach) {
        this.doiKhach = doiKhach;
    }

    public Date getNgayThiDau() {
        return ngayThiDau;
    }

    public void setNgayThiDau(Date ngayThiDau) {
        this.ngayThiDau = ngayThiDau;
    }

    public String getSanThiDau() {
        return sanThiDau;
    }

    public void setSanThiDau(String sanThiDau) {
        this.sanThiDau = sanThiDau;
    }

    public String getVongDau() {
        return vongDau;
    }

    public void setVongDau(String vongDau) {
        this.vongDau = vongDau;
    }

    public String getLoaiTran() {
        return loaiTran;
    }

    public void setLoaiTran(String loaiTran) {
        this.loaiTran = loaiTran;
    }
}
