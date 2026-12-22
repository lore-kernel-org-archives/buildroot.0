Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E3F606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sfwmdqV0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=inMvoL2K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D00A80DC0;
	Tue, 22 Dec 2026 08:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kgASD8tqC1o4; Tue, 22 Dec 2026 08:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0E3580DD8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928830;
	b=LfvG61wTSe57kh2eFA9O5lYZgpaP+Owo8j6wAosxDdnc1hPAI5n/6h1b3uUAnVsHMfN5
	 6cJBmAlRffg8sG4z7hK6SFFWNkRY/Zndvgc6OBqfAxr1XvOveF8FJUFKaWt91r0KxBRV2
	 b0ZvVLgkFGYtFv01Tiah0+fLt2q/z5zbZsvqAYv3LPRcYs6xWRNvWJOwqBBEKCrRod7pq
	 d9MLxxQE7zZBc6/0gZaqGl/3Artet6n8KjR85Ivz7uNRMhLsw4aPLmMYnJvVYNRAVmE9L
	 r0P6xHaDvlQEU49vvBWHxZRsnbS6sbRP7b/hEiZ6ei+pTfXTd4H27ckAcukCyeKOKmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ANLTeSL0SUNYNb27d7Fyl/9ccE8yqqN2WhqXchmeB9s=;
	b=EF5P5UOeD+FMHn/qN+nOPzH8Jcia8nkGJAmZypWPO8bhhYdLe6t/0yAfR9gYaYMfnJTB
	 exLn6yKdr0JlgoRIehCXVGr/hYwE2axulZQEd5ZEJJVrZAe9BXfHKS6lFrySLD1+xXMnU
	 +taiVKGTACoK6f0DThbjCi5Nej3nNzDdTf4Dk0r3oXFnEMDdJogcKDZfhsFHnUugUzB1S
	 ykkt9ztr1zYOTnZ6oitrCvhwlt0ZdpDDi4Ouk4dtF/K+Vsg5mFfDiS8bcCUDbzWkkDLdd
	 6fLkPTw0HH391pRRTztTqyL+47MzmqUmejRYY3BqIYqHdcvIWyiMXtj7PnrZt0ClJtw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=inMvoL2K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928830;
	bh=ANLTeSL0SUNYNb27d7Fyl/9ccE8yqqN2WhqXchmeB9s=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sfwmdqV03x8ruFx3rKkD7avu3vhTRke+9AFWvo8A1dOAx0gHVmOFFsJgwHcNUfFvX
	 njKJnqImFryPVmFGAqZKpNDg+2bcNrXuT/ZU6snBAacMQPBM+0f+4h8dbCGCE2tSic
	 fFxtVTZZO+qNad9V2Iv3yOCrSwaVslOYUpbcfPM5zl4/OgAr+y8IVIHPkUxLw0VdLQ
	 iJGaxzqDSgwT/krAE8SHplPVZKECbaDCmJA+ZJjh3LcXgjkCnXOMUgOLQ6/XXvpxs0
	 ad2Fu0gM3oAntbgKz+J8oNAWRbODCrKHU9ZK1zSKmcaUELxJVfNbuULiFY7ag2VNIf
	 SBXwDsqMkdJPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0E3580DD8;
	Tue, 22 Dec 2026 08:40:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EE541A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E49AB80DD8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WaeRLNHMoC7F for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1D8E80DC0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=inMvoL2K
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E1D8E80DC0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:28 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvQ4x6cydtleFfvQ4xIbRc; Tue, 22 Dec 2026 09:40:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928828; bh=Yv2SuzuQEbvVgGhFwWTBHKmWw/al6NO14zUhVOJ9TSo=;
 h=From:To:Subject:Date:MIME-Version;
 b=inMvoL2K3ZSN7hfY9onWUdiowFmNVU3Wak8UyGX66g5jTbJ2SFTK1ceP1EWtWfETb
 efzWT2UaXRmyqGK9GSV2cZpyN9qUjJh4xae2XGJQXLgtBmDysUieodHxyZsu8nao+C
 ZZ+m7Qyw7P+ez/jc/b7nOV3GxnnQwzwr9FPx4+KSkZNIdU2d378neWr8M9dr3iNFFa
 INERjOfb1/iuxSHMXj0tZb2mkfVS5HCbKLmdjyIJZ4DEhsXWB8M1XB7BgRaoRpFFbz
 KrkugrLgBLoPzO8sDhf2b1dTvE2cNFaWhgAKK6uUg3n6ZpkHdpeMNOuVXBfMC5cJVk
 24+33SKoFx1OA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Tue, 22 Dec 2026 09:39:45 +0100
