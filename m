Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E9E606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IjcvH1ri;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JTFNnUC8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A304C40C6B;
	Sat, 19 Dec 2026 12:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DrXZV6shap8Y; Sat, 19 Dec 2026 12:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1CAE40D25
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797684091;
	b=Ik1NEY8cvOWiOyXh2OD1fAa7ZQedXvsSNqbKuTUQpdcnl9TD9fygO+3khkz3ZbPWYsYu
	 JkW37eGnWWhtkofgeJ3BUGWt57kIRWesCFdPx8xvaDCtZDvohM2wRAn6tRFmTX4MfKoVX
	 ILtfGDxidFbeRusU7bFW05uUuSSGO1D/f0oMOeCbJxnYpNrTKY3DIPOr1NIbkb9c4eQ/N
	 uSUagPdnHCz6bs1kobjOfZOz7WjZjspBprO6OsHebzazRA27JfImJxzF3V6tqCZ2JkGfn
	 G16wKkyVCbh7zV/lgsZs4KfQ645z/HVmERWCGKxjFUI0Z89RxihD0wC2Ou+7yviXHpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797684091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SunlaVxXhHHgwe5dh1SfWZotwQjxCtu6ubF08byhuS0=;
	b=H+IYFCzvnGolY6MiVB67x+iGX/8Ialo9xDq4+Qy/H147vcsLqIiKBJuxOpkGIS1g/xRz
	 znVkJFMTxV6BSRsyDDoONOw2pml5zB0oyCSQVLf8cmGIBQCZ34jEZGiH+kpVnRQ9KhVb8
	 1COHaLtjcA7rYdm+D5cLbJEse8G0fDqMsgwFnX4MytGQC3+UGfzx6gnv5f9anjN53rS/a
	 r7piuAmbfBcJlgBa0oa5eTXg35cO/UBD9X2a+pBmQMl/1BNZilNrNR607mAUmWfpKjzMy
	 K2csFqv0VgCGD/cbjiAzr3AIZr3mXUG5jUS39ypfMr+5u+Cv4NLE2utz27MAbeq3+oA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797684091;
	bh=SunlaVxXhHHgwe5dh1SfWZotwQjxCtu6ubF08byhuS0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IjcvH1riRwxCT2APkGay634ug4R5RSfjcVmeVFKbj+w9sUsITkgFMzQIfVB+bqB9R
	 TUAKnlpIS1KmYwXvRGb1nrLL9PKydms1UCK0HwQAFmN5u9zjIwWRR2VcoXtj6C/xuU
	 Rlsfe80GKiCrVHJcvbgy6KvQbqWwFcbENdpaVgdoa4T2u6z1jKq2pp1NlYwrvaVzCf
	 6hlRYLs/aNe0ToHmtP+e9pWEAOAktLsMsdOcQ/RSytB6I5b05sTlCm/wZATBvJs4JZ
	 fafFwf+VnnJ0zNJ6uyK8RqXIxv+tfJoyi2I3nF2hZ5twS9OPF7WTrE54gWyYYp6GZz
	 VkCq9sWaM/jsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1CAE40D25;
	Sat, 19 Dec 2026 12:41:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BDD6B364
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A148560669
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a2dC_Y_2FYKw for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:41:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32AAA60657
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=JTFNnUC8
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32AAA60657
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:24 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id etkYxtryXW4WdetkZxNSp9; Sat, 19 Dec 2026 13:41:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797684083; bh=NHgIAN7Eaz+GC88j/o4VXhpgGDLJfyprpyVA+Y0/vE0=;
 h=From:To:Subject:Date:MIME-Version;
 b=JTFNnUC8LwBZiKjWV8j0Nxrfyfj6ccHXrWy1/KzwIH+Hp033lgE7IILYu/bNKHVXt
 +hy2ojSxR4sYJDY3UuS7Lgd9Dp2xWF3VoabGdYlTxgCqMgSL3X2j3AWTXpJeDrt1nu
 8NCqqJ/QL9rslSB6XbYZeYMgelXRvrAzvNPqRvlUneJav9SxIFUktBdoJuM4o3w3if
 aEfcN7MpJkQ5kO1V07Y+RsjKw6CxNWS5bo5MM94NeFsMQDioDEvfgSmJP1YYgNuM0W
 nyu4zzwuh/Wser8LMnXnxYeA2avXGD45ZVKVIYWXbORldGJbVECkvF4zygR2p7nZpq
 nRy9BJyqrhuSw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 13:41:17 +0100
