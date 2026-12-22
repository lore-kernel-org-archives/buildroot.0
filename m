Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84195606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LWb2O4Ka;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LmM1kyhm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5ED66406BA;
	Tue, 22 Dec 2026 08:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g6r9kDfsMC2O; Tue, 22 Dec 2026 08:40:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BB1940680
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928824;
	b=VvWQCiK/Om9AF2IMQqgB+QbVK4kZzQo3jvqwPZ3Y02v/0wvp3juOH3Y3GSZ+FF8M47aW
	 V0zTfMKBz4RaqYljznR9oxdTqMTfp5c/1TbMzUtGmJ0OeO6KR5kcg6A1kgJK04nYYxSfQ
	 tujyC80aYt5lt9x6ly/4Te1SiJW/wNMH/+ry3jh/E9g+380LQ5Y67q45MLzxhMERhbNOb
	 acQMLkZE+JBcxUbSyNXlbFVnAMQl54USR4obatuAtpmU5jKpUWCtonl1Qir/dixDRtbdU
	 q7Ur8fqaDZvQtA+kZr9hAuWrDRfuYP8zKp7U/XcyMxcKYLyeS2LM0cH/xhqInKe3KxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ru+SyjhY4POVacpTrXcnfHcm8sDkDoV4aS/uUNg14Us=;
	b=hZqs3IAxjjEofF5CWCqebbB8XY0DE3+zbAhb5oz2MiiZSPxowkoqpPD3c/UcdJN9/4mC
	 9z+nR+Jy8OA2oGT2cmzMblvcdaeNhy1Ppe/oy2tAuUkALRWyCURl4WUaxf9PGZQHUPPwY
	 mZgbizlxOCLRXwbWpJAbP07zcdTo5GRIvOGx/8on+gErvPGfXN7so3O7FIbYBFmP1aPrG
	 7Q1rFTGx4zppSWvhOU73mAoejx63aKYtyDATLbm3qdde4TDGClHYDuLdKQ6/zKkuevxPx
	 GfUoq0ECr9cIkNVrM0yUdg1582c+mL+ZZhfR9MmzEs2gnG7fWu7S5ed/YgBitFKItKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928824;
	bh=Ru+SyjhY4POVacpTrXcnfHcm8sDkDoV4aS/uUNg14Us=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LWb2O4KaPK/ulmykCLQKiNn+2bLhRO2KJT0JXICRnvvQMxHTzHA09M52t/Ue3FMJ9
	 DFktYuYnfWOfhzHymSKOMKUk4840ORHk1uXJ+WYI5y+POrZIhGnSJTxCw4dMZCTAnF
	 vxExBSKwYjhi+EEv7Bthc2QLcSdCyHtjV7zOzLeq8c5CY+u6ueCsPAyCmqAtZ2fvXK
	 wpYYX+bBylwErXWiqLeU+8yC5dyLxAegFmAfqg0HsW/civeUnvrYxktFbyldyJ+OKk
	 z5uKc2LKmNa5D5J5uTo3EhQVNug2TAMJm8ACjOX5iAEb2I2iJnQHvXH141X5ngB0SW
	 TKLNOO0PUTLUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BB1940680;
	Tue, 22 Dec 2026 08:40:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11B06EC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB65F80DCA
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ohher-o_hUUv for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D3FAE80DD9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LmM1kyhm
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D3FAE80DD9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPsx6cqLtleFfvPtxIbMo; Tue, 22 Dec 2026 09:40:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928817; bh=f7F2Ecef/+tSrBuJ7irjmq5wcnJQmqhuLTZgZOkveDs=;
 h=From:To:Subject:Date:MIME-Version;
 b=LmM1kyhmBNiVpKXe3GDITn6NJtByEt9vC2BnN9OugyVDxA3MiJNj+1cfnag9fxOE2
 XnVcveUA3iDkjyTxDl6/JVS6ETe0a99zmv2fAi6EDYfH1IrJPsDX9gbu8eP4I46BA6
 /9430v4ZZgv5znTt7eDOK1n8TJRq83LtQ2S8f4Vr+fKYKfaRAXRO1oUS54Os1Uu4Rn
 DqXlAE+t1yAVPnaHvxnTU2SLiF8SrpIDediXapmyH6dpf7P7kSHTV1xHRznLrUYgDO
 b/OsFw717pYohH/j7WD+bmGbZRhJKejswNUXj5Z+AxUDCz9+H2mT5youXcsVBZCWX3
 v0GVyO2FOnqKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Tue, 22 Dec 2026 09:39:43 +0100
Message-ID: <20261222083950.198742-14-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCsYDJqkSN9emcG/UQ/CET/m5LjddlawEvmNeJOYDBTPBmhF1Apb29ACh6rh9/MrPVgIQHehwCtF9HjmjJ7MH6zJbyUCp61WyAqm2Qhnd2SDG4WHODi7
 kY/ejf4fxlnFBdhn9OII9rYsteGWaEk/7J5YGig126J4uVTuiIo2RWc5+HxSUwz+Avk/Ranvc0MZF26EZ8NRFSh49BosgX8A2ljrCQB4UtUEVrNUOMnK3HtE
 Gi0tSGhIk92nsp9DMv352yMz93xaAbcLh3gsWVGOtgA=
Subject: [Buildroot] [PATCH 14/16] package/quickjs: fix build with
 soft-float uClibc-ng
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

quickjs.c includes <fenv.h>, which uClibc-ng only provides with
UCLIBC_HAS_FENV. Buildroot enables it for hard-float targets only, so
the build fails with soft-float uClibc-ng toolchains:

  quickjs.c:33:10: fatal error: fenv.h: No such file or directory

Nothing in quickjs.c uses fenv.h, so add a patch, submitted
upstream, that drops the include.

This issue has been present since commit b2a7c4db4b ("package/quickjs:
enable uClibc support"), so it affects 2026.11.

Fixes:
https://autobuild.buildroot.org/results/936b9b4f3f2bcc6291c55cb80c90e8703b8b23d6

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...quickjs.c-drop-unused-fenv.h-include.patch | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/quickjs/0001-quickjs.c-drop-unused-fenv.h-include.patch

diff --git a/package/quickjs/0001-quickjs.c-drop-unused-fenv.h-include.patch b/package/quickjs/0001-quickjs.c-drop-unused-fenv.h-include.patch
new file mode 100644
index 0000000000..e52ce13575
--- /dev/null
+++ b/package/quickjs/0001-quickjs.c-drop-unused-fenv.h-include.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:33:42 +0100
+Subject: [PATCH] quickjs.c: drop unused fenv.h include
+
+Nothing in quickjs.c uses <fenv.h>, but the include breaks the build
+with C libraries that don't always provide it, like uClibc-ng built
+without UCLIBC_HAS_FENV (e.g. for soft-float targets):
+
+  quickjs.c:33:10: fatal error: fenv.h: No such file or directory
+
+Upstream: https://github.com/bellard/quickjs/pull/671
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ quickjs.c | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/quickjs.c b/quickjs.c
+index fa5a7a9..3bc6283 100644
+--- a/quickjs.c
++++ b/quickjs.c
+@@ -30,7 +30,6 @@
+ #include <assert.h>
+ #include <sys/time.h>
+ #include <time.h>
+-#include <fenv.h>
+ #include <math.h>
+ #if defined(__APPLE__)
+ #include <malloc/malloc.h>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
