Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578F7606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XhXuH42y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fdJD7jo9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E45340626;
	Mon, 30 Nov 2026 09:59:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dHBT-FZhenel; Mon, 30 Nov 2026 09:59:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D67340600
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032784;
	b=I4zxvTac6J2qcTnyRLJjk2UR1waW3M3ByQ0R5ZVII3qEAvuUfbJDhiwDwtAJiU9dpVRH
	 uZM8YDdSGrjglnDP5klinjBr6T8du6uC5S3g/Cau6FX7+WVpayVI3mlH92GwhrKFpTVP7
	 80PJTTCD5i7u9mxPFEVyqYpEfE9ol93n7eGhX7a4/APHmMZNLYLMVfUFxs12ql8b/r3HT
	 NBcqj7EiKw5zGUMlVTp4K9WB60hI+UxuVzl2O4qyu7qVCmLicYnfgBR8ERJKIcHp2tZFh
	 GaVXcGqGc0EPfIcbvxqeGFl3vhC9loe3+aGg3A9CKUxbw1/jvkVA2YUGeG/HfhiEYCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fpaf/9Dbmp9oWJCW2c/86Rqn25+KlFvKE8WMUqlh8s0=;
	b=sllZ4GrtrWi/TqQ61I71qYxhqAno7YFZ0pSRy8HNPaXqsvLZnsMGyhNbYrO0K9Ifkh65
	 e49fqspCv865DmUm/co6Ca1YuyxCK8kGO/SOos1BV4Zv30vYuVCloWnTm/fIiQ4avy0VF
	 Ibk8O4bVpN2U/21KcZRUA9MjKyRwhaDLD76UcXlYBkMpKpgOwad/6mIDmVf1DfiDpZuU6
	 9RRUNDK4wSM4c2PPtXZ+61lGFyJHvddEwjZDRzs5djKZg8J6+d8mGi6mDm2oSHAEgNZXx
	 xNb8/luD8wfTSK9F6mwa4/9vrUwy+suxhKuOz7GXvEnXKl/Er9hZ/N1aQbBchq7XW/A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fdJD7jo9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032784;
	bh=fpaf/9Dbmp9oWJCW2c/86Rqn25+KlFvKE8WMUqlh8s0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XhXuH42yWPtAcAyI5LFss+ZXYBZxBO/CaNiVCtwz19Vxe+keiT1Bwh4p+ohnWCkE5
	 d/JMD5iUfC5TVmv5sTiUuu7Nf9SXzrNpZ2QjAT7Jv/LmsuS1iDaPzlXoWvvFZpCYI/
	 ayZbLbuZ3qB85Kex0H1DaOkdLWgsd9PMMvDvEmsVO2n+R9Z4E4TgnyX8acVzBaLW83
	 sjzrhv26F3Dy8JRkVGQ3DVk9f7FGBB2MC5AaAxLdd973LTlWxiX1/9fQpSfatKO7ZG
	 YECssVwof2V653fIC744cGe6Zdo3aTqvJXvF1dzrpf6FdKDkWeIn8PIa6Q/xuLyAqg
	 9RBFDXUpRVbLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D67340600;
	Mon, 30 Nov 2026 09:59:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C6EA49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 028D3405ED
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JxaWgfjYxBXr for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 228A84062B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fdJD7jo9
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 228A84062B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54k; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=SICyCONm7D1MESIQas2wyLcq/CMNrFLUMEkLq40tws8=;
 h=From:To:Subject:Date:MIME-Version;
 b=fdJD7jo90uOaQJmX3kFLQSqRNIew9IGyJgpDzjINmpteAI5f17xZuXcdTlRa/ntf7
 eQMBQh84Kf4MNU81SkcQgobbNmJuhjfsYqY5z1e+4SP2k5klTvnMtEtnsIX1l8I9xs
 qliLPhTXYsXxrYs11NDaiuPefqo9RcyBrqhdwm1LGJkujy+mg1ck5KnOJcG2+cpteY
 5SYm2rM3p6Zi67lmV11AZmBIK8atb6DLJQfIYaSQ8tzowQjrRGDtUYqRuib7sFEwn4
 CkYnZKJwf17Gj6CxFHbGvQeDASYIQloLbjVjlQJU355okcwUATuXlozDyDXQ8S8vD8
 5SFybGodZBC3g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:57 +0100
Message-ID: <20261130095900.2656857-24-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 43/46] board/ti/am574x-idk: fix genimage.cfg
 coding style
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

 - indent with tabs

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore              | 1 -
 board/ti/am574x-idk/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 77135cfc4b..4db5f636e6 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -52,7 +52,6 @@ board/stmicroelectronics/stm32f429-disco/flash.sh Shellcheck
 board/stmicroelectronics/stm32f469-disco/flash_sd.sh Shellcheck
 board/stmicroelectronics/stm32f469-disco/flash_xip.sh Shellcheck
 board/synopsys/axs10x/post-build.sh Shellcheck
-board/ti/am574x-idk/genimage.cfg lib_genimage.Indent
 board/udoo/common/post-build.sh Shellcheck
 board/visionfive2/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 boot/afboot-stm32/0003-Makefile-disable-stack-protector.patch lib_patch.Upstream
diff --git a/board/ti/am574x-idk/genimage.cfg b/board/ti/am574x-idk/genimage.cfg
index e7ab22f29b..b666978e53 100644
--- a/board/ti/am574x-idk/genimage.cfg
+++ b/board/ti/am574x-idk/genimage.cfg
@@ -21,7 +21,7 @@ image sdcard.img {
 	partition u-boot {
 		partition-type = 0xC
 		bootable = "true"
-                image = "boot.vfat"
+		image = "boot.vfat"
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
