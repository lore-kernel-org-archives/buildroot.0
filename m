Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367FB606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IAtaUkX/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BEabK+C7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CFBB405F0;
	Mon, 30 Nov 2026 09:58:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hhfLuFmoGhm4; Mon, 30 Nov 2026 09:58:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C791405ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032720;
	b=YjYPLtNDtC2BFKm1HpvoyaqvcOUubgvMr71DB5DN5qaRuZnms/3xYUPQneiEvbVuPO0l
	 H1YM9DI5n35ETWARh4+0RB0afW/NLkolzBPavmfCFbBwYgSiaVJ1QsO77dPZF+sKHLDAn
	 5PK0k3j0Nl9kPG6+jOMpNO9QLJ5S3JsGEc58iQt8t+DEevyg2i+wOVzhhw6vSN0VZ+lds
	 Z8aGGvrnu++bPtoBD/apZd5ZmbHiKJmzIyAGLHszPcKAQ01zUP4euMfFItIiW0FTOhEuZ
	 XVNuuHbyvhbCA9X5Y7yyXXEf37BFq+SXspeGRw+DeHAx4uYiSdHTF2qfFjeFtI35ydg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bKtNXC0luG0uyiV64CAI8NtwOkczHe8+WYd8GWSmUAE=;
	b=UuJ/iT/qTDf1J4CtZLDinYwbJZPyzG2xkNuJoUBynaoAGCU6xOoiryO/kX8m5NCwx3tV
	 MzKwQ6FNAnpVGZYZCE+BbOQbaO8ADNj83toPpMZNKU0bIUgImrzchnn5/Mi2qoCLN8IuQ
	 y/OZrxHOp5DHcA34d11PClZKiu5UZwFIVr/JBvfVBB9hqa+ouI9VPJ0bXQiSD6ad7rx55
	 XIX/IB+Z1FJJ6snWfO0wW8qBcF+ki+5zFvXVv3HqQuJ11y2k9P39nxU/PuGBS0Z2ZZMGM
	 2QMR/hja3Fu1zIgCscGQgzwNyuagoIjuu1zJy1ruC5gwdtY6ySiRiIhsHC44pwO0Onw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032720;
	bh=bKtNXC0luG0uyiV64CAI8NtwOkczHe8+WYd8GWSmUAE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IAtaUkX/ckCa/Hk8VemssT4dYyic11WKYa4J6RIT1Rdp1gbgHCOfJ3BNKkKIDzly5
	 9oxydPkBpbeonYxPtj8FGZ0q1b4zbMimqK8Srvf6DpcoQVidJ4vIe0YCoTgTxtIhFq
	 /WMnuARC6nKnofL3QiHoxmgi7Ks56b6eGS1UmGmlbDe1sQy1SHI2rpdyMKFPuW9CbP
	 ZX7f/YdMe4LNKPoJl+oE/DMbT8P4htLZeulYduM6FaOZQoF1rzXwomc3wxRHFEsL8t
	 +6+VZRycDQ1eG3L4C/l8wbmJSDQkMYYmbrUsyQMZHsejOBeOXZz5k7gmg6mHRmebTy
	 T43+SHDOzGPoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C791405ED;
	Mon, 30 Nov 2026 09:58:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E00AE285B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C6708605DE
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aYL7Q3pB5g3a for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD00B60660
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=BEabK+C7
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD00B60660
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4e2; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=x9HLDr0XRYgcpgHREI4+O66GNIMeIOcKuZuCHCtge44=;
 h=From:To:Subject:Date:MIME-Version;
 b=BEabK+C7SMbbv0MAVS/YM8S5jZLrsE5ksV6nPbBKJBltvgNxJGAlbZ45H//plQG23
 Q5t2pZrz/EmNtp9ca6sMserQ03PNJ4FtCOCbjfUdC8gyt+m6JswvY+C8R0eRhjih1X
 bBOpkKV7u3etv9nYez/3O9qUnSW66QtpR3rB3b3TSMQSN9ub8XwjOhGGRe31of0cCd
 QLXqh0Wn5cRjw31qMe1i5xdiJUglkDTWErkFMNX7S5L9mylQ6BXCtRK5EngSjUSEcl
 GD35nnqzhYovwDYTeg1kAz1IdcU0BXAcPbo0IgZv+L0aWb/YjXZwOLFmjhR9c+bGYe
 NWDqOZNdFEk/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:55 +0100
Message-ID: <20261130095825.2623265-13-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 16/46] board/khadas/vim3: fix genimage.cfg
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use one space before and after '='

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore            | 1 -
 board/khadas/vim3/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 56b7b57b1d..167ff8dd55 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -22,7 +22,6 @@ board/freescale/common/mxs/post-image.sh Shellcheck
 board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
 board/hardkernel/odroidc2/post-image.sh Shellcheck
 board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
-board/khadas/vim3/genimage.cfg lib_genimage.OptionAssignment
 board/kontron/bl-imx8mm/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/genimage.cfg lib_genimage.GptPartitionTypeUuid
diff --git a/board/khadas/vim3/genimage.cfg b/board/khadas/vim3/genimage.cfg
index 1ceb5e4e8b..9815544bcb 100644
--- a/board/khadas/vim3/genimage.cfg
+++ b/board/khadas/vim3/genimage.cfg
@@ -19,7 +19,7 @@ image sdcard.img {
 	partition boot {
 		partition-type = 0xC
 		bootable = "true"
-		image="boot.vfat"
+		image = "boot.vfat"
 		size = 64M
 		offset = 2M
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
