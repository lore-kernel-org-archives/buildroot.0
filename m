Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFE9606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 06:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZPFdK4ff
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E7396065D;
	Mon, 28 Dec 2026 06:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aOSc9z72VNgO; Mon, 28 Dec 2026 06:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5A2B360669
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798441106;
	b=G/IKqdokCoetACaoDwqRD6B3BH2VKu+q+O+3kEG+mncUlsJWy3a7dIZc+a1kIP3FUkui
	 9cWopwBE9xZu89eJ8nnPoQx0ha/XZqL5htoHE6SS4waakRebs4YL9f4LZsMevOJ2Kimpi
	 UB9WF8swHYGHFDHfNukWfPYsUYRGPsQIPMahiW7qxpIY9QvXfUz2AQqPFLDqR4UGY+2i4
	 BUo/NFcd2Tma/fAuNzzODQ67Th65To3Vu81Jc+F+uydmagXQ9QkvlBKQR1tk7t2qjw0Ri
	 HdKcxFVZwiG60Nes7SttmdSlWuqRmve5Zzlvu1bsG6spTBgAI4KHF/92YYPFBQPU7Ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798441106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=irrSrEVc0DI2vhvDa08ytYMu8VD4hoX1pFEKjW0Apgw=;
	b=YiQypy3kL9/O+UTjtweJqnJJKRLYT4Nxu7l1otXuaEIZ4kmvRg7jBtw94RsPTAakACpm
	 QoslcVHqBUfJDqfcNHzek3UwvtH34wfcprU5B18tQhlsAxSm+APJZs8VSKigMMW/Xl0+8
	 R4aFTfWfYHzvD2Ed0LLMu/plzvFJeEfFSnqjrcIcu/KmwyEXw0pBzK1EEKcBR/jnWJz4l
	 jf0Oai0dVTuT6DZ7stUvPXmUf9jJzSPbr/yEnVojb0o7GKX4Io+cMu2s76e3OvKpBlNne
	 +CUtWtbj1roY2I44/UpSRgBskaqiZI56sDahcfQhveoLintARyR2pN4HK6RVYnZCO5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798441106;
	bh=irrSrEVc0DI2vhvDa08ytYMu8VD4hoX1pFEKjW0Apgw=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=ZPFdK4ff6rcGDQxWqNs6kIKT20VQIBn4ACmV3WWfHu6z0KXKUafC7hPFrqJtGZGXh
	 +hQlrgqugG/U8z6I6CvK37+GxQimlH8bRPQ37p9iyVyWS/5G9IxUMPUOPZ0uYTT5p6
	 gAN4gKlb9A2mkgew+YEeB2eGGCmhugCXl/2/2xCy86nWnsBbewDvlI9lALLYOkPs1N
	 JcMhP7eYPw5Np58vJM74tAXkPmB+RZ1PE/Bz2Hs7ySiWad89apf34hiVnZFTogIY7/
	 zo1zqbJz5u687IRcmeJbMq8i/8mDcCuhq3/0Ts7z0CKMScCQAg6/A3ZiLw1bCQMN0l
	 pp82SimckOyjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A2B360669;
	Mon, 28 Dec 2026 06:58:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 724F87AA
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 06:58:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 543216066B
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 06:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PJRsYxBar63S for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 06:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B925E6065D
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B925E6065D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 06:58:21 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso631009866b.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:58:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798441100; x=1799045900;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=juMuqJYZFlUZk3RP46IzGxZdh0Ri7vYgoZpgU51YxrI=;
 b=pFXsR7unMq4mz52PBQ0ME0CIF/K4Fx4gffy+J+gsw+guWlUcPWoLZWuzPIe0xbND14
 c2TCbOsIUBdua8L407FMjNDqxdolxD757wve0UHRxEBEMYo5D4Y5qx7ar2DVfNjvGQ4X
 1rF9zXqA4Dy5ebHOTRWotO6wOYxQ6YBpJVk8sQaMFwYHbl7Vg+t5h2Upg8gBFCV2IbB8
 9XK1l0Akxzut0YPbXYcgb6JZ72oE/HzZ2LoglAa6x7OO0TbIHKL9+oLzf57J9k7PcTt3
 ggDFLZrXFiKAJ8qkXV7CIZAzI50td0NjMoERtTDPx3SQoCJkzcrP6vumbT6o0wrHSv1E
 eV0g==
