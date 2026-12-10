Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE78D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 10:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RheksEyL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZkBTRfP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9593240435;
	Thu, 10 Dec 2026 10:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vdBu8-polz0U; Thu, 10 Dec 2026 10:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B78A40467
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899423;
	b=o9RF9rUcz5V5bz+1zYVAj0UMZc/iC6cFoRN+kYCEJM0F4/lpSImuAsdFdkWQwfPaN7qv
	 FgjpeBaGqk3JRBpZxTSHaDydnLQvvmy4PjNjnh6aSVXli1dBri3YJtKyDX5/wK6L5loPM
	 rqWA8ohetdIKWQQmq7qexJ448HBi1oDbsRqB8GFHpH+IAjTNAq2UhfJxHpyFRABitcehS
	 m3Xg+8ZZzu2JSs+7CB8L39qQTEVagQchxhvwnXoj3JTYE8cD4jTfoOsIfqZeX3gA9DlNG
	 gv6RKDYJBMcFdsTcPG1jAxznGTATiJyFthLaCkGTsPxoP+9iJEABxpb9vJ0pCbSZlzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:References:
	 MIME-Version:Content-Disposition:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xXu1NzvkDQNucChTLsg1HeC5NnTrFVHkGTFN6VQSpdI=;
	b=AwyOZDHVQuuXdlnB77ohCDuvbxGOugSkumlQYci5K1irz0qjG2hO6h/O6yifaVGBpGq2
	 ukk0ZiBgqf7G1rsJ77GCgLEBxrM1qetkhsqsP/xlWGAZJyjpDbgbJyC5DB/r/Z8qgIDi/
	 YfkM3LCZvrmHNbYBlAYRLN/UOy9l/bbO/kluhsgXWBdZDepJInkhinH4qCd7PXUAwZ1xJ
	 9HKTn2XMT+gESgsR3dd2LCOfZXGobdW9M4/fQykYaPkOIKcCKrA8IIhn/sWms52IBwPji
	 o7BPFuSd/2eQDhSceefXw0W6SyzF/7a0aaEYaKajpsQhQ93S3/8cBC0urgisUy2Oh3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796899423;
	bh=xXu1NzvkDQNucChTLsg1HeC5NnTrFVHkGTFN6VQSpdI=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RheksEyLUl1qegH/DtanBV8iV8P5Q1ctJkBsiPwlyHTGEvji78TrLsa8yd2JcK4ef
	 S8/or8f014C4MRNIKL5V0I31E53842UKiDqJKj0+Txdd/y4KQYlvajdQ0PFlP9eIbO
	 ltj7GJhFFEjq5mwOyINOn/OtN3o4UPhR7dPMMislJMURdtmoUTXEL58ooF4sHnbcZD
	 o9PKHbY4qbg0rlt5YATbVgMNpa0wovUSuCD4jFWBYJWg4IL7iY3DJSxiH8Pk7tpy5S
	 CFPdITHciLwSUmXDiw/Vf58YIMGrXXlV1Mkj0a/V/76dXUFzvUG61oNSuaj4KHx27E
	 psjP3NZa8VRug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B78A40467;
	Thu, 10 Dec 2026 10:43:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CCDB747A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BE5B2605D5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7f5u2IXMxHVW for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 10:43:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F3FF7605D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mZkBTRfP
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F3FF7605D0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:35 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so1591202f8f.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796899414; x=1797504214; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=s8BR8CWcVFjXQ37eOay88EuzOa9H0kjShTBtHx+JD64=;
 b=mZkBTRfPsxyhJlXqMY+PfSGobSUsfBzhHLSIUBZYr57ltFV1DrjOW4Smo81yKPSXyC
 qVwhDlrvbFJ5jdOf/Mhrh5bl/k2FypwDPZPzkZRxf1J18oiJbsfy+QucepCCskO791jy
 4K4TakOdjELrhR/J4rx46XQQdPXPdsskbrwhvKdaeCT5Ldbuure43EgTNDenFAKBv983
 M/B5j7H9elSztf2y/EBt7Fu1ppFE3kP09EBGX2egK02aWn9w6gBY+Gcspyv5+szw1Ut1
 OTYXuuDZEWnaPE5MfrQ/phX2fpXnu/d2kYpDO+GNSa+4RMBt262kVA3kqmnl2Hf1Eu4D
 FTDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796899414; x=1797504214;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s8BR8CWcVFjXQ37eOay88EuzOa9H0kjShTBtHx+JD64=;
 b=YxZT4/bbiGI3wi6YrN85OQPbl0g/9qkhl9oDeVNs58qggXCPftjCuMmMm6A9K60JqL
 acpOIlchI9hNBjmQcXjQLArYtdUdB/HaeJxZOMYRAUXSkjievNi0mYZ7u74K18VQHBDd
 4rvvzeGCbhxz9lEFYNJjEyk37Yli7xkNsXPzAboOGV9DsqBULwOrCfZcvsMNLW+LnkXn
 NjbhWAxA7QVXkC0Rf/dphuLUog3kKt3OdBlB4qSS5EDnDpUrrpd01Hy5P1WTPraN5P1s
 FJf3M77Xp0sIMc8FZGkEFBg3h85sVqqiRxdZYvGk8xJzWBWfcgqc8bzismWQMTIA/RVN
 txgw==
