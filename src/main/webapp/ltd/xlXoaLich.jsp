<%@ page import="dao.MatchDAO"%>
<%@ page contentType="text/html; charset=UTF-8"%>
<%
int maTran = Integer.parseInt(request.getParameter("maTran"));
MatchDAO dao = new MatchDAO();
dao.delete(maTran);
response.sendRedirect("gdDanhSachLich.jsp");
%>
