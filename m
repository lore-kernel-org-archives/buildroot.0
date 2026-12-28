Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F48606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y5LkO5yH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XyPk1EfD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 88F3A80AAF;
	Mon, 28 Dec 2026 16:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F49rjxGm6tvg; Mon, 28 Dec 2026 16:10:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A347B80AA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474245;
	b=skQypxNYWu4bRcKgBvTz8UuFLrHvKewnYBTwThBJvjlU2LCCfCXng8UuG36473ui32Bp
	 ouCjQCOnSEe/EBFhILuJOGIqDPuR82lhQybF+c82nK71Jb5Q38tFcdcMwjvDZkG+JSXfQ
	 eaf91R/wwWJavm+Ilj6znE+BsGZC06RlX39Ydh6/Dl6i0Q1iqj79S1HW+08nB/RG9rl6y
	 ylQ9pnC/Aq6iVJXenOMQrTILLND0V+R3IWD8Ta5tKCBE4vAQtkVCHFIuYUPGpy1mYAWAV
	 z4eKihi87LO/EfkP/qdeKnGVMp7OvPwQ0O6jlR8gbbTS7cakoJL8KY/22BtTSr8Jfdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474245;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ba9OdEXrdd6Z4aBDHJY0TyINIyuxVHgysTYTtBlu75c=;
	b=D3yer9+xzTamK/b1AVHg6TIzS6KMBSXpQhakrSyWkpnWTEXc7WCg5obsaqV+ikdxK46E
	 TG89zwXtmczzbINI/dT5Vlk1LPuwkHkWK2W4EtqIUPZnVQlSP1MTZplfL4wI+5y3oO1xP
	 xUfUESWJBe8gOm/+q7upT3y1ZXudxTeH38QcqPcWOGt2MS6q3LFZEgG2nvuVZ2xCRg2j+
	 ERm12c9RdelLio4dh+uK43b9XeX1k/4FAJ9gO7W87hiyQ2q7RDjHeUlQdECQE8cd71D6i
	 gNsHgq4BK6Kj22P3QCqdHZ7EYEqKRlRc9DiMExQ4OLeG5jkIIigqNLY47FswXTkZcZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XyPk1EfD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474245;
	bh=Ba9OdEXrdd6Z4aBDHJY0TyINIyuxVHgysTYTtBlu75c=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Y5LkO5yHr5XflPshqCbbmZHQoStsVfsQgLYCNgJbZHX1Mx2df9eKY0e/NkKKz4SS5
	 ZlURmgFqkkncdW/4TDXUokXXS4lBMOJjzm7rsRI1GaHBzH3teABzR6GEAEE2WcOYKI
	 8/9bZzz3Oe61Yjeu1clIyKMm2gLoWLc4OsdLfC3VCe37UK/hYLPl0HBizGKnaH1EqN
	 lKFHlAiB8hQLN2aprbCVlE/HFr+XiCLsTjYEQZvORA7QsU86u3P4RD7Z0CMVfU3idy
	 feL+Ccv8sRXfBa++/+al/L3YK50B4nPSn7UVTMAdBWkip7zs3vG1Z46K4lieC/O+9J
	 QE/X4SPhQbLpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A347B80AA6;
	Mon, 28 Dec 2026 16:10:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00867A66
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5FBF80AAF
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xO8NIg2NK6mw for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D390480A78
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XyPk1EfD
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D390480A78
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:42 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDJ2xOysALOpziDJ2x6WVj; Mon, 28 Dec 2026 17:10:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474240; bh=8aoZtM6QbD3n1k4+G1MOeBwGy6/LkW8PgIJpAz0bbZ0=;
 h=From:To:Subject:Date:MIME-Version;
 b=XyPk1EfDupPR5AZQVwVzQcfoaLDjpWCa61Q9OQMO8zx3r/aK3W91d+mNxtQ52U+PN
 MkFYH/jKA7evsUzc3DvJxT2q0f/jLQ2+rcGP4yKCad5gw3t9Q95yYw2eY96MI5Mqfp
 FZJDaXYsMRcSLW5OYwilHU71/tSa4eYiMOY05pOgCPTC3ANTy7eCXOdlzhzCVudRTx
 IZrY3uwxkSbuVrqEDIgvV0t4UbbSw3dnuUksOxOZh8vBIy489IL0omnjMy0J2erPgc
 c388bhY1ImyV5Vxty7R7eR961+0Bl6NNpYPT2/ABLridoMtlHi6k8c+fG+rUarnqsT
 +KAgPMlxGOMQw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Mon, 28 Dec 2026 17:10:40 +0100
