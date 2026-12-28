<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output method="html"
				indent="yes"
				encoding="UTF-8"/>
	<xsl:template match="/">
		<ul>
			<xsl:apply-templates/>
		</ul>
	</xsl:template>

	<xsl:template match="TASK">
		<li>
			<xsl:value-of select="@TITLE"/>
			<!-- The serializer does not indent after text, so start each paragraph on its own line -->
			<xsl:variable name="newline"
				select="concat('&#10;', string-join((1 to 2 * count(ancestor::TASK) + 2) ! '   ', ''))"/>

			<!-- Blank lines in a comment separate paragraphs -->
			<xsl:for-each select="tokenize(COMMENTS[1], '\n\s*\n')[normalize-space()]">
				<xsl:value-of select="$newline"/>
				<p><xsl:value-of select="replace(., '^\s+|\s+$', '')"/></p>
			</xsl:for-each>

			<xsl:for-each select="FILEREFPATH[normalize-space()]">
				<xsl:value-of select="$newline"/>
				<p><a href="{.}"><xsl:value-of select="."/></a></p>
			</xsl:for-each>
			<xsl:if test="TASK">
				<ul>
					<xsl:apply-templates/>
				</ul>
			</xsl:if>
		</li>
	</xsl:template>

	<xsl:template match="* | node()">
		<xsl:apply-templates/>
	</xsl:template>

</xsl:stylesheet>
