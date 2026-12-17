Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FA3606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DWsmk9qf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=hhvQXRIi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 846DA822F2;
	Thu, 17 Dec 2026 13:34:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nsFRI4IJ7lfb; Thu, 17 Dec 2026 13:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 76EC182272
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514492;
	b=Xn5yniBujAFxDgK/lc7OKpiZF8xrRSXZO92iKsnTegYiTdrosjbWDsqU0Zx0oo6YMc6u
	 vWaaTxITEq4Peh+hmYyWMshkqXM/XODfJf2X8OasPLlGPCtpozdAN+VZ9kSWGsRy4k9hO
	 Xq+owGufh/D9Q7iqlB6Sb1mS6NsDJ0iqcfkFwFa7P6T6Cc9HrCBuTBfMQniG7Ym0n5Vp7
	 XYzvOIztUCsFxVIozxJ0urcyX0yCabD0govWuc2FaGx2uGAM0OYt6WdLpz7bqF/KDZUst
	 NKFwFE2DjkqoNcYZuOxUbSRZnj7W9klT+qotrRUMs0BOpqGwpxCrshWJMBXJWk49f3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514492;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2avJZxT7DHSAUdml3ItyIaUmBT5ocwBlZT+4T3/TJTw=;
	b=SdkHadcHUZEQK0FvoLLIMpprFxLM+OBDNR0cZa1jJRb+XGp4gJiPjqaGqg7tHnXgutZa
	 nev1ZYUE/HLGxF0HB1P5S4tpaxI7XmjsQWrMY9mfUFJMhY8AWZCZSzu8erqTnwkQ4OWZp
	 uzVNpod6xQaszkGn78mr+lJZem4AznPB06nbqtwKVRVl37fyeP0CNfCcHGpartVM45k7q
	 nnB/IjwcZW9o5DL9ZICCvxPDvrUPO/hyKNABUhdWSXOPL5ufMkpKcCMKyWcjn10hb42HP
	 LRlKUaDiqQDDOtLrr308MBd+eSTpIb++FX6fpDV4fNAAKiVTUodGL/m9tBUp7K+XUuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797514492;
	bh=2avJZxT7DHSAUdml3ItyIaUmBT5ocwBlZT+4T3/TJTw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DWsmk9qfUlDryzYyIWrck0Mpx2oImNz/9YF5qzJpcEt5guftOYRN03tqOhljsa24a
	 JpY0tMOVh5b/dzjgch6ICUTb1Oe5zwOtjHhAsbR6JVZlbUzcSrV0CqSdyvRWfR1L+M
	 xVp6q1aguq/p2ceLjaQO+BcEQjmVHZHGNOMeCFUP6sqF8oNaJUDRKFcNXrkwHCGMRL
	 RngcctfYPRgP/6+2fWQl5dC1+ZPdaTK/xDhXywIxoSSYUeuVaaYasvbdEBL9pEexdd
	 tIjvCd1+h5lbq8kRfDvUwaSHVZVzqB9HDGtkuLz3B5xQjgolHN9lrY+cG4E32CxjtV
	 7JkVkUEYW6xHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76EC182272;
	Thu, 17 Dec 2026 13:34:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 95A0F1836
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:34:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9307340CAD
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iOBs9TolUvWt for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 13:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5943640C82
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hhvQXRIi
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5943640C82
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:34:45 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so883353a12.0
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 05:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797514483; x=1798119283; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=itXeWC8BAPGf8NPPN3JYcIyUgaUi4CHpGLtLXH/YaIo=;
 b=hhvQXRIiSBpytkDtmeUlf/uaOZByHQUg0fkOFmsUKJqWrHpWZ7dEouuxcRN/+42iCh
 dKczBOwVOcABTgAV34DxCRVUyVdaaMh2XCB2Hg/+Y9NSyxVs6jsKasKzXsq4jRrdmzg2
 XgCQjrAo5k9KLvHOFbs6Yys1YXsYMG46E0kuXdSL1oh13272V7mIKaXQATafc7jMCqXt
 /HElEoVPVACS7CR+KYF+GVHIyLzOv0YSKfzWZbvxXjKTyi/y6w5o4GxKZrs7nIwXtxCS
 9c/anzujDhN2dj6EcRT9JCwUQ7zXU28FPUdUfm3CKVIeoqFGE2T9e3KAputtrmtfrIJu
 5myQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514483; x=1798119283;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=itXeWC8BAPGf8NPPN3JYcIyUgaUi4CHpGLtLXH/YaIo=;
 b=N4mFxFi5o74w0ZGJ+oqpP2D0UbtQ7uiKzqP7nVKg07EDixPJkaU627FG8DXA0S+Iye
 lOTaOkjceO2lHY6F17ikel/+PFaJK28LeDUL6BbZloDLYgdx/Dlyph0ETzCzFsdz9OtO
 3Vcr4++kAetwSqIz4pIt+CA4b+TBUi64stniKqHIZlbIHJC15Wng17ViOtBDQyLyxBKf
 XUVoBrLgK04oKMb4Q32TMqwaQKrOjgCnSaYVnxmeTlCTAhhM3K10R/ghFZwtZPnyFWSc
 PsQWiPHf4QBmXDw2kqlnCL3DUb67rZAZ96bPX9JVaGsTt4vuLUIwLMiYkGVzCwc04hyj
 ZN8g==
