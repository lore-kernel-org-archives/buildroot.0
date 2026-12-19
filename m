Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7B9606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LA32N6Lp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=b5cq3Eaf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2EC8411FC;
	Sat, 19 Dec 2026 10:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OrCagKfJkD2s; Sat, 19 Dec 2026 10:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D52F140D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676111;
	b=nu3FH/MriOkOSrZvv+CbGW6+a5Wg9D693AL3GRSmP4fuAj6YUDtuK8zjlDjPPzmCfA75
	 gF+KjEQOrDPRSv8oj72QOzsVmBS3gkUaA2Y1DCcjvFF+j9NNF97hNV5aacUiC+lPd8gzh
	 dr+fQuAlYOUKiR1gQD24RcowGHgUJlGMIIx0+hMrG37HsFmZpE1z3KWkRTSTZ7JpcW1ge
	 BngpivU+JnCaMgjkIXLbREshiuuFTiIsokSQipHUd90VenWebPRtOpCjrklyKkXgZ1RJJ
	 jnin5GT1GtQxiOIzPGxUV8RxYH9gDHHUIAuRGgVbZWIv+z9X6KjQPYwqzNdf6HS7aYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8EM+6jlXstoCe2vkrO8k8LneONftiMyE5nyAiBqbJv4=;
	b=oWoMTw5Ad8EKIZ5/WjqlvHOJ3JSCZF+Aezjf9mMoHc5Uz+y8kwzJE41d0m8D7Z0Wp0Zd
	 XNjiBrGnZJz7yEOuK4AUP6vy88lLl+fFbC/YG6hJ72mg+xls6rZGPAqfkFtptTdmDuCE2
	 XuGfHJOcgyS4abs4B8znnKbUFQJPxPHN5ltSF6rJvm9E+aNYQ2bE8N5FnOPobod1+6x0I
	 Z/ZOu+e4BTEdT/6CkjJ6LkjQdvOCQg3G2S3JP9FXYRaAWMRH4hLJSvGyXS33mxPlBsn2u
	 grG1Em+FKKIrzStFLHBqWcVDuv1/VYwTBnSkx6IjO09eYGzr7Ns/CxmuvcZ40QOUVfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676110;
	bh=8EM+6jlXstoCe2vkrO8k8LneONftiMyE5nyAiBqbJv4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LA32N6LpFPAFw+NXaxD29KLnevFcg8IfcmkpNv2pNDJeav9Wx2/5hH8Y9QGjr4TBj
	 hPMCXv6Iw5P5gzBkVz7SAexE87KAuS3nvGTJjFJYI7muL7h1UMJs99Gmh8zLhkabjw
	 2dSEphahVleF3/nCp/0CLWe85QcDwjUWkD9yptirGUCCjONVgv3Fq3++6PdNF5SzZ1
	 Gvhs+wU2VBvZAsQtqGeAcANurveboV1bwS1ClwufoHypqnDQSZaS0xeFCYXkAEKfQH
	 rMaB+7ZBfeVAeVBoGe3QBPDAfHDclRsRwK4w0YuJzIUEiVTT1ISVLJrmqlTgqo9o+H
	 XfJF1IA2p5H9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D52F140D4C;
	Sat, 19 Dec 2026 10:28:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 30D2B349B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1D9C74007C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X778Qbqdaiv8 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D5B8B40063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=b5cq3Eaf
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D5B8B40063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfkxMsdk; Sat, 19 Dec 2026 11:28:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676096; bh=dxF1mJDgfg7jxW+71+WU+p8gY1ehGeisiloFKi0+1+E=;
 h=From:To:Subject:Date:MIME-Version;
 b=b5cq3Eafg2OX6QgMRZvg/FjnNgsnkz1vOA9NJfHQDXWu8oIdYYSg1uAnYzl/5JsRv
 uZVMYIGbVFARVF/DK7eU6tcfiRCHB07YwxRTmghjFNQIOf8JDJMsJnmbm6j8ipRo3R
 LRBHBWP8dfzYl5BvvstKS3sSVodfR8UPUgSq8XlFi/ThcabqoB810Bu5HX/kamy2Xa
 yLVPFf6XzY8F08wsxLUxL4LrqtCfQ+S+RbkYaVWmXcghWDMGcJEBeizPwlF1/aH6xu
 kkt8pWXDwoK9/AxISRILqg0yMDWit8nGZgQMbJKVnehZ0uSuF40qfqEPT0VjsA+lBJ
 QEjXrEGPUpRYQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 11:28:00 +0100
Message-ID: <37169fd96f5330454cfabc93e5c17c8b41dd2015.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDW8XbjG8k68gVoycyg0FBrjMG6QNjOgbi7cjOdhooWmpOEHz6doyicPzIX/pXdCFHh5sBxJ0Ok7V3RnJtjZx/0UMbMOkxFWlub1njPCs705wIhWfKrf
 XlrOd/G6+kXcIv7w/hr26hMVEw6tVhTy8WDnXhYpb9DeYG7t7yMLzEcSX6cCfjrOU67XevJidCYZ1EKOtQqP8bZ0v36L8WTMV+YQ7x7HfqXceshLV2H7zknN
 NXUg99UIaaGcJrlhPQ9IvkVUcqffejSvlaywVz1fQdXH8xXs6JtXV0ez0k91oV+u
Subject: [Buildroot] [PATCH 10/15] package/sema-linux: fix build with Linux
 >= 7.2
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

Linux commit 079a028d6327 ("string: Remove strncpy() from the kernel")
removed strncpy(), so the build fails:

driver/adl-bmc-nvmem-sec.c:266:41: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]

Add a patch to use memcpy() instead.

Fixes:
https://autobuild.buildroot.org/results/ed6/ed6a0368a7b4b9f43f1cff19df84b37e559161e2/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...vmem-sec-replace-strncpy-with-memcpy.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch

diff --git a/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch b/package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
new file mode 100644
index 0000000000..988a581984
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
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ driver/adl-bmc-nvmem-sec.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/driver/adl-bmc-nvmem-sec.c b/driver/adl-bmc-nvmem-sec.c
+index 61e1c37..bfac6ec 100755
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
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
