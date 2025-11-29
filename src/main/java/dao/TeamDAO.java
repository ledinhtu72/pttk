package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Team;

public class TeamDAO {

	// Lấy danh sách tất cả đội bóng
	public List<Team> getAll() {
		List<Team> list = new ArrayList<>();
		try {
			Connection conn = DBConnect.getConnection();
			String sql = "SELECT maDoi, tenDoi, hlv, thongTinLienHe FROM team";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Team t = new Team(rs.getString("maDoi"), rs.getString("tenDoi"), rs.getString("hlv"),
						rs.getString("thongTinLienHe"));
				list.add(t);
			}
			rs.close();
			ps.close();
			conn.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	
	public Team getTeamById(String maDoi) {
		Team t = null;
		try {
			Connection conn = DBConnect.getConnection();
			String sql = "SELECT maDoi, tenDoi, hlv, thongTinLienHe FROM team WHERE maDoi = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, maDoi);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				t = new Team(rs.getString("maDoi"), rs.getString("tenDoi"), rs.getString("hlv"),
						rs.getString("thongTinLienHe"));
			}
			rs.close();
			ps.close();
			conn.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return t;
	}

	
	public boolean addTeam(Team t) {
		try {
			Connection conn = DBConnect.getConnection();
			String sql = "INSERT INTO team(maDoi, tenDoi, hlv, thongTinLienHe) VALUES (?, ?, ?, ?)";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, t.getMaDoi());
			ps.setString(2, t.getTenDoi());
			ps.setString(3, t.getHlv());
			ps.setString(4, t.getThongTinLienHe());
			int n = ps.executeUpdate();
			ps.close();
			conn.close();
			return n > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	
	public boolean updateTeam(Team t) {
		try {
			Connection conn = DBConnect.getConnection();
			String sql = "UPDATE team SET tenDoi = ?, hlv = ?, thongTinLienHe = ? WHERE maDoi = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, t.getTenDoi());
			ps.setString(2, t.getHlv());
			ps.setString(3, t.getThongTinLienHe());
			ps.setString(4, t.getMaDoi());
			int n = ps.executeUpdate();
			ps.close();
			conn.close();
			return n > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}


	public boolean deleteTeam(String maDoi) {
		try {
			Connection conn = DBConnect.getConnection();
			String sql = "DELETE FROM team WHERE maDoi = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, maDoi);
			int n = ps.executeUpdate();
			ps.close();
			conn.close();
			return n > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

}
