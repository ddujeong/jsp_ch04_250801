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
		<form action="memberJoinOk.jsp" method="post">
		<!-- method 기본값이 get => 설정안하면 get으로 설정되어있음 
			get -> 주소창에 값이 나타남
			post -> 주소창에 값이 나타나지 않음		
		-->
		아이디 : <input type = "text" name="memberId" required="required" autofocus="autofocus" ><br><br>
				<!-- autofocus 는 지정된 태그로 포커스 이동 -->
		비밀번호 : <input type = "password" name="memberPw" required="required"><br><br>
				<!-- required는 필수입력 -->
		이름 : <input type = "text" name="memberName" maxlength="5" disabled="disabled"><br><br>
				<!-- maxlength는 글자수 제한 
				     disabled는 막아놓음 초기값을 넣어놔도 DB로 넘어가지도 않음(null)-->
		나이 : <input type = "text" name="memberAge" readonly="readonly" value="20"><br><br>
				<!-- readonly = 읽기전용 (수정불가) -> value값이랑 세트인듯? -->
		성별 : <input type="radio" name = "gender" value="male" checked="checked"> 남자
			  <input type="radio" name = "gender" value="female"> 여자<br><br>
		이메일 : <input type ="text" name = "email1" size="10" placeholder="abc"> @
				<!-- placeholder는 도움말 길잡이 같은 느낌 -->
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
				
		자기소개 :<br><textarea rows = "5" cols = "50" name = "intro" placeholder="10자 이상 입력하세요."></textarea>
		<br>
		<input type= "submit" value="회원가입">
		<input type= "reset" value="취소">					
		</form>
</body>
</html>