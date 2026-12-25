<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %><%@ taglib prefix="c" uri="jakarta.tags.core" %><c:choose>
    <c:when test="${empty sessionScope.loggedUser or sessionScope.loggedUser.role ne 'STAFF'}">
        <jsp:forward page="/login.jsp">
            <jsp:param name="redirectMsg" value="Please sign in with a Library Staff account to access the Staff Panel." />
        </jsp:forward>
    </c:when>
    <c:when test="${requestScope.allMembers eq null or requestScope.allReservations eq null}">
        <jsp:forward page="/library">
            <jsp:param name="action" value="staff" />
        </jsp:forward>
    </c:when>
</c:choose>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Staff Panel" />
    <jsp:param name="activePage" value="staff" />
</jsp:include>

<div class="mb-6">
    <h1 class="text-2xl font-semibold text-slate-900 dark:text-white mb-1">Staff Management Panel</h1>
    <p class="text-sm text-slate-600 dark:text-slate-300">Add catalogue items, publish announcements, and oversee member reservations.</p>
</div>

<c:if test="${param.msg eq 'bookAdded'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        New catalogue item added successfully.
    </div>
</c:if>
<c:if test="${param.msg eq 'announcementAdded'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        Announcement published to the home page.
    </div>
</c:if>
<c:if test="${param.msg eq 'returned'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        Reservation marked as returned and stock incremented.
    </div>
</c:if>
<c:if test="${param.msg eq 'error'}">
    <div class="mb-6 rounded-md border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700 dark:border-red-800 dark:bg-red-900/30 dark:text-red-300">
        Could not complete the requested staff action.
    </div>
</c:if>
<c:if test="${not empty requestScope.errorMessage}">
    <div class="mb-6 rounded-md border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700 dark:border-red-800 dark:bg-red-900/30 dark:text-red-300">
        <c:out value="${requestScope.errorMessage}" />
    </div>
</c:if>

<div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
    <section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5">
        <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-4">Add New Catalogue Item</h2>
        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-3">
            <input type="hidden" name="action" value="addBook">

            <div>
                <label for="bookTitle" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Title</label>
                <input type="text" id="bookTitle" name="title" required
                       class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                    <label for="bookAuthor" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Author</label>
                    <input type="text" id="bookAuthor" name="author" required
                           class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                </div>
                <div>
                    <label for="bookIsbn" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">ISBN / ISSN</label>
                    <input type="text" id="bookIsbn" name="isbn" required
                           class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                    <label for="bookCategory" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Category</label>
                    <select id="bookCategory" name="category" required
                            class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                        <c:forEach var="entry" items="${applicationScope.categoryLabels}">
                            <option value="<c:out value='${entry.key}' />"><c:out value="${entry.value}" /></option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label for="bookType" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Resource Type</label>
                    <select id="bookType" name="type" required
                            class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                        <option value="Book">Book</option>
                        <option value="Journal">Journal</option>
                        <option value="Magazine">Magazine</option>
                        <option value="E-Resource">E-Resource</option>
                    </select>
                </div>
            </div>

            <div class="grid grid-cols-2 gap-3">
                <div>
                    <label for="bookYear" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Year</label>
                    <input type="number" id="bookYear" name="year" min="1800" max="2030" value="2026" required
                           class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                </div>
                <div>
                    <label for="bookCopies" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Copies</label>
                    <input type="number" id="bookCopies" name="copies" min="0" value="1" required
                           class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                </div>
            </div>

            <div>
                <label for="bookDescription" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Description (optional)</label>
                <textarea id="bookDescription" name="description" rows="2"
                          class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500"></textarea>
            </div>

            <button type="submit"
                    class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                Add Item
            </button>
        </form>
    </section>

    <section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5 flex flex-col">
        <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-4">Publish Library Announcement</h2>
        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-3 flex-1 flex flex-col">
            <input type="hidden" name="action" value="addAnnouncement">

            <div>
                <label for="annTitle" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Announcement Title</label>
                <input type="text" id="annTitle" name="title" required
                       class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
            </div>

            <div class="flex-1 flex flex-col">
                <label for="annMessage" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Message</label>
                <textarea id="annMessage" name="message" rows="6" required
                          class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500"></textarea>
            </div>

            <div>
                <button type="submit"
                        class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                    Publish Announcement
                </button>
            </div>
        </form>
    </section>
