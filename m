Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF8B606A33E
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ve34JvGP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gPB5H/4f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FF116063E;
	Wed, 23 Dec 2026 11:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wGkv-7qfoeW5; Wed, 23 Dec 2026 11:17:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8FF6B60AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024661;
	b=s+DlydVBwf+AbLnFdN5zjyJtkhg6uTQqZgTHcRbvXQJANLNZxtAWUbZdRwaCHr4OyQu8
	 7R49PjeI9zU+wyRHLPb3oPBUBjUyNRrt9YO5dF8y3sqTSGy7NDp3XHDhzseWxEdGDxXKR
	 l1hE3MzzLZCbPPOuHX5DaK4IWZSMFXcPytEeFeMzNSqNLCWxysNiBlBmBonnmU8eU3STS
	 qODEvEL3Ux8dGBefSWU7BkNx24WsBYSHf1aDbbYMgfzweA87imRZnmBh6DkBRGIxw50mA
	 cJFSy97NTrBZbwcHk2xgFBA+VqDidlCX2CJSQzRbJOYrmiTn3w3f5Lfh4FzxyHescDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Zbt1kU02PpVL8eO6726Kn/KTNLE3dmLt0sN8TuNAq44=;
	b=pzEXmz9A7LmwlV8jmy3H9Xde3/tuwQXSx0F71l3zyI+5PR3/BreyxjKNvA+tjzwEHFg5
	 4uEMOJuA6lTXbRZJbFkjkWtqjPaBiYs+OnoFwGnYh93RbOvhQ0NARF6J3vavN8pdOezwY
	 E9VtcwxlmOW3bo4e32Hf98muHjmJXD3RiCgaHLeOe7t7ec6Ux6RPKG11oDlOyNNIHr1Zr
	 +u0WUx+qp6j8uLPvQ+1bUSrcUBF2IPF5snFU43gVd0ZmEgblxzZCxHz2/WcuqmaQ9NQ34
	 JprOHMmOD7hqbsHr3T7dfgxOIY1YhmbZLij8NoKRcUxz1hN3zZgfK+amAFhHnMJ0Zug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024661;
	bh=Zbt1kU02PpVL8eO6726Kn/KTNLE3dmLt0sN8TuNAq44=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ve34JvGP7t/o/+BnbkBNoKghFuXlZkWiWa27ZA+nK6CjRo8lKVymN1OWBVK+oSHnN
	 XxuYwCg8iMcAF+LfluUKP1SRoO+y0z1AZtEqtjVfkzZHiI+4H/oivd21RbipaMGAMK
	 vBJ9yZ9Jb4UExoqs7r6mpu+pNEcbrVLOjNqBbO6OBturKu9yfiYxJdf2gSsa4W2NI2
	 k0q2BFyJ4/yELjnBrwW+pXA7dHBEnv2rQJt+ZaURJrWP04I4Rpgt1ykya0hbWDJN9A
	 d1RTkSxISOqIM2aGChKSO/iZmJ9gAuCexTqBUhqg/BamOisMAETuxZpTYR6eFa44mQ
	 rjtY+WfH/JxHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FF6B60AEA;
	Wed, 23 Dec 2026 11:17:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B274C352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A416080B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6OVWk97U6k8T for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6362180AFE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gPB5H/4f
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6362180AFE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:37 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLfxTeVDV5J9gKLfxEgRA; Wed, 23 Dec 2026 12:17:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024656; bh=bAjxcgrQg7/HWtz1Tv2KNFOohggAtIELNHXMZKFH4I4=;
 h=From:To:Subject:Date:MIME-Version;
 b=gPB5H/4fuHVBKBf3SzTPkB0UwiOVtY9U15Z46YzT4a1wnVOWVUxaV7r1AwrVXlsrG
 tPlbsQagyRw/MO1Y4wnC0JoDqAaij7vExaLXygYHVutC8g2QFHCPwmSR7pbbZysxfu
 1F8DjdcHCqK8fMdewadILLzdX2TA0+MmrImSX4YLENrSV1tH0BsOZITNDB8XMOia5W
 DGwAIewAPdCRaXetACitpdX1xsFnxgZH41F/udCsIPJAwgZx9ph4qxe6scl+h2cvXr
 yxhMgu/8IaGUXyQEmp5pKuzT7JUEzERzSfYXArp2sE+1g5nKaS+ShMrD4V8qWKFTK7
 Qu+cHCe8bV5/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:17:26 +0100
