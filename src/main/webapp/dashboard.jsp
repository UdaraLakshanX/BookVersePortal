<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %><%@ taglib prefix="c" uri="jakarta.tags.core" %><c:choose>
    <c:when test="${empty sessionScope.loggedUser}">
        <jsp:forward page="/login.jsp">
            <jsp:param name="redirectMsg" value="Please sign in to access your Member Dashboard." />
        </jsp:forward>
    </c:when>
    <c:when test="${requestScope.userReservations eq null}">
        <jsp:forward page="/library">
            <jsp:param name="action" value="dashboard" />
        </jsp:forward>
    </c:when>
</c:choose>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Dashboard" />
    <jsp:param name="activePage" value="dashboard" />
</jsp:include>

<c:if test="${param.msg eq 'registered'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        Welcome to BookVerse. Your member account has been created.
    </div>
</c:if>
<c:if test="${param.msg eq 'reserved'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        Item reserved successfully. Your due date is 14 days from today.
    </div>
</c:if>
<c:if test="${param.msg eq 'returned'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        Item marked as returned. Available stock has been updated.
    </div>
</c:if>
<c:if test="${param.msg eq 'error'}">
    <div class="mb-6 rounded-md border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700 dark:border-red-800 dark:bg-red-900/30 dark:text-red-300">
        Could not update the reservation. Please try again.
    </div>
</c:if>

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5 mb-6">
    <div class="flex flex-wrap items-start justify-between gap-4">
        <div>
            <h1 class="text-xl font-semibold text-slate-900 dark:text-white mb-1">
                Welcome, <c:out value="${sessionScope.loggedUser.fullName}" />
            </h1>
            <p class="text-sm text-slate-600 dark:text-slate-300">
                Member ID: <span class="font-medium"><c:out value="${sessionScope.loggedUser.memberId}" /></span>
                <span class="mx-2">|</span>
                <c:out value="${sessionScope.loggedUser.email}" />
                <span class="mx-2">|</span>
                Role: <span class="font-medium"><c:out value="${sessionScope.loggedUser.role}" /></span>
            </p>
            <c:if test="${not empty sessionScope.loggedUser.favoriteGenres}">
                <div class="mt-3 flex flex-wrap items-center gap-2 text-xs">
                    <span class="text-slate-500 dark:text-slate-400">Favorite Genres:</span>
                    <c:forEach var="genre" items="${sessionScope.loggedUser.favoriteGenres}">
                        <span class="px-2 py-0.5 rounded-full bg-slate-100 text-slate-700 border border-slate-200 dark:bg-slate-700 dark:text-slate-200 dark:border-slate-600">
                            <c:out value="${applicationScope.categoryLabels[genre]}" />
                        </span>
                    </c:forEach>
                </div>
            </c:if>
        </div>

        <div class="text-xs text-slate-500 dark:text-slate-400 bg-slate-50 dark:bg-slate-900/50 border border-slate-200 dark:border-slate-700 rounded-md px-3 py-2">
            Max active items: <span class="font-semibold text-slate-800 dark:text-slate-100"><c:out value="${initParam.maxBorrowLimit}" /></span>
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

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5 mb-6">
    <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-3">
        Active Reservations &amp; Borrowed Items (<c:out value="${activeCount}" />)
    </h2>
    <c:choose>
        <c:when test="${activeCount eq 0}">
            <p class="text-sm text-slate-500 dark:text-slate-400">
                You have no active reservations.
                <a href="${pageContext.request.contextPath}/library?action=books"
                   class="text-indigo-600 hover:underline dark:text-indigo-400">Browse the catalogue</a>
                to reserve an item.
            </p>
        </c:when>
        <c:otherwise>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left border-collapse">
                    <thead>
                        <tr class="border-b border-slate-200 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400">
                            <th class="py-2 pr-4">ID</th>
                            <th class="py-2 pr-4">Title</th>
                            <th class="py-2 pr-4">Reserved Date</th>
                            <th class="py-2 pr-4">Due Date</th>
                            <th class="py-2 pr-4">Status</th>
                            <th class="py-2 text-right">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                        <c:forEach var="res" items="${requestScope.userReservations}">
                            <c:if test="${res.status ne 'Returned'}">
                                <tr>
                                    <td class="py-2.5 pr-4 font-mono text-xs"><c:out value="${res.reservationId}" /></td>
                                    <td class="py-2.5 pr-4 font-medium text-slate-900 dark:text-slate-100">
                                        <c:out value="${res.bookTitle}" />
                                    </td>
                                    <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${res.reservedDate}" /></td>
                                    <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${res.dueDate}" /></td>
                                    <td class="py-2.5 pr-4">
                                        <span class="inline-block px-2 py-0.5 text-xs font-medium rounded-full border bg-amber-50 text-amber-700 border-amber-200 dark:bg-amber-900/30 dark:text-amber-300 dark:border-amber-800">
                                            <c:out value="${res.status}" />
                                        </span>
                                    </td>
                                    <td class="py-2.5 text-right">
                                        <form method="post" action="${pageContext.request.contextPath}/library" class="inline">
                                            <input type="hidden" name="action" value="returnBook">
                                            <input type="hidden" name="reservationId" value="<c:out value='${res.reservationId}' />">
                                            <input type="hidden" name="from" value="dashboard">
                                            <button type="submit"
                                                    class="px-3 py-1 rounded border border-slate-300 dark:border-slate-600 text-xs font-medium text-slate-700 dark:text-slate-200 hover:bg-slate-50 dark:hover:bg-slate-700">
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

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5">
    <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-3">
        Reading History (<c:out value="${historyCount}" />)
    </h2>
    <c:choose>
        <c:when test="${historyCount eq 0}">
            <p class="text-sm text-slate-500 dark:text-slate-400">No returned items recorded yet.</p>
        </c:when>
        <c:otherwise>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left border-collapse">
                    <thead>
                        <tr class="border-b border-slate-200 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400">
                            <th class="py-2 pr-4">ID</th>
                            <th class="py-2 pr-4">Title</th>
                            <th class="py-2 pr-4">Reserved Date</th>
                            <th class="py-2 pr-4">Due Date</th>
                            <th class="py-2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                        <c:forEach var="res" items="${requestScope.userReservations}">
                            <c:if test="${res.status eq 'Returned'}">
                                <tr>
                                    <td class="py-2.5 pr-4 font-mono text-xs"><c:out value="${res.reservationId}" /></td>
                                    <td class="py-2.5 pr-4 font-medium text-slate-900 dark:text-slate-100">
                                        <c:out value="${res.bookTitle}" />
                                    </td>
                                    <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${res.reservedDate}" /></td>
                                    <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${res.dueDate}" /></td>
                                    <td class="py-2.5">
                                        <span class="inline-block px-2 py-0.5 text-xs font-medium rounded-full border bg-emerald-50 text-emerald-700 border-emerald-200 dark:bg-emerald-900/30 dark:text-emerald-300 dark:border-emerald-800">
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