X-Gm-Message-State: AB4q+uGCN4smYaeuH8ssABZtHzJQpKfFMiG0gtHQnuAEeHLjyvkucP3T
 xDiQkbtpNpkjyPIi7SrvGZxiL6J/PusxOrH9/WNWyli6DbhDAwPCDvZaM0Ovew==
X-Gm-Gg: AZFdTZdW6MbYVm8/cf6vDcigJYktGpo5N2i2cvpNWrVLWwqbHjVk8SySYXf+TEwuAcR
 25CIValmi1hEX8IVRllQtLbEpnXyvrOzqYbYRNblpud3fDNfBCSqgIA1LCd4MFyMpPqeOLWYrod
 e9hrjuSdA38uc9XxqCU1DaXo1VhZWxDlSe7zIdpj1PWxAemZkh4uE9/i4dilFVknRwH2oDYk0eU
 R2qh93fXeOmN3tsgEBUR4NS91znTWrNKl6RyRc3K+ltG4AaULzxPRCHfCZifyLS1rmwFT6Mk4KX
 L8Copof7jEYOdDOR6ZIQyshYg9PJKUkMZX6M0zTQZjbm3jwnjFefQ/Q4Pi39PfCtkd+1NuBEOVa
 O3YgWjc8jIsRQkOQa9DDlqCESPDt0ON3QtX9LWUrW3ynegtiI4eBlvyffC8uF96HclMPKbGl/5E
 rJRiKftkoCmMOg4ihOC5E2UonKxCP+9eEBZ6Q67wvIwuKM1Pt0pr5WHfKeF4y1Gn9CJp9SON0Hs
 HdnUVYXTqwFJR6imBgjIcezPutF1EFVkSd2nSvEfX4sVNTd9n4Syre7RF+JPi+6WqCuJBODjJQc
 wZPveZuESa4YB7b6oO7iKMTsJK8otbc30ujm4V9U2O4x0SPO2BR0NLwQ8p72xhsTj52nt7i9Ajr
 +HF3DQVNzxk0JmNnH4ji5GXAeMjGiBw==
X-Received: by 2002:a05:6402:2807:b0:6bc:6dae:9b6d with SMTP id
 4fb4d7f45d1cf-6cb3548332cmr1067505a12.30.1797514483265; 
 Thu, 17 Dec 2026 05:34:43 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c803625fc5sm3109804a12.3.2026.12.17.05.34.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:34:42 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Thu, 17 Dec 2026 14:34:42 +0100
