<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageNote" value="Preferences updated via Cookies and Session scope." scope="page" />

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Preferences" />
    <jsp:param name="activePage" value="preferences" />
</jsp:include>

<div class="mb-6">
    <h1 class="text-2xl font-semibold text-slate-900 dark:text-white mb-1">Display Preferences</h1>
    <p class="text-sm text-slate-600 dark:text-slate-300">Customize your portal theme and catalogue pagination settings.</p>
</div>

<c:if test="${param.msg eq 'saved'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        <c:out value="${pageScope.pageNote}" />
    </div>
</c:if>

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5 mb-8">
    <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-4">Portal Settings</h2>
    <c:set var="currentTheme" value="${cookie.displayTheme.value eq 'dark' ? 'dark' : 'light'}" scope="page" />
    <c:set var="currentLimit" value="${empty sessionScope.itemsPerPage ? '8' : sessionScope.itemsPerPage}" scope="page" />

    <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-5 max-w-md">
        <input type="hidden" name="action" value="savePreferences">

        <div>
            <span class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-2">Display Theme</span>
            <div class="flex items-center gap-6 text-sm text-slate-700 dark:text-slate-200">
                <label class="inline-flex items-center gap-2">
                    <input type="radio" name="theme" value="light"
                           ${currentTheme eq 'light' ? 'checked' : ''}
                           class="text-indigo-600 focus:ring-indigo-500">
                    <span>Light</span>
                </label>
                <label class="inline-flex items-center gap-2">
                    <input type="radio" name="theme" value="dark"
                           ${currentTheme eq 'dark' ? 'checked' : ''}
                           class="text-indigo-600 focus:ring-indigo-500">
                    <span>Dark</span>
                </label>
            </div>
        </div>

        <div>
            <label for="itemsPerPage" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">
                Catalogue Items Per Page
            </label>
            <select id="itemsPerPage" name="itemsPerPage"
                    class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
                <option value="4" ${currentLimit eq '4' ? 'selected' : ''}>4 items</option>
                <option value="6" ${currentLimit eq '6' ? 'selected' : ''}>6 items</option>
                <option value="8" ${currentLimit eq '8' ? 'selected' : ''}>8 items</option>
            </select>
        </div>

        <button type="submit"
                class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
            Save Preferences
        </button>
    </form>
</section>

<details class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg">
    <summary class="cursor-pointer px-5 py-3.5 text-sm font-semibold text-slate-800 dark:text-slate-100 select-none hover:bg-slate-50 dark:hover:bg-slate-700/50 rounded-lg">
        Browser &amp; Support Details (click to view)
    </summary>
    <div class="px-5 pb-5 pt-2 border-t border-slate-200 dark:border-slate-700 overflow-x-auto">
        <table class="w-full text-sm text-left border-collapse">
            <thead>
                <tr class="border-b border-slate-200 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400">
                    <th class="py-2 pr-4 w-1/3">Detail</th>
                    <th class="py-2">Value</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Display Theme</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200">
                        <c:out value="${empty cookie.displayTheme.value ? 'light (default)' : cookie.displayTheme.value}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Remembered Email</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200">
                        <c:out value="${empty cookie['rememberedEmail'].value ? 'Not saved' : cookie['rememberedEmail'].value}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Items Per Page</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200">
                        <c:out value="${empty sessionScope.itemsPerPage ? '8 (default)' : sessionScope.itemsPerPage}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Library Name</td>
                    <td class="py-2.5 text-slate-800 dark:text-slate-200">
                        <c:out value="${initParam.libraryName}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Borrowing Limit</td>
                    <td class="py-2.5 text-slate-800 dark:text-slate-200">
                        <c:out value="${initParam['maxBorrowLimit']}" /> active items
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Signed-In User</td>
                    <td class="py-2.5 text-slate-800 dark:text-slate-200">
                        <c:out value="${empty sessionScope.loggedUser ? 'Guest' : sessionScope.loggedUser.fullName}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Request Method &amp; Protocol</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200">
                        <c:out value="${pageContext.request.method}" /> / <c:out value="${pageContext.request.protocol}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Server &amp; Session Timeout</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200 break-all">
                        <c:out value="${pageContext.servletContext.serverInfo}" /> / <c:out value="${pageContext.session.maxInactiveInterval}" /> seconds
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Browser</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200 break-all">
                        <c:out value="${header['User-Agent']}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Host</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200">
                        <c:out value="${header.host}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Preferred Languages</td>
                    <td class="py-2.5 font-mono text-xs text-slate-800 dark:text-slate-200">
                        <c:choose>
                            <c:when test="${not empty headerValues['Accept-Language']}">
                                <c:forEach var="lang" items="${headerValues['Accept-Language']}" varStatus="st">
                                    <c:out value="${lang}" /><c:if test="${not st.last}"> | </c:if>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>Not sent</c:otherwise>
                        </c:choose>
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-slate-700 dark:text-slate-300">Status Note</td>
                    <td class="py-2.5 text-slate-800 dark:text-slate-200">
                        <c:out value="${pageScope.pageNote}" />
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</details>

<jsp:include page="/includes/footer.jsp" />
