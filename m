Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EFF606A32E
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BITm5Pg1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=h6yLckUx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A24EF81EC7;
	Wed,  9 Dec 2026 21:43:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s8eDJLr2-fsH; Wed,  9 Dec 2026 21:43:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A6D3B812A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852580;
	b=AvxPGTs+u+aVMNziEHxsvTOkIJjfAumPC365OhpHu07hY2IkPS/acg/G1fngQrjDsJAi
	 1ukIaEy+BLz11GVtW/AGiRZ65o28ilLSGXEkSetF2+a0tFjTPE3WLJFf1rqZf/zx31Idf
	 uGHDC9Qflu5/DX8YarjWucFAiBM43LyBq3vXj/LBX+j7Rjk6SljswDHmFQ3HR/pblBfl9
	 kzcMGz+xH0jTfMu9Nvf56AqtZQTKSI+BQfFUneAhfCQfcavEl0SyW9MBErQVT6mQ9WrE0
	 I1IKsNzlvGd6ilRdkF/QzF9Y13UUTsMp66mLKVR9JWD1faHhcQdzSEiY4+yINl+w+6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=coO8fe2kTCIugUXDwDwZmegaeHp+RdD2h3js4Wp4RBU=;
	b=HCKQJadct/TmGF6kvlLvajVGHWb171yaDT0qlX+1ZQJldJ9rVYnWCb183qXuQipH5U4J
	 2+6FId20i4k3F+EwuBHkxYg9O1NWsA2gUElmX5tH1Ja5Z+kpwPu0SFW8aWOC3FP9Jm+vX
	 MWGnLPDemc5JtpbD8VpSVUnWwqFZJ7x6DQF8S5OkBbxE7O+FyuQ8qhddYRG6xRCnYrc8w
	 xuCCF34/KsU89POHzq451EvfSOsXRys/LwE77mVJdmiwBXntYIoOuiqzfc1e60PETrjpV
	 fgtD/mfDVus+p2UH56MadmuBAiHc767YfZuzKxHTnExSteYyzeNzzWt2lJ7Z0e4EaEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852580;
	bh=coO8fe2kTCIugUXDwDwZmegaeHp+RdD2h3js4Wp4RBU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BITm5Pg1eEJLSoDCN6fnkfzFMYCaQ5EjtTD74zRS1O616sJbzaR+WPa+cqypE+kIw
	 S85epahCfiGiiAKAgAhtM/Fmzh7r01N6nCeJYAfApiADuD6x0aWroCWrrLphF1w/ua
	 2xbymilMaTRpPn5HHzceLBUpF1XlAJLhF4pLESfTAc8On6C7zKmJja5NslTxliARce
	 xlaifRE/1CDrAPdG+4s8bbLvMvkahIb8x0Q1owRnxFckv7mV9HArpYWfFGEdNtmW92
	 uo/IfVX7EcAgtxQZ5ObHNr5dajiYmWXgPhb9FSDZ2Fzx9LhO/JPERmAe5JqyglI2io
	 GSBr6ymhXBj7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6D3B812A4;
	Wed,  9 Dec 2026 21:43:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D407C372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C5D8A40AAD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OBP8NZaA9kE6 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:42:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83FBD40CB5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=h6yLckUx
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 83FBD40CB5
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:55 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPR8xLhBqtleFbPR8x17TL; Wed, 09 Dec 2026 22:42:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852574; bh=vPcL2nTc8SsYREWyMAcvFY7nvb9SeNOcy1d0Q41QFS4=;
 h=From:To:Subject:Date:MIME-Version;
 b=h6yLckUxzPfIBoxh7K4XCtG4aVzjw34XNgX61KivAqiBsB1H/OaRE7qKESX3D0NTJ
 YtIM8KAqb/Wsjloi85cDidGx2ffc+69WbLRtQJR7VvoN0OMoOEr32Cl8eMtaP1LAqg
 iMdGynGdmfh1tDKMtjHcsFwJGp/DBPAs8643cGc1/ObDxQPtk0GGDsIAJCEp5dhOI2
 Fp6flMbMl/n5cx+QkRjFL6gCBmwGAxxBtqZT57+oAFAkvXXSsHKe5NmvuKn7wrkcZU
 PmLoWFYXClGydnLtHP+BvJ4fH/D5hpUaBi82rtfiod+eRKEtUJlyF1XG3CBNuwVSoF
 dNhbQ7miRzstw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Stefan Hager <stefan.hager@ginzinger.com>
Date: Wed,  9 Dec 2026 22:42:53 +0100
Message-ID: <20261209214253.3306347-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKf6RggZyq/lcVrWJW9l9IbOecPgq0BBxz/hFki5F1qUhsw8pvQd/ng2mK0P6hR8cZdsR/yDmwNDkVltvB8/h0EVTdEoQQG9BA00L/RMkYYsTfkXTPC0
 fJYH/BzkcExLl3qccw7hrxOl4OLWHzct7jNvV+3B7zxKFYaD1ZOZGh2mGpQlIR6cnWeKDo7Jv2M7Cf0gg05eYvljbNwBzS2zoCi/KXXr1/9atXSBHzWzeO03
 yPNTpcRPYJ1o9QfnfBhhtOfUoMZ1vn2lOIPB2HXPFHcqaBISNqq3zRzQzJ3zGHwseBeE08KLjEmfzsB4qcEBrQ==
Subject: [Buildroot] [PATCH] package/cpuinfo: fix build with uClibc-ng and
 static libraries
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

Fixes:
https://autobuild.buildroot.org/results/220/2200863a67b0883589a4ffbdffe6e9f290b894dc

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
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
