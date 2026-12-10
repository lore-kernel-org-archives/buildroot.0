Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B042606A682
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XieyUPMk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VaQERQGZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16E9E81E54;
	Thu, 10 Dec 2026 14:09:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JeUjE-onN6vO; Thu, 10 Dec 2026 14:09:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E89881EC4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911750;
	b=Ra1CVi3TQ2ghkyePYSc9C0hHnwAluTJGnteB6s+hYdwKyLXitq0flXQuNwgXzmDP9gub
	 7uvvlIFH2szfcpi/uVDryr3yAKcK+RZ9ryPO/MtYXlsm7lraLkcTROPtGEqngXb+sK8Mu
	 i2ZVrysZv9GDS37EzyFB6lWBLBdU866aU1jj/2q2OXRO8aQlesxqn66EzDRgA94FG5+Ke
	 xmEcamB79KA7hP3NRInsqO17zIQanag44dcQDGe+HLtbJQ7lT0gn8PBP8w1M4yQYYivPQ
	 hwDS7XGFAKHbpZbk42aaTlhTH22Og44XyaYJL2f51MMth6nBP1/kBqu4RcJViYkW49g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vJ+O+sJTDpkZtZ6JoTxjozpW04By9jcnRvNJ+WWLqxA=;
	b=UOiQXY9BsH1yUq2b8rrotgk/2rPZ2AhC2fnV/TTrEK3cz6YrmWCe3iU8JsaInG/TP2Ad
	 ga6urdReE0WIhyjE1nu1SagW0G3WZtusnfTrKk57DsC7V2HITzbkpE50M25nxca2c6IMn
	 RukzBvdq40Nuff6cAg/1AjITIbKRino+qMVmZGHrwkXPGWwC4Heo59dExqY7ZeCsWKdIq
	 j+3Yu8txEbhNIvhqbj85IU/0W2Zb7Ga/V05P+xy8BLJ7P9BzbC+Rj/w/xmQLDtsY0RnHs
	 dzfpnXwxfSKRewXKcbfK+3xdnf9ctIRPq9Q1Gwj+ThvpFh85ohInF77t2l2fHN8Iw4w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911750;
	bh=vJ+O+sJTDpkZtZ6JoTxjozpW04By9jcnRvNJ+WWLqxA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XieyUPMk7bfla/2DrSfZcZGf74r5AkYtutYFIkhvz00AgtozE/UlXS+L/XMb+CIr1
	 G92QFwoGh7ka9v4zmrZ6BO6PkZH/T+ryLhLxQ2vW0xg/s8k6zZ9/2LO7H3AkJ4ubIr
	 WMhfqbWT5p+X0R9XOVsXUVgfFOIyKkYZPi5T9hXV/kYokS6Bchv4TP9Y68fY3whqlj
	 GW4Fbl246HpT96bHPJsudkU4tEvexF7KrpE1o+Ap73zZx7Mn3hXY7DsOFZcHs2I2UG
	 sT38q+/w9e/Fq+6ol1pLXbXWDwPRhLA8lxx2fqNlGNazP3sp8cLmrN/bPafEkgzoGD
	 XBff/3cTQTZEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E89881EC4;
	Thu, 10 Dec 2026 14:09:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DBD02FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3B54F40B38
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RH1TaTFGb1aD for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 222BC40B06
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VaQERQGZ
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 222BC40B06
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:06 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepWxcoo96VShbepWxX6t7; Thu, 10 Dec 2026 15:09:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911746; bh=7P1N+SJDqe/x9rSvMu8nBGclz/vvs9nwVungzKA95yQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=VaQERQGZe6wiqOtR9SkyofjDzz+70qAM43ZvtWCjTMm13f/LL0Sgyo5yK2K2Zqk3t
 LtlF147s2gUad9RwEVgrXL/rzGN45lAPQRs15m35LGg/uQmy0sCwGIIN3/MoM+rbb5
 nFENnK4rwaWb4/venTiuF8/u9/xzUA9e6NdUzcOqy6EIcr5AE0r0cQH/Ae3vfQniYg
 69S1yFXSnC7h9DJRqPpT+pKxXD/YGySoaRLiEWAlERLZCoou/yaj3E0JsbbrtF4nqY
 8Z/L7szeO+anjzXWGper1dPYpyOfLMgjpfkuoHNQAE9IK0qgqwbmp+JuhkJkCyVpvF
 PLLqohlxfxb5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: stefan.hager@ginzinger.com,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:09:06 +0100
