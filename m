Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60CF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rui9rvJe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iixpRYg1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91525805D6;
	Thu, 24 Dec 2026 23:25:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zVUZYnsn4bhs; Thu, 24 Dec 2026 23:25:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A702680C36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154706;
	b=XLylAFb4RWWcFKy/a9xR7F+J5g6CGlUnDsDhvxtKzEQtfTNp0jwJSQC+cTSRF4zwqib7
	 FF3TS1jw8rh9J5DOEbyflbIxBw9+5dcg5KkCSQELdZErfC2PDrPTI0nc5vctaEUPmm/as
	 /9mL9m6Usx0qwMmbeCqTs9k2fFGqc6NKdiJmq9VUhUrpQv6L7+ePyoaPrEcRcPT6qJYoW
	 YXTLYAI9lEoR5GXol1G0i5dMINqKHL11tHSIFKhwCpYaxJ/GJxIGbwL0ozJ1+TeEPFQm8
	 5/6DWwRcNaOVEofm2okamV7QkSLwDBXpeWXf+XNthHmn4DHYq5+jG7H9WtioarSBvDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154706;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NDIWo2gu10/pvOHDHcyU3nYJPASZpnaHt6BNFu4/LB0=;
	b=PWW9V6LciJiSqPOnAkZcTgC2x4JCmaQI3yQbFir4fxf8k49n+wD0wI+rPNrj6yYOorfn
	 vhTyzCg3WlbjfRWIGOlugfcD2VivEgUUbLnSYvpq2fPRvoWrdeqRtIJe9dKngpZlC1MFJ
	 zhPUOKyUpsptcYtclb2B0seR7ivUNDhxnGA1sV2skptqNw7nibYvnIN1rTYaCYyflD1S6
	 atcAv8tVI0SFZISev/fwgsmKqdKIM25j7rPmQcd83a3OQZVltaDaffpUNmlToMG+f5UMj
	 QZJ9e+tzMQH2eTrabIpw67F6ke1/GM+l8S0bPef7xSINDJNAYbSqWB1IExq4VbbtxnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iixpRYg1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154706;
	bh=NDIWo2gu10/pvOHDHcyU3nYJPASZpnaHt6BNFu4/LB0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rui9rvJeN7orRUJ3NOaNkqQrojhOxF0ywfriUasYT5cPEqj1Ut8JgvtmzkqAaQPed
	 NiiyB27W1aefUTNpDvU3XbRSkqxbwYgeX/CR3STCuXOBV9CI2D/m88vFOvhZ9X9Wat
	 KjZ3TTCBQU35mJswk4gFNUTEPSPAkZzEHJVbCHZdfUWCP1yRwU+AKRSys0cRcsaVtt
	 ANCWPTcRA11//vaaRRpw2pqA42oBg5ZXa1lDyYiKOKosLAA+lblKxSSRKJ4Wkj6+pZ
	 WTsJPvvmScHCMUrkTG3Powrc7G+OP57wQc+svchsAMOcEmq8PMji165GrSGQGprl23
	 AsnJeb+5Qm4VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A702680C36;
	Thu, 24 Dec 2026 23:25:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CFFD83A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:25:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CDA2E80C36
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:25:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8dSesiVLN6G1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 58DF2805D6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=iixpRYg1
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 58DF2805D6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:25:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsBDx0dvmbYILgsBDxbv43; Fri, 25 Dec 2026 00:25:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154703; bh=y4cDHEF0+wdUpxw07TzYCPyIEEKgsdGZ977qcY6mcwo=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=iixpRYg1Q5WLkA3WddQtdDd0NzoycwqzVJ3ZY60xWH0LkSiHWwhBpwZQvKCyd/pLD
 zsA/dGH2WeuLwyTuZBzi+x54treEhSA+V6DiA+Glxr1+FTiK9aKiLS0pHj6Wkzbye2
 dX3BpXtw9xqNiBIIvol2jX/g81cb6eO6+xOqWFOwtLLLzdzwCmmSVYzq6f/A1T/q19
 WGpF6rbw8wZoTCsev+N2Mr6NAQEMH/1DmtXIFPHYWSjKMUQ73QADxHN/Gl4u4vYOOE
 zP7Myf1FuaLGfCAXWisbfNT5tCa1OfOBWOt2GlF7OUC26YVHy8P7R+qYWNmGGaW1mE
 qbDhRNlaDBTdg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:25:03 +0100
