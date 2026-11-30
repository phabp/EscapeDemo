<%@ include file="/init.jsp" %>

<%--
	DEMONSTRACAO DE ESCAPE
--%>

<portlet:renderURL var="htmlEscapeURL">
	<portlet:param name="mvcPath" value="/html_escape.jsp" />
</portlet:renderURL>

<portlet:renderURL var="jsEscapeURL">
	<portlet:param name="mvcPath" value="/js_escape.jsp" />
</portlet:renderURL>

<h3>Demonstracao de escape no Liferay</h3>

<ul>
	<li><a href="<%= htmlEscapeURL %>">1. HtmlUtil.escape (valor no texto HTML)</a></li>
	<li><a href="<%= jsEscapeURL %>">2. HtmlUtil.escapeJS (valor dentro de JavaScript)</a></li>
</ul>