Message-ID: <1a699f9a13a6d4e58961b17ceaa14310629a1109.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLyXlfLs3vEailj1/E91Zc7D9Smi7klrH9NDfa4E4NxhWWR9QbS7gGGoyno/Fm2IDrMofu8wlcc8m1dy9w3Qr84IlXytYXHiIfApPbVYWhbBuTv+relG
 2hJdTamaBIk0qFvKhUE5u6qcbrLGHg2H5TLKNqRPxSmxbf6Zyevr9rjEU3ZSLUxkSJXSZuc9hxO5EFMNOAjghmT5/Xd0NDyLJ5Z76l85l1AO6zUYV5WFq7uS
Subject: [Buildroot] [PATCH 6/9] package/lirc-tools: fix mplay build with
 musl and GCC 14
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

Backport the upstream fix to use a null pointer constant instead of
-1 as the sentinel for pthread_t, which is a pointer on musl. GCC 14
rejects the implicit integer-to-pointer conversion.

Fixes:
https://autobuild.buildroot.org/results/8119375a11701977b1be68f313b1909fa1fcf8a6

Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...04-pthread_t-is-pointer-type-on-musl.patch | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 package/lirc-tools/0004-pthread_t-is-pointer-type-on-musl.patch

diff --git a/package/lirc-tools/0004-pthread_t-is-pointer-type-on-musl.patch b/package/lirc-tools/0004-pthread_t-is-pointer-type-on-musl.patch
new file mode 100644
index 0000000000..bcae589944
--- /dev/null
+++ b/package/lirc-tools/0004-pthread_t-is-pointer-type-on-musl.patch
@@ -0,0 +1,45 @@
+From f7dfb99e657e0bd8cec891d0ac397f12a01405bb Mon Sep 17 00:00:00 2001
+From: Sean Young <sean@mess.org>
+Date: Tue, 21 Mar 2023 12:40:35 +0000
+Subject: [PATCH] pthread_t is pointer type on musl
+
+A pointer cannot be assigned or compared with -1 without a cast. However,
+C does allow comparison or assignment with 0.
+Upstream: https://sourceforge.net/p/lirc/git/ci/f7dfb99e657e0bd8cec891d0ac397f12a01405bb/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ plugins/mplay.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/plugins/mplay.c b/plugins/mplay.c
+index 9d86f39..e649480 100644
+--- a/plugins/mplay.c
++++ b/plugins/mplay.c
+@@ -197,7 +197,7 @@ static struct {
+ 	.latest_button			= MPLAY_CODE_ERROR,
+ 	.fd				= -1,
+ 	.pipefd				= { -1,	     -1	  },
+-	.tid				= -1
++	.tid				= 0
+ };
+ 
+ /**
+@@ -782,13 +782,13 @@ int mplay2_init(void)
+ int mplayfamily_deinit(void)
+ {
+ 	log_trace("Entering mplayfamily_deinit()");
+-	if (mplayfamily_local_data.tid != -1) {
++	if (mplayfamily_local_data.tid) {
+ 		if (pthread_cancel(mplayfamily_local_data.tid) < 0) {
+ 			log_perror_err("mplay could not cancel listener");
+ 			return 0;
+ 		}
+ 		pthread_join(mplayfamily_local_data.tid, NULL);
+-		mplayfamily_local_data.tid = -1;
++		mplayfamily_local_data.tid = 0;
+ 	}
+ 	if (mplayfamily_local_data.pipefd[0] != -1) {
+ 		close(mplayfamily_local_data.pipefd[0]);
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