X-Gm-Message-State: AB4q+uH+es3Nm/Pjm9vK011mZKOwcijsKxAYe3Gq+B2yi01DvJvQroGR
 kyJTTPwF8vtrLXHrUW44nEziBz/9GpfM5SFQ3Sez+Q5pdHVte/88XVE5ZNGyjMmE
X-Gm-Gg: AZFdTZeK3xiGgrWY+y0dBHgMozulKx5cj/6yNGVTegHjuVgO+0GwuQg6fqGAzkI5T5O
 quFdwh6oxVSW+q3TYyIcoPcZ2BCu7kHZNpS9Fyt8hY0iLG/tCa+8dopU56qjXRUepTH3NDg68Ap
 IU6N1zX2/vQXa1lJsVGSYIB/UGSvsQqiVr3C9UkIamKH49yf9Mi/AgSaXWyWDqaVIK4sMbg+rzB
 jdQcjDFCpNL6jizEewjvSNDu6z2iWUucqC0Od9MZ0dXFaG+FukyXM7Fq7bo0/lJo9mBjlXfi11a
 d3j5QlCE4nEeBI/Gb4CjajsX3tb/HGC+hykDvOAw1ATQjAXziHwgqPQVcKyqwyO592ds1GkEHLl
 w+6hFGi1GayzpCV2jF5Pa6Rt3KFNPhtRRuv+DBv+P/7RkoeP8D7yT+elzc/KLT/2NRmD1oy2Bwr
 f9kAxvBwrt9aPSPyPaf5OnYNPoQFwZIJfZ1gA5viNaVLpeAfXZu5xnin/6Ij1eYeivRL9n1B3X0
 YebQgv457vpCtkJubrv83HKnfbnRn0pxKrJEQjaQSTh0LU/VLQ3qXUQIDPbBZXGvJzVGx8F1vNe
 /fh2FhWxT1WLpsepfVQKeSyDhvzBTvUORHq7w655UnnPXJt9+hsrCEIqblzvvGGjkhYB9dOD2fg
 7swtH6x9tKXPOeHPCMF47Y/HCOV0jhq6CKKWTqkoiRlU=
X-Received: by 2002:a05:6000:4556:b0:4c7:d25a:640f with SMTP id
 ffacd0b85a97d-4e0453c7222mr6836272f8f.17.1796899413531; 
 Thu, 10 Dec 2026 02:43:33 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c20sm13396534f8f.6.2026.12.10.02.43.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:43:33 -0800 (PST)
