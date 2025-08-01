<%@page import="java.util.Enumeration"%>
<%@page import="java.util.Map"%>
<%@page import="java.awt.Checkbox"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입 확인</title>
</head>
<body>
	<h2>회원 가입 정보</h2>
	<hr>
	<%
	request.setCharacterEncoding("UTF-8");
	// 프론트에서 넘어온 값을 깨지지 않게 해줌
	
	String memberId = request.getParameter("memberId");
	String memberPw = request.getParameter("memberPw");
	String memberName = request.getParameter("memberName");
	String memberAge = request.getParameter("memberAge");
	String gender = request.getParameter("gender");
		if(gender.equals("male")){
			gender = "남성";
		} else{
			gender = "여성";
		}
	String email1 = request.getParameter("email1");
	String email2 = request.getParameter("email2");
	
	//String[] hobby = request.getParameterValues("hobby");
	// 취미 checkbox를 Map 구조로 받기
	Map<String,String[]> hobbyMap = request.getParameterMap();
	
	// 취미 checkbox를 열거형(Enum) 구조로 받기
	Enumeration<String> hobbyEnum = request.getParameterNames();
	
	String intro = request.getParameter("intro");
	%>
	
	<ul>
		<li>아이디 : [<%= memberId %>]</li>
		<li>비밀번호 : [<%= memberPw %>] </li>
		<li>이름 : [<%= memberName %>] </li>
		<li>나이 : [<%= memberAge %>]</li>
		<li>성별 : [<%=gender %>]</li>
		<li>이메일 : [<%=email1 %>@<%= email2 %>]</li>
		<%-- <li>취미 : [<%
		          if(hobby != null) { // 취미를 체크박스에 선택했을때만 for문 가동
		          for(int i =0; i<hobby.length; i++){
					out.print(hobby[i] + " / ");
		          }
		          } else{
		        	  out.print("취미 없음");
		          }
		
					%>]</li> --%>
		<li>취미(Map) : [<%
		          	if(hobbyMap.get("hobby") != null){
		          		for(String hobby : hobbyMap.get("hobby")){//hobbyMap의 key 값만 가져오기
		          				out.print(hobby  + " / ");
		          			}
		          		}else{
		          		out.print("비어있음");
		          	}
		          %>]
		</li>
			<li>취미(Enum) : [<%
		                String[] hobby1 = null; 
		          	if(hobbyEnum.hasMoreElements()){
		          		while(hobbyEnum.hasMoreElements()){
		          			String hobby = hobbyEnum.nextElement();
		          			if(hobby.equals("hobby")){
		          			hobby1 = request.getParameterValues(hobby);
		          		}
		          		
		          		}for(String hobby : hobby1) {
		          			out.print(hobby + " / ");
		          		}
		          	} else{
		          		out.print("취미 없음");
		          	}
		          %>]
		</li>
		<li>자기소개 :[<%=intro %>] </li>
	</ul>

</body>
</html>