Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A840B606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 20:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rR+MVQTD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZtGSB57S
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F14040368;
	Mon,  7 Dec 2026 20:03:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vu6j1oNhtSRF; Mon,  7 Dec 2026 20:03:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C0C340379
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673810;
	b=BiPFiwvGtWeQm1Cjb7UNgg8fiWYX2jclV8JjXEZn+i7xW3n2hJTqhvzGocKnKRs78eRC
	 IDKSVUJGCPuUwf++DLRTG8Ao36ls9pCQrxB8c/HzRYIlZWe20ed9Mj6wyUgB0Y/9ZHZqh
	 +55eDuFP7mZPYOz2ohtGcZ6m+ojLk5BIIOILl3AyIfygubKw4FQs0SMJwbM4DUD7Combj
	 5Up/5I5N2mEmJgGi2JYQNubGc7MXbZ1hZTqky19tTzXmXiCqOB2/YOgtYZForGqpi4emW
	 eHszd8wmmCS6CjbT+fXELjJzsGpyKv2iPkgqxOksRxzwq2L1CkWh/1o20dD47dVcqjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TMXDEJoKyU/SdgtF0I9EnttXYSrKR+PHn5KXRM0uaqw=;
	b=K2kUaQxn85AvNmPQn3gvSWVe0LgRYnYnb48bGwEbIG9FhoPYMOmET8N5WkA/HN89XFlm
	 XibH8DgUCrT3NbeAoLJ3oSryB7A8HwzKiQwtWpRoJTMFG+pkIqgDZMx2e0gyoabBWwrWp
	 2J8U06NueqVgZrFjEaX6YwRmr5tbflHbG6PlpEfJR+QnshG4Di7yqlhA4j+6bT5YGgJif
	 NVrToXTn4x5uuHbcBMhZoQ3KWSWtaFiKaSW5QnEyEoXy0H20rewSiqyiazix1lrv+lv53
	 tVUM2qeXi9d/iyeLmj6jKkaFLlb8k1dAJB2BhNn676MGP+HrKAiF85IHavNzwpitZ1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZtGSB57S;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796673810;
	bh=TMXDEJoKyU/SdgtF0I9EnttXYSrKR+PHn5KXRM0uaqw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rR+MVQTDwIhIhJwhyDoMdkd7g9joQNDlNkSS2YAvzp0qz3lvORu60lqhU37//5bI5
	 Q0XGJnapPNiWHj2UA5w/nr7lY0Iv30bsJZZ+dPWuE/2qHd6M72DzPgTCKrpcrWSarm
	 Aq9vwXSIPzyaRJ0lBtHpzLYoAouDvFPDAszqfheHjAsuYER3SaKVumSFmaWvelBP20
	 rMTPQ3WudTGuWBHqb7P53DZcR0SG/v9DvLQ5BlGfoH5fg1rdl4Z9gF2JecJgxmVAW6
	 jvwngLJS7p2TlvehoaDWtPOpLvQQC90s0YmOvQAx+Z5DLZzweZe/XPcO95gh1L3aEo
	 9odQXYaAZ+1qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C0C340379;
	Mon,  7 Dec 2026 20:03:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA3D5372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:03:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CB7A540379
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IYMZy6rLx17T for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 20:03:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA8E140368
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ZtGSB57S
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EA8E140368
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:03:25 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aevjxYPczLOpzaevjx4M0R; Mon, 07 Dec 2026 21:03:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796673803; bh=9sL+t84/zTB7aoo3skeJObF2CQRgbcCuRwf3Yd9Cm/o=;
 h=From:To:Subject:Date:MIME-Version;
 b=ZtGSB57SYY+6xWlKwF+sqVddWU5aq8jxtfHnV3dWUMAkkjPb+40O8v5pdE6mconPC
 5hRnDqt5F4e+LiuOGL0BW/VFoEa4HFOhI+RDgO5nP7oh0Y+wOib29Har6enPI0OPOQ
 0uiA20Uh900QrWmhvd+p8Sg3KMC5mm96OUcPAXDWOwke8C5rCuntUqYZ4jxD6EBgem
 y9YhbfNpuKI9HmQzcW1kXFRNziZ9Q1cvilq7tiXHPdfdU+EajP6ur3uVCxBLs6Va84
 EFlOCtoj3goV72kWBBFh4cLZi/1oKCDRxksYfE0cqqDxXznTWTJe3gF7JxTHaRIAnr
 sXgKT39e9x37Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 21:03:23 +0100
Message-ID: <20261207200323.2137981-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-4-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-4-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFdhYfUim48bO+Mps8URw9RMmYFnLhSegMDYFftV0iPlQ3DDn1imwNJkbueU33Ko2jBrrH+mdTA0iTCx6malWCJK/VnUuWzlDsxeTk7GiL4REvZuW696
 YZZlGy09RJhPBwiycpxqe4fEO2iPAwlPbOOfyalH15CCBZVBd+3D5yciAjbmGPbiWf5RlyneqL0sJlkc+G4PifaAYav7XtFU43L9mHl5tvyUok3gvV75l3JE
Subject: [Buildroot] [PATCH v2] package/firmware-utils: fix build with
 uClibc-ng on aarch64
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkzyxelzldfw passes the address of st_mtime to localtime(), but with
uClibc-ng on aarch64 st_mtime is an int and not a time_t, so the build
fails with GCC >= 14:

src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]

Add a patch, already submitted upstream, copying the value to a time_t
variable to fix the build failure.

Fixes:
https://autobuild.buildroot.org/results/3e0/3e05a0b9acac193479bf3428c27498e8effa613d/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- fix Upstream: link, the patch was submitted to openwrt-devel, which
  is not archived on lore.kernel.org (suggested by Marcus Hoffmann)
- reword commit log to state the patch is already submitted upstream

 ...w-do-not-assume-st_mtime-is-a-time_t.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch

diff --git a/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch b/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
new file mode 100644
index 0000000000..d36f66af1e
--- /dev/null
+++ b/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
@@ -0,0 +1,37 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 4 Dec 2026 16:00:00 +0100
+Subject: [PATCH] mkzyxelzldfw: do not assume st_mtime is a time_t
+
+On some C libraries the type of the st_mtime member of struct stat is
+not time_t, e.g. it is an int with uClibc-ng on aarch64, so passing its
+address to localtime() fails to build with GCC >= 14:
+
+src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]
+
+Copy the value to a time_t variable first.
+
+Upstream: https://lists.openwrt.org/pipermail/openwrt-devel/2026-December/045315.html
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+--- a/src/mkzyxelzldfw.c
++++ b/src/mkzyxelzldfw.c
+@@ -575,6 +575,7 @@
+ 	struct firmware_file *file;
+ 	struct firmware_file *core_file = NULL;
+ 	struct stat attr;
++	time_t mtime;
+ 	static const char *optstr = "e:v:b:c:m:d:i:o:r:t:x:h";
+ 	const char *capwap_version = "undefined";
+ 	const char *separator = " | ";
+@@ -644,9 +645,10 @@
+ 			if (stat(optarg, &attr))
+ 				error("Stat failed on %s\n", optarg);
+ 
++			mtime = attr.st_mtime;
+ 			strftime(fw.files[fw.files_count].header.date,
+ 				 DATE_SIZE - 1, "%Y-%m-%d %H:%M:%S",
+-				 localtime(&attr.st_mtime));
++				 localtime(&mtime));
+ 
+ 			strncpy(fw.files[fw.files_count].filepath, optarg,
+ 				PATH_MAX - 1);
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
