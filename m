Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A9A606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EcV2Ywwm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IN+AYuXb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C245A6069E;
	Mon, 30 Nov 2026 09:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qufc7Xv6ITJ5; Mon, 30 Nov 2026 09:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E58BB606C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032738;
	b=oFdKhQGh9xxvoKvL2YyRCw7cU2KOvRtuu5QqhNILWXeBG751aCSUSyz+S978pQQouQzf
	 /O9hTz3vkmiBG9gkTV95LtvlV0X7bxf2qQhAtNGx3gev2X0grdMcfbJm85KIM02649Znw
	 SwqupKBvPdnnEWQOlmXkARyrh1k7vbpL/JqGJ3krmr++urXFS0pG88iRP4UNWsp/Bhxnm
	 8nR3O1nvbtYI/H+N12xu64/1h3zscd2PNEVc1Dh0H7OHRliPqov4ExaoL7r6X9Dey8VEL
	 z5YA8wRYyS0Pk2eDUi3mm5mgK5smzmrDPeDnIr8NGUetxEMK9UJKaoLAZ1gzQ2p8vWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2hCrfB0jnt6yHU+jHNcMJr77x6FuvqgKMoxYF4pCV/k=;
	b=rmoQ5mXkDm467gIOBfWCZ71MIZyhbF3h67Ozt+NavTkfELnVdZv5vlS0TPKkvj16lZdz
	 vz2CPJUImt8SnnZQLzEGr36bxpBbBWyTAgK5w0e2BUifDLzUDpxZi71jLT5EGRM2kHO0T
	 PsHkr6O15WFp3VQ+2uIt5oKavTafmpkwXZDI8FaV6cXuTT7PPa2h78mSozDkubDt0wGue
	 IKTHcHyudXnOZggRp8WH/pOJQRenNQuJoGQUWEgPCKvfbYT+ox3wflQ/HUmWSIP7e5Fj4
	 cEujSUCD+H4qHia7AVy/Ps0T5Y/zShPauLIkKjAoWcPYH849Uws1/S6dzpJtT3pSXPA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032738;
	bh=2hCrfB0jnt6yHU+jHNcMJr77x6FuvqgKMoxYF4pCV/k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EcV2Ywwm2oHlbbgBbeHA4gD53Zv7afdS3HjLJ9LK885SC9pY0ohyk9XGowhMeYawJ
	 MtrnFnIIsSg9T8CrxxUhPcZ8WLepHqUAc3XqXINnXUDIA77RGvGnvv9/LKSEdRr4un
	 KkZKymxrolWn32kwXsRbddl4H6yS9BPAlP0GE3mnF0gX4vqtJ5mmRkqdQ1NjPZO8b1
	 JXxJ2bND39CHo8FAXGOHb+pcxJj8W48sQxO/BpMZwp02fu34qKynRhi2CI0BiQjbz+
	 L7dyrSgZPJxq+pRIN61C4jQzu9HL0ZbMFoU+5fmwW4fZ46BN0je+Vq4w6X42Fie3M2
	 HZWo7+3ku2wdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E58BB606C7;
	Mon, 30 Nov 2026 09:58:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 32F84373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2317E405E2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tohGpFQg6B_j for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A565405E3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IN+AYuXb
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5A565405E3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Txu4eD; Mon, 30 Nov 2026 10:58:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032707; bh=aFb+sMFs6ZUclGI9q8HEGfOveVFbQOJ7wvXV0WyjVWQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=IN+AYuXbldGceE66CJo471WuPcocCeS5JZtB8dAejhKOiCGJThfXJ47iVuC0Gr7Gx
 qafz0LxnSVM+f4/8CMPP7XGoy6HKYbdcTnSHV1TocKuAyxdjdh5nkVGtMLinD2g4Jw
 /5165YOv+HLu+jano92zmrAd93USEjXH94Kns+GTBFHHyZHqmNWaaS2Toc97hWFPsw
 TW8CufkOd1IIKLbg8gVY1SbicjYOWVEBVxpguqruAfKVAdPiMWJ1xS5L9fUKvXBFSB
 ctLYCCZQFzWBY2/Ws/WoYohbajqvNF5BZWmcHWerpDNFNwVZN9snCElfyh4d4SEh0d
 NmrjXzGf8MAvw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:58 +0100
Message-ID: <20261130095825.2623265-16-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMpxs4keVr5ZCW2NmDqn42l31pV+4/ITNmfMqJ3FhGqyBbmCNjnfNo9Ju++Dj3k2AxbRw5qU9WmS3tTEDOT/HbyHlBHl8v//SzdujO3mfNukKRaEt1HP
 BJITWqdkGciKNwrQq8Q2feZBQTtjcusGt8DP9iIPcvibv2GqAQzx3/GZhCaBnfT9xTDoDRYnObGMFJp4FDl9sel2JL8K8Xh3Q6+3AxHe7ULUaz2AH18kfOlP
 WkpwUyJC1+0qxVmLCNxQ2zwrnwIoTasoR5t0f7f4ZvyUMaRYbwZl5TK83hmLqGkQ
Subject: [Buildroot] [PATCH 19/46] board/lego/ev3: fix genimage.cfg coding
 style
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

 - add the missing empty lines after nodes
 - use KB and MB in comments

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore         | 1 -
 board/lego/ev3/genimage.cfg | 3 ++-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 6383e260a0..a84d553959 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -24,7 +24,6 @@ board/hardkernel/odroidc2/post-image.sh Shellcheck
 board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/post-build.sh Shellcheck
-board/lego/ev3/genimage.cfg lib_genimage.CommentUnits lib_genimage.EmptyLineAfterNode
 board/lego/ev3/post-image.sh Shellcheck
 board/loongarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
 board/mender/x86_64/genimage-efi.cfg lib_genimage.EmptyLineAfterNode lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/lego/ev3/genimage.cfg b/board/lego/ev3/genimage.cfg
index 3eaf3915bb..2d4e372abc 100644
--- a/board/lego/ev3/genimage.cfg
+++ b/board/lego/ev3/genimage.cfg
@@ -13,6 +13,7 @@ flash nor-16M-256 {
 image flash.bin {
 	flash {
 	}
+
 	flashtype = "nor-16M-256"
 
 	partition uboot {
@@ -34,7 +35,7 @@ image flash.bin {
 
 	partition rootfs {
 		image = "rootfs.squashfs"
-		offset = 4416K # 4M + 320KB
+		offset = 4416K # 4MB + 320KB
 		size = 10M
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
