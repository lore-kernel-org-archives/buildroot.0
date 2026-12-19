Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756D6606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pT0dell3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EQyZF74V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 502704125A;
	Sat, 19 Dec 2026 10:28:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id umz1adMNL_8D; Sat, 19 Dec 2026 10:28:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F9CC40B4D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676125;
	b=Jgs6koXQvK5pIiCiGylfoGnU7QZJdFE8qcpN6GhR82RqfrXi7k8SSntz9l5pzgCiq8ik
	 ibCekXa9MgHNQKGzdnP0DVak95AQEB+Gs0cuvLsUhFylfamgyvvlka8fSqoh9Te55qY/i
	 hOzis7nSrRk0wi0+yvgvbLRyCaPhAf43r8vi2+/LaS/1FdCS1ULDS55Q1xZBsteGsPVnQ
	 oJxsGRY3f2kD4IVID3B+sBjSn2J3ZLBoIUxWfn3goO3bAMP9JfD5LtS80wQjQkVOnvrHQ
	 iZxVtQpn2p0KTJEke78GG5Vw3xhXYC5wNq8hr2x0RLy+3wX3ld1V114iwRZGQECAXiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676125;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DmYHN56WMQwXCUxjjE8Yfvsdpsfu0ykke7KM6tLHaXw=;
	b=FeIbgqtcRt1e2FMYqJ1g6KOASOMiKkV2vD7t+eCsWWQWDWRBgrC6Mg3opO3Rldps92z4
	 234hlrUYWiGRwMADdbZ20TuJuWcnxXRee3ChVHmGOUsu+SinpI5z0Ixy8A3ip3c8ntHGf
	 kmPJFrzQTd05/DR2M/TJLuz4NEi0CIL5r3sxxrnx3BL0Er0jT6hlfnoc4Mj4wPLsVwoPV
	 LvQr3zTCNxWTVl4wIrvc41anXW12w64j8ofDLj7W1czi+Z5b/kPyLZTw63o7Jr/P0kwqT
	 JUJxupJZgFhAit+eq6r8u4sUdjCLbplqAzmZnAjRH4mKXESQLj2puMrD5axsRCg9ICQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676125;
	bh=DmYHN56WMQwXCUxjjE8Yfvsdpsfu0ykke7KM6tLHaXw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pT0dell32Vtp1ua2BJZHNsrsygP2Fq+KPWxmPU3PaVVS7bj0F6PaemlnB4Y2Wj8BO
	 Dif90bEna7pOoqNzk070d7WdbTBAveyiRzhGj1ljdFUtBOXAsjeoiMCHvroLdB9O3D
	 jxGs9MCyZdKSMjDjDlZi8R/yC7q1mShMOskw3Y4XQif9CtBqZ2RVZfuQirAXmVs187
	 QoSX12WOyzkrXmZp2HsNp7q1zBvis7OTTKje2i/+mwMH9/qwqO+CxiIJWjsRhq561I
	 bS1f0UYUeAWHXBquosz/BxMKiYge0xHmeARJY5l5+yzeGsN107LrFqpXAuZnuJ8vSC
	 ynu4BPpLn0ueQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F9CC40B4D;
	Sat, 19 Dec 2026 10:28:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 472921A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D70560669
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZ7TcApRwG1c for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E77F6065D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EQyZF74V
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0E77F6065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfjxMsdc; Sat, 19 Dec 2026 11:28:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676095; bh=J6OPuXBWV8xh1R4uD9iwM6tl/bsx8uXfMploCq9VqjY=;
 h=From:To:Subject:Date:MIME-Version;
 b=EQyZF74Vo3RwoRsNjvo7JlKoTvkTZnBJlbhwFm0ttJU0U6HdnARgduOWxdj2bbj+h
 ijRjst4fdJBELFOpUx64JlI/z8r/wC8UnF84kk+sbQJHlB3ao1U7vn1xxxr2nRUAud
 Zf3qDUVoDBrREcAi+LSCgPHtuJwIYyjkGLVrxxlO+lE7R7eBkNDuRNlmvn88SxqdSd
 nahKJyF8iz/3hbzQCGwu3LP3JjNwl7JDO3LZQCeAJ8bifGElJIRGyMZzBZ/uVWV/JT
 mDR7VC6qfoJUdkYYuGCgzD/BGOSR8BfM3/P85i6HNV7F4LyvU24PItX2ad/MwJejxJ
 +NdkaVYdhPlNw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joris Lijssens <joris.lijssens@gmail.com>
Date: Sat, 19 Dec 2026 11:27:59 +0100
Message-ID: <e97ae33762a334c5f7584677900a5d1600083f60.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE3TZ3T7zJhC10RnAn/A4Pgscf6WIXu17NGuOWyxhMvCYBwVoQAz3UCRCsWQUxSpBKaSyvywHPU+z/h7+82tQTMD++nRGuH+CRRi6qAVTMmEfwf3L6nk
 /x124Q7EI8c1OoNTLy/dnkTUAYC+IKuKHaa8eSrOqA1BxI6lJiSVwm8FrTmfPk75i8asTUxUtOYZMoLYd07m2SKShmShucwtPo+YXStUk8cYeEW0Cv3LSiLF
 lYyKAWez0KMTjtW7f5ZsUPZHOY5K4U81NkYAFqT0xsY=
Subject: [Buildroot] [PATCH 09/15] package/emlog: fix build with Linux >= 7.1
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

Since Linux commit 0b2600f81cef ("treewide: change inode->i_ino from
unsigned long to u64") printing i_ino with %ld fails to build:

emlog.c:216:16: error: format '%ld' expects argument of type 'long int', but argument 4 has type 'u64' {aka 'long long unsigned int'} [-Werror=format=]

Add a patch to handle the inode numbers as u64.

Fixes:
https://autobuild.buildroot.org/results/400/400a23e7c9fc012a60355aa0b65f86f0a6cd975b/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-fix-build-with-a-64-bit-inode-i_ino.patch | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch

diff --git a/package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch b/package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch
new file mode 100644
index 0000000000..dba42f6764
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
+Upstream: not submitted yet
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
