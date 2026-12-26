Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE8B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JT+avDfc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=sbnezdoR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 798C3405B7;
	Sat, 26 Dec 2026 22:16:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JC7OsOGtpQwk; Sat, 26 Dec 2026 22:16:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 76FD1405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798323386;
	b=hCN998vFovGavnTCiRmQta/d7+Q4Y4NtaIntEVt1yR37jQJcAqtf7UCeBSF/XPiDyYB0
	 5FLOIK9rVSAOZVbI5vkTe98z1nwFu5yKL9dYmD+Js1yjufdQ7TVkCHOdjosQJecaoLj1z
	 +1i/cC0D3aS56fOgYrISafHr6KBMCmVbH4ByaiOPDdQw+ALeGJKfeW7jsjEwbmL984jYn
	 ZCB7VbgE95hJTgKOKSlU/VwqjRxRc4hyE0GBTRLRJAaFhaj54KrYFwHNM1X+SSYTQ/ALX
	 TXbK74R3FFDj4Tt2G61C6V1jzcExQ4Hs6+CAp3CiZJ/3Vpqx7l/so5FGRoyG1bQmEWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798323386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TolpNzBt0fzi4XgrXW/X/loIL83KomVxUKBEsUAuHM0=;
	b=BkSXBW5ctjtktzqa7oEkyJU/HmYIIAKjo1hE2nd2R56Ee90iXfUZ0UJxwG/SQT/OLZc5
	 XO12mZ9DgcqyYPLZ5Q8XmFKm794YuajcoVRO7fY88kQpmTQI3e8TZo5gjA6hgsx4qptU5
	 yEzqWiGlWv6Hvs7BGNFbTuMhvD7VW/Jzi/4lI2+48lsd69qZgD2m/fhs67A9Mb1q1lTBL
	 IQhIwCGv20MjU3PyLuhEAKWUdZIp7Kh4C7beQVAWe9VsQdWDrsZ06iaU2S9eJYHk5I+sH
	 yoiIO2jdyUHHAwxmTATiNp6KZPUtIHbHPuD7xaIuthA8CfqKSF9Lh6PniEBqt7cRucg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798323386;
	bh=TolpNzBt0fzi4XgrXW/X/loIL83KomVxUKBEsUAuHM0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=JT+avDfcakfK3y8HKlVmchyNcaIIysY1YlS2Bgd+B2y0bCm/znsM1cDyZqDbrR0hS
	 mtD9wt+b9G6ZEg+Pkj8iEGoIpLA/Hgsx6Tt4B/5qLc1g0iZCsZTlzOHMJnZ3gCO6JH
	 e0sAvX7LXBrAAFI7HWQxafrwk5li1JIBR791tv7ZA02xWwpWp6X3hknFsbJaZ+SlAi
	 nCtM0LPyhFtrwQQHBAUSSOJ1zeR4tiVYSq0yej95QBq7Pz4Cf3B6Vj/ep2XXzfZ5ax
	 UhVzxPtO2uxwwLwA1XFujWFoIKSfwIAOY0XzUgA3nrnTvQXxnTn0/AABlcvZKPqgGg
	 jJhtMFBf+hzSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76FD1405F1;
	Sat, 26 Dec 2026 22:16:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 883422F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:16:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6EAD340087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:16:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jH0Yb0cvpy7h for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:16:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 644D040068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sbnezdoR
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 644D040068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:16:24 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c566b9e2899so686500466b.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798323382; x=1798928182; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vNC0k+ERw7iLexAMaqUPxSNo7Y0cAY+5xV65SnwBpr4=;
 b=sbnezdoRgfDIUz6BA7PyXrcnGLOENeyjra9iasgDIa1ywCg+4SsUwCVjuHyj6Juk5T
 EBl8/tJPvjojlsHb/KhEONh9jphKM+ip80ojvO9P7Wet1Wccy4M1B6qpFXtWeKhbXw6u
 dnJSt+hHMlp5Nl8EwVBmAb0+a/fbj+0fYKpSIdvej+jN8PwlVAfKmNuYiEmrikY4Jqo8
 +GolTEJyGI+Uq6JW4a0rf8QDi+QA0/eG/LykrUjHP+b9dpIybM8pPlAzdqMDjRJlnKcJ
 aZx+gwxqZLKH+sVXpEmCGvAz0JXVETWktD1lX5Z2aldnPDNnDNwQVLf5IAKxonCBVM4R
 55pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798323382; x=1798928182;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vNC0k+ERw7iLexAMaqUPxSNo7Y0cAY+5xV65SnwBpr4=;
 b=X8rKzbf2zN3qYfntPXmc9vVfqF7S5qHIGVc0O9fgOK0ESQqcc+Hc2+xn1i/2H0NbsR
 2bOA1dwymU7pqPL7VUm8o5xJ/71UO0LwS1tbSmwQEusg1XUOF7EnUAqnhmlm/V8+EGjw
 P62xz0WrKtBLYIAWBJpe0lKryp1U5C6Xq7ITOBUQoYqpDEGiPOxJpOZW17FYYbsho23E
 8H2Gfk2DxShrRfUHe0jbCQmpMCQk6H8LKHncIREfsqv1Lxn9Ar0vTx7u4b0pG8oLOSHZ
 +Jqr7cbtZw1P/hRQr1fl7shzeOj1HaPxpO2Ek/8L+E23lxDWX5qpdEUp5FpgtPtMAnHn
 ppGQ==