Date: Thu, 10 Dec 2026 11:43:32 +0100
From: Leo Denieul <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Message-ID: <f3a124f770b1ffa0d29e0c05da3cc838ad9bec71.1796899283.git.leo.denieul.yoshino@gmail.com>
References: <cover.1796899283.git.leo.denieul.yoshino@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1796899283.git.leo.denieul.yoshino@gmail.com>
Subject: [Buildroot] [PATCH 2/2] board/freescale/lx2160a-rdb: add fuse
 provisioning support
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When fuse provisioning is enabled, add the fuse FIP to the SD card
image at 0x880000, where BL2 loads it (PLAT_FUSE_FIP_OFFSET).

Add a TF-A patch, submitted upstream, to allow OTPMK programming on
LX2160A: its OTPMK mirror registers read back as 0xffffffff once
written, so the read back check of TF-A always fails.

Tested on LX2160ARDB without POVDD (J9 open, POVDD option unset): BL2
loads the fuse FIP from SD and writes the SFP mirror registers, no
fuse is blown.

Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
---
 ...p-allow-OTPMK-programming-on-LX2160A.patch | 163 ++++++++++++++++++
 board/freescale/lx2160a-rdb/post-build.sh     |  11 ++
 2 files changed, 174 insertions(+)
 create mode 100644 board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/0001-fix-nxp-sfp-allow-OTPMK-programming-on-LX2160A.patch

