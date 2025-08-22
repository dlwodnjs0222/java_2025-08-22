<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<style type="text/css">
			table, th, td {
				border: 1px solid #ccc;
				border-collapse: collapse;
			}
			th, td {
				padding: 10px 20px;
			}
		</style>
	</head>
	<body>
		<div>
			<table id="title"></table>
		</div>
		<br>
		<button type="button" onclick="loadXMLDocs()">
			버튼
		</button>
		<script type="text/javascript">
			function loadXMLDocs() {
				const xmlHttp = new XMLHttpRequest(); // 객체생성
				const url = 'ajax3';
				
				xmlHttp.open("GET", url, true); //요청
				xmlHttp.send(); // 전송
				
				xmlHttp.onreadystatechange = function() {
					if (xmlHttp.readyState == 4){
						if (xmlHttp.status == 200){
							const respnse = JSON.parse(xmlHttp.responseText);// 데이터 가져오기
							
							
							let tb = "";
							for (let a = 0; a < respnse.length; a++){
								tb += "<tr>";
								tb += "<td>" + respnse[a].id + "</td>";
								tb += "<td>" + respnse[a].pw+ "</td>";
								tb += "<td>" + respnse[a].name+ "</td>";
								tb += "<tr>";
							}
							document.getElementById("title").innerHTML = tb;
							//document.getElementById("title").innerHTML = respnse[2].title;
						}
					}
				};
			}
		</script>
	</body>
</html>