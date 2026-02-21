<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="domain.Manufacturer" %>

<%
    // Тестовые данные для производителей
    Manufacturer m1 = new Manufacturer(1, "Dell", "США", "John Smith", "+1-800-123-4567");
    Manufacturer m2 = new Manufacturer(2, "Logitech", "Швейцария", "Anna Mueller", "+41-22-555-7890");
    Manufacturer m3 = new Manufacturer(3, "Samsung", "Южная Корея", "Park Jin-ho", "+82-2-3456-7890");
    Manufacturer m4 = new Manufacturer(4, "Apple", "США", "Tim Cook", "+1-408-996-1010");
    Manufacturer[] manufacturers = new Manufacturer[]{m1, m2, m3, m4};
    pageContext.setAttribute("manufacturers", manufacturers);
%>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
    <title>Производители</title>
</head>
<body>
    <jsp:include page="/WEB-INF/jspf/header.jsp" />
    <div id="main">
        <section>
            <aside class="leftAside">
                <h3>Список производителей</h3>
                <table>
                    <thead>
                        <tr>
                            <th scope="col">Код</th>
                            <th scope="col">Название</th>
                            <th scope="col">Страна</th>
                            <th scope="col">Контактное лицо</th>
                            <th scope="col">Телефон</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="manufacturer" items="${manufacturers}">
                            <tr>
                                <td>${manufacturer.getId()}</td>
                                <td>${manufacturer.getName()}</td>
                                <td>${manufacturer.getCountry()}</td>
                                <td>${manufacturer.getContactPerson()}</td>
                                <td>${manufacturer.getPhone()}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </aside>
        </section>
        <section>
            <article>
                <h3>Добавление нового производителя</h3>
                <div class="text-article">
                    <form method="POST" action="">
                        <p>
                            <label for="name">Название</label>
                            <input type="text" name="name" />
                        </p>
                        <p>
                            <label for="country">Страна</label>
                            <input type="text" name="country" />
                        </p>
                        <p>
                            <label for="contactPerson">Контактное лицо</label>
                            <input type="text" name="contactPerson" />
                        </p>
                        <p>
                            <label for="phone">Телефон</label>
                            <input type="text" name="phone" />
                        </p>
                        <p>
                            <button type="submit">Добавить</button>
                        </p>
                    </form>
                </div>
            </article>
        </section>
    </div>
    <jsp:include page="/WEB-INF/jspf/footer.jsp" />
</body>
</html>