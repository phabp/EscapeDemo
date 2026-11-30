<%@ include file="/init.jsp" %>

<%@ page import="com.liferay.portal.kernel.util.HtmlUtil" %>
<%@ page import="com.liferay.portal.kernel.util.ParamUtil" %>
<%@ page import="com.liferay.portal.kernel.util.Validator" %>

<%--
	DEMONSTRACAO 1: HtmlUtil.escape - o valor entra no TEXTO HTML.
	O bloco "Sem escape" e vulneravel de proposito. Use apenas em ambiente local.
--%>

<%
String nome = ParamUtil.getString(request, "nome");
%>

<portlet:renderURL var="voltarURL" />

<portlet:renderURL var="enviarURL">
	<portlet:param name="mvcPath" value="/html_escape.jsp" />
</portlet:renderURL>

<p><a href="<%= voltarURL %>">&larr; Voltar</a></p>

<h3>1. HtmlUtil.escape: o valor entra no texto HTML</h3>

<p>Sugestao de teste: <code>&lt;img src=x onerror=alert('html')&gt;</code></p>

<aui:form action="<%= enviarURL %>" method="post" name="fm">
	<aui:input label="Nome" name="nome" type="text" value="<%= nome %>" />

	<aui:button type="submit" value="Enviar" />
</aui:form>

<% if (Validator.isNotNull(nome)) { %>

	<hr />

	<%-- BLOCO A: SEM ESCAPE --%>

	<h4>A. Sem escape</h4>

	<p>Codigo no JSP: <code>&lt;p&gt;&lt;%= nome %&gt;&lt;/p&gt;</code></p>

	<div class="alert alert-danger">
		<p><%= nome %></p>
	</div>

	<%-- BLOCO B: COM HtmlUtil.escape --%>

	<h4>B. Com HtmlUtil.escape</h4>

	<p>Codigo no JSP: <code>&lt;p&gt;&lt;%= HtmlUtil.escape(nome) %&gt;&lt;/p&gt;</code></p>

	<div class="alert alert-success">
		<p><%= HtmlUtil.escape(nome) %></p>
	</div>

<% } %>