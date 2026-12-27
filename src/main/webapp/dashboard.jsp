<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %><%@ taglib prefix="c" uri="jakarta.tags.core" %><c:choose>
    <c:when test="${empty sessionScope.loggedUser}">
        <jsp:forward page="/login.jsp">
            <jsp:param name="redirectMsg" value="Please sign in to open My Account." />
        </jsp:forward>
    </c:when>
    <c:when test="${requestScope.userReservations eq null}">
        <jsp:forward page="/library">
            <jsp:param name="action" value="dashboard" />
        </jsp:forward>
    </c:when>
</c:choose>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="My Account" />
    <jsp:param name="activePage" value="dashboard" />
</jsp:include>

<c:if test="${param.msg eq 'registered'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        Your reader account is ready. Welcome to BookVerse.
    </div>
</c:if>
<c:if test="${param.msg eq 'reserved'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        Copy placed on hold. Please return it within 14 days.
    </div>
</c:if>
<c:if test="${param.msg eq 'returned'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        Item marked as returned and shelf count updated.
    </div>
</c:if>
<c:if test="${param.msg eq 'error'}">
    <div class="mb-5 rounded border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-300">
        Could not update the hold record. Please try again.
    </div>
</c:if>

<section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 border-l-4 border-l-emerald-800 dark:border-l-emerald-600 rounded p-5 mb-6">
    <div class="flex flex-wrap items-start justify-between gap-4">
        <div>
            <p class="text-xs text-amber-700 dark:text-amber-500 font-medium mb-0.5">Reader Profile</p>
            <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100">
                <c:out value="${sessionScope.loggedUser.fullName}" />
            </h1>
            <p class="text-sm text-stone-600 dark:text-stone-300 mt-1">
                ID: <span class="font-mono text-xs font-medium"><c:out value="${sessionScope.loggedUser.memberId}" /></span>
                <span class="mx-2 text-stone-300 dark:text-stone-600">|</span>
                <c:out value="${sessionScope.loggedUser.email}" />
                <span class="mx-2 text-stone-300 dark:text-stone-600">|</span>
                <c:out value="${sessionScope.loggedUser.role}" />
            </p>
            <c:if test="${not empty sessionScope.loggedUser.favoriteGenres}">
                <div class="mt-3 flex flex-wrap items-center gap-2 text-xs">
                    <span class="text-stone-500 dark:text-stone-400">Interests:</span>
                    <c:forEach var="genre" items="${sessionScope.loggedUser.favoriteGenres}">
                        <span class="px-2 py-0.5 rounded border border-stone-200 bg-stone-100 text-stone-700 dark:border-stone-700 dark:bg-stone-800 dark:text-stone-300">
                            <c:out value="${applicationScope.categoryLabels[genre]}" />
                        </span>
                    </c:forEach>
                </div>
            </c:if>
        </div>

        <div class="text-xs text-stone-600 dark:text-stone-300 bg-stone-50 dark:bg-stone-950 border border-stone-200 dark:border-stone-800 rounded px-3 py-2">
            Borrow limit: <span class="font-semibold text-stone-900 dark:text-stone-100"><c:out value="${initParam.maxBorrowLimit}" /></span> active holds
        </div>
    </div>
</section>

<c:set var="activeCount" value="0" scope="page" />
<c:set var="historyCount" value="0" scope="page" />
<c:forEach var="r" items="${requestScope.userReservations}">
    <c:choose>
        <c:when test="${r.status ne 'Returned'}">
            <c:set var="activeCount" value="${activeCount + 1}" scope="page" />
        </c:when>
        <c:otherwise>
            <c:set var="historyCount" value="${historyCount + 1}" scope="page" />
        </c:otherwise>
    </c:choose>
</c:forEach>

