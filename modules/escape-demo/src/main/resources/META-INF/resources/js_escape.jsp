<%@ include file="/init.jsp" %>

<%@ page import="com.liferay.portal.kernel.util.HtmlUtil" %>
<%@ page import="com.liferay.portal.kernel.util.ParamUtil" %>
<%@ page import="com.liferay.portal.kernel.util.Validator" %>

<%--
	DEMONSTRACAO 2: HtmlUtil.escapeJS - o valor entra numa STRING JAVASCRIPT (num onclick).
	Os blocos A e B sao vulneraveis de proposito. Use apenas em ambiente local.
--%>

<%
String nome = ParamUtil.getString(request, "nome");
%>

<portlet:renderURL var="voltarURL" />

<portlet:renderURL var="enviarURL">
	<portlet:param name="mvcPath" value="/js_escape.jsp" />
</portlet:renderURL>

<p><a href="<%= voltarURL %>">&larr; Voltar</a></p>

<h3>2. HtmlUtil.escapeJS: o valor entra numa string JavaScript</h3>

<p>Sugestao de teste: <code>';alert('js');//</code></p>

<aui:form action="<%= enviarURL %>" method="post" name="fm">
	<aui:input label="Nome" name="nome" type="text" value="<%= nome %>" />

	<aui:button type="submit" value="Enviar" />
</aui:form>

<% if (Validator.isNotNull(nome)) { %>

	<hr />

	<p>Em cada bloco, clique em <strong>mostrar</strong>. O botao coloca o valor numa string JavaScript e o exibe abaixo dele.</p>

	<%-- BLOCO A: SEM ESCAPE --%>

	<h4>A. Sem escape</h4>

	<p>Codigo no JSP: <code>onclick="... .textContent = '&lt;%= nome %&gt;';"</code></p>

	<div class="alert alert-danger">
		<button onclick="document.getElementById('<portlet:namespace />saidaA').textContent = '<%= nome %>';" type="button">
			mostrar
		</button>

		<div id="<portlet:namespace />saidaA"></div>
	</div>

	<%-- BLOCO B: COM HtmlUtil.escape (CONTEXTO ERRADO) --%>

	<h4>B. Com HtmlUtil.escape (o metodo de outro contexto)</h4>

	<p>Codigo no JSP: <code>onclick="... .textContent = '&lt;%= HtmlUtil.escape(nome) %&gt;';"</code></p>

	<div class="alert alert-warning">
		<button onclick="document.getElementById('<portlet:namespace />saidaB').textContent = '<%= HtmlUtil.escape(nome) %>';" type="button">
			mostrar
		</button>

		<div id="<portlet:namespace />saidaB"></div>
	</div>

	<%-- BLOCO C: COM HtmlUtil.escapeJS (CONTEXTO CERTO) --%>

	<h4>C. Com HtmlUtil.escapeJS (o metodo deste contexto)</h4>

	<p>Codigo no JSP: <code>onclick="... .textContent = '&lt;%= HtmlUtil.escapeJS(nome) %&gt;';"</code></p>

	<div class="alert alert-success">
		<button onclick="document.getElementById('<portlet:namespace />saidaC').textContent = '<%= HtmlUtil.escapeJS(nome) %>';" type="button">
			mostrar
		</button>

		<div id="<portlet:namespace />saidaC"></div>
	</div>

<% } %>