Message-ID: <20261222083950.198742-16-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNE+FSkcJemqXx2zaWcwpxkNNsh5qEiMWkJ8y1c9yjarzIRylc1dBd5M6VKVDTiYRgKDrQCt/+h03pBeOT7UInAeJ1pK+xuZRS34JltEv0wkfEwsFP39
 kxQyXI3OAL1qga0rD0P8CT1bb066yV6s/OFrZXO03nVy33CSD0d1oh1r3YbbaffXKa00MzfHAGCGlSeJsoKheZ7Jr/9USOlpfEUadsLB6N89i0e99F5Iyfz+
 AT55Yn0haEAD4XKtnr/N7uELO3CfFXzVT/e29AsJuE4=
Subject: [Buildroot] [PATCH 16/16] package/moarvm: fix build on mips with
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

The dyncall library bundled with MoarVM defines two helpers of its mips
callback thunks without a parameter type, which GCC >= 14 rejects:

  dyncall_thunk_mips.c:28:23: error: type of 'x' defaults to 'int' [-Wimplicit-int]

Add a patch, submitted upstream, that turns them into macros.
dyncall upstream still has this code.

Fixes:
https://autobuild.buildroot.org/results/a8b244d6621fca32558e46a68e16048d7655dc2e

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ack-fix-mips-thunk-build-with-GCC-14.patch | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch

diff --git a/package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch b/package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch
new file mode 100644
index 0000000000..279eb30900
--- /dev/null
+++ b/package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch
@@ -0,0 +1,35 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:33:51 +0100
+Subject: [PATCH] dyncallback: fix mips thunk build with GCC >= 14
+
+hi16() and lo16() are old-style definitions whose parameter type
+defaults to int, which GCC >= 14 rejects:
+
+  dyncall_thunk_mips.c:28:23: error: type of 'x' defaults to 'int' [-Wimplicit-int]
+
+They are called with pointers, so turn them into macros that cast their
+argument to an integer explicitly.
+
+Upstream: https://github.com/MoarVM/dyncall/pull/11
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ 3rdparty/dyncall/dyncallback/dyncall_thunk_mips.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/3rdparty/dyncall/dyncallback/dyncall_thunk_mips.c b/3rdparty/dyncall/dyncallback/dyncall_thunk_mips.c
+index 2f0789d..9e10d15 100644
+--- a/3rdparty/dyncall/dyncallback/dyncall_thunk_mips.c
++++ b/3rdparty/dyncall/dyncallback/dyncall_thunk_mips.c
+@@ -25,8 +25,8 @@
+ 
+ #include "dyncall_thunk.h"
+ 
+-static unsigned short hi16(x) { return ( (unsigned short) (((unsigned int)x)>>16UL) ); }
+-static unsigned short lo16(x) { return ( (unsigned short)  ((unsigned int)x)        ); }
++#define hi16(x) ( (unsigned short) (((unsigned long)(x))>>16UL) )
++#define lo16(x) ( (unsigned short)  ((unsigned long)(x))        )
+ 
+ void dcbInitThunk(DCThunk* p, void (*entry)())
+ {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
