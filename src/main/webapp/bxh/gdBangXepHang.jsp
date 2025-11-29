<%@ page import="dao.RankDAO,model.Rank,java.util.*"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
RankDAO dao = new RankDAO();
List<Rank> list = dao.getRankingRandom();
String teamParam = request.getParameter("team");
Rank selectedTeam = null;
if (teamParam != null && !teamParam.isEmpty()) {
    // Search in list for the team
    for (Rank r : list) {
        if (r.getTenDoi().equals(teamParam)) {
            selectedTeam = r;
            break;
        }
    }
}
%>

<style>
    .league-container {
        background-color: #e6f3ff;
        border: 2px solid #b3d9ff;
        border-radius: 8px;
        padding: 15px;
        margin: 20px 0;
        font-family: Arial, sans-serif;
        font-size: 14px;
    }
    .league-title {
        text-align: center;
        font-size: 18px;
        font-weight: bold;
        color: #333;
        margin-bottom: 10px;
    }
    .round-selector {
        margin-bottom: 10px;
        text-align: left;
    }
    .round-selector label {
        font-weight: bold;
        margin-right: 5px;
    }
    .round-selector select {
        padding: 4px 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
        background-color: white;
    }
    .ranking-table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
        border: 1px solid #ddd;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .ranking-table th,
    .ranking-table td {
        padding: 8px 6px;
        text-align: center;
        border: 1px solid #ddd;
    }
    .ranking-table th {
        background-color: #f0f8ff;
        font-weight: bold;
        color: #333;
    }
    .ranking-table td.team {
        text-align: left;
        font-weight: bold;
        padding-left: 10px;
    }
    .ranking-table td.position {
        background-color: #f9f9f9;
        font-weight: bold;
    }
    .ranking-table tr:nth-child(even) {
        background-color: #f9f9f9;
    }
    .ranking-table tr:hover {
        background-color: #f0f8ff;
    }
    .detail-link {
        color: #007bff;
        text-decoration: none;
        font-weight: bold;
    }
    .detail-link:hover {
        text-decoration: underline;
    }
    .back-button {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 10px 20px;
        font-size: 14px;
        font-weight: bold;
        border-radius: 4px;
        cursor: pointer;
        margin-top: 10px;
        display: block;
        width: 100px;
        margin: 10px auto;
    }
    .back-button:hover {
        background-color: #218838;
    }

    /* Detail View Styles */
    .detail-container {
        background-color: #e6f3ff;
        border: 2px solid #b3d9ff;
        border-radius: 8px;
        padding: 20px;
        margin: 20px 0;
        font-family: Arial, sans-serif;
        font-size: 14px;
    }
    .detail-title {
        text-align: center;
        font-size: 20px;
        font-weight: bold;
        color: #333;
        margin-bottom: 15px;
    }
    .detail-info {
        background-color: white;
        border: 1px solid #ddd;
        border-radius: 4px;
        padding: 15px;
        margin-bottom: 20px;
    }
    .detail-row {
        display: flex;
        justify-content: space-between;
        margin-bottom: 10px;
        padding: 5px;
    }
    .detail-row label {
        font-weight: bold;
        color: #555;
    }
    .detail-row span {
        color: #333;
    }
    .matches-section {
        margin-top: 20px;
    }
    .matches-title {
        font-weight: bold;
        margin-bottom: 10px;
        color: #333;
    }
    .matches-table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
        border: 1px solid #ddd;
    }
    .matches-table th,
    .matches-table td {
        padding: 8px;
        text-align: center;
        border: 1px solid #ddd;
    }
    .matches-table th {
        background-color: #f0f8ff;
        font-weight: bold;
    }
</style>

<div class="league-container">
    <% if (selectedTeam != null) { %>
        <!-- Detail View -->
        <div class="detail-container">
            <div class="detail-title">Chi tiết đội bóng</div>
            <div class="detail-info">
                <div class="detail-row">
                    <label>Tên đội:</label>
                    <span><%= selectedTeam.getTenDoi() %></span>
                </div>
                <div class="detail-row">
                    <label>HLV:</label>
                    <span>Lê Hữu Nam</span> <!-- Placeholder; add getCoach() to Rank if needed -->
                </div>
                <div class="detail-row">
                    <label>Tổng số trận:</label>
                    <span><%= selectedTeam.getPlayed() %></span>
                </div>
                <div class="detail-row">
                    <label>Thắng:</label>
                    <span><%= selectedTeam.getWin() %> | Hòa: <%= selectedTeam.getDraw() %> | Thua: <%= selectedTeam.getLoss() %></span>
                </div>
                <div class="detail-row">
                    <label>Bàn thắng:</label>
                    <span><%= selectedTeam.getGoalsFor() %> | Bàn thua: <%= selectedTeam.getGoalsAgainst() %> | Hiệu số: <%= selectedTeam.getGoalDifference() %></span>
                </div>
                <div class="detail-row">
                    <label>Điểm:</label>
                    <span><%= selectedTeam.getPoints() %></span>
                </div>
            </div>
            <div class="matches-section">
                <div class="matches-title">Danh sách trận đấu:</div>
                <table class="matches-table">
                    <thead>
                        <tr>
                            <th>Vòng</th>
                            <th>Đối thủ</th>
                            <th>Kết quả</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Placeholder rows; populate with actual matches from DAO -->
                        <tr>
                            <td></td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td></td>
                            <td></td>
                            <td></td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <a href="<%= request.getContextPath() %>/gdBangXephang.jsp" class="back-button">Quay lại</a> 
        </div>
    <% } else { %>
        <!-- Ranking View -->
        <div class="league-title">Bảng xếp hạng giải đấu</div>
        <div class="round-selector">
            <label for="round">Chọn vòng đấu:</label>
            <select id="round">
                <option>Vòng 1</option>
            </select>
        </div>
        <table class="ranking-table">
            <thead>
                <tr>
                    <th>Hạng</th>
                    <th>Tên đội</th>
                    <th>Số trận</th>
                    <th>Thắng</th>
                    <th>Hòa</th>
                    <th>Thua</th>
                    <th>Hiệu số</th>
                    <th>Điểm</th>
                    <th>Chi tiết</th>
                </tr>
            </thead>
            <tbody>
                <%
                int position = 1;
                for (Rank r : list) {
                %>
                <tr>
                    <td class="position"><%= position++ %></td>
                    <td class="team"><%= r.getTenDoi() %></td>
                    <td><%= r.getPlayed() %></td>
                    <td><%= r.getWin() %></td>
                    <td><%= r.getDraw() %></td>
                    <td><%= r.getLoss() %></td>
                    <td><%= r.getGoalDifference() %></td>
                    <td><%= r.getPoints() %></td>
                    <td><a href="?team=<%= java.net.URLEncoder.encode(r.getTenDoi(), "UTF-8") %>" class="detail-link">[Xem]</a></td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
        <button class="back-button" onclick="../index.jsp">Quay lại</button>
    <% } %>
</div>