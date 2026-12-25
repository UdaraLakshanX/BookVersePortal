<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bv" tagdir="/WEB-INF/tags" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Catalogue" />
    <jsp:param name="activePage" value="books" />
</jsp:include>

<c:choose>
    <c:when test="${requestScope.filteredBooks ne null}">
        <c:set var="bookList" value="${requestScope.filteredBooks}" scope="page" />
    </c:when>
    <c:otherwise>
        <c:set var="bookList" value="${applicationScope.libraryStore.books}" scope="page" />
    </c:otherwise>
</c:choose>

<c:set var="itemsLimit" value="${empty sessionScope.itemsPerPage ? 8 : sessionScope.itemsPerPage}" scope="page" />
<c:set var="totalFound" value="${bookList.size()}" scope="page" />
<c:set var="isTruncated" value="${param.showAll ne 'true' and totalFound gt itemsLimit}" scope="page" />

<div class="mb-6">
    <h1 class="text-2xl font-semibold text-slate-900 dark:text-white mb-1">Library Catalogue</h1>
    <p class="text-sm text-slate-600 dark:text-slate-300">Search and filter books, journals, magazines, and e-resources.</p>
</div>

<form method="get" action="${pageContext.request.contextPath}/library"
      class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-4 mb-6">
    <input type="hidden" name="action" value="books">

    <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-4">
        <div class="md:col-span-2">
            <label for="keyword" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">
                Keyword (Title, Author, or ISBN)
            </label>
            <input type="text" id="keyword" name="keyword"
                   value="<c:out value='${param.keyword}' />"
                   placeholder="e.g. Java, Database, Sri Lanka"
                   class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
        </div>

        <div>
            <label for="category" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">
                Category
            </label>
            <select id="category" name="category"
                    class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                <option value="all" ${empty param.category or param.category eq 'all' ? 'selected' : ''}>All Categories</option>
                <c:forEach var="entry" items="${applicationScope.categoryLabels}">
                    <option value="<c:out value='${entry.key}' />" ${param.category eq entry.key ? 'selected' : ''}>
                        <c:out value="${entry.value}" />
                    </option>
                </c:forEach>
            </select>
        </div>
    </div>

    <div class="flex flex-wrap items-center justify-between gap-4">
        <div class="flex flex-wrap items-center gap-4 text-sm text-slate-700 dark:text-slate-300">
            <span class="text-xs font-medium text-slate-600 dark:text-slate-400">Type:</span>
            <label class="inline-flex items-center gap-1.5">
                <input type="checkbox" name="type" value="Book"
                       ${requestScope.selectedTypeMap['Book'] ? 'checked' : ''}
                       class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                <span>Book</span>
            </label>
            <label class="inline-flex items-center gap-1.5">
                <input type="checkbox" name="type" value="Journal"
                       ${requestScope.selectedTypeMap['Journal'] ? 'checked' : ''}
                       class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                <span>Journal</span>
            </label>
            <label class="inline-flex items-center gap-1.5">
                <input type="checkbox" name="type" value="Magazine"
                       ${requestScope.selectedTypeMap['Magazine'] ? 'checked' : ''}
                       class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                <span>Magazine</span>
            </label>
            <label class="inline-flex items-center gap-1.5">
                <input type="checkbox" name="type" value="E-Resource"
                       ${requestScope.selectedTypeMap['E-Resource'] ? 'checked' : ''}
                       class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                <span>E-Resource</span>
            </label>
        </div>

        <div class="flex items-center gap-2">
            <button type="submit"
                    class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                Search
            </button>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="px-4 py-2 rounded-md border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-200 text-sm hover:bg-slate-50 dark:hover:bg-slate-700">
                Clear
            </a>
        </div>
    </div>
</form>

<div class="mb-4 flex flex-wrap items-center justify-between gap-2 text-sm text-slate-600 dark:text-slate-300">
    <div>
        <c:choose>
            <c:when test="${isTruncated}">
                Showing <span class="font-medium"><c:out value="${itemsLimit}" /></span> of
                <span class="font-medium"><c:out value="${totalFound}" /></span> items
            </c:when>
            <c:otherwise>
                Showing <span class="font-medium"><c:out value="${totalFound}" /></span> matching item(s)
            </c:otherwise>
        </c:choose>
        <c:if test="${not empty param.keyword}">
            for keyword "<span class="font-medium"><c:out value="${param.keyword}" /></span>"
        </c:if>
        <c:if test="${not empty paramValues.type}">
            | Types:
            <c:forEach var="selectedType" items="${paramValues.type}" varStatus="st">
                <c:out value="${selectedType}" /><c:if test="${not st.last}">, </c:if>
            </c:forEach>
            (primary: <c:out value="${paramValues['type'][0]}" />)
        </c:if>
    </div>

    <c:if test="${isTruncated}">
        <c:url var="showAllUrl" value="/library">
            <c:param name="action" value="books" />
            <c:param name="showAll" value="true" />
            <c:if test="${not empty param.keyword}">
                <c:param name="keyword" value="${param.keyword}" />
            </c:if>
            <c:if test="${not empty param.category}">
                <c:param name="category" value="${param.category}" />
            </c:if>
            <c:forEach var="selectedType" items="${paramValues.type}">
                <c:param name="type" value="${selectedType}" />
            </c:forEach>
        </c:url>
        <a href="<c:out value='${showAllUrl}' />"
           class="text-indigo-600 hover:underline dark:text-indigo-400 font-medium">
            Show all items
        </a>
    </c:if>
</div>

<c:choose>
    <c:when test="${empty bookList}">
        <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-8 text-center">
            <p class="text-slate-700 dark:text-slate-200 font-medium mb-1">No matching resources found</p>
            <p class="text-sm text-slate-500 dark:text-slate-400 mb-4">Try clearing your filters or searching with a different keyword.</p>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="inline-block px-4 py-2 rounded-md border border-slate-300 dark:border-slate-600 text-sm text-slate-700 dark:text-slate-200 hover:bg-slate-50 dark:hover:bg-slate-700">
                Reset Filters
            </a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            <c:choose>
                <c:when test="${isTruncated}">
                    <c:forEach var="book" items="${bookList}" begin="0" end="${itemsLimit - 1}">
                        <bv:bookCard book="${book}" categoryLabel="${applicationScope.categoryLabels[book.category]}" showDescription="true">
                            <jsp:attribute name="detailsUrl" trim="true">
                                <c:url value="/library">
                                    <c:param name="action" value="details" />
                                    <c:param name="id" value="${book.id}" />
                                </c:url>
                            </jsp:attribute>
                        </bv:bookCard>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <c:forEach var="book" items="${bookList}">
                        <bv:bookCard book="${book}" categoryLabel="${applicationScope.categoryLabels[book.category]}" showDescription="true">
                            <jsp:attribute name="detailsUrl" trim="true">
                                <c:url value="/library">
                                    <c:param name="action" value="details" />
                                    <c:param name="id" value="${book.id}" />
                                </c:url>
                            </jsp:attribute>
                        </bv:bookCard>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/includes/footer.jsp" />
