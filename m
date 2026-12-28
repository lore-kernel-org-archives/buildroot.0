Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ACF606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 06:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ifx0ULsh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55DF240511;
	Mon, 28 Dec 2026 06:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UwyglBaWvNAY; Mon, 28 Dec 2026 06:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B89AA404F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798441107;
	b=TWyEnLc8jqjs5ZvL7FkA2NaBOkcu9eTa151vOuaL3aUu75qY3NnF4Gc+1OYsYfmnYlQE
	 n/SatKXL+sluriuKs752NhbNNbB1oOZqmGq2JfhCg0QmeR7yT38En8EtfS0Fm+oKwVOeK
	 jMqNe4woljeBR9wz+lx+dVvmVEgQ+KaD4g81DxcuiLBRM1DfWicFGJXZdqexHwpkWqE6e
	 /HkDv2u7sZkkvMBBPoge35hkwJGr++BYbKNliyuxP9J3C+jPpLH91Jmtj1OxlYc/Qhxua
	 gL7V1D6kFmJpqym3n/63raDDm7KhQhzddvYqHwxGZc2KZNYNCGR3guJeMKUiNVlFugg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798441107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pAErtZeTQ7pRVJfQA/B14soC1PYXJN4bvaEzGITQO6k=;
	b=hOnyDwlhwe3UvLjV5T3eCnsnosE2VorsjwGp1DNnYIhAdcwhOmj2Iwe06440xUSjIVe9
	 uo2yCq8zx1E7+zWT6+/aXKIwdNjvJDoqDDuJgIjFf7Np3iKaje/QZkua63Ur60nyHfDRX
	 Mp2w6nZhQYJ5ZecO+RYl32AN4kWV2xpOHIj+4bGSZWOgIGLKvmQ55cp143KWdw4YnllLb
	 rzx7wGVAaUyaB74PGVsZKCSDEFDl3QjP2BA6u3jUupvf2rmNWdo/zE/SIsaI3fQF4m7xt
	 AmJXOFpgVOM2Jrtj7OBWP60wLRj/NSlxE0OrFhiwCLM9V993mOD+eK6zYdCtLiLL11g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798441107;
	bh=pAErtZeTQ7pRVJfQA/B14soC1PYXJN4bvaEzGITQO6k=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Ifx0ULshyP3JmNm1s6GPUUrao+epe9jtZBakLj/+xYALobJKu46drQCrUTnOaXo+b
	 Q98Sww26nsPNp9fw6n0egyDkwoi2vLw+hJJe7cdWBHCr38vRxY0mncBId7iHIEOyQU
	 TVA7qXW0t0S6J5DbRANh865ZlzOdgJEOSRH2VnQi7M/LfARnY+Y+f6aiD69A2q8UzR
	 jaB5NMBglr2iyUjvLHt4OIXlgT8qD2Sk8flcLrV8jHCyJjLLGvUUvTHYDHzjLoTrKv
	 Op/HJjxC9mLWb2E55dJBOlDy2JRS5rtDnt8z0By/bSMoOKM0Ekmn3MbzLiWOqlr/vN
	 qqY9fGglr4zTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B89AA404F2;
	Mon, 28 Dec 2026 06:58:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B30C449E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 06:58:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 98D4D404F2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 06:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ULQuDfil06ke for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 06:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0780C4048A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0780C4048A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 06:58:22 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c599178442fso737180766b.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:58:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798441101; x=1799045901;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4VKeGp4lWr0nz4sTgzgxAWw5D9NxdkL6oOgrkV8FXwo=;
 b=M3MPXaVx/ijwvdTksu6IKwO/EtdbXloXaeh64TVYsC7KtoD+rXX0Vh5VOWw8qqthRB
 UyOJYDBG7PUctWNC3pp7fN57Q/f7VhrXve8QxHm9sn8P+VJ8a4Ld8kzOODhzcMMnra8r
 FT3LACkqG1htBcxqbbnNAsBjDWuxUYYrUYo3TeBGx/Nc6qZA0xpegcuQ48SAqU1lomar
 w3PqnFJzWeFwWI7YlchK5GFy7c6k0Qpcdytd4q2dq7CY/ozXM0WdlqX+eiFumgf2pMtB
 SXMtNTBmp9JFoPbMCoBS3csEmeBNAHqLpPm4CC75QuOmB5cdXBKZdopi2pOZ/4y3t6Ug
 hm2Q==