<section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5 mb-6">
    <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-3">
        My Reading List (<c:out value="${activeCount}" />)
    </h2>
    <c:choose>
        <c:when test="${activeCount eq 0}">
            <p class="text-sm text-stone-500 dark:text-stone-400">
                No active holds right now.
                <a href="${pageContext.request.contextPath}/library?action=books"
                   class="text-emerald-800 hover:underline dark:text-emerald-400">Browse the book list</a>
                to hold a copy.
            </p>
        </c:when>
        <c:otherwise>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left border-collapse">
                    <thead>
                        <tr class="border-b border-stone-200 dark:border-stone-800 text-xs font-medium text-stone-500 dark:text-stone-400">
                            <th class="py-2 pr-4">Ref</th>
                            <th class="py-2 pr-4">Title</th>
                            <th class="py-2 pr-4">Held On</th>
                            <th class="py-2 pr-4">Due Date</th>
                            <th class="py-2 pr-4">Status</th>
                            <th class="py-2 text-right">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-stone-200 dark:divide-stone-800">
                        <c:forEach var="res" items="${requestScope.userReservations}">
                            <c:if test="${res.status ne 'Returned'}">
                                <tr>
                                    <td class="py-2.5 pr-4 font-mono text-xs text-stone-600 dark:text-stone-400"><c:out value="${res.reservationId}" /></td>
                                    <td class="py-2.5 pr-4 font-medium text-stone-900 dark:text-stone-100">
                                        <c:out value="${res.bookTitle}" />
                                    </td>
                                    <td class="py-2.5 pr-4 text-stone-600 dark:text-stone-300 text-xs"><c:out value="${res.reservedDate}" /></td>
                                    <td class="py-2.5 pr-4 text-stone-600 dark:text-stone-300 text-xs"><c:out value="${res.dueDate}" /></td>
                                    <td class="py-2.5 pr-4">
                                        <span class="inline-block px-2 py-0.5 text-xs font-medium rounded border bg-amber-50 text-amber-800 border-amber-200 dark:bg-amber-950/50 dark:text-amber-300 dark:border-amber-900">
                                            <c:out value="${res.status}" />
                                        </span>
                                    </td>
                                    <td class="py-2.5 text-right">
                                        <form method="post" action="${pageContext.request.contextPath}/library" class="inline">
                                            <input type="hidden" name="action" value="returnBook">
                                            <input type="hidden" name="reservationId" value="<c:out value='${res.reservationId}' />">
                                            <input type="hidden" name="from" value="dashboard">
                                            <button type="submit"
                                                    class="px-2.5 py-1 rounded border border-stone-300 dark:border-stone-700 text-xs font-medium text-stone-700 dark:text-stone-200 hover:bg-stone-100 dark:hover:bg-stone-800">
                                                Return
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5">
    <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-3">
        Past Returns (<c:out value="${historyCount}" />)
    </h2>
    <c:choose>
        <c:when test="${historyCount eq 0}">
            <p class="text-sm text-stone-500 dark:text-stone-400">No returned items recorded yet.</p>
        </c:when>
        <c:otherwise>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left border-collapse">
                    <thead>
                        <tr class="border-b border-stone-200 dark:border-stone-800 text-xs font-medium text-stone-500 dark:text-stone-400">
                            <th class="py-2 pr-4">Ref</th>
                            <th class="py-2 pr-4">Title</th>
                            <th class="py-2 pr-4">Held On</th>
                            <th class="py-2 pr-4">Due Date</th>
                            <th class="py-2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-stone-200 dark:divide-stone-800">
                        <c:forEach var="res" items="${requestScope.userReservations}">
                            <c:if test="${res.status eq 'Returned'}">
                                <tr>
                                    <td class="py-2.5 pr-4 font-mono text-xs text-stone-600 dark:text-stone-400"><c:out value="${res.reservationId}" /></td>
                                    <td class="py-2.5 pr-4 font-medium text-stone-900 dark:text-stone-100">
                                        <c:out value="${res.bookTitle}" />
                                    </td>
                                    <td class="py-2.5 pr-4 text-stone-600 dark:text-stone-300 text-xs"><c:out value="${res.reservedDate}" /></td>
                                    <td class="py-2.5 pr-4 text-stone-600 dark:text-stone-300 text-xs"><c:out value="${res.dueDate}" /></td>
                                    <td class="py-2.5">
                                        <span class="inline-block px-2 py-0.5 text-xs font-medium rounded border bg-emerald-50 text-emerald-800 border-emerald-200 dark:bg-emerald-950/50 dark:text-emerald-300 dark:border-emerald-900">
                                            <c:out value="${res.status}" />
                                        </span>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<jsp:include page="/includes/footer.jsp" />
