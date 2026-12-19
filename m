Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE17606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=quy/R/Iv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gLbCI0xt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13A5E60718;
	Sat, 19 Dec 2026 15:33:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id obHAGp1Yw6Kd; Sat, 19 Dec 2026 15:33:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8EDF606FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694402;
	b=lyyFdTPyJ7xp5wvnRMkR6MEorGUzB6HFsO+P/MM89aT9g+fkFNl8pD/zlm+FN6ZpwqUE
	 YvJJdGDWt4wTJt8Y0sUOHpVhG8UQcN+yAQwb5cAkpL9zI35BoVGgIJi7Ff4Vzxj0x21zQ
	 JQgUXRaAmCn0IfQgJ/VErAXBe9ClU5c01WX36nNMD09f0XGH1tuRX7gaeCyUjWvnYjJiE
	 uOaSjW7FmWgtOBTqL3BNcDopWByAgntkjxkrMTjULcYX25kBYx3hkNuTr0mQs0Oykjdbb
	 p9QS6AEz9VYN5KFkXg2flM7Dr4y4eyCPjQFyoODjj5PYDGlj5cVKHFW0mi1TEb4FrlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1SWKMCEfKQHYyzkf9Wl+FgydIipC6J+u/OsDWCegdLs=;
	b=a/qG7gHdWVtVaNgkKufsBBPv0w5tqoPDQvJOE6M3iuCtCWdWlAXyyVFvxXC5eKhR62fz
	 YqG/JEZ2vGGT0NXfKZ+GVpgNAhIH7R9LaBzJ0UoB93F5EWQM3ASYHTwuvTeyP4gNCL21O
	 9LqXaQx/09H1dj2rCuerPc5I4EgQ8yR2qXh+8KIAoaz9weslASRNhyPLZvNxIXvIb1fP0
	 QYH/0Z0iYNS6VRABWP9yRDOIAkDrz3FK3Xg2ZoLERvcnUJ/jQAMzt9iQZi7BjC47czs4E
	 OstUMm2Bu1w/ZqGfpXhgUTo61xVG3ecqYXV7B/FnG62iS/1R6B/vJLwTdZR0VjDpW5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694402;
	bh=1SWKMCEfKQHYyzkf9Wl+FgydIipC6J+u/OsDWCegdLs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=quy/R/IvlcDdkjmyw7ZPtk2P8XeO6H4WqVNfPIakEgiu4prxxxKVwo40x0Se3Fp8/
	 j+0bmoOX+4Rc2+XYIkwgK+dEAVrNERVl73UM8WD/2unf1vINkhV7ooyPYMec6N6FDr
	 K3/n5VuhOK4gBQRV3T6MlYznQSjzWn1GKDtUNhuUD18bmjH1TR3HeqtXfVgIeFujTK
	 9ZvMOBhTTX4o0RSJDmC0QGcJetmGaCvvJqyHxqAOZ1588WVDJ99aA3FAMCSa1i/zGO
	 xDgLAlGeJ/NFfjGX9r6W1SPY8DgqQB+3AqrZT4jesY1T0epxxa/xpZhQy92cu/Px92
	 R6ji2xKyt8m3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8EDF606FD;
	Sat, 19 Dec 2026 15:33:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D81F46C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD66A40D15
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g9C_GaumipoA for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 642C840D01
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gLbCI0xt
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 642C840D01
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQcxOEga; Sat, 19 Dec 2026 16:32:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694378; bh=pmxuVi9AQoNg/9EFYk7+mE5V9Ywa5EsaJGDOd+W9KrU=;
 h=From:To:Subject:Date:MIME-Version;
 b=gLbCI0xtzsPWA0oiSWc75fmnG4QHPN5AqAlVUXcUrzVJyvuTE9fJZW7v+2PL3FDSZ
 A7pP3c7ANLGLvIntu6wvm0DT1PPQeQ5XD0ClrMH6lmIPGmehC2O5a8Im6f+koekL0R
 nK7WlEfJXm0jCRARll6dETraC1OCA1bGInh1j37T+H+fIAra/yykG7KAPNGxZ7EaLg
 NFVbK1KpKUoYwOD5nlB8uoQ2ihUkMnsxAYzWeOYTWtT3m6LMyyxIzjtHUMX40uJL9y
 DZEwqgCMe4YpSJPKJL9GKIMq17Fo4UjNL8yHKQQhr+sbzogtjcnINO+CIELf24lcmP
 Ta1+47orBZ2mQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 16:32:41 +0100
Message-ID: <855fc73bb5a169a0a7aa6723a41438a70f2cb8ce.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMblw6nX/pibSwpxvzaf5JEdcHKnHLrIMZIn5d3j4oaB3V9iYyLPpr7Mtoi/1QHCetfvz7dtZjI44ocPD6qdyX2lp3XHsuZRArtRwy6rrP4rib9LgMlr
 ZCOo4hwbuLVvzrfR4zE3QCOUPxpxBcn5vBx1EEbNIQKmOHdvii2nFWcMgJuDubt0NtpoC1CHgth5JEgCijERb7sYEJbxiy3AGkiBP6Jkz99Sbfp6mEmBvKCL
 BJHloXWzHnHA0zYgduug6g9oIKuIoLamIjGvUurMBKJdXXI9Pp4HUxT0xbLGjPW1
Subject: [Buildroot] [PATCH v3 10/15] package/sema-linux: fix build with
 Linux >= 7.2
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
Changes v2 -> v3:
- add the upstream link to the package patch

Changes v1 -> v2:
- convert the patched file to LF line endings with a post-extract hook
- refresh the package patch with LF line endings

 ...vmem-sec-replace-strncpy-with-memcpy.patch | 34 +++++++++++++++++++
 package/sema-linux/sema-linux.mk              |  7 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch

diff --git a/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch b/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
new file mode 100644
index 0000000000..fc0e1fbcce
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
+Upstream: https://github.com/ADLINK/sema-linux/pull/3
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