Message-ID: <20261228170951.1736501-08-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCpwtLTKSKG21fRk9cFVpuuw8+/3s9tSDItWDQK3S9uw55zSBrDMlJV+Ry1+r+8LQ1lSn1vRqno5wrZdfFGByH3oQt0VVnxNvoWP76OjadkdACowR1FX
 wrmh1C4m+6CBJ1a/95jp5ghlWzdD63CO3Go19vlZ2SShVKM8wkEVGxTPLz8IJZDR5hIG5DzmBy7geSe8/gBofpVxQ6WjesLuhQtoSfzEieOSTuUJZEc4GUih
 BEZ9mat9mhWvMUrljAWQeu7KS/M48vfOrt6ntOR7xqTfFC+zWnYhuD905yFmbOpNm08EITUuth652M8FLYjldQ==
Subject: [Buildroot] [PATCH 2026.11.x] package/util-linux: ignore
 CVE-2026-13595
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CVE-2026-13595, a use-after-free in libblkid nested partition probing,
is fixed in 2.41.5 by commit 132d9c8aa ("libblkid: fix use-after-free
in nested partition probing"), a backport of master commit c0186f14fbdb.
The NVD entry only marks versions before 2.42.2 as affected, so
pkg-stats still reports it for util-linux and util-linux-libs 2.41.6.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/util-linux/util-linux-libs/util-linux-libs.mk | 3 +++
 package/util-linux/util-linux.mk                      | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/package/util-linux/util-linux-libs/util-linux-libs.mk b/package/util-linux/util-linux-libs/util-linux-libs.mk
index d434a8f461..409107f66a 100644
--- a/package/util-linux/util-linux-libs/util-linux-libs.mk
+++ b/package/util-linux/util-linux-libs/util-linux-libs.mk
@@ -13,6 +13,9 @@ UTIL_LINUX_LIBS_DL_SUBDIR = $(UTIL_LINUX_DL_SUBDIR)
 UTIL_LINUX_LIBS_CPE_ID_VENDOR = $(UTIL_LINUX_CPE_ID_VENDOR)
 UTIL_LINUX_LIBS_CPE_ID_PRODUCT = $(UTIL_LINUX_CPE_ID_PRODUCT)
 
+# Fixed in 2.41.5, NVD database entry not up-to-date
+UTIL_LINUX_LIBS_IGNORE_CVES += CVE-2026-13595
+
 # README.licensing claims that some files are GPL-2.0 only, but this is not
 # true. Some files are GPL-3.0+ but only in tests and optionally in hwclock
 # (but we disable that option). rfkill uses an ISC-style license.
diff --git a/package/util-linux/util-linux.mk b/package/util-linux/util-linux.mk
index 2992daa97d..4a1dfdca34 100644
--- a/package/util-linux/util-linux.mk
+++ b/package/util-linux/util-linux.mk
@@ -37,6 +37,9 @@ UTIL_LINUX_LICENSE_FILES = README.licensing \
 
 UTIL_LINUX_CPE_ID_VENDOR = kernel
 
+# Fixed in 2.41.5, NVD database entry not up-to-date
+UTIL_LINUX_IGNORE_CVES += CVE-2026-13595
+
 # 0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
 UTIL_LINUX_AUTORECONF = YES
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