X-Gm-Message-State: AB4q+uHJnjZv9VDV3JNZlnq9j9ksi0RIIJcuTVJ7C/zF6sqD1QrHMXOc
 m4NwVtIyu64M82xd4pJxQ3xEI5TgZ67CP9Szjf0+XoZ5HvaANNtMbm+dTIc3Yg==
X-Gm-Gg: AZFdTZfWTXq/2JKk8onBOriN74rRHVkDhz20YDMQbeJTjvLmXKEgN1ygA7uOP/Mpbqq
 FEQAi+YoakDH1c6L2CLrLQsio0v75201YDjuCg8xNOHt1yVeJjyomG+2wl/2MiTlaIK6adQtJxb
 DKPHXzgUTpKoOgIgRMikmJT116VCOcET1z2pBnCnicFgFjKAgMwlpROx4iQNW+OXm1Zn8aX7/u+
 F8jtJRf4sAg0m7GBWToUbWiKWmMLINsyDyqxOcENLA0xk8ti68tbYgsoTcnRDu7+u1rSlzFM1MX
 G+At+tI8FqmGtuzJNGizB/nFiwlaREgzzifxiHXSwmrrpjoSV87FXueLs+wxzbyACyipY1syBKz
 SavxUnRfeYNP9u3nS0ey9v90B7OsHnLH2kguCh+abbee4GHxt+ixdSMH7vF9/EFNQoYH+mW+aQ9
 SkqjPLlYHmAh2tsR+a1DAqb9usOxdnrdF/z4nvEz6WYuTG1fb0y+v0h+uk7YGExkKe9rM+p3sH5
 VzhCkM8p5SO5b7V4MINfVMZCx+xKPAaM0znrIAdynAnuG4S7wQQ24XPIH8sn3qtFLinT/9eq+zu
 T7jh12UCiY3yCULMCBDd8Gi8ayy2h1UmpclJGSS/Zu45t4sF463m0Hhym7nrNjIO40JchT2F80T
 09Ccshj5hCWsJcTcTjwIVGgjWy6/J5xM=
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id
 a640c23a62f3a-c59ea937367mr1058697766b.39.1798441099886; 
 Sun, 27 Dec 2026 22:58:19 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm753413666b.11.2026.12.27.22.58.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:58:19 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 07:58:17 +0100
Message-Id: <20261228065818.2927995-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/libxmlrpc: security fix for
 CVE-2026-15928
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

Backport the upstream fix that escapes user-supplied text, such as the
requested URI, in the HTML error and directory listing pages generated
by the Abyss web server.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- new patch: backport the fix separately for the LTS branches instead
  of only bumping (suggested by Thomas Petazzoni)

 ...trol-characters-inside-HTML-response.patch | 293 ++++++++++++++++++
 package/libxmlrpc/libxmlrpc.mk                |   4 +
 2 files changed, 297 insertions(+)
 create mode 100644 package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch

