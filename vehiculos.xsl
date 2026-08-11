<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>

<head>

    <title>Catálogo XML - Neo Rent Car</title>

    <style>

        body{
            font-family:Arial,sans-serif;
            background:#f8fafc;
            margin:0;
            padding:40px;
        }

        h1{
            text-align:center;
            color:#0F172A;
        }

        .grid{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:30px;
            margin-top:40px;
        }

        .card{
            background:white;
            border-radius:15px;
            overflow:hidden;
            box-shadow:0 5px 20px rgba(0,0,0,.1);
        }

        .card img{
            width:100%;
            height:220px;
            object-fit:cover;
        }

        .contenido{
            padding:20px;
        }

        .contenido h2{
            color:#0F172A;
            margin-bottom:10px;
        }

    </style>

</head>

<body>

    <h1>Catálogo Neo Rent Car</h1>

    <div class="grid">

        <xsl:for-each select="vehiculos/vehiculo">

            <div class="card">

                <img>
                    <xsl:attribute name="src">
                        <xsl:value-of select="imagen"/>
                    </xsl:attribute>
                </img>

                <div class="contenido">

                    <h2>
                        <xsl:value-of select="modelo"/>
                    </h2>

                    <p>
                        Año:
                        <xsl:value-of select="año"/>
                    </p>

                    <p>
                        Precio por día:
                        $<xsl:value-of select="precio"/>
                    </p>

                </div>

            </div>

        </xsl:for-each>

    </div>

</body>

</html>

</xsl:template>

</xsl:stylesheet>