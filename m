Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC3E606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qgrhmfTS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=czcknOwz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE80760662;
	Sat, 19 Dec 2026 15:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xMN0G8FUoYy1; Sat, 19 Dec 2026 15:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68A68606F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694400;
	b=UXGpuiPS7GGuJe1SI7/VypYfIqa9UUd2b4AJBcKCoJ4VA7LW1B0FJZXL6M1eYaasQQyC
	 SjVL/ZM+yOMCm4rE76cM23qg1EFbR+yqSBF44OnbXAWhpnzYf82xqv15PKLimFaMtIZ9U
	 /ONQTIcA8NtSdIolmxJbMyNWGP72uDjIaUnOkgbHr1KIrSO0lFx1FlV1Ecu7h1uLlRHAf
	 PxzaCwqnsGc7oDAAukRdyxFYvEz7TNC7Jc5p2nbdTY+MoD2p+gDKoPHOEZwzbLNPwtKjP
	 DuC/L/LkAKxbkHL8knXpbgewJx9Ba13V9o421r0S07eJiHAJGNRhDXyRNkv0dSXs2pA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694400;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Br/Gcxr9g2w3EkdwdeEzZeNziIOExMIo+Mlz3ZAu7Pw=;
	b=QyC0Wz74GyNCLimugtXcssLSeTlPJh+qD0QP35CKJ7CrIEr5sBKtUEkaRRteOlt3Lfg2
	 nvkZz7qSJuuMjI/kQJEtgpBQBBCXlAL0+gIfJXJURYNUCnTGbDfxbzUpU+LKz2SIBMgaA
	 6I5QsWE1LYX4ZlnOs+p1pGvUiHym/kyPeg+JRz6iyWulXtuiCIPCusGhGwYPzi0TMEIvs
	 PVDhqWCOvJEHEaQdYqwOZVHBiK/GynyTUDPTMffxhc707K4L2KD7d8+22OMpPa+SHad4+
	 ZV0zn+rbdlOiQLViOQUZ/d6hac4MXoUHrLxJpc7h+SXPr7KTnLwTbu7p1cGE6Tmy5ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694400;
	bh=Br/Gcxr9g2w3EkdwdeEzZeNziIOExMIo+Mlz3ZAu7Pw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qgrhmfTSEBLh9J1YiTQ2iKFFY22Mrj6E263ruJ0Xd5U2JlToD3nNqgoedtWjbG0lv
	 5LV2PPVLcb/2izdujdNYitxhM56+MGTXSw9SAuZloEP5Xf7bUQ7+k79PjeamBJ0Ag+
	 /3rm15N8ByRRZx4dV8915jFGNbJJzebxmdkGd7BNPd7WpfPwylOT4CVmf2o3PCkqRC
	 AbigZ+rOjp9AM0mDfFuNVHEVBJbmcFMERatHyCgouOftkNgwUrVOhHs6+Aq236vtrU
	 SGiOSPmu1IpoHKDseAqT57L8RTiu1ZSe5kmP722kjnOZmgLr/KXWdTZwUbpOeBDDeK
	 OgzBP7pwUWWsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68A68606F8;
	Sat, 19 Dec 2026 15:33:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 216DB3499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0E06C40063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ksffTh33xOKy for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F0A0A400CC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=czcknOwz
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F0A0A400CC
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQdxOEhM; Sat, 19 Dec 2026 16:32:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694379; bh=rdaJQoLqaAF9C8OHpItxIeQCTwGWKK3Q+Uy0CTvcIx8=;
 h=From:To:Subject:Date:MIME-Version;
 b=czcknOwzT/Dq2xh9ryGIuBisVgK9YXnxuyNMcbgwWdk0cS7mOQTxITM/tZ+ABB1C8
 PevzLx+vBsF3rp/IEduobe3izcGLa2IHQUlTDyWS9Zxp2f7Obx73DX6mrAJCoAIRyZ
 +eo26m3f20nbpi/jas7Dtj2814LRlcTZ1TtJ9xOzWNEmgmYsk+5j9ABREq+o1DAV26
 YEaKRAL43aWn1M7BEvLTbTEeZXznT73O6AczaffwTM7S6YQV1CohxFxLr2elOu42I7
 iXSj8MdMp8vOUN/YCpEmAuGJ5SLR9qiTNsDmRcktE+GbYyxopjfmVik0uRGBypGQWq
 RMt1bbiQ4sAmg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 16:32:44 +0100
Message-ID: <16c2a6f1e56a85ee73d60ee66ae7b506adb06cde.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHMa08ZA1yhFNT5Xlizr1mpDKd5MVAaLH2qzaofm//xKE0pac2bwefbCuDWcqIizAN1p0WV8sf08kuKL2cZCcuzhOjCpLWfj1cI6VMdx8QZZrNTD5SJt
 J7Ati+1qpX88yXg+S8t1naZzuhTSgfJjNjqAwt8aFnq8MAov6Vz+YqwShk8YJhO9gKaUGDhcv08OxPPXH4y42PFtlq+iufqoNR0SIfGCt+IrhYaviwG+U1Yu
 UmhKsKma4KA7oNfSwJroKt/3vwu2//OiWGJubMkLELEfuHw96zSpM82B1tHMVhym
Subject: [Buildroot] [PATCH v3 13/15] package/sema-linux: fix data
 corruption in the secure nvmem driver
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

When a write to region 3 is made of more than one chunk and the last one
is smaller than 16 bytes, the driver fills it with the beginning of the
data instead of its end. For example, writing 33 bytes stores the wrong
last byte.

Add a patch to copy the last chunk from the right position.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v2 -> v3:
- add the upstream link to the package patch

Changes v1 -> v2:
- refresh the package patch with LF line endings

 ...vmem-sec-fix-the-last-chunk-of-a-wri.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch

diff --git a/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch b/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch
new file mode 100644
index 0000000000..7f3f2367d8
--- /dev/null
+++ b/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch
@@ -0,0 +1,33 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sat, 19 Dec 2026 00:43:00 +0100
+Subject: [PATCH] driver: adl-bmc-nvmem-sec: fix the last chunk of a write
+
+In region 3, when the last chunk of a write is smaller than 16 bytes, it's
+copied to a temporary buffer, but always from the beginning of the data.
+So when the write is made of more than one chunk, the wrong bytes are
+written to the device. Add the offset of the chunk, as it's already done
+for all the other writes.
+
+Upstream: https://github.com/ADLINK/sema-linux/pull/3
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ driver/adl-bmc-nvmem-sec.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/driver/adl-bmc-nvmem-sec.c b/driver/adl-bmc-nvmem-sec.c
+index dd26285..4cf4dd2 100755
+--- a/driver/adl-bmc-nvmem-sec.c
++++ b/driver/adl-bmc-nvmem-sec.c
+@@ -263,7 +263,7 @@ static int adl_bmc_nvmem_write(void *context, unsigned int offset, void *val, si
+ 				if(size < 16)
+ 				{
+ 					u8 data[20] = {0};
+-					memcpy(data, val, size);
++					memcpy(data, (char*)val + i, size);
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
