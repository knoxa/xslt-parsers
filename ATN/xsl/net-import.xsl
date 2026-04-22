<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://uk.gov.dstl/baleen/parse" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:flag="http://knoxa.github.io/xml/flag" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common" exclude-result-prefixes="exslt nlp flag" version="1.0">

<xsl:template match="/|*|@*|comment()|processing-instruction()|text()">
  <xsl:copy>
    <xsl:apply-templates select="*|@*|comment()|processing-instruction()|text()"/>
  </xsl:copy>
</xsl:template>


<xsl:template match="nlp:sentence">
<xsl:copy>
	<xsl:copy-of select="@*|comment()"/>
	<xsl:apply-templates select="nlp:token[1]" mode="parse"/>
	<xsl:copy-of select="nlp:annotation"/>
</xsl:copy>
</xsl:template>


<!-- 
	This template may be overwritten by a stylesheet implementing a transition graph. The default behaviour
	is to copy the input token to output.
	
	A stylesheet overriding this template must not modify the output tree directly. Instead it passes its
	result tree as a parameter in a call to networkParseResults. Valid end states in the transition graph
	are indicated by a <flag:finish/> element. The networkParseResult template finds the last of these (if any)
	modifies the output tree to create a new token covering the tokens from the current position to the token
	identified by the last <flag:finish/>. The lemmas for this new token are copied from the <flag:lemma/>
	elements that are children of the <flag:finish/>.
 -->
<xsl:template match="nlp:token" mode="parse">
	<xsl:copy-of select="."/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="parse"/>
</xsl:template>


<xsl:template name="networkParseResults">

	<xsl:param name="parseRTF"/>
	<xsl:variable name="parseNodeSet" select="exslt:node-set($parseRTF)"/>

	<xsl:variable name="text" select="ancestor::nlp:document[1]/nlp:text[1]"/>
		
	<xsl:variable name="finish">
	<xsl:for-each select="$parseNodeSet/flag:finish">
		<xsl:sort select="@pos" data-type="number" order="ascending"/>
		<xsl:if test = "position() = last()">
			<xsl:copy-of select="."/>
		</xsl:if>
	</xsl:for-each>
	</xsl:variable>
	
	<xsl:variable name="finishNodeSet" select="exslt:node-set($finish)"/>
	
	<xsl:variable name="offset">
		<xsl:choose>
			<xsl:when test="count($finishNodeSet/flag:finish) &gt; 0">
				<xsl:value-of select="$finishNodeSet/flag:finish[1]/@pos"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="current()/@end"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	
	<xsl:choose>

		<xsl:when test="$offset = current()/@end">
			<xsl:copy>
				<xsl:copy-of select="@*"/>
				<xsl:copy-of select="nlp:surface"/>
				<xsl:choose>
				<xsl:when test="$finishNodeSet/flag:finish[1] and not($finishNodeSet/flag:finish[1]/flag:lemma/@type = 'NP')">
					<xsl:apply-templates select="$finishNodeSet/flag:finish[1]/flag:lemma" mode="insertLemma"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:copy-of select="nlp:lemma"/>
				</xsl:otherwise>
				</xsl:choose>
				<xsl:copy-of select="nlp:dependent"/>
				<xsl:copy-of select="nlp:token"/>
			</xsl:copy>
		</xsl:when>
		<xsl:otherwise>
		<token begin="{@begin}" end="{$offset}">
			<surface><xsl:value-of select="substring($text, @begin + 1, $offset - @begin)"/></surface>
			<xsl:apply-templates select="$finishNodeSet/flag:finish[1]/flag:lemma" mode="insertLemma"/>
			<!-- 
			<xsl:copy-of select="$parseRTF"/>
			<xsl:copy-of select="$finish"/>
			 -->
			<xsl:copy-of select="."/>
			<xsl:copy-of select="following-sibling::nlp:token[@end &lt;= $offset]"/>
		</token>
		</xsl:otherwise>
	</xsl:choose>
	
	<xsl:apply-templates select="following-sibling::nlp:token[@begin &gt;= $offset][1]" mode="parse"/>
	
</xsl:template>


<xsl:template match="flag:lemma" mode="insertLemma">
	<xsl:element name="lemma">
		<xsl:copy-of select="@*|text()"/>
	</xsl:element>
</xsl:template>


</xsl:stylesheet>
