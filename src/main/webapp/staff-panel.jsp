<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %><%@ taglib prefix="c" uri="jakarta.tags.core" %><c:choose>
    <c:when test="${empty sessionScope.loggedUser or sessionScope.loggedUser.role ne 'STAFF'}">
        <jsp:forward page="/login.jsp">
            <jsp:param name="redirectMsg" value="Please sign in with a staff account to access the Staff Desk." />
        </jsp:forward>
    </c:when>
    <c:when test="${requestScope.allMembers eq null or requestScope.allReservations eq null}">
        <jsp:forward page="/library">
            <jsp:param name="action" value="staff" />
        </jsp:forward>
    </c:when>
</c:choose>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Staff Desk" />
    <jsp:param name="activePage" value="staff" />
</jsp:include>

<div class="border-b border-stone-200 dark:border-stone-800 pb-3 mb-6">
    <p class="text-xs text-amber-700 dark:text-amber-500 font-medium mb-0.5">Administration</p>
    <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100">Staff Desk</h1>
    <p class="text-sm text-stone-600 dark:text-stone-300 mt-0.5">Add titles to the shelf, post notices, and manage reader holds.</p>
</div>

<c:if test="${param.msg eq 'bookAdded'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        New title added to the book list.
    </div>
</c:if>
<c:if test="${param.msg eq 'announcementAdded'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        Notice posted to the home page notice board.
    </div>
</c:if>
<c:if test="${param.msg eq 'returned'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        Hold marked as returned and copy count updated.
    </div>
</c:if>
<c:if test="${param.msg eq 'error'}">
    <div class="mb-5 rounded border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-300">
        Could not complete the requested action.
    </div>
</c:if>
<c:if test="${not empty requestScope.errorMessage}">
    <div class="mb-5 rounded border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-300">
        <c:out value="${requestScope.errorMessage}" />
    </div>
</c:if>

<div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
    <section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5">
        <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-4 pb-2 border-b border-stone-200 dark:border-stone-800">
            Add New Title
        </h2>
        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-3">
            <input type="hidden" name="action" value="addBook">

            <div>
                <label for="bookTitle" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Title</label>
                <input type="text" id="bookTitle" name="title" required
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                    <label for="bookAuthor" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Author</label>
                    <input type="text" id="bookAuthor" name="author" required
                           class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                </div>
                <div>
                    <label for="bookIsbn" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">ISBN / ISSN</label>
                    <input type="text" id="bookIsbn" name="isbn" required
                           class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                    <label for="bookCategory" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Subject</label>
                    <select id="bookCategory" name="category" required
                            class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                        <c:forEach var="entry" items="${applicationScope.categoryLabels}">
                            <option value="<c:out value='${entry.key}' />"><c:out value="${entry.value}" /></option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label for="bookType" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Material Type</label>
                    <select id="bookType" name="type" required
                            class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                        <option value="Book">Book</option>
                        <option value="Journal">Journal</option>
                        <option value="Magazine">Magazine</option>
                        <option value="E-Resource">E-Resource</option>
                    </select>
                </div>
            </div>

            <div class="grid grid-cols-2 gap-3">
                <div>
                    <label for="bookYear" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Year</label>
                    <input type="number" id="bookYear" name="year" min="1800" max="2030" value="2026" required
                           class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                </div>
                <div>
                    <label for="bookCopies" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Copies</label>
                    <input type="number" id="bookCopies" name="copies" min="0" value="1" required
                           class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                </div>
            </div>

            <div>
                <label for="bookDescription" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Short Summary (optional)</label>
                <textarea id="bookDescription" name="description" rows="2"
                          class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700"></textarea>
            </div>

            <button type="submit"
                    class="px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
                Add to Shelf
            </button>
        </form>
    </section>

    <section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5 flex flex-col">
        <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-4 pb-2 border-b border-stone-200 dark:border-stone-800">
            Post Notice
        </h2>
        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-3 flex-1 flex flex-col">
            <input type="hidden" name="action" value="addAnnouncement">

            <div>
                <label for="annTitle" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Notice Title</label>
                <input type="text" id="annTitle" name="title" required
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <div class="flex-1 flex flex-col">
                <label for="annMessage" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Notice Body</label>
                <textarea id="annMessage" name="message" rows="6" required
                          class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700"></textarea>
            </div>

            <div>
                <button type="submit"
                        class="px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
                    Publish Notice
                </button>
            </div>
        </form>
    </section>
