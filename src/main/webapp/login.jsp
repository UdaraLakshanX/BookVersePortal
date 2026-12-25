<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Login" />
    <jsp:param name="activePage" value="login" />
</jsp:include>

<div class="max-w-md mx-auto">
    <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-6">
        <h1 class="text-xl font-semibold text-slate-900 dark:text-white mb-1">Sign In</h1>
        <p class="text-sm text-slate-600 dark:text-slate-300 mb-5">Access your BookVerse member or staff account.</p>

        <c:if test="${not empty param.redirectMsg}">
            <div class="mb-4 rounded-md border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-800 dark:border-amber-800 dark:bg-amber-900/30 dark:text-amber-200">
                <c:out value="${param.redirectMsg}" />
            </div>
        </c:if>

        <c:if test="${not empty requestScope.errorMessage}">
            <div class="mb-4 rounded-md border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700 dark:border-red-800 dark:bg-red-900/30 dark:text-red-300">
                <c:out value="${requestScope.errorMessage}" />
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-4">
            <input type="hidden" name="action" value="login">

            <div>
                <label for="email" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Email Address</label>
                <input type="email" id="email" name="email" required
                       value="<c:out value='${not empty param.email ? param.email : cookie.rememberedEmail.value}' />"
                       placeholder="you@bookverse.lk"
                       class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
            </div>

            <div>
                <label for="password" class="block text-xs font-medium text-slate-700 dark:text-slate-300 mb-1">Password</label>
                <input type="password" id="password" name="password" required
                       class="w-full rounded-md border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-900 px-3 py-2 text-sm text-slate-900 dark:text-slate-100 focus:outline-none focus:ring-2 focus:ring-indigo-500">
            </div>

            <label class="inline-flex items-center gap-2 text-sm text-slate-700 dark:text-slate-300">
                <input type="checkbox" name="remember"
                       ${not empty cookie.rememberedEmail.value ? 'checked' : ''}
                       class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                <span>Remember my email</span>
            </label>

            <button type="submit"
                    class="w-full px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                Sign In
            </button>
        </form>

        <p class="mt-4 text-center text-sm text-slate-600 dark:text-slate-300">
            New to BookVerse?
            <a href="${pageContext.request.contextPath}/register.jsp"
               class="text-indigo-600 hover:underline dark:text-indigo-400 font-medium">
                Create an account
            </a>
        </p>
    </div>

    <div class="mt-4 bg-slate-100 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 rounded-lg p-4 text-xs text-slate-600 dark:text-slate-300">
        <p class="font-semibold text-slate-700 dark:text-slate-200 mb-1">Demo Accounts for Testing</p>
        <p>Member: <code class="font-mono">nimal@bookverse.lk</code> / <code class="font-mono">member123</code></p>
        <p class="mt-0.5">Staff: <code class="font-mono">staff@bookverse.lk</code> / <code class="font-mono">staff123</code></p>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
