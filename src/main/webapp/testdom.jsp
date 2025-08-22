<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body>
		<h1 id="a1">aa</h1>
		<h1 class="c1">qqq</h1>
		<div id="test">
			
		</div>
		<script type="text/javascript">
			let test = document.querySelector('#a1');
			test.innerText = "Lee";
			
			
			let a1 = document.querySelector('#a1');
			console.log(a1);
			console.log(a1.innerText);
			console.log(a1.innerHTML);
			console.log(a1.textCintent);
			
			let a2 = document.getElementById('a1');
			console.log(a2);
			console.log(a2.innerText);
			console.log(a2.innerHTML);
			console.log(a2.textCintent);
			
		</script>
	</body>
</html>