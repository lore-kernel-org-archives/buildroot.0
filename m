Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83247606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CZRhiP9P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=R1SiSlk/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F731606C6;
	Mon, 30 Nov 2026 09:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D-4E0FPtdg5Q; Mon, 30 Nov 2026 09:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8345C606CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032726;
	b=qdJzAR/SG7pTXT5hpCw393remflmXa6/8LV4eV8hxWConFkZvnAXydACv+M2J6ds1NJO
	 YOqMtPZyHtLi5oJaY+42DSoaFP+J1wDt5JLNRbdP44NmwTeUc3SeQr8TiolxK2LNu0vO5
	 LsbcqzJpJxI1k2lLscU/uYKyFVGRj4pb38cBB8upAyzIDhGJcub/1xfYgvZniIGKf3vH+
	 LEWq35S4YUmohVkCi4nI+xHjW7sjSVz8zF6aq1zgzI1+T7q04sCoNeoDeLVxzf9y056XM
	 R6ci18W/RLwmCqtG9y0pyO0XIUA4rnVFschs+E3liOGK90AzStxLuo9SCFgx44FvQSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WipaMFHyV2Dms1v3tq6ALSlcLO2+ijCtnwhYawZ22Fw=;
	b=LKg4e99MaXBT1joVa89WCxspAB4KPNqSMvbWwDM6PwBsJo6Yov4UEw2m4ewaZTfNnkWj
	 EuTa5549Tc+JhLE+a5rGj4QgTK2XsdvOwA0j+lnFFhQHKdIiBzOobZ3r6A/PNeo00bgku
	 25BrdZXopJAemzlM2gqgjcav5YyJnlKRLLtjMb/JP4fKMBfTTHxeaGB2fPdxTjwsprOXE
	 KhBWkKc/BRwukXaF5KmDlo0wY+G33W8VPwB8WV2UWc+p9yTJU8UhpQ383FDVqqok2/Zib
	 2N8DqwU5ox+tWmas7q3Wa2S2UHv5qtO15BUZNkqcBQHI7BmmNu7kENDn6OhQePRGQGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032726;
	bh=WipaMFHyV2Dms1v3tq6ALSlcLO2+ijCtnwhYawZ22Fw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CZRhiP9PpLzDZjK8ohGHd3aUzGPGA2W8NROaSmDI+X0GRa7l3S7RFTdAVNUMuI3kJ
	 EgJ2h48ZIb2kkWkSViFSDpRowoyMCM8FFrID7mcyCVyMG/ReOHEPYrJ2h+QffFoZtA
	 mBCEDVAxUxsvvgpeEMURAN5U6f4qEUYMgX0wbpFqtpICHybNUbZonskf/qKPXd8tyN
	 haI8jasrxZ4qmsYfS0U92PAebfw1uANc+TYhdfn8a1gV7e0ycKfyGsp5yyNeB9hwi/
	 sMB1/Mb9G0LCm46y41jvtE2tUKiIssv+Bxv+hDqUpVx8Bq0hlh3JKhkRYbAf5CcNTQ
	 eF9+cF/uFKPfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8345C606CA;
	Mon, 30 Nov 2026 09:58:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 10A31BF4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E9CF140072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0E_Uf02P3JzL for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DEC3140122
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=R1SiSlk/
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DEC3140122
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dn; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=2yISKXcKmUcqFtuPfsjvvXl54QvSLjcgWpigIQZ/wxo=;
 h=From:To:Subject:Date:MIME-Version;
 b=R1SiSlk/OpUS0dIzwEht28sZUJfYeZJ+Wk47mJ6hRDjMuxJP1d1uRjbQWhkxdcLi5
 Cx/6OrmaxYLCzseAl7RpCr7ZCQJ9amdik+y6zrK94YNATL38ScuDHr4P3dFEFd6n7W
 glwsJCAwOMaxYDTzvSztVcMeGX/2e93os0sQ0WtrtZzlYCwdONd3m4eV3/TcgI8MtF
 lbUXkUYoXoLuMOiB+60hSFl5wHd/1/V+QXeU9oo4Jt4xjgw8K0cbaWPilXqfGUqicI
 kcBLdO7Z6+Fmep+mEGBU+mO5WxczsZzCfvCV+JcivvdAV6nSCV8F0+z+6V07svfN1d
 2yRNQaxU+PdOA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:52 +0100
Message-ID: <20261130095825.2623265-10-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 13/46] board/compulab/iot-gate-imx8-ebbr: fix
 genimage.cfg coding style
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use lower-case GUIDs for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                            | 1 -
 board/compulab/iot-gate-imx8-ebbr/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 6b9dfd68bb..2409d4dd40 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -17,7 +17,6 @@ board/canaan/k210-soc/post-build.sh Shellcheck
 board/chromebook/elm/sign.sh Shellcheck
 board/chromebook/mksd.sh Shellcheck
 board/ci20/patches/uboot/0001-mips-Remove-default-endiannes.patch lib_patch.Upstream
-board/compulab/iot-gate-imx8-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
 board/coolpi/coolpi-4b/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
 board/freescale/common/imx/imx8-bootloader-prepare.sh Shellcheck
 board/freescale/common/mxs/post-image.sh Shellcheck
diff --git a/board/compulab/iot-gate-imx8-ebbr/genimage.cfg b/board/compulab/iot-gate-imx8-ebbr/genimage.cfg
index feda4c7c09..8811b7d818 100644
--- a/board/compulab/iot-gate-imx8-ebbr/genimage.cfg
+++ b/board/compulab/iot-gate-imx8-ebbr/genimage.cfg
@@ -28,7 +28,7 @@ image disk.img {
 	partition firmware {
 		image = "flash.bin"
 		# Linux reserved
-		partition-type-uuid = 8DA63339-0007-60C0-C436-083AC8230908
+		partition-type-uuid = 8da63339-0007-60c0-c436-083ac8230908
 		offset = 33K
 	}
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
