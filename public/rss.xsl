<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:atom="http://www.w3.org/2005/Atom">
  <xsl:output method="html" version="1.0" encoding="utf-8" indent="yes"/>
  <xsl:template match="/rss/channel">
    <html lang="zh-CN">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title><xsl:value-of select="title"/> · RSS 订阅</title>
        <style>
          :root { color-scheme: light; }
          * { box-sizing: border-box; }
          body {
            margin: 0; background: #f5f5f7; color: #1d1d1f;
            font: 16px/1.7 -apple-system, BlinkMacSystemFont, "PingFang SC", "Microsoft YaHei", sans-serif;
            -webkit-font-smoothing: antialiased;
          }
          .wrap { max-width: 720px; margin: 0 auto; padding: 48px 20px 64px; }
          .brand { color: #0071e3; font-size: 13px; font-weight: 600; letter-spacing: 2px; margin: 0 0 6px; }
          h1 { font-size: 30px; margin: 6px 0 8px; }
          .desc { color: #6e6e73; margin: 0 0 24px; }
          .howto {
            background: #fff; border: 1px solid #d8d8dd; border-radius: 14px;
            padding: 16px 20px; margin-bottom: 28px; font-size: 14.5px;
          }
          .howto strong { color: #0071e3; }
          .howto code {
            background: #efeff2; padding: 2px 8px; border-radius: 6px;
            font-family: ui-monospace, Menlo, Consolas, monospace; font-size: 13px;
          }
          .howto ol { margin: 10px 0 0; padding-left: 1.4em; }
          .howto li { margin: 5px 0; }
          h2 { font-size: 19px; margin: 0 0 14px; }
          .item {
            background: #fff; border: 1px solid #d8d8dd; border-radius: 14px;
            padding: 16px 20px; margin-bottom: 12px;
          }
          .item a { color: #1d1d1f; font-weight: 600; text-decoration: none; font-size: 16.5px; }
          .item a:hover { color: #0071e3; }
          .item time { display: block; color: #6e6e73; font-size: 13px; margin-top: 4px; }
          .footer { color: #6e6e73; font-size: 12.5px; margin-top: 28px; text-align: center; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <p class="brand">RSS · RSS · RSS</p>
          <h1><xsl:value-of select="title"/></h1>
          <p class="desc"><xsl:value-of select="description"/></p>

          <div class="howto">
            <p>这是本站的 <strong>RSS 订阅源</strong>。把<strong>当前页面的网址</strong>粘贴到任意支持 RSS 的阅读器，新文章发布后就会自动出现在你的订阅列表里——不需要注册本站账号，也不会被算法打乱顺序。</p>
            <ol>
              <li>复制浏览器地址栏里的 <code>https://demo.lhuans.xyz/rss.xml</code></li>
              <li>在阅读器里选择「添加订阅 / Add Feed」并粘贴</li>
              <li>完成，以后新文章会自动送上门</li>
            </ol>
          </div>

          <h2>最新文章</h2>
          <xsl:for-each select="item">
            <div class="item">
              <a href="{link}"><xsl:value-of select="title"/></a>
              <time><xsl:value-of select="substring(pubDate, 1, 3)"/>，<xsl:value-of select="substring(pubDate, 6, 11)"/></time>
              <xsl:if test="description">
                <p style="color:#6e6e73;font-size:14.5px;margin:6px 0 0;"><xsl:value-of select="description"/></p>
              </xsl:if>
            </div>
          </xsl:for-each>

          <p class="footer">当前浏览器不支持 XSLT 时，看到的仍是原始 XML——内容相同，复制链接到阅读器即可。</p>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