X-Gm-Message-State: AB4q+uEdz1tEFS3Bg0k3pYroDu7tKEqXY5j+p2w6hcMEz7wrCWcjagss
 iFl13hROgzNPJAcTeKkdCHbWRILSzhwloG13SXJb9ILp7veW77QStiD0oDm1Pw==
X-Gm-Gg: AZFdTZdMm39YX2cDwQyKEYbOv065+63IQZ2QV63fRRimQPnSL454v9nqOXyPJLouVXf
 oCaVIdWslS7lQnS/P9Wdx5ky0U8Fyt3nNQDD+M1v0pY/nCUvBCluwNWvUXMN+q5ApOLp5BD2L42
 WOvsY3HPIYD5NhPDaF4ZzvLMxdXuV+f/poY+EWGD6sqBSkrQXNuHTRj0ybx47XWzPZT5r43n27S
 y/KR9+rBijWUjIOON/V6f/x/7h6UTKBllrLDPjUQJaIxSfm/C+Qbl8v4w0sLQ3+hY+hYe65v8gg
 ZZzJSdH5eq9DRXJBPyqeGjTqqSIty58Mz2+zoVSdvv5EXEyVVT9fTbUszLmkj3pknw6fdv+BiB0
 FWrh/PiZn17aqvDcNh7Ljygr4RfMC8tgG8iJ0damtn95mUV3hDiSTy5INTO239UlkgtjR8Qpp1k
 MgAyPicYYH4ksgGAadK7SK67MQyCK4bo+wh0NVu1aE+WnNXydHUYkUBQDqcaHXAqM16TdKB++CE
 lkBNAulPfxr7fMmaRgG2INc2PxpxUH2eS7onb2jaOeOiWKDtOmX+5kiZ6OyW1ZFXgxwbBi2fZI9
 hkG9Qzp+v+MNayRKBHtZur1gL6UDAt8RatHb2El0U079WlqBoOxZJWzgqM2WDsd9NoMgTn7Auou
 9N/hC1f11jrXXk8x4pT1yHpkScBLsNi7ffxgsh4Z4j/ac5xqfBBQ=
X-Received: by 2002:a17:907:728b:b0:c49:bc1f:fe2d with SMTP id
 a640c23a62f3a-c59ea82ae9bmr1037681066b.28.1798441100594; 
 Sun, 27 Dec 2026 22:58:20 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm753413666b.11.2026.12.27.22.58.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:58:20 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 07:58:18 +0100
Message-Id: <20261228065818.2927995-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228065818.2927995-1-yegorslists@googlemail.com>
References: <20261228065818.2927995-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/libxmlrpc: bump to version
 1.69.00
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 "Alvaro G . M" <alvaro.gamez@hazent.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://xmlrpc-c.sourceforge.io/change.html

Drop the CVE-2026-15928 patch, the fix is included upstream.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- bump to r3380 (1.69.00) instead of r3354 (1.68.01)
- update the version comment too (suggested by Giulio Benetti)
- move the CVE fix to a separate patch (suggested by Thomas Petazzoni)

 ...trol-characters-inside-HTML-response.patch | 293 ------------------
 package/libxmlrpc/libxmlrpc.hash              |   2 +-
 package/libxmlrpc/libxmlrpc.mk                |   8 +-
 3 files changed, 3 insertions(+), 300 deletions(-)
 delete mode 100644 package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch

diff --git a/package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch b/package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch
deleted file mode 100644
index f691b9b984..0000000000
--- a/package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch
+++ /dev/null
@@ -1,293 +0,0 @@
-From 2241f3ffef364c2ec7daaeea6dd70a7f7d265b31 Mon Sep 17 00:00:00 2001
-From: Bryan Henderson <giraffedata@users.sourceforge.net>
-Date: Mon, 27 Jul 2026 01:53:17 +0200
-Subject: [PATCH] Fix HTML injection -- putting URI or file name containing
- HTML control characters inside HTML response
-
-Upstream: https://sourceforge.net/p/xmlrpc-c/code/3342/
-CVE: CVE-2026-15928
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
-[Yegor: backport from trunk to advanced r3341]
----
- lib/abyss/src/Makefile   |  1 +
- lib/abyss/src/handler.c  | 42 +++++++++++++++++--
- lib/abyss/src/html.c     | 89 ++++++++++++++++++++++++++++++++++++++++
- lib/abyss/src/html.h     |  7 ++++
- lib/abyss/src/response.c |  7 +++-
- src/abyss_handler.c      |  2 +-
- src/xmlrpc_serialize.c   |  9 ++--
- 7 files changed, 146 insertions(+), 11 deletions(-)
- create mode 100644 lib/abyss/src/html.c
- create mode 100644 lib/abyss/src/html.h
-
-diff --git a/lib/abyss/src/Makefile b/lib/abyss/src/Makefile
-index 102ebad..25ca032 100644
---- a/lib/abyss/src/Makefile
-+++ b/lib/abyss/src/Makefile
-@@ -49,6 +49,7 @@ TARGET_MODS = \
-   date \
-   file \
-   handler \
-+  html \
-   http \
-   init \
-   response \
-diff --git a/lib/abyss/src/handler.c b/lib/abyss/src/handler.c
-index 0e0bdab..5182c54 100644
---- a/lib/abyss/src/handler.c
-+++ b/lib/abyss/src/handler.c
-@@ -36,6 +36,7 @@
- #include "file.h"
- #include "conn.h"
- #include "http.h"
-+#include "html.h"
- #include "date.h"
- #include "abyss_info.h"
- 
-@@ -291,11 +292,15 @@ sendDirectoryDocumentHeading(TSession *   const sessionP,
-                "------------------------------------"
-                "--------------------------------------------\r\n");
-     } else {
-+        const char * const escapedUri = html_escapedForHtml(uri);
-+
-         sprintf(z, "<HTML><HEAD><TITLE>Index of %s</TITLE></HEAD><BODY>"
-                 "<H1>Index of %s</H1><PRE>",
--                uri, uri);
-+                escapedUri, escapedUri);
-         strcat(z, "Name                      Size      "
-                "Date-Time             Type<HR WIDTH=100%>\r\n");
-+
-+        xmlrpc_strfree(escapedUri);
-     }
- 
-     HTTPWriteBodyChunk(sessionP, z, strlen(z));
-@@ -303,6 +308,37 @@ sendDirectoryDocumentHeading(TSession *   const sessionP,
- 
- 
- 
-+static void
-+formatHtmlForDirEntry(char *       const buffer,
-+                      const char * const name,
-+                      int          const attrib,
-+                      const char * const z1,
-+                      const char * const z2,
-+                      const char * const z3,
-+                      const char * const z4,
-+                      const char * const p) {
-+
-+    const char * const escapedName = html_escapedForHtml(name);
-+    const char * const escapedZ1   = html_escapedForHtml(z1);
-+    const char * const escapedZ2   = html_escapedForHtml(z2);
-+    const char * const escapedZ3   = html_escapedForHtml(z3);
-+    const char * const escapedZ4   = html_escapedForHtml(z4);
-+    const char * const escapedP    = html_escapedForHtml(p);
-+
-+    sprintf(buffer, "<A HREF=\"%s%s\">%s</A>%s %s    %s   %s\r\n",
-+            escapedName, attrib & A_SUBDIR ? "/" : "",
-+            escapedZ1, escapedP, escapedZ3, escapedZ2, escapedZ4);
-+
-+    xmlrpc_strfree(escapedP);
-+    xmlrpc_strfree(escapedZ1);
-+    xmlrpc_strfree(escapedZ2);
-+    xmlrpc_strfree(escapedZ3);
-+    xmlrpc_strfree(escapedZ4);
-+    xmlrpc_strfree(escapedName);
-+}
-+
-+
-+
- static void
- sendDirectoryDocument(TList *      const listP,
-                       bool         const ascending,
-@@ -405,9 +441,7 @@ sendDirectoryDocument(TList *      const listP,
-         if (text)
-             sprintf(z, "%s%s %s    %s   %s\r\n", z1, p, z3, z2, z4);
-         else
--            sprintf(z, "<A HREF=\"%s%s\">%s</A>%s %s    %s   %s\r\n",
--                    fi->name, fi->attrib & A_SUBDIR ? "/" : "",
--                    z1, p, z3, z2, z4);
-+            formatHtmlForDirEntry(z, fi->name, fi->attrib, z1, z2, z3, z4, p);
- 
-         HTTPWriteBodyChunk(sessionP, z, strlen(z));
-     }
-diff --git a/lib/abyss/src/html.c b/lib/abyss/src/html.c
-new file mode 100644
-index 0000000..61b5c51
---- /dev/null
-+++ b/lib/abyss/src/html.c
-@@ -0,0 +1,89 @@
-+/*=============================================================================
-+                                  html
-+===============================================================================
-+  This module contains utilities for processing HTML.
-+=============================================================================*/
-+
-+#include <assert.h>
-+#include <stdlib.h>
-+
-+#include <xmlrpc-c/string_int.h>
-+
-+#include "html.h"
-+
-+
-+
-+static void
-+insertCharEntity(char *         const buffer,
-+                 unsigned int * const cursorP,
-+                 const char *   const name) {
-+
-+    size_t i;
-+
-+    buffer[(*cursorP)++] = '&';
-+
-+    for (i = 0; i < strlen(name); ++i)
-+        buffer[(*cursorP)++] = name[i];
-+
-+    buffer[(*cursorP)++] = ';';
-+}
-+
-+
-+
-+const char *
-+html_escapedForHtml(const char * const plainText) {
-+/*----------------------------------------------------------------------------
-+   The text 'plainText' with HTML control characters replaced with
-+   HTML character entities so that the result can be used inside an HTML
-+   document without any chance of interfering with HTML controls.
-+
-+   In particular, we substitute one of the following for each associated
-+   character:
-+
-+      &amp;
-+      &lt;
-+      &gt;
-+      &quot;
-+      &apos;
-+
-+   We return newly malloced storage or a constant if we can't get allocate
-+   enough, like 'xmlrpc_strdupsol', which must be freed with 'xmlrpc_strfree'.
-+-----------------------------------------------------------------------------*/
-+
-+    size_t const maxPossibleReturnSz = strlen(plainText) * 6 + 1;
-+
-+    const char * retval;
-+    char * buffer;  /* malloc'ed */
-+
-+    buffer = malloc(maxPossibleReturnSz);
-+
-+    if (!buffer)
-+        retval = xmlrpc_strnomemval();
-+    else {
-+        unsigned int inCursor, outCursor;
-+
-+        for (inCursor = 0, outCursor = 0;
-+             inCursor < strlen(plainText);
-+             ++inCursor) {
-+
-+            switch (plainText[inCursor]) {
-+            case '&':  insertCharEntity(buffer, &outCursor, "amp");  break;
-+            case '<':  insertCharEntity(buffer, &outCursor, "lt");   break;
-+            case '>':  insertCharEntity(buffer, &outCursor, "gt");   break;
-+            case '"':  insertCharEntity(buffer, &outCursor, "quot"); break;
-+            case '\'': insertCharEntity(buffer, &outCursor, "apos"); break;
-+            default:
-+                buffer[outCursor++] = plainText[inCursor];
-+            }
-+        }
-+
-+        buffer[outCursor++] = '\0';  /* string-terminating NUL */
-+
-+        assert(outCursor <= maxPossibleReturnSz);
-+
-+        retval = buffer;
-+    }
-+    return retval;
-+}
-+
-+
-diff --git a/lib/abyss/src/html.h b/lib/abyss/src/html.h
-new file mode 100644
-index 0000000..97235f6
---- /dev/null
-+++ b/lib/abyss/src/html.h
-@@ -0,0 +1,7 @@
-+#ifndef HTML_H_INCLUDED
-+#define HTML_H_INCLUDED
-+
-+const char *
-+html_escapedForHtml(const char * const plainText);
-+
-+#endif
-diff --git a/lib/abyss/src/response.c b/lib/abyss/src/response.c
-index 71b1e32..3b18f88 100644
---- a/lib/abyss/src/response.c
-+++ b/lib/abyss/src/response.c
-@@ -34,6 +34,7 @@
- #include "data.h"
- #include "abyss_info.h"
- #include "http.h"
-+#include "html.h"
- 
- 
- 
-@@ -41,6 +42,8 @@ void
- ResponseError2(TSession *   const sessionP,
-                const char * const explanation) {
- 
-+    const char * const escapedExplanation = html_escapedForHtml(explanation);
-+
-     const char * errorDocument;
- 
-     ResponseAddField(sessionP, "Content-type", "text/html");
-@@ -54,12 +57,14 @@ ResponseError2(TSession *   const sessionP,
-                     "<P>%s</P>" SERVER_HTML_INFO
-                     "</BODY>"
-                     "</HTML>",
--                    sessionP->status, sessionP->status, explanation);
-+                    sessionP->status, sessionP->status, escapedExplanation);
- 
-     ConnWrite(sessionP->connP, errorDocument, strlen(errorDocument),
-               CONN_EXPECT_NOTHING);
- 
-     xmlrpc_strfree(errorDocument);
-+
-+    xmlrpc_strfree(escapedExplanation);
- }
- 
- 
-diff --git a/src/abyss_handler.c b/src/abyss_handler.c
-index 855d5ed..78bc089 100644
---- a/src/abyss_handler.c
-+++ b/src/abyss_handler.c
-@@ -611,7 +611,7 @@ xmlrpc_abyss_handler_stacksize(void) {
- abyss_bool
- xmlrpc_serverAbyssDefaultUriHandler(TSession * const sessionP) {
- /*----------------------------------------------------------------------------
--   This is an Abyss default handler.  It return a 404 Not Found for all
-+   This is an Abyss default handler.  It returns a 404 Not Found for all
-    requests.
- -----------------------------------------------------------------------------*/
-     const TRequestInfo * requestInfoP;
-diff --git a/src/xmlrpc_serialize.c b/src/xmlrpc_serialize.c
-index d42f7d2..2d32f90 100644
---- a/src/xmlrpc_serialize.c
-+++ b/src/xmlrpc_serialize.c
-@@ -157,11 +157,10 @@ escapeForXml(xmlrpc_env *        const envP,
- 
-    &#x0d; is known in XML as a "character reference."
- 
--   We assume chars[] is is ASCII.  That isn't right -- we should
--   handle all valid UTF-8.  Someday, we must do something more complex
--   and copy over multibyte characters verbatim.  (The code here could
--   erroneously find that e.g. the 2nd byte of a UTF-8 character is a
--   CR).
-+   We assume chars[] is ASCII.  That isn't right -- we should handle all valid
-+   UTF-8.  Someday, we must do something more complex and copy over multibyte
-+   characters verbatim.  (The code here could erroneously find that e.g. the
-+   2nd byte of a UTF-8 character is a CR).
- -----------------------------------------------------------------------------*/
-     xmlrpc_mem_block * outputP;
-     size_t outputSize;
--- 
-2.34.1
-
diff --git a/package/libxmlrpc/libxmlrpc.hash b/package/libxmlrpc/libxmlrpc.hash
index d7555c3be8..bdc2901fd4 100644
--- a/package/libxmlrpc/libxmlrpc.hash
+++ b/package/libxmlrpc/libxmlrpc.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  b7fbe0fe9f6393c59c31f85c0ca7d050db83bb630fceef75ca7cabfd2fc3fc3a  libxmlrpc-r3341-svn5.tar.gz
+sha256  c661833f09ac83240d189b16e5ccebebdbe95b79917ee1e193905b883b39333a  libxmlrpc-r3380-svn5.tar.gz
 sha256  db7a6d3f187b218c3534010a83424c6bcdef88e6a0b6b1aa3a8762238bd642e6  doc/COPYING
diff --git a/package/libxmlrpc/libxmlrpc.mk b/package/libxmlrpc/libxmlrpc.mk
index f55edfa33a..e588490ba1 100644
--- a/package/libxmlrpc/libxmlrpc.mk
+++ b/package/libxmlrpc/libxmlrpc.mk
@@ -4,16 +4,12 @@
 #
 ################################################################################
 
-# 1.67.00 (code/advanced@r3335)
-LIBXMLRPC_VERSION = r3341
+# 1.69.00 (code/advanced@r3380)
+LIBXMLRPC_VERSION = r3380
 LIBXMLRPC_SITE = https://svn.code.sf.net/p/xmlrpc-c/code/advanced
 LIBXMLRPC_SITE_METHOD = svn
 LIBXMLRPC_LICENSE = BSD-3-Clause (xml-rpc main code and abyss web server), BSD like (lib/expat), Python 1.5.2 license (parts of xmlrpc_base64.c)
 LIBXMLRPC_LICENSE_FILES = doc/COPYING
-
-# 0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch
-LIBXMLRPC_IGNORE_CVES += CVE-2026-15928
-
 LIBXMLRPC_INSTALL_STAGING = YES
 LIBXMLRPC_DEPENDENCIES = libcurl host-autoconf
 LIBXMLRPC_CONFIG_SCRIPTS = xmlrpc-c-config
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
