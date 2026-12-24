Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD183606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I5c9JxcI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QTcW5hTB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 944F060BB1;
	Thu, 24 Dec 2026 00:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5z1dSBCR5LC1; Thu, 24 Dec 2026 00:05:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 956A060BE6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070741;
	b=fqb08z0HBnLphxgZZv79Gnc7ETbY69l1fyROXf69eAAbvsOurWlDE8r5esiSTCr1usha
	 DuPs9+9cWZPJK6Y++gr129RjsLHLs4Zq7E2oa9qaNe0NYC9aoV4vUTRuJCRZAoPL2FNiE
	 g/OkQGWX5AsRJGkIXRoa7H6NDKac1reSSSh+ZB9abrxUokjVQnqPBzj/vn+ldehmUFuLp
	 uv9QsNftr21xA7dFAhqjOh6Ymogm7bSzB124u3sTN5ajLhMU3KDtRL72a2J+SFcte6qRZ
	 1DicLEE1fHbHXYSgugBrB5EOEkKv2XHYCB4QoEAeTT1aJ3PMfiySJpP9wcn43BXeQow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070741;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=F+ufQgZacQzo6bCWILJuVE4IYW3+50tL4UI7ZKxCy5Y=;
	b=JYtjsDZx1Z3k8ZK6q8qQdMI3YuD0XgdWe18qQk2TDsbDgfbdr7qMObcqmtm63X9tXvFt
	 3G/up+xTv5lKI3urTbwXZ5XjhUEEs2IJvHECRqQ7WFp6H3PvjecRu2QWicZvv/VtEVLvL
	 44O80BG/u1E20nmE+2/Y+CLAFXnQ/D/tHfySqvdoCDHKashp1eLEmd8qevA9WRSlEXiBq
	 MzXtidMa5RIEYfSTx53ddavQBIeaIJg6YCDbxk6L1Q/xi2+DlKW88+VDqXE3x63ygEqiR
	 ElJydQt2hxAL2AomXAVGSXiMlYRi+ImMllNRa3fVjXTOfolwx9RI6sNLH/brvCRHPeg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070741;
	bh=F+ufQgZacQzo6bCWILJuVE4IYW3+50tL4UI7ZKxCy5Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I5c9JxcIkgkBTwNxWcLFgl5IIwNrmwbdUB8yYJkDga5znyb1oMVqdwaeEKCwu5QpO
	 UBz+HOWVupAfo/XmGNi6l6OP+uFAl1C5NVqJriMmP/fQ7t/WH9eUgdsZO/4+zhIk2N
	 267IP8VRWTgyXvTiM09mkqzoSb21V3m605OWtU4XvlQYucBbliqj6lOBFXyvxmlqOH
	 EPgNuVhdsEZ9/9QGeUjfhqwKNksl4KSMpNmQrh532jde+rQ0wtAQNFKgAdO+sHwzAt
	 UYE4e8YdjJe9IaSRZ2VSIroIA01cADPeArYxw5JNOjJGQakjLgplHxwtbU++Z/SfWI
	 mR9kzpk+S1KsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 956A060BE6;
	Thu, 24 Dec 2026 00:05:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75F981A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6736F81004
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lSoQzVOtYn60 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3438081005
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QTcW5hTB
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3438081005
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:35 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWKoxqBHnkTaPgWKsxQvEs; Thu, 24 Dec 2026 01:05:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070734; bh=WFumepKX8+RpJ0wkwEzmNf9rh+XCaAOxhrPNseOtUF8=;
 h=From:To:Subject:Date:MIME-Version;
 b=QTcW5hTBeC+ZtD3edxgpq6vSjcaoJTgmOZN8aDwPMNHltrC+pUKHlOJpzq0ofQig4
 9lqkX5DpJUHLvWhGNxG+iukb6rJCJtshmtoURiTvK0OA1W7EcqjtJ67fQywTmoGOma
 fsYALGYMi88PNiA8YT6ObASq2M2T+/hej2GVk849cLhh2tLwReXZrIv9uuvRioVBwT
 iI94phFsaor8o5zV5KyX/bwOntU+TkQeqmrtoxfNlEPqZxbjb/5sFxi6gDMY8VbuEb
 JC1r113xe6V87WbVhigSCFMxc6Um347fq/FMUNTuO8IzGYBq88a+TqpSF/hOE+W1FS
 TTqmFBVQ7D4xQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Thu, 24 Dec 2026 01:05:21 +0100
Message-ID: <2b7b2a78a5cc8e86baf68780d1b430ade07667f0.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDoetBzh2Ek0bM9qXu5NZ6tdbvRU9h8sdDvxeEUTFuFeEfKs+wJlkkxGfGcsLDX8uH9l9r7ervuhJM6IxKCFDPyUnAmZ0JXZ4ZWcTVwbB2qRx5Z24vw1
 inkP17u84DW+QhSGc/2TrKIdrdsvZrx0EiLXitppZv60JHyTVOh2wIsbFRA5vcrpBObf8MiLFrmIqVFKvp/mVOAyf42VUVHNrnF6qMmOQp+NcsvShKmjXNxB
 ceYJfyM958xsqjhStFJQvg==
Subject: [Buildroot] [PATCH 04/10] package/kexec: fix build on 32-bit RISC-V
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

Use uint64_t for the addresses passed to parse_iomem_single(). On RV32
unsigned long is too small to hold its results and GCC rejects the
incompatible pointers.

The upstream crash dump rework removed these calls. Apply a smaller fix
to the version in Buildroot.

Fixes:
https://autobuild.buildroot.org/results/ab2561765bdaa41ebb63ae9bf0caf09b8d4486f8

Fixes: 7762233ce28c ("package/kexec: enable on risc-v")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...scv-use-uint64_t-for-iomem-addresses.patch | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 package/kexec/0003-riscv-use-uint64_t-for-iomem-addresses.patch

diff --git a/package/kexec/0003-riscv-use-uint64_t-for-iomem-addresses.patch b/package/kexec/0003-riscv-use-uint64_t-for-iomem-addresses.patch
new file mode 100644
index 0000000000..d6774c24db
--- /dev/null
+++ b/package/kexec/0003-riscv-use-uint64_t-for-iomem-addresses.patch
@@ -0,0 +1,27 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] riscv: use uint64_t for iomem addresses
+
+parse_iomem_single() writes uint64_t values. On RV32, unsigned long
+is only 32 bits, so passing its address causes a compiler error and
+would let the function write past the end of the variable.
+
+Upstream replaced these calls when reworking crash memory ranges.
+Keep the change local to the two variables for this release.
+
+Upstream: N/A, fixed differently by https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/commit/?id=bbcce8a3d4efc0818fe5b8b8753ae8b28309f466
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/kexec/arch/riscv/crashdump-riscv.c b/kexec/arch/riscv/crashdump-riscv.c
+--- a/kexec/arch/riscv/crashdump-riscv.c
++++ b/kexec/arch/riscv/crashdump-riscv.c
+@@ -38,8 +38,8 @@
+ {
+ 	struct memory_range crashkern_range = {0};
+ 	struct memory_range *ranges = NULL;
+-	unsigned long start = 0;
+-	unsigned long end = 0;
++	uint64_t start = 0;
++	uint64_t end = 0;
+ 	unsigned long buf_size = 0;
+ 	unsigned long elfcorehdr_addr = 0;
+ 	void* buf = NULL;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
