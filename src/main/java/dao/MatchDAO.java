package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Match;

public class MatchDAO {
	public List<Match> getAll() {
		List<Match> list = new ArrayList<>();
		String sql = "SELECT * FROM match_game ORDER BY ngayThiDau";
		try (Connection c = DBConnect.getConnection();
				PreparedStatement ps = c.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Match m = new Match();
				m.setMaTran(rs.getInt("maTran"));
				m.setDoiNha(rs.getString("doiNha"));
				m.setDoiKhach(rs.getString("doiKhach"));
				m.setNgayThiDau(rs.getDate("ngayThiDau"));
				m.setSanThiDau(rs.getString("sanThiDau"));
				m.setVongDau(rs.getString("vongDau"));
				m.setLoaiTran(rs.getString("loaiTran"));
				list.add(m);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}

	public Match findById(int maTran) {
		String sql = "SELECT * FROM match_game WHERE maTran=?";
		try (Connection c = DBConnect.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
			ps.setInt(1, maTran);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Match m = new Match();
					m.setMaTran(rs.getInt("maTran"));
					m.setDoiNha(rs.getString("doiNha"));
					m.setDoiKhach(rs.getString("doiKhach"));
					m.setNgayThiDau(rs.getDate("ngayThiDau"));
					m.setSanThiDau(rs.getString("sanThiDau"));
					m.setVongDau(rs.getString("vongDau"));
					m.setLoaiTran(rs.getString("loaiTran"));
					return m;
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	public boolean insert(Match m) {
		String sql = "INSERT INTO match_game(doiNha, doiKhach, ngayThiDau, sanThiDau, vongDau, loaiTran) VALUES(?,?,?,?,?,?)";
		try (Connection c = DBConnect.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
			ps.setString(1, m.getDoiNha());
			ps.setString(2, m.getDoiKhach());
			ps.setDate(3, m.getNgayThiDau());
			ps.setString(4, m.getSanThiDau());
			ps.setString(5, m.getVongDau());
			ps.setString(6, m.getLoaiTran());
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean update(Match m) {
		String sql = "UPDATE match_game SET doiNha=?, doiKhach=?, ngayThiDau=?, sanThiDau=?, vongDau=?, loaiTran=? WHERE maTran=?";
		try (Connection c = DBConnect.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
			ps.setString(1, m.getDoiNha());
			ps.setString(2, m.getDoiKhach());
			ps.setDate(3, m.getNgayThiDau());
			ps.setString(4, m.getSanThiDau());
			ps.setString(5, m.getVongDau());
			ps.setString(6, m.getLoaiTran());
			ps.setInt(7, m.getMaTran());
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean delete(int maTran) {
		String sql = "DELETE FROM match_game WHERE maTran=?";
		try (Connection c = DBConnect.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
			ps.setInt(1, maTran);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	
	public List<Match> getMatchesByDateAndStadium(String ngayThiDau, String sanThiDau) {
		List<Match> list = new ArrayList<>();
		if (ngayThiDau == null || sanThiDau == null || ngayThiDau.trim().isEmpty() || sanThiDau.trim().isEmpty()) {
			return list;
		}
		String sql = "SELECT * FROM match_game WHERE ngayThiDau = ? AND sanThiDau = ?";
		try (Connection c = DBConnect.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
			ps.setDate(1, java.sql.Date.valueOf(ngayThiDau));
			ps.setString(2, sanThiDau);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Match m = new Match();
					m.setMaTran(rs.getInt("maTran"));
					m.setDoiNha(rs.getString("doiNha"));
					m.setDoiKhach(rs.getString("doiKhach"));
					m.setNgayThiDau(rs.getDate("ngayThiDau"));
					m.setSanThiDau(rs.getString("sanThiDau"));
					m.setVongDau(rs.getString("vongDau"));
					m.setLoaiTran(rs.getString("loaiTran"));
					list.add(m);
				}
			}
		} catch (SQLException | IllegalArgumentException e) {
			e.printStackTrace();
		}
		return list;
	}
}