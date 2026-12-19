Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC14A606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OGXmJC3J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Gl2fACKk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8913340D46;
	Sat, 19 Dec 2026 15:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UIj7T3Z5ysQ5; Sat, 19 Dec 2026 15:33:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 424B740D3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694399;
	b=UxuvaV1Vf1LrK7ZiyORCZG+VgxFsJdonvGyfDPbBfJ/8+b+8KkBcajKleZyY9bOz1ZLI
	 7an9bhhctLQGfCbgiJaWmY5lbxeV0g+9PZUsgzYA5gMOhgTalL2c+VlAxrlvYw+5Q8tKT
	 Wj1tu2RAAYJqdzqkgXIyLjOsyogpdjp+VIYrKDMXPWau/ZtMbbUx0A7QruIGs2yt+MOVM
	 Tu/Mxjr3vhF6xMgROinkIZqnnkZmeq2ws27sxceZioW5DivOF50hZEjCQWjwua3rVrf/h
	 U/llwpFx0PLkzUErxlrHf5hAXG0hWrxl1MYVo4kCu5P0uJyjLmnYLzxuzjQgXlkRSmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ut3H8y51N26eJkKWNkCYc/OFjiVqljkiKvROWwT+N2Q=;
	b=iuZ2381+z+CDzSOWzqAFz5ijsSZ0XEb4mx4g9+9OB9Kx81PVelsAMPZuUjP7BLMgbRFg
	 1ouIaTs4znIJbc1asGlmWeVZRKFYytUtgKvBH0HJcFTkrzNgpXmn+Ic965vJu6fdKRmZX
	 9V/Dd+U4L8iuPjx2oaXIzvU8AO/neqmFipxG6SEzVebXtNoxA0ZOMTcriDcOfhVTUhuul
	 RK63lxfhWoV+Q3KMCCmBGPEhR4LVXn1eh2tVyuckXqsPIAqplbt7SqwAQjWRiZ20RTXjq
	 jJZB2kXUQdkyU1p2pJHAxvmFArmQhmt2HzxV3xNN2ig5VP5ucAhshFZVanp5F/vImpQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Gl2fACKk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694399;
	bh=Ut3H8y51N26eJkKWNkCYc/OFjiVqljkiKvROWwT+N2Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OGXmJC3JchP2+PU8TpcMPvsz3OwHgWc46pp1ZXHVIsj4pTTQTDzmQ5KDQneuud/LY
	 FFBlsEsH38tCCwiiDLoPnqIVm39tX5aCy4YSIh4xnBgunv0yN1Zvv0DrRuNmDS33KM
	 mZgciFVqovGX7QwT6tRJuwh/3Inpkbm0TlILPC/ChQRj9+Xyj6MyyMQhc0ShyXTYNH
	 OkqAMEWZKvWZtwd0jlMcdOnMxIj8qmQ4ELGw3sJtiSsNB8qJtGsM1OV3YdJszaUPQ4
	 G035Y+bjxGtjSmqzMqxsKONiP6gu5Gj6/psocgaudBenKM6qqo14SNXZh1ALjsL8a9
	 3FtATJry7Tr9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 424B740D3D;
	Sat, 19 Dec 2026 15:33:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 166C16C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 13F1940D15
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5MAhUxAe7rs3 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A048640D05
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Gl2fACKk
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A048640D05
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQbxOEgS; Sat, 19 Dec 2026 16:32:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694377; bh=BrjixgZBKAh4iEYc4zUF6auPjQTmyYdt1+LqwvGrM6A=;
 h=From:To:Subject:Date:MIME-Version;
 b=Gl2fACKkZJ9cOCCAaqkspO+nlUiPxFNGeINPqZpywdbmtFcmDunmNSH6fy/K0NLzs
 RtO9fjSAf7nJxOfKVNetyfG/MoDejP55n+hPAwVfnzUbPWCIbvYj4NtIjsCvaElEaY
 00hwM3i4BkwJ6cgYPx50ggbW/jDL0D0v++ShMkOaoLiS6rc5q9jJ8kyPKZdgnmevgx
 Jxq1qTIpKDbJUDR1DUpyBY13tYeof7En48i/WhdVcjgKMsxEOIFHJPYguN/RcnliDP
 CoSI8siqttAnYtdRWizohYegA6eUsniLjATMHFHP8KvIAkceCU16uFiqLQb8nkUyPo
 mmOdUag+IWk2Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joris Lijssens <joris.lijssens@gmail.com>
Date: Sat, 19 Dec 2026 16:32:40 +0100
Message-ID: <ba642982048a5afbff55bd98ffb200c3d776de37.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHrE8ATjkgBd7VsLLw93HYiH9USam8bOPPbYnILjO34wAhe97dT6GGeft6aUF30rAu6o34LAeoQhSe/V77jTbj2W8vqJlPNo4ceDhksBceR2qoh9Vvk2
 BpC8Fvq1omxGZnBoEQ7vMrjBiLS3+7EcC4jv2gv0hjyV1pFZizozycsBlnDh5DsJ9gZ/Y5z3qPam2yeHyGhZBY81gGnuWpFd5OrPXcAXeSWMi35KDYlbfo2b
 qtmuEv1KPnUflIpHLKWTxlog+zzozJFbleYPPIPdoQA=
