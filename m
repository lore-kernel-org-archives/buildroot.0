Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC5E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IAKydTWF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VFQeQDRn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB57B6063E;
	Wed, 23 Dec 2026 11:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id krjGP1f8g-mw; Wed, 23 Dec 2026 11:17:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 102DA60AE7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024644;
	b=PNWixJVh3+Qn2xIGQdu9tIRlsDDwHPAqmmBWoi0UEmpCNZKDcymEC6FSSivEaTM8eXPo
	 WxeldZHLyfHnKdS4rcHgqiXSyzsu+peA5+AcD3f5qPRttrod4YiLB4eE0QFTcqwxYv37c
	 iOcuSGbUBPY+Xz9AQsH0s2uG76LWJejfOp2AgsrCpoPh5l+2tOKgimqeQtNpFn+K4e3yg
	 6EhNwjdIqlqfIas6EzqE+lib7qaLAATZzpzT0utXNwvLduQnVBmtvUT+WjvSNv29N5EOW
	 Cpi+9VKojmlGKGP01I/1up4Nf+sDJYQuuck8o+hAJm2HJ7QPCSD/RgOvX7Of5kQzzuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JBkxuqFE8uX6+IXdDwKD7UqzNP6bzyml/NnNgJP0dDk=;
	b=MVBQk9CVfAooR2CLYexy8PvFN4SorHvM/Px6/2tv2vE6/LhjrppBpfqqeL6Uoq/aSQ3h
	 NhOgjXcBKLol9VHSs1agj4gAAZyY1Ipcqa/nKtiRvbKdF9aNeib1bur3/pWGCKNSm/oYF
	 qvoBJS0j/etueHdlw3Ov0eXFGx3bMz4oOT9kUCeJEKwP8xvAIHSNc/aycOHiy1yMrog+n
	 E2P3Fbg6Royi/7oh8W27NOlDvlfQ7jC4Tmgf3UTTbZvUqMl3OC0epepZRmLvIS2nI/sub
	 KuuSCGWXFUXDS3i1R4UozmnxlOOb5Fc9XdQztTfolLVNWxi53DizzxSxdv6e6Cs9e7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VFQeQDRn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024644;
	bh=JBkxuqFE8uX6+IXdDwKD7UqzNP6bzyml/NnNgJP0dDk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IAKydTWFe93/qBtTKJ84ZdbLf1LyGBcpJky3+W2aB8YM42RFSVmssUzCil8sbXJRs
	 JjA4EI9XQbyG2P5qI73nxyHstkjLHQ24uyxZXnFdFxaAPQR4x6QoLsOP8mDaJdJw8Q
	 xQ/n971Lu47hTLH7bCMthfRdc47dEjNfGXjyED97nS51MTTHQhHMl7oH4bLZOP0qVu
	 aOTHCnhnuGsrP/Qudtv0JQBt+CUCmTrrXDwSHSjKXw8PeNquo9rt4+zEc3obd1Jqsl
	 eG8SMSICUR41N3b1ZpCSMkN7ggTMGcFlnbmaO3zQLGJmgyUHMJu6mWfzu5/TL7EOuG
	 gRRgiDuw+hOyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 102DA60AE7;
	Wed, 23 Dec 2026 11:17:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8999675
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86B6860AE7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JvqU1AdWfPzF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 182956063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=VFQeQDRn
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 182956063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLJx6LLE6VShgKLMxiPpP; Wed, 23 Dec 2026 12:17:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024636; bh=buqlGVGOeC6RQGfe2Aa1bNrNvcu1vI06CuMzSLd8t3w=;
 h=From:To:Subject:Date:MIME-Version;
 b=VFQeQDRnxzYI9I0aIUElmAiy0AT2uejZOjQXPaNC1P6OYyZ3zqc7j3Tf0q3i2stcz
 2GE2WpHwp184lIm8NOZp5VeUe+INYePRI2+k9ulJmk5lJrm+k4dcmAmdFp+gbOEKpc
 NuvRmyHVliojOfVAyIxPDiaD7NurT7rqUgfnuMg9clKFN0s6YR+T7VOZZ4wT3/PBwX
 SsGOOb1YYsx1JjXmadKVz46BI2KmpSnXVisB07095Pfm8gpwU5LDl84TkM3nbZPptU
 epy/mW0ZJYR+ATV11Vt2nWoCzD8s+vnlpg/EDn4kEJCcXrvaoFUpvVRFMrW1R9fBJD
 MPgmOOPMfziKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:17:04 +0100
Message-ID: <5f25ef6ecec612a4befc3a091b49474d7a3b2209.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfImk6q6QBLADRjX6hq7+U3WSx7i4eD63X+nMl1h+G6SWMzsE40SyLzPeCyq646S87MrvnHGyyzKBEzKddxEw8q1BjL6+TIk2gK5d4QrsZ3PL73zzaRha
 Lt49v0jSSyfW/LLGXyDv+I5Q92zmEvHwlcH77qqlJdFAY2BRgaLLjFbM6pFWe7/SjxsB6VauuqEfRtSeBSV4Yedob01i2kMF19Zb3dv68fV2o8QLmeB7qK7l
Subject: [Buildroot] [PATCH 3/9] package/olsr: fix build with GCC 14 on
 64-bit musl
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

The positional initializer for struct msghdr assigns NULL to an integer
padding member on 64-bit musl. Backport the upstream switch to
designated initializers.

Fixes:
https://autobuild.buildroot.org/results/01db8aed382ef9fbed10766b3d44f723c3745ef4

Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0008-fix-compilation-with-GCC14.patch     | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/olsr/0008-fix-compilation-with-GCC14.patch

diff --git a/package/olsr/0008-fix-compilation-with-GCC14.patch b/package/olsr/0008-fix-compilation-with-GCC14.patch
new file mode 100644
index 0000000000..efd7f8646e
--- /dev/null
+++ b/package/olsr/0008-fix-compilation-with-GCC14.patch
@@ -0,0 +1,40 @@
+From d72be9ad60f65dda28a0543b4ffff8cd9a5da2d7 Mon Sep 17 00:00:00 2001
+From: Rosen Penev <rosenp@gmail.com>
+Date: Sun, 9 Jun 2024 16:18:18 -0700
+Subject: [PATCH] fix compilation with GCC14
+
+the msghdr has padding in both glibc and musl. Initialize with names to
+avoid dealing with the padding.
+
+There's also a wrong struct type that's an error now.
+
+Signed-off-by: Rosen Penev <rosenp@gmail.com>
+Upstream: https://github.com/OLSR/olsrd/commit/d72be9ad60f65dda28a0543b4ffff8cd9a5da2d7
+[Giulio: omit filtergw, absent from 0.9.8]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/src/linux/kernel_routes_nl.c b/src/linux/kernel_routes_nl.c
+index 1a2810da2..f21d6bbe1 100644
+--- a/src/linux/kernel_routes_nl.c
++++ b/src/linux/kernel_routes_nl.c
+@@ -157,13 +157,13 @@ static void rtnetlink_read(int sock, void *data __attribute__ ((unused)), unsign
+   struct iovec iov;
+   struct sockaddr_nl nladdr;
+   struct msghdr msg = {
+-    &nladdr,
+-    sizeof(nladdr),
+-    &iov,
+-    1,
+-    NULL,
+-    0,
+-    0
++    .msg_name = &nladdr,
++    .msg_namelen = sizeof(nladdr),
++    .msg_iov = &iov,
++    .msg_iovlen = 1,
++    .msg_control = NULL,
++    .msg_controllen = 0,
++    .msg_flags = 0,
+   };
+ 
+   char buffer[4096];
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
