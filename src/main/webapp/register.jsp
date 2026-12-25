<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:useBean id="regForm" class="lk.jiat.bookverseportal.model.MemberBean" scope="request">
    <jsp:setProperty name="regForm" property="*" />
</jsp:useBean>
<jsp:setProperty name="regForm" property="password" value="" />

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Register" />
    <jsp:param name="activePage" value="register" />
</jsp:include>

<div class="max-w-lg mx-auto bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-6">
    <h1 class="text-xl font-semibold text-slate-900 dark:text-white mb-1">Create Member Account</h1>
    <p class="text-sm text-slate-600 dark:text-slate-300 mb-5">Register to reserve books and track your reading history.</p>

    <c:if test="${not empty requestScope.errorMessage}">
        <div class="mb-4 rounded-md border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700 dark:border-red-800 dark:bg-red-900/30 dark:text-red-300">
            <p><c:out value="${requestScope.errorMessage}" /></p>
            <c:if test="${not empty regForm.email}">
                <p class="mt-1 text-xs">
                    Attempted email: <span class="font-medium"><c:out value="${regForm.email}" /></span>
                </p>
            </c:if>
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-4">
        <input type="hidden" name="action" value="register">

        <div>
            <label for="fullName" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Full Name</label>
            <input type="text" id="fullName" name="fullName" required
                   value="<c:out value='${regForm.fullName}' />"
                   placeholder="e.g. Kasun Perera"
                   class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
        </div>

        <div>
            <label for="email" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Email Address</label>
            <input type="email" id="email" name="email" required
                   value="<c:out value='${regForm.email}' />"
                   placeholder="you@example.lk"
                   class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
        </div>

        <div>
            <label for="password" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Password</label>
            <input type="password" id="password" name="password" required minlength="4"
                   placeholder="At least 4 characters"
                   class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
        </div>

        <div>
            <span class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-2">Favorite Genres (optional)</span>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-2 text-sm text-slate-700 dark:text-slate-300">
                <c:forEach var="entry" items="${applicationScope.categoryLabels}">
                    <c:set var="isChecked" value="false" scope="page" />
                    <c:forEach var="g" items="${paramValues.favoriteGenres}">
                        <c:if test="${g eq entry.key}">
                            <c:set var="isChecked" value="true" scope="page" />
                        </c:if>
                    </c:forEach>
                    <label class="inline-flex items-center gap-2">
                        <input type="checkbox" name="favoriteGenres"
                               value="<c:out value='${entry.key}' />"
                               ${isChecked ? 'checked' : ''}
                               class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                        <span><c:out value="${entry.value}" /></span>
                    </label>
                </c:forEach>
            </div>

            <c:if test="${not empty paramValues.favoriteGenres}">
                <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">
                    Selected:
                    <c:forEach var="g" items="${paramValues.favoriteGenres}" varStatus="st">
                        <c:out value="${applicationScope.categoryLabels[g]}" /><c:if test="${not st.last}">, </c:if>
                    </c:forEach>
                </p>
            </c:if>
        </div>

        <button type="submit"
                class="w-full px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
            Register
        </button>
    </form>

    <p class="mt-4 text-center text-sm text-slate-600 dark:text-slate-300">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login.jsp"
           class="text-indigo-600 hover:underline dark:text-indigo-400 font-medium">
            Sign in
        </a>
    </p>
</div>

<jsp:include page="/includes/footer.jsp" />