X-Gm-Message-State: AB4q+uGIKo4/I0btSspbw0okbIDhYAl1Y0CwiO1UaL38VD7pUiyogU9f
 WvPhCHKFZhonlOH9upMcMhgqEk/FwjcgDuIBfaYnW003zs1pKV/0wrcZWgQizw==
X-Gm-Gg: AZFdTZdwdtpts/1rnQAdjHFLhfjGxMV7PicthHyBGo7bdFkHO+0E4RX0wSM71hEkYSC
 yBH5ecftLIpyr08PJjEeSGcs95T/54NDVOyooT/T9T1CW5Z6nWUbJ2EED7U7wbqWWHHiOjDslV8
 7vaoN0fHR3jtUd0Z7xl/AvVzFakAp88tVND7mNAm7b9wdQnEgFXdJGsPwSc3O1l890SF7xRQC8T
 LW1ZzbV/4lig9a7qZik7LEF5y/ccy5DuSv7nXhsi5WI2ArbiHmtA0WRidOO8ea8TmojyrqHNMGM
 2vFaamuZNeVsAK9v84ut75IZYwi2VtMCAvdibHLxcKG77aHm7WgOpz1DeCqoyNgXgPH1Cv+2ijg
 F5xe9SfNWFn2r4KUFffDrIQZob7th2jKsi/SPO+xBgZnAGXVLp/gBlYn29OGWoX0Gu0KqK5XMTr
 KrucCOz7NRydTywS8HmW+IELslj+ss+WV4XUBhpwDm7DiEkoBd8zVZfpNN2j38ikwVJXQQgndVU
 moOY/r6YPZKH9942Hsb6l6Bzw6awAylp3So9BD0T8Bk57fY/JEqUGy1NZHE3qWygL5URXkrPjUf
 S1RxslSZrGUTpfPj9GreuGbNfZfNi34g7BpiLJWx+jwFn60syaF9NRso6SHpH+h1aTIrTTwRibc
 knc8JUeCi4Y3AvRpJms0aLARhcj7Etw==
X-Received: by 2002:a17:907:3e84:b0:c52:5d38:c205 with SMTP id
 a640c23a62f3a-c59ea82c1b6mr876200666b.35.1798323382208; 
 Sat, 26 Dec 2026 14:16:22 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ddd0sm624537866b.71.2026.12.26.14.16.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:16:21 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 23:16:20 +0100
Message-Id: <20261226221621.3957861-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/openntpd: fix static build with
 GCC >= 14
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport the upstream fix for the __progname configure check, which
always failed with GCC >= 14 due to a missing include, so libcompat
defined its own __progname, clashing with the one from the static C
library.

Affects 2024.05 and later, including all maintenance branches.

Fixes:
https://autobuild.buildroot.org/results/bfcd46dc8d0b6799c7408845ba05737f039cddc0

Fixes: 5eb0203cb05c0a65bdb7f89a2644eef7cff2dd27 ("package/gcc: add version 14.x")
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- now 1/2 of a series with the 7.9p1 bump, so it can be backported
  alone (suggested by Thomas Petazzoni)
- shorten the commit message, add Giulio's Tested-by

 ...x-incompatible-check-for-libc-compat.patch | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch

diff --git a/package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch b/package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch
new file mode 100644
index 0000000000..2a0bce7bec
--- /dev/null
+++ b/package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch
@@ -0,0 +1,29 @@
+From 8e4fdc1c2794e861cd026864607fa6b04c5237cb Mon Sep 17 00:00:00 2001
+From: Eli Schwartz <eschwartz93@gmail.com>
+Date: Tue, 21 May 2024 16:10:45 -0400
+Subject: [PATCH] fix incompatible check for libc compat
+
+It relied on implicit function declarations, which are banned starting
+in c99. Result: the check always failed.
+
+See: https://wiki.gentoo.org/wiki/Modern_C_porting#How_do_I_reproduce_these_bugs.3F
+Bug: https://bugs.gentoo.org/900296
+
+Upstream: https://github.com/openntpd-portable/openntpd-portable/commit/8e4fdc1c2794e861cd026864607fa6b04c5237cb
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ m4/check-libc-compat.m4 | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/m4/check-libc-compat.m4 b/m4/check-libc-compat.m4
+index a806cbe..3bb859a 100644
+--- a/m4/check-libc-compat.m4
++++ b/m4/check-libc-compat.m4
+@@ -1,6 +1,6 @@
+ AC_DEFUN([CHECK_PROGNAME], [
+ AC_CACHE_CHECK([if libc defines __progname], ac_cv_libc_defines___progname, [
+-       AC_LINK_IFELSE([AC_LANG_PROGRAM([[]],
++       AC_LINK_IFELSE([AC_LANG_PROGRAM([[#include <stdio.h>]],
+                 [[ extern char *__progname; printf("%s", __progname); ]])],
+         [ ac_cv_libc_defines___progname="yes" ],
+         [ ac_cv_libc_defines___progname="no"
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
