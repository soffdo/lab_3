<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="domain.Product" %>

<%
    // Тестовые данные для товаров
    Product p1 = new Product(1, "Ноутбук Dell", "15.6 дюймов", 2.5);
    Product p2 = new Product(2, "Мышь Logitech", "стандартная", 0.15);
    Product p3 = new Product(3, "Клавиатура", "полноразмерная", 0.8);
    Product p4 = new Product(4, "Монитор Samsung", "27 дюймов", 5.2);
    Product[] products = new Product[]{p1, p2, p3, p4};
    pageContext.setAttribute("products", products);
%>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
    <title>Товары</title>
</head>
<body>
    <jsp:include page="/WEB-INF/jspf/header.jsp" />
    <div id="main">
        <section>
            <aside class="leftAside">
                <h3>Список товаров</h3>
                <table>
                    <thead>
                        <tr>
                            <th scope="col">Код</th>
                            <th scope="col">Наименование</th>
                            <th scope="col">Размер</th>
                            <th scope="col">Вес (кг)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="product" items="${products}">
                            <tr>
                                <td>${product.getId()}</td>
                                <td>${product.getName()}</td>
                                <td>${product.getSize()}</td>
                                <td>${product.getWeight()}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </aside>
        </section>
        <section>
            <article>
                <h3>Добавление нового товара</h3>
                <div class="text-article">
                    <form method="POST" action="">
                        <p>
                            <label for="name">Наименование</label>
                            <input type="text" name="name" />
                        </p>
                        <p>
                            <label for="size">Размер</label>
                            <input type="text" name="size" />
                        </p>
                        <p>
                            <label for="weight">Вес (кг)</label>
                            <input type="number" step="0.01" name="weight" />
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