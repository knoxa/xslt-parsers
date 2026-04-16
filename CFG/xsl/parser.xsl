<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://uk.gov.dstl/baleen/parse" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" exclude-result-prefixes="nlp" version="1.0">

<xsl:output method="xml" encoding="UTF-8" indent="yes"/>

<xsl:template match="/|*|@*|comment()|processing-instruction()|text()">
  <xsl:copy>
    <xsl:apply-templates select="*|@*|comment()|processing-instruction()|text()"/>
  </xsl:copy>
</xsl:template>

<xsl:template match="nlp:sentence">
	<xsl:copy>
		<xsl:apply-templates select="@*"/>
		<xsl:apply-templates select="nlp:token[1]" mode="parse"/>
	</xsl:copy>
</xsl:template>

<xsl:template name="createToken1R">

	<xsl:param name="leftType"/>
	<xsl:param name="rightType"/>
	<xsl:param name="rule"/>
	<xsl:param name="ruleId"/>
	
	<xsl:if test="not(./nlp:lemma[@type=$leftType])">
<!--
		<xsl:message><xsl:value-of select="$rule"/> ([<xsl:value-of select="surface"/>])</xsl:message>
-->
		<xsl:comment> <xsl:value-of select="concat(' ', $rule, ' ')"/> </xsl:comment>
		<lemma type="{$leftType}" rule="{$ruleId}"/>
	</xsl:if>
	
</xsl:template>

<xsl:template name="createToken2R">

	<xsl:param name="leftType"/>
	<xsl:param name="right1Type"/>
	<xsl:param name="right2Type"/>
	<xsl:param name="nextList"/>
	<xsl:param name="rule"/>
	<xsl:param name="ruleId"/>
	
	<xsl:variable name="currentToken" select="."/>
	<xsl:variable name="alreadySeen" select="following-sibling::nlp:token[nlp:lemma/@type=$leftType]"/>
	<xsl:for-each select="$alreadySeen[1]"/>
	<xsl:for-each select="$nextList[@start = $currentToken/@finish + 1]">
	<xsl:if test="not($alreadySeen[($currentToken/@start = ./@start) and (./@finish = current()/@finish)])">
		<xsl:variable name="surface">
			<xsl:value-of select="$currentToken/nlp:surface"/>
			<xsl:if test="nlp:surface/../@begin &gt; $currentToken/nlp:surface/../@end"><xsl:text> </xsl:text></xsl:if>
			<xsl:value-of select="nlp:surface"/>
		</xsl:variable>
		<!--
		<xsl:message><xsl:value-of select="$ruleId"/>: <xsl:value-of select="$rule"/> ([<xsl:value-of select="$currentToken/surface"/>][<xsl:value-of select="./surface"/>])</xsl:message>
		-->
		<token finish="{./@finish}" start="{$currentToken/@start}" end="{./@end}" begin="{$currentToken/@begin}">
			<xsl:comment> <xsl:value-of select="concat(' ', $rule, ' ')"/> </xsl:comment>
			<lemma type="{$leftType}" rule="{$ruleId}"/>
			<surface><xsl:value-of select="$surface"/></surface>
			<xsl:call-template name="copyToken">
				<xsl:with-param name="token" select="$currentToken"/>
				<xsl:with-param name="lemmaType" select="$right1Type"/>
			</xsl:call-template>
			<xsl:call-template name="copyToken">
				<xsl:with-param name="token" select="."/>
				<xsl:with-param name="lemmaType" select="$right2Type"/>
			</xsl:call-template>
		</token>
	</xsl:if>
	</xsl:for-each>
	
</xsl:template>


<xsl:template name="createToken3R">

	<xsl:param name="leftType"/>
	<xsl:param name="right1Type"/>
	<xsl:param name="right2Type"/>
	<xsl:param name="right3Type"/>
	<xsl:param name="nextList1"/>
	<xsl:param name="nextList2"/>
	<xsl:param name="rule"/>
	<xsl:param name="ruleId"/>
	
	<xsl:variable name="currentToken" select="."/>
	<xsl:variable name="alreadySeen" select="following-sibling::nlp:token[nlp:lemma/@type=$leftType]"/>
	<xsl:for-each select="$alreadySeen[1]"/>
	<xsl:for-each select="$nextList1[@start = $currentToken/@finish + 1]">
		<xsl:variable name="midToken" select="."/>
		<xsl:for-each select="$nextList2[@start = $midToken/@finish + 1]">
			<xsl:if test="not($alreadySeen[($currentToken/@start = ./@start) and (./@finish = current()/@finish)])">
				<xsl:variable name="surface">
					<xsl:value-of select="$currentToken/nlp:surface"/>
					<xsl:if test="$midToken/nlp:surface/../@begin &gt; $currentToken/nlp:surface/../@end"><xsl:text> </xsl:text></xsl:if>
					<xsl:value-of select="$midToken/nlp:surface"/>
					<xsl:if test="nlp:surface/../@begin &gt; $midToken/nlp:surface/../@end"><xsl:text> </xsl:text></xsl:if>
					<xsl:value-of select="nlp:surface"/>
				</xsl:variable>
				<!--
				<xsl:message><xsl:value-of select="$ruleId"/>: <xsl:value-of select="$rule"/> ([<xsl:value-of select="$currentToken/surface"/>][<xsl:value-of select="$midToken/surface"/>][<xsl:value-of select="./surface"/>])</xsl:message>
				-->
				<token finish="{./@finish}" start="{$currentToken/@start}" end="{./@end}" begin="{$currentToken/@begin}">
					<xsl:comment> <xsl:value-of select="concat(' ', $rule, ' ')"/> </xsl:comment>
					<lemma type="{$leftType}" rule="{$ruleId}"/>
					<surface><xsl:value-of select="$surface"/></surface>
					<xsl:call-template name="copyToken">
						<xsl:with-param name="token" select="$currentToken"/>
						<xsl:with-param name="lemmaType" select="$right1Type"/>
					</xsl:call-template>
					<xsl:call-template name="copyToken">
						<xsl:with-param name="token" select="$midToken"/>
						<xsl:with-param name="lemmaType" select="$right2Type"/>
					</xsl:call-template>
					<xsl:call-template name="copyToken">
						<xsl:with-param name="token" select="."/>
						<xsl:with-param name="lemmaType" select="$right3Type"/>
					</xsl:call-template>
				</token>
			</xsl:if>
		</xsl:for-each>
	</xsl:for-each>
</xsl:template>


<xsl:template name="copyToken">
	<xsl:param name="token"/>
	<xsl:param name="lemmaType"/>
	<xsl:for-each select="$token">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="nlp:lemma[@type=$lemmaType]"/>
			<xsl:copy-of select="nlp:lemma[not(@type=$lemmaType)]"/>
			<xsl:copy-of select="nlp:*[not(name()='lemma')]"/>
		</xsl:copy>
	</xsl:for-each>
</xsl:template>


</xsl:stylesheet>