diff --git a/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/0001-fix-nxp-sfp-allow-OTPMK-programming-on-LX2160A.patch b/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/0001-fix-nxp-sfp-allow-OTPMK-programming-on-LX2160A.patch
new file mode 100644
index 0000000000..20c8b14f86
--- /dev/null
+++ b/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/0001-fix-nxp-sfp-allow-OTPMK-programming-on-LX2160A.patch
@@ -0,0 +1,163 @@
+From cd15d5da3bc3d29d25975b3af56722a46a3d134d Mon Sep 17 00:00:00 2001
+From: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Date: Tue, 17 Nov 2026 18:35:37 +0100
+Subject: [PATCH] fix(nxp-sfp): allow OTPMK programming on LX2160A
+
+On LX2160A the OTPMK mirror registers are not readable in plain: once
+written with a non zero value they read back as 0xffffffff. Because of
+that, prog_otpmk() can never succeed on this SoC:
+
+ - write_fuses() reads the mirrors back after writing them and
+   compares with the requested value. The comparison always fails, and
+   fuse provisioning stops with ERROR_OTPMK_WRITE (0x19) before PROGFB
+   is issued.
+
+ - with OTPMK_FLAGS PROG_OTPMK_RANDOM_MIN or PROG_OTPMK_USER_MIN, the
+   minimal OTPMK bits are already blown, so the blank check reads non
+   zero mirrors and fails with ERROR_OTPMK_ALREADY_BLOWN (0xc).
+
+Add blank_check and readback parameters to write_fuses(). All the
+other fuses keep both checks. When the SoC defines
+NXP_SFP_OTPMK_READ_MASKED, prog_otpmk() skips the readback, and skips
+the blank check for the _MIN modes only. The SFP SVHESR OTPMK hamming
+check after the write is kept and becomes the only verification of the
+OTPMK value.
+
+NXP_SFP_OTPMK_READ_MASKED is defined for lx2160a.
+
+Tested on LX2160ARDB with FUSE_PROG=1 (fuse FIP on SD):
+ - OTPMK_FLAGS=0001 (random): no error
+ - OTPMK_FLAGS=0110 (user_min): no error
+ - OTPMK_FLAGS=0010 with an invalid OTPMK: code error : 0xd
+
+Change-Id: If8ef74a0ab0bfb79dd7feb92905f406e7c95d82b
+Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Upstream: https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/56788
+---
+ drivers/nxp/sfp/fuse_prov.c | 44 +++++++++++++++++++++++++++----------
+ plat/nxp/soc-lx2160a/soc.mk |  1 +
+ 2 files changed, 33 insertions(+), 12 deletions(-)
+
+diff --git a/drivers/nxp/sfp/fuse_prov.c b/drivers/nxp/sfp/fuse_prov.c
+index 165474fb8..f75359cdc 100644
+--- a/drivers/nxp/sfp/fuse_prov.c
++++ b/drivers/nxp/sfp/fuse_prov.c
+@@ -41,14 +41,17 @@ static int write_a_fuse(uint32_t *fuse_addr, uint32_t *fuse_hdr_val,
+ 	return 0;
+ }
+ 
+-static int write_fuses(uint32_t *fuse_addr, uint32_t *fuse_hdr_val, uint8_t len)
++static int write_fuses(uint32_t *fuse_addr, uint32_t *fuse_hdr_val,
++		       uint8_t len, bool blank_check, bool readback)
+ {
+ 	int i;
+ 
+ 	 /* Check if fuse already blown or not */
+-	for (i = 0; i < len; i++) {
+-		if (sfp_read32(&fuse_addr[i]) != 0) {
+-			return ERROR_ALREADY_BLOWN;
++	if (blank_check) {
++		for (i = 0; i < len; i++) {
++			if (sfp_read32(&fuse_addr[i]) != 0) {
++				return ERROR_ALREADY_BLOWN;
++			}
+ 		}
+ 	}
+ 
+@@ -58,9 +61,11 @@ static int write_fuses(uint32_t *fuse_addr, uint32_t *fuse_hdr_val, uint8_t len)
+ 	}
+ 
+ 	 /* Read back to check if write success */
+-	for (i = 0; i < len; i++) {
+-		if (sfp_read32(&fuse_addr[i]) != fuse_hdr_val[i]) {
+-			return ERROR_WRITE;
++	if (readback) {
++		for (i = 0; i < len; i++) {
++			if (sfp_read32(&fuse_addr[i]) != fuse_hdr_val[i]) {
++				return ERROR_WRITE;
++			}
+ 		}
+ 	}
+ 
+@@ -76,7 +81,7 @@ static int prog_srkh(struct fuse_hdr_t *fuse_hdr,
+ {
+ 	int ret = 0;
+ 
+-	ret = write_fuses(sfp_ccsr_regs->srk_hash, fuse_hdr->srkh, 8);
++	ret = write_fuses(sfp_ccsr_regs->srk_hash, fuse_hdr->srkh, 8, true, true);
+ 
+ 	if (ret != 0) {
+ 		ret = (ret == ERROR_ALREADY_BLOWN) ?
+@@ -97,7 +102,7 @@ static int prog_oemuid(struct fuse_hdr_t *fuse_hdr,
+ 		if (((fuse_hdr->flags >> (FLAG_OUID0_SHIFT + i)) & 0x1) != 0) {
+ 			 /* Check if OEMUID[i] already blown or not */
+ 			ret = write_fuses(&sfp_ccsr_regs->oem_uid[i],
+-					 &fuse_hdr->oem_uid[i], 1);
++					  &fuse_hdr->oem_uid[i], 1, true, true);
+ 
+ 			if (ret != 0) {
+ 				ret = (ret == ERROR_ALREADY_BLOWN) ?
+@@ -118,7 +123,7 @@ static int prog_debug(struct fuse_hdr_t *fuse_hdr,
+ 	 /* Check DCV to be blown or not */
+ 	if (((fuse_hdr->flags >> (FLAG_DCV0_SHIFT)) & 0x3) != 0) {
+ 		 /* Check if DCV[i] already blown or not */
+-		ret = write_fuses(sfp_ccsr_regs->dcv, fuse_hdr->dcv, 2);
++		ret = write_fuses(sfp_ccsr_regs->dcv, fuse_hdr->dcv, 2, true, true);
+ 
+ 		if (ret != 0) {
+ 			ret = (ret == ERROR_ALREADY_BLOWN) ?
+@@ -130,7 +135,7 @@ static int prog_debug(struct fuse_hdr_t *fuse_hdr,
+ 	 /* Check DRV to be blown or not */
+ 	if ((((fuse_hdr->flags >> (FLAG_DRV0_SHIFT)) & 0x3)) != 0) {
+ 		 /* Check if DRV[i] already blown or not */
+-		ret = write_fuses(sfp_ccsr_regs->drv, fuse_hdr->drv, 2);
++		ret = write_fuses(sfp_ccsr_regs->drv, fuse_hdr->drv, 2, true, true);
+ 
+ 		if (ret != 0) {
+ 			ret = (ret == ERROR_ALREADY_BLOWN) ?
+@@ -210,6 +215,8 @@ static int prog_otpmk(struct fuse_hdr_t *fuse_hdr,
+ 	int ret = 0;
+ 	uint32_t otpmk_flags;
+ 	uint32_t otpmk_random[8] __aligned(CACHE_WRITEBACK_GRANULE);
++	bool blank_check = true;
++	bool readback = true;
+ 
+ 	otpmk_flags = (fuse_hdr->flags >> (FLAG_OTPMK_SHIFT)) & FLAG_OTPMK_MASK;
+ 
+@@ -302,7 +309,20 @@ static int prog_otpmk(struct fuse_hdr_t *fuse_hdr,
+ 		goto out;
+ 	}
+ 
+-	ret = write_fuses(sfp_ccsr_regs->otpmk, fuse_hdr->otpmk, 8);
++#ifdef NXP_SFP_OTPMK_READ_MASKED
++	/*
++	 * OTPMK mirror registers read as all ones once non zero: the value
++	 * cannot be read back, and after a minimal OTPMK they are not blank.
++	 */
++	readback = false;
++	if ((otpmk_flags == PROG_OTPMK_RANDOM_MIN) ||
++	    (otpmk_flags == PROG_OTPMK_USER_MIN)) {
++		blank_check = false;
++	}
++#endif
++
++	ret = write_fuses(sfp_ccsr_regs->otpmk, fuse_hdr->otpmk, 8,
++			  blank_check, readback);
+ 
+ 	if (ret != 0) {
+ 		ret = (ret == ERROR_ALREADY_BLOWN) ?
+diff --git a/plat/nxp/soc-lx2160a/soc.mk b/plat/nxp/soc-lx2160a/soc.mk
+index 17c67ab9d..72265a1bc 100644
+--- a/plat/nxp/soc-lx2160a/soc.mk
++++ b/plat/nxp/soc-lx2160a/soc.mk
+@@ -7,6 +7,7 @@
+ 
+  # SoC-specific build parameters
+ SOC		:=	lx2160a
++$(eval $(call add_define,NXP_SFP_OTPMK_READ_MASKED))
+ PLAT_PATH	:=	plat/nxp
+ PLAT_COMMON_PATH:=	plat/nxp/common
+ PLAT_DRIVERS_PATH:=	drivers/nxp
+-- 
+2.53.0
+
diff --git a/board/freescale/lx2160a-rdb/post-build.sh b/board/freescale/lx2160a-rdb/post-build.sh
index 4042bf9c7e..73a454acca 100755
--- a/board/freescale/lx2160a-rdb/post-build.sh
+++ b/board/freescale/lx2160a-rdb/post-build.sh
@@ -9,3 +9,14 @@ ln -sf dpc-usxgmii.dtb "$TARGET_DIR/boot/dpc.dtb"
 ln -sf dpl-eth.19.dtb "$TARGET_DIR/boot/dpl.dtb"
 sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/extlinux.conf" > "$TARGET_DIR/boot/extlinux/extlinux.conf"
 sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg" > "$BINARIES_DIR/genimage.cfg"
+
+if grep -q "^BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROVISIONING_BOOT=y" "$BR2_CONFIG"; then
+    sed -i '/^\tpartition rootfs {/i\
+\t/* Offset must match PLAT_FUSE_FIP_OFFSET from ATF */\
+\tpartition fuse-fip {\
+\t\tin-partition-table = "no"\
+\t\timage = "fuse_fip.bin"\
+\t\toffset = 0x880000\
+\t}\
+' "$BINARIES_DIR/genimage.cfg"
+fi
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
