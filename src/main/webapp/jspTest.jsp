<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSP 문법 연습</title>
</head>
<body>
	<%!
		String memberId;
		String memberPw;
		String memberName;
		String memberAge;
		// 선언문
	%>
	
	<%
		memberId = request.getParameter("memberId");
		memberPw = request.getParameter("memberPw");
		memberName = request.getParameter("memberName");
		memberAge = request.getParameter("memberAge");
		
	%>
</body>
</html>