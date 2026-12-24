Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C627606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jp6BhEtS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iHFUBbs+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 282D740C64;
	Thu, 24 Dec 2026 00:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FbJnkh-XNfkt; Thu, 24 Dec 2026 00:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 35EF740BE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070756;
	b=tMvbbKp2ercvBon3C7mhh9leN3NaZLo0tJFIJ4GfoEuPQIF3xolCJa1p08z5sQFF5ON7
	 FZZJM48C57/dXirXv6lMtepgjebtwq3QMNd6TPOHiKCvrPme4PPqyz8AJVo6IPzOiPRst
	 6JUto69XkPWoBJHCxQNCDeW48R7ib+QGKtTSZLBDFIC3sODZnRdPOZAvn6qoEiDJqN6uK
	 wiUdAvSdUbW6cgf+ycFEANPAgzVa6fNteYO2pZtXGf4P4GynEL8S3mnVvphjmBrjK4cyo
	 R0fMi64HcKh+xeHrXl8jtDB5P93hHiS0hYewRgx+E072y1xux2H3/lQQ+t2wzRmHuXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/yCRCxQpYYepqAmIYrc2E9dfX7ZSy+00FarGBRiTElQ=;
	b=TGppKVxv7MAKc1L3GHbFe2X3awuhO9XCEkOeKi559g3MeftHdcFc59Js268QflrfQmhg
	 VEMTDfeUePFrcU7ryAFfM4MPueY5xa+4o1o4G06cODc3Upr28ms/hTc3ULOP2Khb1gbNG
	 RKjHYRqfBkmWL4+77T71mhiM7dgGo1deAJIU2vDmg2lMQabXnjRxYU6s7HdQVV5Bcbwb0
	 VEKLBKQXbKWo5n2l6yOTWDEt5yAdmFJ7KtAiG/K2s3aDXGv0HBTfDNRgHY8lKP8jLpQXe
	 OCcwtpiVJJGbREOysy8Bz+rNfK2oPJr1152dkXVt5uI5U44fmVXcM8ppM4+cBtZd65w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070756;
	bh=/yCRCxQpYYepqAmIYrc2E9dfX7ZSy+00FarGBRiTElQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jp6BhEtSynIJ9oWntytaSesIVRhcdJkDhPESEnc18EXjdq80b6r9YsXJhO1mnJaR9
	 NmVm1vhO+Krs72AUGT6DT7uLajFdN/3EA8BFbk76iOJ/eJgXAsihnxz3ijO8g6Ui+O
	 m0DafvLubmrwb7R8TovWc1SmihLDm1Kx1nChPTjpupcTA2cmP83h2btpW+y2g0KIQG
	 sjvdJi4KYGuJ1FXNhbsuTG9M3mK58wTsubiAU8plSAHZM8zrz00hsuHOSots4lVlB/
	 H5zbtCrcTHHJwNx7WqaSoE8sKbJUT8AeLD1AxPqRQNF+YxcvJRYAgkga6ODvnnz57o
	 I3jrkAPWg7TnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35EF740BE1;
	Thu, 24 Dec 2026 00:05:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 74DE41A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66C81400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXw8plUw7XQz for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5303E4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=iHFUBbs+
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5303E4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWL9xqBNJkTaPgWLAxQvGP; Thu, 24 Dec 2026 01:05:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070753; bh=5pUqCZzDqPLEAVISxbSKEBWn/yh5Bp5Gxh4Nu1eM2Lg=;
 h=From:To:Subject:Date:MIME-Version;
 b=iHFUBbs+S0flftkvDfjADb0u91pksq9ChTScRKA7jLR5J6froXi7v8x55279k89Oe
 4+VUEqB52RGZCilKUCSearH6MQPlSJbv5QP1CEM7t168PSRRP+7M9NhPMt3xiOzhQK
 pqF+WPqgyOHeOa9TfPvydgSOKhCOu9cnmkbkRAETsez5RZArigNpYR3dzHkh2yHwJM
 Q1fOPvFMvnFwV3iB7TPlxCQgCrVBgOvdNOWw9CagktdcwgNfUcJlbKU0jmZJZD1DZR
 Mst4lcblHq3DVxS45i3k+u37Pffcjz3RL+QyfMYd1NyePQ4q1h6gHtkP38gbVRX27R
 Ncu2WSXThL6Bw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 01:05:42 +0100
Message-ID: <edb257ba0f642477c2bf8f1178e2ba442b779359.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBwiUrSdk8Zgw/ORg1+z0csYBL1ARGWfhQthcjZOnWdzNOuT8NRzJk/9SGTdWI55Bo3rOj49VHRZMH9vDYsX2rgkv2i05KPHSVPx/9caXrxxzFWuYENG
 Xj51QFlBHJY2lPXdDLZf3/PRhf3S/iHrkNyWaQM0m5b4MaQ4koyOMLnEON4M7+eW3ZOcqk4RTMWRglGm+TzN+w5MKUCF4XG5by0dQcTNUnT0HuynuU0zlyYD
Subject: [Buildroot] [PATCH 07/10] package/libtheora: fix build with GCC 15
 on RISC-V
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

Version 1.2.0 enables -Werror=uninitialized, which also turns
-Wmaybe-uninitialized into an error. When building for RV64 with vector
support and -Ofast, GCC 15 warns that oc_idct8x8_3() may read
uninitialized values from w.

The first two transforms write the first two elements of each row. The
subsequent idct8_2() calls only read those two elements.

Keep the warning but do not treat it as an error on RISC-V.

Fixes:
https://autobuild.buildroot.org/results/976bfa80e1acb565969cf2b1a738cef5a8867a49

Fixes: 5e769b87ecfb ("package/libtheora: bump version to 1.2.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libtheora/libtheora.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/package/libtheora/libtheora.mk b/package/libtheora/libtheora.mk
index 906acc8641..839e9f1a45 100644
--- a/package/libtheora/libtheora.mk
+++ b/package/libtheora/libtheora.mk
@@ -20,6 +20,11 @@ LIBTHEORA_CONF_OPTS = \
 	--disable-examples \
 	--disable-spec
 
+# GCC 15 on RISC-V reports a false positive in oc_idct8x8_3().
+ifeq ($(BR2_riscv),y)
+LIBTHEORA_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -Wno-error=maybe-uninitialized"
+endif
+
 # assembly code on arm is broken:
 # https://gitlab.xiph.org/xiph/theora/-/merge_requests/53
 ifeq ($(BR2_arm)$(BR2_armeb),y)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