Message-ID: <d3d15e158d6a5b8d442feb90b21710b06f1415af.1797684039.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
References: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBR1scd6t7pOJRj50MejnjVZOnj6FRw4dR0+X98BF7GLvyatz+FImK4H/FmPl5BbLRLBQjw0GC14HdtPupUtJNs+gsq+tlv6unPG5UeB2XC3wY6DGWGr
 rNfg85F2ams/mtRNPG2oPv91JvYc8HZ6zKH982lUl+41MXU7jy1e5S5ZwNfi8SSR0zGkYMmg+EzmHgECcAd1uPnkiz1ShZRSr5b8f6yJ7rgOxU1YU6A43Ge/
 /VWCsg56qEDPt4S589pY7V50pC3n8S6spGCe7XWcZnhDOc0G0kqfM9ufq1FXMSsj
Subject: [Buildroot] [PATCH v2 1/4] package/sema-linux: fix build with Linux
 >= 7.2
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux commit 079a028d6327 ("string: Remove strncpy() from the kernel")
removed strncpy(), so the build fails:

driver/adl-bmc-nvmem-sec.c:266:41: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]

Add a patch to use memcpy() instead.

The patched file has CRLF line endings, so the patch would need them too,
but they are easily lost when it's sent by e-mail, and then it doesn't
apply. So convert the file to LF line endings before patching.

Fixes:
https://autobuild.buildroot.org/results/ed6/ed6a0368a7b4b9f43f1cff19df84b37e559161e2/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- convert the patched file to LF line endings with a post-extract hook
- refresh the package patch with LF line endings

 ...vmem-sec-replace-strncpy-with-memcpy.patch | 34 +++++++++++++++++++
 package/sema-linux/sema-linux.mk              |  7 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch

diff --git a/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch b/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
new file mode 100644
index 0000000000..36a36b5ae8
--- /dev/null
+++ b/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:57:51 +0100
+Subject: [PATCH] driver: adl-bmc-nvmem-sec: replace strncpy() with memcpy()
+
+strncpy() is no longer available in recent kernels, so the build fails:
+
+  driver/adl-bmc-nvmem-sec.c:266:41: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
+
+The data to write is binary and the destination is already zeroed, so
+memcpy() is the right function to use here.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ driver/adl-bmc-nvmem-sec.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/driver/adl-bmc-nvmem-sec.c b/driver/adl-bmc-nvmem-sec.c
+index 091fb5e..dd26285 100755
+--- a/driver/adl-bmc-nvmem-sec.c
++++ b/driver/adl-bmc-nvmem-sec.c
+@@ -263,7 +263,7 @@ static int adl_bmc_nvmem_write(void *context, unsigned int offset, void *val, si
+ 				if(size < 16)
+ 				{
+ 					u8 data[20] = {0};
+-					strncpy(data, val, size);
++					memcpy(data, val, size);
+ 					ret = WriteODMMem(region, offset + i, data, 16);
+ 				}
+ 				else
+-- 
+2.47.3
+
diff --git a/package/sema-linux/sema-linux.mk b/package/sema-linux/sema-linux.mk
index 1fd2e37167..f9082c491c 100644
--- a/package/sema-linux/sema-linux.mk
+++ b/package/sema-linux/sema-linux.mk
@@ -10,6 +10,13 @@ SEMA_LINUX_LICENSE = BSD-3-Clause or GPL-2.0
 SEMA_LINUX_LICENSE_FILES = LICENSE.BSD3 LICENSE.GPLv2 LICENSE.dual
 SEMA_LINUX_DEPENDENCIES = util-linux
 
+# This file has CRLF line endings. Convert it before patching, so that
+# the patches don't need them too.
+define SEMA_LINUX_FIX_LINE_ENDINGS
+	$(SED) 's/\r$$//' $(@D)/driver/adl-bmc-nvmem-sec.c
+endef
+SEMA_LINUX_POST_EXTRACT_HOOKS += SEMA_LINUX_FIX_LINE_ENDINGS
+
 define SEMA_LINUX_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D) app_build
 endef
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