</div>

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5 mb-6">
    <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-3">Registered Members</h2>
    <div class="overflow-x-auto">
        <table class="w-full text-sm text-left border-collapse">
            <thead>
                <tr class="border-b border-slate-200 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400">
                    <th class="py-2 pr-4">ID</th>
                    <th class="py-2 pr-4">Name</th>
                    <th class="py-2 pr-4">Email</th>
                    <th class="py-2">Role</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                <c:forEach var="member" items="${requestScope.allMembers}">
                    <tr>
                        <td class="py-2.5 pr-4 font-mono text-xs"><c:out value="${member.memberId}" /></td>
                        <td class="py-2.5 pr-4 font-medium text-slate-900 dark:text-slate-100"><c:out value="${member.fullName}" /></td>
                        <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${member.email}" /></td>
                        <td class="py-2.5">
                            <span class="inline-block px-2 py-0.5 text-xs font-medium rounded-full border bg-slate-100 text-slate-700 border-slate-200 dark:bg-slate-700 dark:text-slate-200 dark:border-slate-600">
                                <c:out value="${member.role}" />
                            </span>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</section>

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5">
    <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-3">All Reservations &amp; Borrowing Records</h2>
    <c:choose>
        <c:when test="${empty requestScope.allReservations}">
            <p class="text-sm text-slate-500 dark:text-slate-400">No reservation records found.</p>
        </c:when>
        <c:otherwise>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left border-collapse">
                    <thead>
                        <tr class="border-b border-slate-200 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400">
                            <th class="py-2 pr-4">ID</th>
                            <th class="py-2 pr-4">Member</th>
                            <th class="py-2 pr-4">Book</th>
                            <th class="py-2 pr-4">Reserved Date</th>
                            <th class="py-2 pr-4">Due Date</th>
                            <th class="py-2 pr-4">Status</th>
                            <th class="py-2 text-right">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                        <c:forEach var="res" items="${requestScope.allReservations}">
                            <tr>
                                <td class="py-2.5 pr-4 font-mono text-xs"><c:out value="${res.reservationId}" /></td>
                                <td class="py-2.5 pr-4 text-slate-700 dark:text-slate-200"><c:out value="${res.memberName}" /></td>
                                <td class="py-2.5 pr-4 font-medium text-slate-900 dark:text-slate-100"><c:out value="${res.bookTitle}" /></td>
                                <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${res.reservedDate}" /></td>
                                <td class="py-2.5 pr-4 text-slate-600 dark:text-slate-300"><c:out value="${res.dueDate}" /></td>
                                <td class="py-2.5 pr-4">
                                    <c:choose>
                                        <c:when test="${res.status eq 'Returned'}">
                                            <span class="inline-block px-2 py-0.5 text-xs font-medium rounded-full border bg-emerald-50 text-emerald-700 border-emerald-200 dark:bg-emerald-900/30 dark:text-emerald-300 dark:border-emerald-800">
                                                <c:out value="${res.status}" />
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="inline-block px-2 py-0.5 text-xs font-medium rounded-full border bg-amber-50 text-amber-700 border-amber-200 dark:bg-amber-900/30 dark:text-amber-300 dark:border-amber-800">
                                                <c:out value="${res.status}" />
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-2.5 text-right">
                                    <c:if test="${res.status ne 'Returned'}">
                                        <form method="post" action="${pageContext.request.contextPath}/library" class="inline">
                                            <input type="hidden" name="action" value="returnBook">
                                            <input type="hidden" name="reservationId" value="<c:out value='${res.reservationId}' />">
                                            <input type="hidden" name="from" value="staff">
                                            <button type="submit"
                                                    class="px-3 py-1 rounded border border-slate-300 dark:border-slate-600 text-xs font-medium text-slate-700 dark:text-slate-200 hover:bg-slate-50 dark:hover:bg-slate-700">
                                                Mark Returned
                                            </button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<jsp:include page="/includes/footer.jsp" />