Message-Id: <20261217133442.1651412-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/am335x-pru-package: bump to version
 cc477fe01cab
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the latest commit on the master branch. Besides several pasm
improvements (standard error message format, the -f option for
FreeBasic array output, macro fixes and better diagnostics, a man
page), it adds prussdrv_pru_wait_event_timeout() to the library and
includes the ppCleanup() fix for GCC 15, so drop our patch.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
This supersedes my earlier patch updating the Upstream tag of the pasm
patch, which this bump removes:
https://patchwork.buildroot.org/project/buildroot/patch/20261217132428.1593317-1-yegorslists@googlemail.com/

 ...Cleanup-call-with-too-many-arguments.patch | 41 -------------------
 .../am335x-pru-package.hash                   |  2 +-
 .../am335x-pru-package/am335x-pru-package.mk  |  2 +-
 3 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch

diff --git a/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch b/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch
deleted file mode 100644
index 1f0f853882..0000000000
--- a/package/am335x-pru-package/0002-pasm-fix-ppCleanup-call-with-too-many-arguments.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Wed, 11 Nov 2026 09:13:45 +0100
-Subject: [PATCH] pasm: fix ppCleanup() call with too many arguments
-
-ppCleanup() takes no arguments, but main() calls it as ppCleanup(Pass).
-This went unnoticed because pasm.h declares it with an empty parameter
-list. Since GCC 15 defaults to C23, where "()" means "no parameters",
-the build fails:
-
-  pasm.c:437:9: error: too many arguments to function 'ppCleanup'; expected 0, have 1
-    437 |         ppCleanup(Pass);
-        |         ^~~~~~~~~ ~~~~
-  pasm.h:576:6: note: declared here
-    576 | void ppCleanup();
-
-Drop the extra argument.
-
-Upstream: https://github.com/beagleboard/am335x_pru_package/pull/73
-Assisted-by: Claude:claude-opus-5-5
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- pru_sw/utils/pasm_source/pasm.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pru_sw/utils/pasm_source/pasm.c b/pru_sw/utils/pasm_source/pasm.c
-index f8051ff..06fa9bc 100644
---- a/pru_sw/utils/pasm_source/pasm.c
-+++ b/pru_sw/utils/pasm_source/pasm.c
-@@ -434,7 +434,7 @@ USAGE:
-         CloseSourceFile( mainsource );
- 
-         /* Cleanup the PP and DOT modules */
--        ppCleanup(Pass);
-+        ppCleanup();
-         DotCleanup(Pass);
- 
-         if( Pass==1 )
--- 
-2.34.1
-
diff --git a/package/am335x-pru-package/am335x-pru-package.hash b/package/am335x-pru-package/am335x-pru-package.hash
index 157fa566eb..b3bd6d0314 100644
--- a/package/am335x-pru-package/am335x-pru-package.hash
+++ b/package/am335x-pru-package/am335x-pru-package.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  bd90d57d210c2ec1835d701c5d12e228801cb41afebf591e2c146a4dc49c296f  am335x-pru-package-5f374ad57cc195f28bf5e585c3d446aba6ee7096-git4.tar.gz
+sha256  157b7587655bd3170e039792ae38e149c796a3f336fc2d2710c28a39f0528be6  am335x-pru-package-cc477fe01cabc1b31481760dd0bd11966b54081b-git4.tar.gz
 sha256  f0fcdf9b2090896389eb4b784f23be96d5544c5ce5282d84f82ae9a8e8331beb  pru_sw/utils/LICENCE.txt
diff --git a/package/am335x-pru-package/am335x-pru-package.mk b/package/am335x-pru-package/am335x-pru-package.mk
index 9c65ee1387..d7c455179a 100644
--- a/package/am335x-pru-package/am335x-pru-package.mk
+++ b/package/am335x-pru-package/am335x-pru-package.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-AM335X_PRU_PACKAGE_VERSION = 5f374ad57cc195f28bf5e585c3d446aba6ee7096
+AM335X_PRU_PACKAGE_VERSION = cc477fe01cabc1b31481760dd0bd11966b54081b
 AM335X_PRU_PACKAGE_SITE = https://github.com/beagleboard/am335x_pru_package
 AM335X_PRU_PACKAGE_SITE_METHOD = git
 AM335X_PRU_PACKAGE_LICENSE = BSD-3-Clause
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