Message-ID: <20261224232503.3098665-1-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261224175847.2705677-1-giulio.benetti@benettiengineering.com>
References: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
 <20261224175847.2705677-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN0X+b3WxhZiXz2d1F0kIlExwZCCpG4hzEaSrHshtQTnHwoOJ5M/lNVgo9FIpMxG5I0V79DJny1/lUtBm1iLp5IQoxNemXSiUrlNoGw84seDPLTj5XDw
 QERxs/3Mnvx+pfrQSXx8d1BEiIYts9TjMH19+tExAuVtm8tWjt+bb9LDsDxB6S3JsS8l/VSVfFlmXmrSu2FUZEy84Wndd/hrGyMB5oIBMcG2KIo3sHnBQBAw
 QAE0LvuKPRIMANJkdZDh9A==
Subject: [Buildroot] [PATCH v4] package/libsepol: fix reallocarray detection
 on Xtensa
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Waldemar Brodkorb <wbx@openadk.org>

GNU ld for Xtensa reads back part of the file it writes, so linking to
/dev/null fails with:
ld: final link failed: file truncated

libsepol links its reallocarray check to /dev/null. The check fails, so
libsepol declares its own version, which conflicts with stdlib.h:

private.h:98:21: error: static declaration of 'reallocarray' follows
non-static declaration

Link the check to a temporary file instead.

This is a workaround. The long-term fix belongs in binutils:
https://sourceware.org/bugzilla/show_bug.cgi?id=35219

The same problem was already fixed there for hppa:
https://sourceware.org/bugzilla/show_bug.cgi?id=19526

Fixes:
https://autobuild.buildroot.org/results/906b204e87e496dbe2b1481c312a404cfbac1f99

Fixes: 5e960f272b24 ("package/libsepol: bump to version 3.5")
Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
[Giulio: rebase on 3.10, link to a temporary file instead of a.out,
name the binutils bug]
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v3 -> v4:
- add the binutils bug to the Upstream: line and to the commit log
- no functional change

Changes v2 -> v3:
- rebase on libsepol 3.10
- link to a temporary file and remove it, so that no a.out is left behind
- explain the binutils bug in the commit log

 ...k-the-reallocarray-check-to-dev-null.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch

diff --git a/package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch b/package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch
new file mode 100644
index 0000000000..24d22a2069
--- /dev/null
+++ b/package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Waldemar Brodkorb <wbx@openadk.org>
+Date: Sat, 17 Aug 2024 19:05:42 +0200
+Subject: [PATCH] libsepol/src: do not link the reallocarray check to /dev/null
+
+GNU ld for Xtensa reads back part of the file it writes, so linking to
+/dev/null fails with:
+ld: final link failed: file truncated
+
+The check then wrongly reports that reallocarray is missing. Link to a
+temporary file instead and remove it afterwards.
+
+Upstream: https://github.com/SELinuxProject/selinux/pull/439 (closed, GNU ld bug: https://sourceware.org/bugzilla/show_bug.cgi?id=35219)
+Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
+[Giulio: rebase on 3.10, use a temporary file instead of a.out]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/Makefile b/src/Makefile
+index bb2b7f5..03af0a0 100644
+--- a/src/Makefile
++++ b/src/Makefile
+@@ -31,7 +31,7 @@ endif
+ 
+ # check for reallocarray(3) availability
+ H := \#
+-ifeq (yes,$(shell printf '${H}include <stdlib.h>\nint main(void){return reallocarray(NULL,0,0)==NULL;}' | $(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Werror=implicit-function-declaration -x c -o /dev/null - >/dev/null 2>&1 && echo yes))
++ifeq (yes,$(shell tmp=$$(mktemp ./conftest.XXXXXX) || exit 1; trap 'rm -f "$$tmp"' EXIT; printf '${H}include <stdlib.h>\nint main(void){return reallocarray(NULL,0,0)==NULL;}' | $(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Werror=implicit-function-declaration -x c -o "$$tmp" - >/dev/null 2>&1 && echo yes))
+ override CFLAGS += -DHAVE_REALLOCARRAY
+ endif
+ 
+-- 
+2.47.3
+

base-commit: 03748f29a17d2563b1b0043e481154ee41bf1cf8
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
