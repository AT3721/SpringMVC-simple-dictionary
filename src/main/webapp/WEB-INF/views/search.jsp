<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head><title>Simple Dictionary</title></head>
<body>
<h2>Simple Dictionary (English - Vietnamese)</h2>

<form action="search" method="get">
    <input type="text" name="word" placeholder="Nhập từ tiếng Anh..."
           value="${word}" required />
    <button type="submit">Tra từ</button>
</form>

<hr/>

<c:if test="${searched}">
    <c:choose>
        <c:when test="${meaning != null}">
            <p><strong>${word}</strong>: ${meaning}</p>
        </c:when>
        <c:otherwise>
            <p>Không tìm thấy từ "<strong>${word}</strong>" trong từ điển.</p>
        </c:otherwise>
    </c:choose>
</c:if>

</body>
</html>