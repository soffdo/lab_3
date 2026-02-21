<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
    <title>Главная страница</title>
</head>
<body>
    <jsp:include page="/WEB-INF/jspf/header.jsp" />
    <div id="main">
        <h2>Функции системы</h2>
        <nav>
            <ul>
                <li><a href="/lab_3/products">Товары</a></li>
                <li><a href="/lab_3/manufacturers">Производители</a></li>
            </ul>
        </nav>
    </div>
    <jsp:include page="/WEB-INF/jspf/footer.jsp" />
</body>
</html>