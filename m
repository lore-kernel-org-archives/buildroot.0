Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE97606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I+HWuF7w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IxQHZJa4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E005822D7;
	Sat, 19 Dec 2026 12:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11WiWITDAn2M; Sat, 19 Dec 2026 12:41:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 736AE822C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797684090;
	b=dtqmE+erVBymBx2jIdMQ96cCO+hWpyXNMpBcsNI2AiYQzQpM7d31Po0bKD2+v4XffqN2
	 EempQlgiuSX4JheqQjs73SG12ZjH/HtsjR/tEJDx2zyLLyaFBhVkWJvPLMRfs0UiWo14j
	 W47i9BPy3ROG9ZxUz6Z1vDFXA4Xwc+5R+jATOBtICqU5wsS1U23Hym6rCh1V1FEnLn6pf
	 +kbV4ga1Rh51LdyjbnHcUmHRGq1COCl62sImwm3dMy9/YC+XiY3lxw+Hkk8zroUpw55Rd
	 9j8+Xpy0rASteUMLKl9iNmEDpeDGFGyZeKFOuIb+liud25MBzK7knIhadrEzHhpex5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797684090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FnUZiHfwNPeZW1uy1x301vtGd4xAyn2TUoftGAyAOsI=;
	b=qDkPAudUXk91ag7xvGv+3IoRR2eySdnPpbAqZ7Ww/fJVt48qjpTcwJmbGfhz36uibjfS
	 kefXV8k+Ss1jWGrshOdS9Zo8mVldJkg+HxYDABe0ALbIaCWG0oNROPJPvjSy2R4/FPCa0
	 KZDhM43RFcGHdzoHiprtfjwXkzYUacN6tmQS4yIphQWPwE03o/qTVsnh5EZnSacgjFEdb
	 CGIMlBYk/YG2By+4No5MRUxWy043/Y/Sl93WNvT77+kYdRP14UtTp0Z/YQcCDGhf0eMDC
	 brFn0+IGbFt1vinXrQafutyPNxxNEpe4ciKia9//k36XLZ8R45XwbxQ74RJfF1MowVA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797684090;
	bh=FnUZiHfwNPeZW1uy1x301vtGd4xAyn2TUoftGAyAOsI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I+HWuF7wI6yPBwTaHUCpggMEpLutWO6Tne/hku62eoQGL9mT0/jszYTt9IJ9JtDPs
	 r/629uKDRoOJ61DTjDY7zKvZS1KoslY4asKQjXxKKlM4v578D+iQ/kV852LUOY/gTj
	 J1b3o4qQ9S4ytJX2JID9Ln4skqGBiQ4ymMs/Oloa7RzSPmSkcMMaOk8bTe0u7s3yst
	 2imeaz1E9pdI4mBag5hjbrdTZaCH79uKf3bJ/APSNmVGF3ZT9Wsw3F+9wfFKPQuQkA
	 pE8SMHw29eU7refAtSwY7O+bx2uN6Es3hwjcGoOlrAjwAI6MbnZn3MVoAwGhyxBioK
	 Bk3jqVi2vCMHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 736AE822C7;
	Sat, 19 Dec 2026 12:41:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0833D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 91F0A40068
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iqDvZwaUnNI5 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:41:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 813A940063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IxQHZJa4
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 813A940063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id etkYxtryXW4WdetkaxNSpV; Sat, 19 Dec 2026 13:41:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797684084; bh=zFgeKtLkuHkc2siXE4t/asEmzWtq9XPP5UMDNJZGUkc=;
 h=From:To:Subject:Date:MIME-Version;
 b=IxQHZJa4skJrYiMvUGT2ol8zYiZ6qVChN2q5o6xwZWcusNn/zuW6tdSJVrZbYb5Xg
 TJNfhCeytlk1DES20CkyzUixE4y6RE5wzIO+u7toKO3CltstIjELtHfvMskS4zPILK
 Y58rv1960TVB0sWqzt5XaAGVILy/2luzcfBbqgB7FK0LN5HbzpMMEWzLj0/QezKtlB
 nztUwQxSyc7h64dd/RYbEAB+mHdMHZbRqZKKGdB1Y6nv1KpcIZaMpV15rw6C/UYU3r
 eL3bAyZ3mwRAU70F3YVG3lmavDR2n8eganyHtN5WNuUpyBjbb6vlAkGiJf1CCqKou+
 lGqd17ArNGsKA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 13:41:20 +0100
Message-ID: <cb054776d1ec1d67954d19954049686f941cabee.1797684039.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
References: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPGr4ukfLX0WIegIllfoIFoHdgCHpPhTc2PAwZA+Etuhl6TkRsicQPF7anR08YHyZGijiTr2CioNP2t1fFVaYfwhtfQ3kKfcaTgIe68MLeCU2vxITUJK
 OQuJpep9jfwhM89QdyqJF+TS4NvJn5/IbizJQ026UlU5UEK9oUs8MLRngQMBMM/SPSpt5wCGzV70UiYfOz6vC85TX2quhcIc9+FBYjVZbPexHjP926V2jT4G
 l6EPUbDjZgZtnCOMRgmxIDiu0cidOATN4axEuxP859O1tqS21smYbECiWTyij6Sc
Subject: [Buildroot] [PATCH v2 4/4] package/sema-linux: fix data corruption
 in the secure nvmem driver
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

When a write to region 3 is made of more than one chunk and the last one
is smaller than 16 bytes, the driver fills it with the beginning of the
data instead of its end. For example, writing 33 bytes stores the wrong
last byte.

Add a patch to copy the last chunk from the right position.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- refresh the package patch with LF line endings

 ...vmem-sec-fix-the-last-chunk-of-a-wri.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch

diff --git a/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch b/package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch
new file mode 100644
index 0000000000..866908bf6f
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
+Upstream: not submitted yet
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
