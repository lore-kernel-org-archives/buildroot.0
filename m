Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD2A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RUltjlho;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GkPxd7Vw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 66D8040385;
	Wed, 23 Dec 2026 11:18:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AEvxjlS_shiS; Wed, 23 Dec 2026 11:18:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A44340402
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024704;
	b=D3SmGwZAJTcc5FBTYAI4f4fudTbUddDXbfZ5CDNGCr07iIeR+7QhdpnB//qznzeVLUQd
	 G+L/stMsmdCmOmwWcu5pAQe9k2p57oX1cf9igJ/K5p9nEifqDdC1mMuUTmY/RUq3xapCY
	 7untvIYilPBcJfhxGjw89/GmuElvFujL73ovrmTTA9ESUVUiBxJaYdfggCH6v6z8x9VXg
	 6n3hOXSJ3EwyYTbqcWi81/6PkRSra1tPIk0WlEmbQpMzG1thQOOxAjMH/rH6oxtpOjRP+
	 7XuerE0hM89plh3E2vt9yy93RnJ77UIw2RPR4VP4e8WV2Q+8tk0R3XdDAXm80YoSd0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ARMqqoEI6uBKagEFm0R6AargClD/SxZGdhnpzmovWKo=;
	b=p0+YEgBomSSAzLxVmLxK58TR9N+xzRt+l1xiDpoYJmEBYBHI9rMApk09I0uOw7fhPTOe
	 rBaSXjakfEQBTq/j5CMOA4i7tyE+lgHk5OuGa9UM1oklvSwPVbx8OZTTknPW+0lW01X/s
	 gcrUcVkILDFxbsnVMHur3WdGFiHKxpf1GU+us+z8ru+ryoFvWSJthI9jRb42A7KpI4alG
	 68aIrD51RsIAWqv5Gv9bKfY6izPysD3aC3RRpQyPzNDBT5caz/fcDyTvZ4klFCgnJncQQ
	 SayNACQl/1sFvEzG/NJLGoCeaq9ciWqLf7jXjh/HbDH8/bpTwOmoh1WhUuTVQKhsF6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024704;
	bh=ARMqqoEI6uBKagEFm0R6AargClD/SxZGdhnpzmovWKo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RUltjlhoO2MHChVHzz7DnDhOWrOC8ENLoOnYW1tWL238z2VpDgt56g6mTf8ShnGT8
	 PHOSNwnslna6nnCuxUlftclbMZSQ7hfrO+JHYpDKeqC4wOj4VSi5vpfSTLebxDmYC4
	 gWiT8JPMyHJhHyVYmeq+oR0G38IOZSgihkYpzXEiDPpG4iHZAX8cqW/60eh1FEGepV
	 uCvMkloSSVbB4a9FHFStFlJvwn1B4hCquydWHulAvNXdy9cr5gE7qAIraCHSdq1MMI
	 mvvzr74+vYsk741GZJjutMv7EZrlJ+q+2C1pA5uk8XuuPMouTd7WMXfgz5QRa3EZkS
	 grBBQ/aMFEKYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A44340402;
	Wed, 23 Dec 2026 11:18:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EB0D2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C55560B1A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5_4MfpL4pLt7 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 385AA60B15
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GkPxd7Vw
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 385AA60B15
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:20 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKMMxTfGiV5J9gKMNxEh29; Wed, 23 Dec 2026 12:18:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024699; bh=xNtg2M++eqiroLXeDO9wJ+4EYj50/0LERQ+OGr3ZN7c=;
 h=From:To:Subject:Date:MIME-Version;
 b=GkPxd7VwAOThm+fFB5rf+DvnXZd/u4GuT+FwmtJhXjhbKwQgtN8CtRXaKauclEumY
 xrImfO0rceSPypFIy274x7qbC9TDK4Ld++wMqXSatUIjhhSJtHkEpZkRF4mpTllHXw
 M9xoJQ4jbm/Ya0TS2uRzL4Hz3t3ft8tPTvPtjX4LIuetVPRJbh60A9s9BOeiXBISCh
 dE30UK7pOsJD/5bRRkY+peRz9zmkJQ2ws9D5MX3zcV0Rb1X1WgOsJIajLMN+a1RrMh
 /Dx56QaQvITXV7qoukZ1x17cX3LQW0ypNqqGeTnbonhUBXj4e84+gkOBzhbGX0m5zL
 VOILtxx3jA1zw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Wed, 23 Dec 2026 12:18:10 +0100
Message-ID: <ff2eb8ef6a54f2559fbb048a23f6c8de2828b31e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ3S1CNfgsk+0zBFD7AHQjUfH/yaAdkgO9NGSirkkJb4JXv/FT+6I34ouf7QGv67T1Cabsdoh50/pn3X+htq/RRmyoo0IxC5quzAY0c4oGsCtTQmcOJ6
 c548pqiy0Yr/545wxtyrGzZ4Pb3JVqsoDk/pqLMYb18bsXVX5QvKJk2nkPrL9Gy+rJtdIt+yqX4A/wGCAwNgcfmcCxRTZg8zU4SsZM7S5JJUhe3db8WkbvbG
 0oyAOU545c0k4NMEA0P8LvyFLmKLg0Xcd5f7oQjFyIVzrtEntDl6bc3Vj6UyfHjH
Subject: [Buildroot] [PATCH v2 7/9] package/sema-linux: fix data corruption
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a write to region 3 is made of more than one chunk and the last one
is smaller than 16 bytes, the driver fills it with the beginning of the
data instead of its end. For example, writing 33 bytes stores the wrong
last byte.

Add a patch to copy the last chunk from the right position.

Fixes: 562171bf8560 ("package/sema-linux: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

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