Message-ID: <20261210140906.1422235-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIqYadfXiy+kl0GdwY1hDJjjjp8nftN7+CN/s6MWJ7omvk/zM1UnaiXMDdA4ratj40hm6ducg/RPXVyFTsrCrMowJvL8ekjBa1Htr8FsGi0MIc8B9cmx
 cyOXB2sFg3dvqWNfVPSuMGFO/RNkqyEz0VRCqVsAXmviygM0NuQeTtHr+6U2v0gzx0LtUZqbWsrgE+vUUiN2YowBiZVlU5LzxfCJIZKggBLVmLcKAh7IyBGK
 wEmq5Di/wdDGeI9mOTy40JWm7jPCxzNYtVJ96vyBvtM+nxHVp2nyMQIeEds+B/d2J4ClS6LkIiFcPcOt/TpTHA==
Subject: [Buildroot] [PATCH v2] package/cpuinfo: fix build with uClibc-ng
 and static libraries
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

uClibc-ng does not install <dlfcn.h> when it is built without shared
library support, so the build fails on ARM:

src/arm/linux/hwcap.c:4:10: fatal error: dlfcn.h: No such file or directory

This header is only needed on Android, so add a patch only including it
there, in the library and in the auxv-dump tool.

The latest upstream commit has the same issue.

Fixes: ea1cc1af55db ("package/cpuinfo: new package")
Fixes:
https://autobuild.buildroot.org/results/220/2200863a67b0883589a4ffbdffe6e9f290b894dc

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue
---
 .../0001-Only-use-dlfcn.h-on-Android.patch    | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 package/cpuinfo/0001-Only-use-dlfcn.h-on-Android.patch

diff --git a/package/cpuinfo/0001-Only-use-dlfcn.h-on-Android.patch b/package/cpuinfo/0001-Only-use-dlfcn.h-on-Android.patch
new file mode 100644
index 0000000000..e5850cbb6e
--- /dev/null
+++ b/package/cpuinfo/0001-Only-use-dlfcn.h-on-Android.patch
@@ -0,0 +1,70 @@
+From 6a3d2d3f16ddc74a6368bc6175037f7f975e7870 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 9 Dec 2026 21:31:37 +0100
+Subject: [PATCH] Only use dlfcn.h on Android
+
+<dlfcn.h> is only needed for dlopen() and dlsym() on Android, where
+getauxval() may not be available. Some C libraries do not provide it
+when they are built without shared library support, such as uClibc-ng,
+so the build fails with:
+
+src/arm/linux/hwcap.c:4:10: fatal error: dlfcn.h: No such file or directory
+tools/auxv-dump.c:4:10: fatal error: dlfcn.h: No such file or directory
+
+Only include it on Android, and make auxv-dump call getauxval()
+directly elsewhere, as hwcap.c already does.
+
+Upstream: https://github.com/pytorch/cpuinfo/pull/470
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/arm/linux/hwcap.c | 2 ++
+ tools/auxv-dump.c     | 6 ++++++
+ 2 files changed, 8 insertions(+)
+
+diff --git a/src/arm/linux/hwcap.c b/src/arm/linux/hwcap.c
+index 7f7b4df..084b1ef 100644
+--- a/src/arm/linux/hwcap.c
++++ b/src/arm/linux/hwcap.c
+@@ -1,7 +1,9 @@
+ #include <limits.h>
+ #include <string.h>
+ 
++#if defined(__ANDROID__)
+ #include <dlfcn.h>
++#endif
+ #include <elf.h>
+ #include <errno.h>
+ #include <fcntl.h>
+diff --git a/tools/auxv-dump.c b/tools/auxv-dump.c
+index a7773dc..50faaa6 100644
+--- a/tools/auxv-dump.c
++++ b/tools/auxv-dump.c
+@@ -1,15 +1,20 @@
+ #include <stdio.h>
+ #include <stdlib.h>
+ 
++#if defined(__ANDROID__)
+ #include <dlfcn.h>
++#endif
+ #include <errno.h>
+ #include <sys/auxv.h>
+ 
+ #include <cpuinfo.h>
+ 
++#if defined(__ANDROID__)
+ typedef unsigned long (*getauxval_function_t)(unsigned long);
++#endif
+ 
+ int main(int argc, char** argv) {
++#if defined(__ANDROID__)
+ 	void* libc = dlopen("libc.so", RTLD_NOW);
+ 	if (libc == NULL) {
+ 		fprintf(stderr, "Error: failed to load libc.so: %s\n", dlerror());
+@@ -21,6 +26,7 @@ int main(int argc, char** argv) {
+ 		fprintf(stderr, "Error: failed to locate getauxval in libc.so: %s", dlerror());
+ 		exit(EXIT_FAILURE);
+ 	}
++#endif
+ 
+ 	printf("AT_HWCAP = 0x%08lX\n", getauxval(AT_HWCAP));
+ #if CPUINFO_ARCH_ARM
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