Subject: [Buildroot] [PATCH v3 09/15] package/emlog: fix build with Linux >=
 7.1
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

Since Linux commit 0b2600f81cef ("treewide: change inode->i_ino from
unsigned long to u64") printing i_ino with %ld fails to build:

emlog.c:216:16: error: format '%ld' expects argument of type 'long int', but argument 4 has type 'u64' {aka 'long long unsigned int'} [-Werror=format=]

Add a patch to handle the inode numbers as u64.

Fixes:
https://autobuild.buildroot.org/results/400/400a23e7c9fc012a60355aa0b65f86f0a6cd975b/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- add the upstream link to the package patch

 ...-fix-build-with-a-64-bit-inode-i_ino.patch | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch

diff --git a/package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch b/package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch
new file mode 100644
index 0000000000..e1854fcd25
--- /dev/null
+++ b/package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch
@@ -0,0 +1,86 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:59:26 +0100
+Subject: [PATCH] emlog: fix build with a 64-bit inode->i_ino
+
+The i_ino field of struct inode is now a u64 on all architectures, so
+printing it with %ld fails to build:
+
+  emlog.c:216:16: error: format '%ld' expects argument of type 'long int', but argument 4 has type 'u64' {aka 'long long unsigned int'} [-Werror=format=]
+
+Print the inode numbers as u64, with a cast to support older kernels,
+where i_ino is an unsigned long. Store them as u64 too, otherwise they
+would be truncated on 32-bit architectures.
+
+Upstream: https://github.com/nicupavel/emlog/pull/18
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ emlog.c | 10 +++++-----
+ emlog.h |  2 +-
+ 2 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/emlog.c b/emlog.c
+index b45c72d..a22d37d 100644
+--- a/emlog.c
++++ b/emlog.c
+@@ -148,7 +148,7 @@ static int create_einfo(const struct inode *inode, int minor,
+     emlog_info_list = einfo;
+ 
+     if (emlog_debug)
+-        pr_debug("allocating resources associated with inode %ld.\n", einfo->i_ino);
++        pr_debug("allocating resources associated with inode %llu.\n", einfo->i_ino);
+ 
+     /* pass the struct back */
+     *peinfo = einfo;
+@@ -177,7 +177,7 @@ static void free_einfo(struct emlog_info *einfo)
+     }
+ 
+     if (emlog_debug)
+-        pr_debug("freeing resources associated with inode %ld.\n", einfo->i_ino);
++        pr_debug("freeing resources associated with inode %llu.\n", einfo->i_ino);
+ 
+     vfree(einfo->data);
+ 
+@@ -213,7 +213,7 @@ static int emlog_open(struct inode *inode, struct file *file)
+     }
+ 
+     if (einfo == NULL) {
+-        pr_err("can not fetch einfo for inode %ld.\n", inode->i_ino);
++        pr_err("can not fetch einfo for inode %llu.\n", (u64)inode->i_ino);
+         return -EIO;
+     }
+ 
+@@ -234,7 +234,7 @@ static int emlog_release(struct inode *inode, struct file *file)
+ 
+     /* get the buffer info */
+     if ((einfo = get_einfo(inode)) == NULL) {
+-        pr_err("can not fetch einfo for inode %ld.\n", inode->i_ino);
++        pr_err("can not fetch einfo for inode %llu.\n", (u64)inode->i_ino);
+         retval = EIO; goto out;
+     }
+ 
+@@ -327,7 +327,7 @@ static ssize_t emlog_read(struct file *file, char __user *buffer,      /* The bu
+         pr_debug("\nLength: %zu\nOffset: %lld\n", length, *offset);
+     /* get the metadata about this emlog */
+     if ((einfo = get_einfo(file->f_path.dentry->d_inode)) == NULL) {
+-        pr_err("can not fetch einfo for inode %ld.\n", (long)(file->f_path.dentry->d_inode->i_ino));
++        pr_err("can not fetch einfo for inode %llu.\n", (u64)file->f_path.dentry->d_inode->i_ino);
+         return -EIO;
+     }
+ 
+diff --git a/emlog.h b/emlog.h
+index f67a4fd..97493f8 100644
+--- a/emlog.h
++++ b/emlog.h
+@@ -30,7 +30,7 @@
+ 
+ struct emlog_info {
+     wait_queue_head_t read_q;
+-    unsigned long i_ino;        /* Inode number of this emlog buffer */
++    u64 i_ino;                  /* Inode number of this emlog buffer */
+     dev_t i_rdev;               /* Device number of this emlog buffer */
+     char *data;                 /* The circular buffer data */
+     size_t size;                /* Size of the buffer pointed to by 'data' */
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