diff --git a/package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch b/package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch
new file mode 100644
index 0000000000..f691b9b984
--- /dev/null
+++ b/package/libxmlrpc/0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch
@@ -0,0 +1,293 @@
+From 2241f3ffef364c2ec7daaeea6dd70a7f7d265b31 Mon Sep 17 00:00:00 2001
+From: Bryan Henderson <giraffedata@users.sourceforge.net>
+Date: Mon, 27 Jul 2026 01:53:17 +0200
+Subject: [PATCH] Fix HTML injection -- putting URI or file name containing
+ HTML control characters inside HTML response
+
+Upstream: https://sourceforge.net/p/xmlrpc-c/code/3342/
+CVE: CVE-2026-15928
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+[Yegor: backport from trunk to advanced r3341]
+---
+ lib/abyss/src/Makefile   |  1 +
+ lib/abyss/src/handler.c  | 42 +++++++++++++++++--
+ lib/abyss/src/html.c     | 89 ++++++++++++++++++++++++++++++++++++++++
+ lib/abyss/src/html.h     |  7 ++++
+ lib/abyss/src/response.c |  7 +++-
+ src/abyss_handler.c      |  2 +-
+ src/xmlrpc_serialize.c   |  9 ++--
+ 7 files changed, 146 insertions(+), 11 deletions(-)
+ create mode 100644 lib/abyss/src/html.c
+ create mode 100644 lib/abyss/src/html.h
+
+diff --git a/lib/abyss/src/Makefile b/lib/abyss/src/Makefile
+index 102ebad..25ca032 100644
+--- a/lib/abyss/src/Makefile
++++ b/lib/abyss/src/Makefile
+@@ -49,6 +49,7 @@ TARGET_MODS = \
+   date \
+   file \
+   handler \
++  html \
+   http \
+   init \
+   response \
+diff --git a/lib/abyss/src/handler.c b/lib/abyss/src/handler.c
+index 0e0bdab..5182c54 100644
+--- a/lib/abyss/src/handler.c
++++ b/lib/abyss/src/handler.c
+@@ -36,6 +36,7 @@
+ #include "file.h"
+ #include "conn.h"
+ #include "http.h"
++#include "html.h"
+ #include "date.h"
+ #include "abyss_info.h"
+ 
+@@ -291,11 +292,15 @@ sendDirectoryDocumentHeading(TSession *   const sessionP,
+                "------------------------------------"
+                "--------------------------------------------\r\n");
+     } else {
++        const char * const escapedUri = html_escapedForHtml(uri);
++
+         sprintf(z, "<HTML><HEAD><TITLE>Index of %s</TITLE></HEAD><BODY>"
+                 "<H1>Index of %s</H1><PRE>",
+-                uri, uri);
++                escapedUri, escapedUri);
+         strcat(z, "Name                      Size      "
+                "Date-Time             Type<HR WIDTH=100%>\r\n");
++
++        xmlrpc_strfree(escapedUri);
+     }
+ 
+     HTTPWriteBodyChunk(sessionP, z, strlen(z));
+@@ -303,6 +308,37 @@ sendDirectoryDocumentHeading(TSession *   const sessionP,
+ 
+ 
+ 
++static void
++formatHtmlForDirEntry(char *       const buffer,
++                      const char * const name,
++                      int          const attrib,
++                      const char * const z1,
++                      const char * const z2,
++                      const char * const z3,
++                      const char * const z4,
++                      const char * const p) {
++
++    const char * const escapedName = html_escapedForHtml(name);
++    const char * const escapedZ1   = html_escapedForHtml(z1);
++    const char * const escapedZ2   = html_escapedForHtml(z2);
++    const char * const escapedZ3   = html_escapedForHtml(z3);
++    const char * const escapedZ4   = html_escapedForHtml(z4);
++    const char * const escapedP    = html_escapedForHtml(p);
++
++    sprintf(buffer, "<A HREF=\"%s%s\">%s</A>%s %s    %s   %s\r\n",
++            escapedName, attrib & A_SUBDIR ? "/" : "",
++            escapedZ1, escapedP, escapedZ3, escapedZ2, escapedZ4);
++
++    xmlrpc_strfree(escapedP);
++    xmlrpc_strfree(escapedZ1);
++    xmlrpc_strfree(escapedZ2);
++    xmlrpc_strfree(escapedZ3);
++    xmlrpc_strfree(escapedZ4);
++    xmlrpc_strfree(escapedName);
++}
++
++
++
+ static void
+ sendDirectoryDocument(TList *      const listP,
+                       bool         const ascending,
+@@ -405,9 +441,7 @@ sendDirectoryDocument(TList *      const listP,
+         if (text)
+             sprintf(z, "%s%s %s    %s   %s\r\n", z1, p, z3, z2, z4);
+         else
+-            sprintf(z, "<A HREF=\"%s%s\">%s</A>%s %s    %s   %s\r\n",
+-                    fi->name, fi->attrib & A_SUBDIR ? "/" : "",
+-                    z1, p, z3, z2, z4);
++            formatHtmlForDirEntry(z, fi->name, fi->attrib, z1, z2, z3, z4, p);
+ 
+         HTTPWriteBodyChunk(sessionP, z, strlen(z));
+     }
+diff --git a/lib/abyss/src/html.c b/lib/abyss/src/html.c
+new file mode 100644
+index 0000000..61b5c51
+--- /dev/null
++++ b/lib/abyss/src/html.c
+@@ -0,0 +1,89 @@
++/*=============================================================================
++                                  html
++===============================================================================
++  This module contains utilities for processing HTML.
++=============================================================================*/
++
++#include <assert.h>
++#include <stdlib.h>
++
++#include <xmlrpc-c/string_int.h>
++
++#include "html.h"
++
++
++
++static void
++insertCharEntity(char *         const buffer,
++                 unsigned int * const cursorP,
++                 const char *   const name) {
++
++    size_t i;
++
++    buffer[(*cursorP)++] = '&';
++
++    for (i = 0; i < strlen(name); ++i)
++        buffer[(*cursorP)++] = name[i];
++
++    buffer[(*cursorP)++] = ';';
++}
++
++
++
++const char *
++html_escapedForHtml(const char * const plainText) {
++/*----------------------------------------------------------------------------
++   The text 'plainText' with HTML control characters replaced with
++   HTML character entities so that the result can be used inside an HTML
++   document without any chance of interfering with HTML controls.
++
++   In particular, we substitute one of the following for each associated
++   character:
++
++      &amp;
++      &lt;
++      &gt;
++      &quot;
++      &apos;
++
++   We return newly malloced storage or a constant if we can't get allocate
++   enough, like 'xmlrpc_strdupsol', which must be freed with 'xmlrpc_strfree'.
++-----------------------------------------------------------------------------*/
++
++    size_t const maxPossibleReturnSz = strlen(plainText) * 6 + 1;
++
++    const char * retval;
++    char * buffer;  /* malloc'ed */
++
++    buffer = malloc(maxPossibleReturnSz);
++
++    if (!buffer)
++        retval = xmlrpc_strnomemval();
++    else {
++        unsigned int inCursor, outCursor;
++
++        for (inCursor = 0, outCursor = 0;
++             inCursor < strlen(plainText);
++             ++inCursor) {
++
++            switch (plainText[inCursor]) {
++            case '&':  insertCharEntity(buffer, &outCursor, "amp");  break;
++            case '<':  insertCharEntity(buffer, &outCursor, "lt");   break;
++            case '>':  insertCharEntity(buffer, &outCursor, "gt");   break;
++            case '"':  insertCharEntity(buffer, &outCursor, "quot"); break;
++            case '\'': insertCharEntity(buffer, &outCursor, "apos"); break;
++            default:
++                buffer[outCursor++] = plainText[inCursor];
++            }
++        }
++
++        buffer[outCursor++] = '\0';  /* string-terminating NUL */
++
++        assert(outCursor <= maxPossibleReturnSz);
++
++        retval = buffer;
++    }
++    return retval;
++}
++
++
+diff --git a/lib/abyss/src/html.h b/lib/abyss/src/html.h
+new file mode 100644
+index 0000000..97235f6
+--- /dev/null
++++ b/lib/abyss/src/html.h
+@@ -0,0 +1,7 @@
++#ifndef HTML_H_INCLUDED
++#define HTML_H_INCLUDED
++
++const char *
++html_escapedForHtml(const char * const plainText);
++
++#endif
+diff --git a/lib/abyss/src/response.c b/lib/abyss/src/response.c
+index 71b1e32..3b18f88 100644
+--- a/lib/abyss/src/response.c
++++ b/lib/abyss/src/response.c
+@@ -34,6 +34,7 @@
+ #include "data.h"
+ #include "abyss_info.h"
+ #include "http.h"
++#include "html.h"
+ 
+ 
+ 
+@@ -41,6 +42,8 @@ void
+ ResponseError2(TSession *   const sessionP,
+                const char * const explanation) {
+ 
++    const char * const escapedExplanation = html_escapedForHtml(explanation);
++
+     const char * errorDocument;
+ 
+     ResponseAddField(sessionP, "Content-type", "text/html");
+@@ -54,12 +57,14 @@ ResponseError2(TSession *   const sessionP,
+                     "<P>%s</P>" SERVER_HTML_INFO
+                     "</BODY>"
+                     "</HTML>",
+-                    sessionP->status, sessionP->status, explanation);
++                    sessionP->status, sessionP->status, escapedExplanation);
+ 
+     ConnWrite(sessionP->connP, errorDocument, strlen(errorDocument),
+               CONN_EXPECT_NOTHING);
+ 
+     xmlrpc_strfree(errorDocument);
++
++    xmlrpc_strfree(escapedExplanation);
+ }
+ 
+ 
+diff --git a/src/abyss_handler.c b/src/abyss_handler.c
+index 855d5ed..78bc089 100644
+--- a/src/abyss_handler.c
++++ b/src/abyss_handler.c
+@@ -611,7 +611,7 @@ xmlrpc_abyss_handler_stacksize(void) {
+ abyss_bool
+ xmlrpc_serverAbyssDefaultUriHandler(TSession * const sessionP) {
+ /*----------------------------------------------------------------------------
+-   This is an Abyss default handler.  It return a 404 Not Found for all
++   This is an Abyss default handler.  It returns a 404 Not Found for all
+    requests.
+ -----------------------------------------------------------------------------*/
+     const TRequestInfo * requestInfoP;
+diff --git a/src/xmlrpc_serialize.c b/src/xmlrpc_serialize.c
+index d42f7d2..2d32f90 100644
+--- a/src/xmlrpc_serialize.c
++++ b/src/xmlrpc_serialize.c
+@@ -157,11 +157,10 @@ escapeForXml(xmlrpc_env *        const envP,
+ 
+    &#x0d; is known in XML as a "character reference."
+ 
+-   We assume chars[] is is ASCII.  That isn't right -- we should
+-   handle all valid UTF-8.  Someday, we must do something more complex
+-   and copy over multibyte characters verbatim.  (The code here could
+-   erroneously find that e.g. the 2nd byte of a UTF-8 character is a
+-   CR).
++   We assume chars[] is ASCII.  That isn't right -- we should handle all valid
++   UTF-8.  Someday, we must do something more complex and copy over multibyte
++   characters verbatim.  (The code here could erroneously find that e.g. the
++   2nd byte of a UTF-8 character is a CR).
+ -----------------------------------------------------------------------------*/
+     xmlrpc_mem_block * outputP;
+     size_t outputSize;
+-- 
+2.34.1
+
diff --git a/package/libxmlrpc/libxmlrpc.mk b/package/libxmlrpc/libxmlrpc.mk
index c2ccfe80ab..f55edfa33a 100644
--- a/package/libxmlrpc/libxmlrpc.mk
+++ b/package/libxmlrpc/libxmlrpc.mk
@@ -10,6 +10,10 @@ LIBXMLRPC_SITE = https://svn.code.sf.net/p/xmlrpc-c/code/advanced
 LIBXMLRPC_SITE_METHOD = svn
 LIBXMLRPC_LICENSE = BSD-3-Clause (xml-rpc main code and abyss web server), BSD like (lib/expat), Python 1.5.2 license (parts of xmlrpc_base64.c)
 LIBXMLRPC_LICENSE_FILES = doc/COPYING
+
+# 0001-Fix-HTML-injection-putting-URI-or-file-name-containing-HTML-control-characters-inside-HTML-response.patch
+LIBXMLRPC_IGNORE_CVES += CVE-2026-15928
+
 LIBXMLRPC_INSTALL_STAGING = YES
 LIBXMLRPC_DEPENDENCIES = libcurl host-autoconf
 LIBXMLRPC_CONFIG_SCRIPTS = xmlrpc-c-config
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
