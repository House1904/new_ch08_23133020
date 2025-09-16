<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>    
</head>

<body>

	<div class="form-card">

	    <h1>Thanks for joining our email list!!!</h1>
	
	    <p class="lead">Here is the information that you entered:</p>
	
	<%--     <jsp:useBean id="user" scope="session" class="murach.business.User"/> --%>
	<!--     <label>Email:</label> -->
	<%--     <span><jsp:getProperty name="user" property="email"/></span><br> --%>
	<!--     <label>First Name:</label> -->
	<%--     <span><jsp:getProperty name="user" property="firstName"/></span><br> --%>
	<!--     <label>Last Name:</label> -->
	<%--     <span><jsp:getProperty name="user" property="lastName"/></span><br> --%>
		<div class="form-grid">
			<label>Email:</label> <span>${sessionScope.user.email}</span>
			<label>First Name:</label> <span>${sessionScope.user.firstName}</span>
			<label>Last Name:</label> <span>${sessionScope.user.lastName}</span>
		</div>
		
	<!-- 	Sử dụng cùng lúc để phân biệt requestScope, sessionScope, initParam -->
		<div class="extra-info">
			<p class="date-info">📅 This email address was added to our list on <strong>${requestScope.currentDate}</strong></p>
		
		    <div class="user-list">
			    <p>The first address on our list is <strong>${sessionScope.users[0].email}</strong></br>
			    The second address on our list is <strong>${sessionScope.users[1].email}</strong></p>
		    </div>
		      
		    <p class="support">💌 For customer service, contact 
		    	    <a href="mailto:${initParam.custServEmail}">${initParam.custServEmail}</a>
		   	</p>
		
		    <p class="note">To enter another email address, click on the Back button in your browser or the <strong>Return</strong> button shown below.</p>
		</div>
		
		<div class="actions">		
		    <form action="emailList" method="get">
		        <input type="hidden" name="action" value="join">
		        <input type="submit" value="Return">
		    </form>
		</div>
		
    </div>
</body>
</html>