package model;

public class Team {
	private String maDoi;
	private String tenDoi;
	private String hlv;
	private String thongTinLienHe;

	public Team() {
	}

	public Team(String maDoi, String tenDoi, String hlv, String thongTinLienHe) {
		this.maDoi = maDoi;
		this.tenDoi = tenDoi;
		this.hlv = hlv;
		this.thongTinLienHe = thongTinLienHe;
	}

	public String getMaDoi() {
		return maDoi;
	}

	public void setMaDoi(String maDoi) {
		this.maDoi = maDoi;
	}

	public String getTenDoi() {
		return tenDoi;
	}

	public void setTenDoi(String tenDoi) {
		this.tenDoi = tenDoi;
	}

	public String getHlv() {
		return hlv;
	}

	public void setHlv(String hlv) {
		this.hlv = hlv;
	}

	public String getThongTinLienHe() {
		return thongTinLienHe;
	}

	public void setThongTinLienHe(String thongTinLienHe) {
		this.thongTinLienHe = thongTinLienHe;
	}
}
