<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei" version="1.0">
    <xsl:output method="text" encoding="UTF-8" />
    <xsl:template match="/tei:TEI/tei:text/tei:body">
        <xsl:value-of select="." />
    </xsl:template>
    <xsl:template match="text()" />
</xsl:stylesheet>