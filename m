Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C79A606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LLA/Aiuz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fzDhn6pL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 049624051A;
	Tue, 22 Dec 2026 08:40:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pvFIn6lG1IyD; Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 206F74055C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928818;
	b=QnEiu2hoUYJgfU3/KQmUdcnjMT/gPEGn9lSyP2kOUPi/IL3QqdLnvf/NHOIp00vAt+1e
	 Qivy7CWZ3q5ecGU+jcVSX0mVldY/zKKwdTRgnnX2/umpxOc/rXdJynjeP75bezJPRT3+v
	 TNWOAeviuDdO5PK97n1QQ0ncLFihlMpVe8XurhJnMZyNJisO/n9jsFhZx40EWVDb2/a38
	 RgknTR/CHnxVrfLWrx96ZkEzLteK3OIZkUeP+U+g60HnyGAj0PDwqV/BrF3EqUa+3yYX8
	 BvG8v2PDP0wYR9uv/9ZbnHMcjYwo1HBArW+vh4yy1qeyeq3dD+X/EUIZnd1ZdecxT3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mE2aUV29mJfLviuIhEqGJIYQ6y1a5AqerjiLWlSaS5o=;
	b=C5x/NwmAG0/r8h7Impl6if8iAGKOBdEnMTnK1LHfoOCdDMew1QenL6esvSytXL7nXQlq
	 ayy37eEMjReUxIg3+QFI0hH81TNGlW4wx28uPTsQQb7ahC/dpMRdyxyzFPIHLkCevVvfj
	 k3ArW2aiA3x4UNT/SKIBtCdCSNav00MC3xHE6BFjO+gjMv484TLTTfy2DQn5GNNcoa3OY
	 +wrZo/Csnyj52gl2XfdiGRhg+lAXh5KqF29ChyrSp/8tViTCIYUd4c7qFc7lD2pWoTsNO
	 4AvRi/5RlHwYubWV+nAQ8vkm61JHAheiK50lw4mzeaHYfptJRQK74cDOUx7DOS1eUBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928818;
	bh=mE2aUV29mJfLviuIhEqGJIYQ6y1a5AqerjiLWlSaS5o=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LLA/AiuzBQyf+tBcBu83xzbhwpxzhllZUD/Pm0/PSDjLDRZ+2mGeyHIKRewd15gsV
	 jNig7e1enf6IkwIF6dnFjPrx4EK7iBLpfkWndSNHlzZ3ElNE+QVICLqqxKQ3H8nfUd
	 OwHxsCy1TrvndPWa6AlEWbuerepsM3tGQFQbCwJZLi4G75JswPXzdf4mpCu7H90qqC
	 mjamvP1zX0rNPnckAeRufyPjcl4xY7zbyZcmJGXw2ty9jDfh8JVvjJBeVuz+abEDa5
	 oWqWZPzJsnBAdviLGqAlCPnNDS0yjgbadlDdtXWJulqOVHITMjMpoiMoCCSEfRN6zo
	 gHb+gjeFhgifw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 206F74055C;
	Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B1F06EC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF68360837
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnKtTd7JHjlo for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 809AC6080F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fzDhn6pL
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 809AC6080F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPsx6cqLtleFfvPsxIbMJ; Tue, 22 Dec 2026 09:40:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928816; bh=Ws4nsvhjp8h0kC3btJYV4Bly3h6kCm0w/H6wj/RUXsc=;
 h=From:To:Subject:Date:MIME-Version;
 b=fzDhn6pLdkWXhku81+T2x/DxbjiI9jEEbRYNX/s6E0FmbozA+E2+Tc2jnpQiIWIbG
 iCucbKieqCg+bEy9yZ2V130rI+FTnUfMGvD00xfjYylTLFlEW4Z0sG7RtR1bRy17hD
 SlJQaRyKVXJhkXsihZwQvTu0IPxuAc5Pa2+rqUrZsU12kNees+2sOgXeGbvgEIgsDr
 7WAIjMGBUz+oqtehEWr51fYBUtJwZdOZUVau+12IhLnR+cwWWpHzV9u+t9AKCem7XF
 Wnzd7NBefWLc/mHY7oFlDzQeIS4cRENSUw/SZ7SNUo/j+rCmPdLEOIuqVMeCLVgirb
 oDTfdkCCIKnJw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Gilles Talis <gilles.talis@gmail.com>
Date: Tue, 22 Dec 2026 09:39:40 +0100
Message-ID: <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIg5hxlw4AZAbQgNL4xKCZfjFzgFqesvdTuU3kgJyYesCUitwM2dP+PBoT9uwatRVJNmbuXMhhOSrzkdtF9rPCXxGNNfAkUtOfIsL1NOj5m5nQwzk99V
 IrGBc+mK/+xWM0jzQ3i/3fPC0sG0rN0oHgNpDzp9ETMLufeMcZiWSIT2PLe81GODoPu+fZmZJwhNYug72+tfV4pqL/rRe8Qj5AqaRrIhInvqB58MFyM773Hx
 xiZNCnjdlCRW1gRbKQ48sfpA2Fq/S9ZMRyW/7e/RBHk=
Subject: [Buildroot] [PATCH 11/16] package/httping: fix build with gettext
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

main.c defines _GNU_SOURCE only after including libintl.h, which pulls
in <features.h>, so with gettext enabled strcasestr() is not declared:

  main.c:2061:42: error: implicit declaration of function 'strcasestr'; did you mean 'strcasecmp'? [-Wimplicit-function-declaration]

Backport the upstream commit that defines _GNU_SOURCE first.

Fixes:
https://autobuild.buildroot.org/results/1e4ddfbfc24e9e19aa89e698b7d344666569d3a2

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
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
