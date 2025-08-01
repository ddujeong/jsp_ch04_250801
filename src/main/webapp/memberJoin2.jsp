<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 가입</title>
</head>
<body>
		<h2>회원가입 양식</h2>
		<hr>
		<form action="memberJoinOk2.jsp">
		아이디 : <input type = "text" name="memberId"><br><br>
		비밀번호 : <input type = "password" name="memberPw"><br><br>
		이름 : <input type = "text" name="memberName"><br><br>
		나이 : <input type = "text" name="memberAge"><br><br>
		성별 : <input type="radio" name = "gender" value="male" checked="checked"> 남자
			  <input type="radio" name = "gender" value="female"> 여자<br><br>
		이메일 : <input type ="text" name = "email1"> @
						<select name="email2">
							<option value="naver.com">naver.com</option>
							<option value="daum.com">daum.net</option>
							<option value="gmail.com">gmail.com</option>
						</select><br></br>
		취미 : <input type="checkbox" name = "hobby" value = "game">게임	
				<input type="checkbox" name = "hobby" value = "sports" checked="checked">운동	
				<input type="checkbox" name = "hobby" value = "book">독서	
				<input type="checkbox" name = "hobby" value = "movie" checked="checked">영화
				<!-- 체크박스는 파라미터를 문자열 배열 타입으로 보냄 (2개 이상 체크시)  -->
					
				<br><br>		
				
		자기소개 :<br><textarea rows = "5" cols = "50" name = "intro"></textarea>
		<br>
		<input type= "submit" value="회원가입">
		<input type= "reset" value="취소">					
		</form>
</body>
</html>