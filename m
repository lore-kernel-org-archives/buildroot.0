Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A524606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RL/JVthV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I6H0ZF6i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8B6B6071B;
	Thu, 31 Dec 2026 15:16:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f6RnCk5lw_ky; Thu, 31 Dec 2026 15:16:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DF532606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730197;
	b=SY44pX6RUNkwVhn1SoGGFELf/1ybaKacFuqcHdgWbsNzT4FUIpXbTDZT8crQ1bmvBk4D
	 jMEgYQ35b6npqDdPcPttT4qR7W0igC2geVtUMUQ+oRLUIPm0/dPeCzPFBdJGKvjF1CVno
	 1KmeXJPLdcACusNYH1fUqPRdTTvRf/KpnXrs6g4Z1aHxf9XA7CwhCJ09/D1WuFG6okHWG
	 TWtn48i8CgeZstCfCRHhx24miOmTw4xRqu4I9i6KOUW7hHMcx/mn0JvmUDEcViNNBjP01
	 ECz/rzxnThh2ZvqYalfCYLsToE8vCiDGV0fA9FP4Jm8WyBnavdIeO9be9HkNcLcT8PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/knZLOtSBXFejZrXDGS+fkCAnaowEyWiHXGSi/y5tLI=;
	b=LlcVJV7gaq5Gwog+XLh7vW2hS8FdEB9jvV6DOmygbl+5jGB6aBpevFBlUyccgfVy3i+v
	 SbGC26UuT/Xle470vPiNQmgtiaHN17pzdBO0utb7n/VrIyZzAGDeSdrAKxo07WwzV7CaG
	 ghGpcG3R43PgpPXMytnMlK0g55TDMIDFO4SNcnrS9RpuglBPdbIThkJ4MsTeayp0yW0NR
	 eI2ppgTnRAS1qAp5JctLiKLUSS9TacquLaw5mFKwl1i/Sb/DZd6R71wfhvhbeajwzbzcp
	 hTRjhLsl78JDTzfmgobVB/P6mbConaH5cjLGy7wlp344iCm5IZW9lDN/tgzwPVpWP+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798730197;
	bh=/knZLOtSBXFejZrXDGS+fkCAnaowEyWiHXGSi/y5tLI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=RL/JVthV0UoAUlGWZfzRzhVhEcG2rfzFnyTDBJOfXrsIqTjKEKbxB3W2Bqpmag2nl
	 cG5oF/GMsugo4PIJa3DlvJIdqOaUgjTJ0w6fMc9xv20Le8+dlkPQhs+MtsP5cC4jZy
	 02YZ3bmLJdMQmhLWKJvBKreMQD+9wJqNJUFnAhWuYzWpUsuPGo9LjbTVZ5LKLCWOEF
	 eCGT86qqtlVBKk8bVM1jJru/3a6AczDHw3cj/Cai2yIAIexejCRpuV0HCX4lwAYZgt
	 hKNJR1bagD3sKVkYknSkYfq1DlJk6p90Lpc672NKbhCFOObxBaxoBgszHoDsxDzj6d
	 4EKaWFUNhH6VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF532606FF;
	Thu, 31 Dec 2026 15:16:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D987F21
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8E14880BA4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gbyRtqyBIV8u for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4794A80BA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=I6H0ZF6i
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4794A80BA6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jHtDxzhwQLOpzjHtDxPa8V; Thu, 31 Dec 2026 16:16:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798730187; bh=IvAVlb9IryS7V32bCyaoLk5ayNIlraEdQFKyGh+ABIM=;
 h=From:To:Subject:Date:MIME-Version;
 b=I6H0ZF6i+eOsyAFP8zTGC3VBbWau1gOQ1tIELOIS8r9YqwtEniOEc38NTwWHnmBRo
 4SFXZMAp47HtGzgLJw1TCspX7HfN0kCfCL1ouNlSOEASff3na6y/sfS/v95acTZedU
 Fd0dbyk3+LyRwTtML16AjWpMz4a1hG4PMeK/zV+6qsVuZ49JuecBsEW9m5driSNFoi
 A+BEBwnWG8zDuAUJ/r9YAJj8M+0aYq0y0pe6h2z31hubcPsb9UQBiRcOu/AfIEUU3u
 59Vr9b0uSW8XskCXBzbB1ayD/JZNj8xnh7qYnGMQxSJHxxmoV+nVEdWXEjqY7SmLXp
 H4AI824TY9rLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 16:16:24 +0100
Message-ID: <20261231151626.2497602-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD704xjObVv7CUvhABJRHaHrFyGfVbQwvYsSoyD6d9By7Wm35GfN0+wQ73QZAGKVgv0mmNHXpbNa6AMpI627bcaJGABWk1gcoTu9oG1pQO/s2DsAHVyt
 WNEWACGbPJtGKxzh1D/UcXLlqrojuplEgqmlxGM5yG67VuVs99jNOJYY5+h5g8asxRL+GLQJ3xR8qSdOiCLoW/6baV21I6qAf4B9HjhG9LJCNUnk8Ei1gB4y
 kwlkqzPEoSepeipBQ/rDwaYjHLtXThk/6F1JA0wREnbMaXol26g/UfKGCZgdLbvt+xFJ0L3dpxY77hw+n3umzkY+JjdPlKrRc7DkK2IlBd0=
Subject: [Buildroot] [PATCH v2] package/httping: fix uClibc build with
 gettext
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Gilles Talis <gilles.talis@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

