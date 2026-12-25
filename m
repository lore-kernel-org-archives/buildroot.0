Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A93606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OAkOdhUI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A+7NYEf9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C7A640980;
	Fri, 25 Dec 2026 10:21:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ufuii-RGZgQA; Fri, 25 Dec 2026 10:21:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7CD2C40AC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194087;
	b=liPWrDFdboCDiIB7Mv4yWVc/7A0lkhkHkYJhhvJL73+IQlst/L+wMGc/njrW4iW7gMEY
	 xODdW5jPyIvQu7XpF7L6rXyKd4kizKwcASQDV0nRw3z8krIomODlmAkHVeXq5wHAT77Rr
	 YPsdb4zlxJwIME9cj3NOaZmhbNUuFzPlTt7G4i3iGxmJ50eG5VZdDVNjFFwIySIeW8N6s
	 +pDZqwmg8avkXIVX58fZu8i8EQDdJYsrvgcezdHmY/RUUzcXzDRlrlcWelm09OdjpeHo0
	 lVvO7t1bt2pstiMBm6ZRq3ZeqL/aRKg6uHjbKodQek1We3pv/o2IomYc6stX82aml1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=49/Ij2gjlrE6Xo3z7xaP6oYRXGaGilB285ZAofUlYAE=;
	b=jRSBH9wm9OiCiE6AHLEgkFq5AXvGhHA2GGCp8Ou9TWF03ELDxPmAmZWgxTJ82f0tPPUY
	 YXkEVEoR/9V0DQzbPWx85uS8A77/2ueyQhQRVzTimJk0AUx2yWCtMgkBSVZSiKZywvATA
	 76YAkchC4tL1uE3Jm5N3ngmpJLcRc06MtClqeFbYbrUJNHKjPaaT+1fvJ/7bl1bwRFuWF
	 evc5ofarZAASpHhFbwoWEEF3dhnCqqeN2rXp5jbZotkWMmYt3F/Lospa+c0TnniIJ9Jnt
	 fqGV1efHor8n33bmsosiTx5iUshjbeUV8BazVbvMVw5wH2euhYa9ALSCFIEBAD/LpXA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A+7NYEf9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194087;
	bh=49/Ij2gjlrE6Xo3z7xaP6oYRXGaGilB285ZAofUlYAE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OAkOdhUIWqTMFXriWZVfTNLNsmwaddIY+Wm5oiG8gbw+OmJZshot0Ug0l0dDQMG0n
	 kIuAzpJabm3X2E1FPOWU8mrnoM0Si4+/v7y9sJoxXQwQv3L5QG3PRVaazUB6YyCIIp
	 yia8yyuqlxlMTAoI+Q+nyIQ2xH/AutNT/XmEupJAQRMDCXsSswT7jTkyO6vSbCfnYq
	 FM/01+6e4Qb3ybxpHECEC0Rahv6YLPY55gBlHQcCQePh7r6Ly64kUGQJ3dgE2YAESR
	 adcD3aKQEQ63TIIGza/UXZVTIRpuPf1mAbhhoxUCoSaEuZpG99AlFH0omuVHVo5sGu
	 nIWpNlzfSdpJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CD2C40AC5;
	Fri, 25 Dec 2026 10:21:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 26A1B2A8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 143234074A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0rPNBQMiq0_j for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E48B340AAB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=A+7NYEf9
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E48B340AAB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QLxvmrdct6mh2QLxEia5; Fri, 25 Dec 2026 11:21:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194081; bh=+ZpPt3FCk6JnXsaccm/VneHrNTq6n6TV2g+oFDngQ84=;
 h=From:To:Subject:Date:MIME-Version;
 b=A+7NYEf9yHMGWH2PrGJac2+cjhIs+7EoLbw1Jgew4yothOxqh9RCbR58exDJC3xDz
 xnnB5GVYCOLXUCQ079RAiEBgThaaRdgl3N04EO5U2gFo9XKkNYfMa1GV47fbiu5c7b
 eJHJgGFDrZ6i99Cl/jhd/UFkSqhWENtjayixipbBW99Igfst40hTt6uXqftPEiRdd7
 qJqaldO0cWxZME7vxdKcwrO8gWPl8s+tkyVIW/Rkd+7wzumyuO3w27ZbDiMiSNXjaz
 7ixDiHZjo0dVECBT/Cl94/ssSaLSSLgznC5dYDoWNS94Pg9fA+684ogkbWmixRG09Q
 A+8zyYlRy4BfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Stefan Hager <stefan.hager@ginzinger.com>
Date: Fri, 25 Dec 2026 11:20:42 +0100
Message-ID: <20261225102048.829656-8-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8mUXH404L8BEcZap35nC7IxRuSoEt5lcDZMY5SzWTBIqoSus8JulQ7HGeHa/cXqQBs6mGpvp+n5P351BIDWNeBQ82qTgq55HOnW+QYnegoXFY6tkWg
 0sDZQ2tAJbfsncvg/MhWRKn6bIGWf+6D2U5JyK9hwRXB5THq17bxsqLXJnptrXj91oqIkU29YdoTDgKvcBsCK3oCDCuxVIZe9eoptaRdSfwqR181UuKRRxZE
 yw96Q6BHuuPdN4Vn4WbsMBiJLKf2ZH/VyIubtczq60c=
Subject: [Buildroot] [PATCH 08/10] package/pthreadpool: fix build on 32-bit
 RISC-V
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

RV32 Linux has no __NR_futex. Use futex_time64 when the old system call
number is unavailable. Neither operation passes a timeout, so no
timespec conversion is needed.

Fixes:
https://autobuild.buildroot.org/results/e9b63591fb9a33840e4dc3abe46656e1ebb14de6

Fixes: f2486a6cf962 ("package/pthreadpool: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...tex_time64-when-futex-is-unavailable.patch | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 package/pthreadpool/0001-pthreads-use-futex_time64-when-futex-is-unavailable.patch

diff --git a/package/pthreadpool/0001-pthreads-use-futex_time64-when-futex-is-unavailable.patch b/package/pthreadpool/0001-pthreads-use-futex_time64-when-futex-is-unavailable.patch
new file mode 100644
index 0000000000..ec97395a79
--- /dev/null
+++ b/package/pthreadpool/0001-pthreads-use-futex_time64-when-futex-is-unavailable.patch
@@ -0,0 +1,29 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] pthreads: use futex_time64 when futex is unavailable
+
+Linux on RV32 provides only the time64 variant of futex. The wait
+operation passes a null timeout and wake takes no timeout, so neither
+call depends on the layout of struct timespec. Keep using the original
+system call wherever it is available.
+
+Fixes: fc793bc6d7ea ("Refactor pthreadpool implementation")
+
+Upstream: https://github.com/Maratyszcza/pthreadpool/pull/58
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/src/pthreads.c b/src/pthreads.c
+--- a/src/pthreads.c
++++ b/src/pthreads.c
+@@ -21,7 +21,11 @@
+ 
+ 		/* Old Android NDKs do not define SYS_futex and FUTEX_PRIVATE_FLAG */
+ 		#ifndef SYS_futex
+-			#define SYS_futex __NR_futex
++			#if defined(__NR_futex)
++				#define SYS_futex __NR_futex
++			#else
++				#define SYS_futex __NR_futex_time64
++			#endif
+ 		#endif
+ 		#ifndef FUTEX_PRIVATE_FLAG
+ 			#define FUTEX_PRIVATE_FLAG 128
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