</div>

<section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5 mb-6">
    <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-3">Registered Readers</h2>
    <div class="overflow-x-auto">
        <table class="w-full text-sm text-left border-collapse">
            <thead>
                <tr class="border-b border-stone-200 dark:border-stone-800 text-xs font-medium text-stone-500 dark:text-stone-400">
                    <th class="py-2 pr-4">ID</th>
                    <th class="py-2 pr-4">Name</th>
                    <th class="py-2 pr-4">Email</th>
                    <th class="py-2">Role</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-stone-200 dark:divide-stone-800">
                <c:forEach var="member" items="${requestScope.allMembers}">
                    <tr>
                        <td class="py-2 pr-4 font-mono text-xs text-stone-600 dark:text-stone-400"><c:out value="${member.memberId}" /></td>
                        <td class="py-2 pr-4 font-medium text-stone-900 dark:text-stone-100"><c:out value="${member.fullName}" /></td>
                        <td class="py-2 pr-4 text-stone-600 dark:text-stone-300"><c:out value="${member.email}" /></td>
                        <td class="py-2">
                            <span class="inline-block px-2 py-0.5 text-xs font-medium rounded border border-stone-200 bg-stone-100 text-stone-700 dark:border-stone-700 dark:bg-stone-800 dark:text-stone-300">
                                <c:out value="${member.role}" />
                            </span>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</section>

<section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5">
    <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-3">All Hold &amp; Return Records</h2>
    <c:choose>
        <c:when test="${empty requestScope.allReservations}">
            <p class="text-sm text-stone-500 dark:text-stone-400">No hold records found.</p>
        </c:when>
        <c:otherwise>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left border-collapse">
                    <thead>
                        <tr class="border-b border-stone-200 dark:border-stone-800 text-xs font-medium text-stone-500 dark:text-stone-400">
                            <th class="py-2 pr-4">Ref</th>
                            <th class="py-2 pr-4">Reader</th>
                            <th class="py-2 pr-4">Title</th>
                            <th class="py-2 pr-4">Held On</th>
                            <th class="py-2 pr-4">Due Date</th>
                            <th class="py-2 pr-4">Status</th>
                            <th class="py-2 text-right">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-stone-200 dark:divide-stone-800">
                        <c:forEach var="res" items="${requestScope.allReservations}">
                            <tr>
                                <td class="py-2 pr-4 font-mono text-xs text-stone-600 dark:text-stone-400"><c:out value="${res.reservationId}" /></td>
                                <td class="py-2 pr-4 text-stone-700 dark:text-stone-200"><c:out value="${res.memberName}" /></td>
                                <td class="py-2 pr-4 font-medium text-stone-900 dark:text-stone-100"><c:out value="${res.bookTitle}" /></td>
                                <td class="py-2 pr-4 text-stone-600 dark:text-stone-300 text-xs"><c:out value="${res.reservedDate}" /></td>
                                <td class="py-2 pr-4 text-stone-600 dark:text-stone-300 text-xs"><c:out value="${res.dueDate}" /></td>
                                <td class="py-2 pr-4">
                                    <c:choose>
                                        <c:when test="${res.status eq 'Returned'}">
                                            <span class="inline-block px-2 py-0.5 text-xs font-medium rounded border bg-emerald-50 text-emerald-800 border-emerald-200 dark:bg-emerald-950/50 dark:text-emerald-300 dark:border-emerald-900">
                                                <c:out value="${res.status}" />
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="inline-block px-2 py-0.5 text-xs font-medium rounded border bg-amber-50 text-amber-800 border-amber-200 dark:bg-amber-950/50 dark:text-amber-300 dark:border-amber-900">
                                                <c:out value="${res.status}" />
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-2 text-right">
                                    <c:if test="${res.status ne 'Returned'}">
                                        <form method="post" action="${pageContext.request.contextPath}/library" class="inline">
                                            <input type="hidden" name="action" value="returnBook">
                                            <input type="hidden" name="reservationId" value="<c:out value='${res.reservationId}' />">
                                            <input type="hidden" name="from" value="staff">
                                            <button type="submit"
                                                    class="px-2.5 py-1 rounded border border-stone-300 dark:border-stone-700 text-xs font-medium text-stone-700 dark:text-stone-200 hover:bg-stone-100 dark:hover:bg-stone-800">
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