main.c defines _GNU_SOURCE only after including libintl.h, which pulls
in <features.h>, so the define has no effect. uClibc declares
strcasestr() only with _GNU_SOURCE, so with gettext enabled the build
fails:

  main.c:2061:42: error: implicit declaration of function 'strcasestr'; did you mean 'strcasecmp'? [-Wimplicit-function-declaration]

glibc declares strcasestr() by default, so it is not affected.

Backport the upstream commit that defines _GNU_SOURCE first.

The wrong order came with the bump to ffb9201, which is in 2025.02.x.
Before GCC 14 it was only a warning.

Fixes:
https://autobuild.buildroot.org/results/1e4ddfbfc24e9e19aa89e698b7d344666569d3a2

Fixes: 605d17e56fe7 ("package/httping: bump to version ffb9201042813c58d020df41697f6445df96f438")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - add the Fixes tag: the problem is there since the bump to ffb9201,
    2025.02.x is affected (Thomas)
  - mention that only uClibc is affected
  - add Yegor's Reviewed-by, the patch itself is unchanged

2025.02.x has version ffb9201, where the main.c hunk of the backport
does not apply. I have an adapted patch for that branch.

 ...ngs-with-_FORTIFY_SOURCE-and-gettext.patch | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 package/httping/0001-Fix-build-warnings-with-_FORTIFY_SOURCE-and-gettext.patch

diff --git a/package/httping/0001-Fix-build-warnings-with-_FORTIFY_SOURCE-and-gettext.patch b/package/httping/0001-Fix-build-warnings-with-_FORTIFY_SOURCE-and-gettext.patch
new file mode 100644
index 0000000000..ab8b71bd63
--- /dev/null
+++ b/package/httping/0001-Fix-build-warnings-with-_FORTIFY_SOURCE-and-gettext.patch
@@ -0,0 +1,99 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Sat, 24 Oct 2026 20:20:51 +0200
+Subject: [PATCH] Fix build warnings with _FORTIFY_SOURCE and gettext
+
+With -O2 -D_FORTIFY_SOURCE=2, glibc marks fgets(), asprintf() and
+vasprintf() as warn_unused_result, and a (void) cast does not silence
+it. Check the return values instead:
+
+- new_version_alert(): treat a failed fgets() as an empty version so
+  the alert is shown
+- status_line(): only print the line if vasprintf() succeeded
+- format_value(): exit on asprintf() failure, its callers can't handle
+  NULL
+
+Also define _GNU_SOURCE in main.c before including config.h and
+libintl.h. libintl.h pulls in <features.h>, so with USE_GETTEXT=ON the
+later _GNU_SOURCE had no effect, strcasestr() was implicitly declared
+as returning int and its 64-bit pointer result got truncated.
+
+Fixes: https://github.com/folkertvanheusden/HTTPing/issues/74
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+
+Upstream: https://github.com/folkertvanheusden/HTTPing/commit/6f8873f512d703d258acd9268ccd8432168c600d
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ help.c  | 3 ++-
+ main.c  | 2 +-
+ nc.c    | 8 +++++---
+ utils.c | 3 ++-
+ 4 files changed, 10 insertions(+), 6 deletions(-)
+
+diff --git a/help.c b/help.c
+index 42b5237..ebfa902 100644
+--- a/help.c
++++ b/help.c
+@@ -20,7 +20,8 @@ void new_version_alert(void)
+ 	{
+ 		char buffer[4096], *dummy = 0x00;
+ 
+-		fgets(buffer, sizeof buffer, fh);
++		if (!fgets(buffer, sizeof buffer, fh))
++			buffer[0] = 0x00;
+ 
+ 		fclose(fh);
+ 
+diff --git a/main.c b/main.c
+index 8b0d079..c37f913 100644
+--- a/main.c
++++ b/main.c
+@@ -1,10 +1,10 @@
+ /* Released under AGPL v3 with exception for the OpenSSL library. See license.txt */
+ 
++#define _GNU_SOURCE
+ #include "config.h"
+ #if INTL_FOUND
+ #include <libintl.h>
+ #endif
+-#define _GNU_SOURCE
+ #ifndef __USE_XOPEN
+ #define __USE_XOPEN
+ #endif
+diff --git a/nc.c b/nc.c
+index 80f8812..be1e5a0 100644
+--- a/nc.c
++++ b/nc.c
+@@ -404,9 +404,11 @@ void status_line(char *fmt, ...)
+ 
+         va_start(ap, fmt);
+ 
+-	vasprintf(&line, fmt, ap);
+-        myprint(w_line2, line);
+-	free(line);
++	if (vasprintf(&line, fmt, ap) != -1)
++	{
++		myprint(w_line2, line);
++		free(line);
++	}
+ 
+         va_end(ap);
+ 
+diff --git a/utils.c b/utils.c
+index 01c23f8..3e56379 100644
+--- a/utils.c
++++ b/utils.c
+@@ -111,7 +111,8 @@ char * format_value(double value, int digits_sig, int digits_nsig, char abbrevia
+ 	if (mul[0])
+ 		digits_sig--;
+ 
+-	(void)asprintf(&out, "%*.*f%s", digits_sig, digits_nsig, value / div, mul);
++	if (asprintf(&out, "%*.*f%s", digits_sig, digits_nsig, value / div, mul) == -1)
++		error_exit(gettext("asprintf failed"));
+ 
+ 	return out;
+ }
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
