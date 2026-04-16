<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:out="dummy namespace" version="1.0">

<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
<xsl:namespace-alias stylesheet-prefix="out" result-prefix="xsl" /> 

<xsl:template match="/">
    <xsl:apply-templates/>
</xsl:template>


<xsl:template match="rules">

	<out:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:nlp="http://uk.gov.dstl/baleen/parse" version="1.0">

	<out:import href="../../xsl/parser.xsl"/>
	
	<out:template match="nlp:token" mode="parse">

		<out:copy>
			<out:apply-templates select="@*|comment()"/>
    		<xsl:apply-templates select="rule[count(right)=1]" mode="R1"/>
			<out:apply-templates select="*"/>
		</out:copy>

		<xsl:for-each select="//right[@pos &gt;= 2]/@type[not(. = preceding::right[@pos &gt;= 2]/@type)]">
				<xsl:variable name="varName" select="concat('next-', .)"/>
				<out:variable name="{$varName}" select="following-sibling::nlp:token[nlp:lemma/@type='{.}']"/>
		</xsl:for-each>
		
    	<xsl:apply-templates select="rule[count(right)=2]" mode="R2"/>
    	<xsl:apply-templates select="rule[count(right)=3]" mode="R3"/>
    	
		<out:apply-templates select="following-sibling::nlp:token[1]" mode="parse"/>
	
	</out:template>

	</out:stylesheet>
	
</xsl:template>



<xsl:template match="rule" mode="R1">

	<out:if test="nlp:lemma/@type='{right[@pos='1']/@type}'">
		<out:call-template name="createToken1R">
			<out:with-param name="leftType" select="'{left/@type}'"/>
			<out:with-param name="rightType" select="'{right[@pos='1']/@type}'"/>
			<out:with-param name="rule" select="'{left/@type} -> {right[@pos='1']/@type}'"/>
			<out:with-param name="ruleId" select="'{@id}'"/>
		</out:call-template>
	</out:if>
	
</xsl:template>



<xsl:template match="rule" mode="R2">

	<out:if test="nlp:lemma/@type='{right[@pos='1']/@type}' and $next-{right[@pos='2']/@type}/@start = current()/@finish + 1">
		<out:call-template name="createToken2R">
			<out:with-param name="leftType" select="'{left/@type}'"/>
			<out:with-param name="right1Type" select="'{right[@pos='1']/@type}'"/>
			<out:with-param name="right2Type" select="'{right[@pos='2']/@type}'"/>
			<out:with-param name="nextList" select="$next-{right[@pos='2']/@type}"/>
			<out:with-param name="rule" select="'{left/@type} -> {right[@pos='1']/@type} {right[@pos='2']/@type}'"/>
			<out:with-param name="ruleId" select="'{@id}'"/>
		</out:call-template>
	</out:if>
	
</xsl:template>



<xsl:template match="rule" mode="R3">

<!--
	<out:if test="lemma/@type='{right[@pos='1']/@type}' and $next-{right[@pos='2']/@type}/@start = current()/@finish+1 and $next-{right[@pos='3']/@type}/@start = $next-{right[@pos='2']/@type}[@start = current()/@finish+1]/@finish+1">
	<out:if test="lemma/@type='{right[@pos='1']/@type}' and $next-{right[@pos='2']/@type}[@start = current()/@finish+1]/@finish = $next-{right[@pos='3']/@type}/@start - 1">
	<out:if test="lemma/@type='{right[@pos='1']/@type}' and $next-{right[@pos='2']/@type}[@start = current()/@finish+1] and $next-{right[@pos='3']/@type}[@start - 1 = $next-{right[@pos='2']/@type}[@start = current()/@finish+1]/@finish]">
-->
	<out:if test="nlp:lemma/@type='{right[@pos='1']/@type}' and $next-{right[@pos='2']/@type}[@start = current()/@finish+1] and $next-{right[@pos='3']/@type}[@start - 1 = $next-{right[@pos='2']/@type}[@start = current()/@finish+1]/@finish]">
		<out:call-template name="createToken3R">
			<out:with-param name="leftType" select="'{left/@type}'"/>
			<out:with-param name="right1Type" select="'{right[@pos='1']/@type}'"/>
			<out:with-param name="right2Type" select="'{right[@pos='2']/@type}'"/>
			<out:with-param name="right3Type" select="'{right[@pos='3']/@type}'"/>
			<out:with-param name="nextList1" select="$next-{right[@pos='2']/@type}"/>
			<out:with-param name="nextList2" select="$next-{right[@pos='3']/@type}"/>
			<out:with-param name="rule" select="'{left/@type} -> {right[@pos='1']/@type} {right[@pos='2']/@type} {right[@pos='3']/@type}'"/>
			<out:with-param name="ruleId" select="'{@id}'"/>
		</out:call-template>
	</out:if>

</xsl:template>



</xsl:stylesheet>
