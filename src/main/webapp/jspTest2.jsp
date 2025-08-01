<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSP 문법 연습2</title>
</head>
<body>
	<%
		request.setCharacterEncoding("UTF-8");
		
		// 20세 이상이면 "성년" 아니면 "미성년" 으로 출력
		// 단 성년 -> 빨간색 폰트사이즈 30, 미성년 -> 파란색 폰트사이즈 30으로 출력
		// => HTML과 CSS로 제작
		
		int age = Integer.parseInt(request.getParameter("age")); // 문자열 나이 -> 정수형 나이로 변환
		if(age >= 20){
	%>
		<span style="font-size: 60px; color: red">성년</span>
	<% 
		}else{
	%>
		<span  style="font-size: 60px; color: blue">미성년</span>	
	<%
		}
	%>
</body>
</html>