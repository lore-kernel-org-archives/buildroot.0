Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF1B606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ooXB3UZm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Cz9uh7GQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B106607A1;
	Mon, 30 Nov 2026 09:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wygS3_kvYALp; Mon, 30 Nov 2026 09:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54D776071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032775;
	b=WWoAOeql21lTOMGdjtjP1JqI3IbZZoz3SsTWM/Id86tCAsk+ipEO//LOLX9nLqowNG0I
	 l22arKZjj9ajO0I48msps3E9C3CuufkGaY3r87kmLgJ8PJqy1JD2kfopAOUID9/Yohy1E
	 fOvxy6Ybk/cpXf0Wa4yJ+CZkrjuAKxLSlSTiIWKMkcCIsDZfJH1TFEGrhWYmcP/qp67XO
	 Jfowt+fX/mrbCaQQAqe+4Q0d1qhMvETseD+cjM/mZdpc+p5QbVOcfJMFNjPJnC49mb4BA
	 f3qo3+KSAEya7LnY8t8ZVVsC62fjJ54It1Pl+R30N5Adfc7qeVzTiE8jU11CHgGfFlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032775;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0mSSKz/agEyuSbyWdRpZTYTPWOI2U2j4tHiJjUbicJo=;
	b=KvqIxnDfxYxoAAQgWeGViJdTTOmtlNTsvmSa3Zx1Sjg/YildLZ4GRE1kKTPtMGBzKkCr
	 v+fyJfaVsJ1kuYjfWC5URP5vICmVTI9AXhbqjsXhBSiTpOLdWRpcWVw3m+re6cquWtpHj
	 PygM7GVBWaF47xzfxliquPErGVrzHnETK/yW3sMMyhbx2DzNXiTRB3sW2tq8sPRm7Raae
	 eBw/NZiYfmbF9UWTgnWd3HphFEgnw7gOn0RktHSuOtBlDTrtampw7UBWig7NLlK3F75ST
	 1e3pLFE9milSUMgOyHt5Du3hiJNp9PVBKjt4L488vyu+iXisD+gDHv7SwvIFatsx/aw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032775;
	bh=0mSSKz/agEyuSbyWdRpZTYTPWOI2U2j4tHiJjUbicJo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ooXB3UZmwExBaUSL3KtXEzszARlIxlxblvaUega5QiD/BYRutegI9j4cILXMTXFCT
	 GgfJ1gMiaXhXtNHGaMilU2W3BRE17rW35z/E3g9na2ByVqx6KSgNhgQvVSje5b3Y3n
	 l8HehNVOlt5y9VhadLQIQQpFh2B5MwpVEXgGws0whJobtrTZnwwFOO8h4c5P8QmuJ8
	 VtJanwwDfNoMfQmce15EDsQev5PjRdmr/ToPZlalaqbP0qWsuAPK7Kc9eJKndFF7r3
	 4q0CxjByJUIklp5wmQ57kX5oVZrRhuV0P7huQ4BR6IslPT2PgmnOlbRIz/Cewc7KUJ
	 /sBFeirCmYPLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54D776071E;
	Mon, 30 Nov 2026 09:59:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CD8B8373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BFEF640064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lyuKhrT186RL for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DC76A40072
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Cz9uh7GQ
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DC76A40072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54N; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=B5mm7UlCyCl8sPb6qi7rduWpZe/imXttjI7yFLuG13k=;
 h=From:To:Subject:Date:MIME-Version;
 b=Cz9uh7GQaGBSmpYbb3MaeAmfMZb1j4oJMqdEeR0gtFp14pn9z9/FQT/46xAJYrNc9
 3zNDPnJS9PWFzasND0+mmnoy1dJwTPN7cr8bouwFNC4QNZRGOfz0eY/ym1jPpA5q99
 11BRbgDIaxT8c+yAEqlXe7x9M1lMtqyhtFcqwHUTH82LQWJAV+Ojdn0esaxm4YoNTQ
 OmtbQX18O0lTSO6yYOYhrkXPHIvdsLcCQhGIUu83SRjr4JLJKm9zjBEXJ1WwGEbBqt
 WWsN8MmXjVfcodQ1AUF5f7ZZQmtxnt0SzBu96qc+0PUmEsbt3dD+iS48hHWzKt8eIM
 rrW3KywnmRWSw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:55 +0100
Message-ID: <20261130095900.2656857-22-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 41/46] board/sifive/common: fix
 genimage_sdcard.cfg coding style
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

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                     | 1 -
 board/sifive/common/genimage_sdcard.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 3efa161c9f..18bec83d28 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -43,7 +43,6 @@ board/raspberrypi/post-build.sh Shellcheck
 board/raspberrypi/post-image.sh Shellcheck
 board/seeed/stm32mp157c-odyssey/patches/linux/0001-ARM-dts-stm32-fix-stm32mp157c-odyssey-card-detect.patch lib_patch.Upstream
 board/sheevaplug/patches/uboot/0001-Remove-redundant-YYLOC-global-declaration.patch lib_patch.Upstream
-board/sifive/common/genimage_sdcard.cfg lib_genimage.PartitionTypeUuidShortcut
 board/sipeed/licheepi_nano/genimage.cfg lib_genimage.CurlyBrackets lib_genimage.EmptyLastLine lib_genimage.EmptyLineAfterNode
 board/solidrun/clearfog/post-build.sh Shellcheck
 board/solidrun/macchiatobin/post-build-mainline.sh Shellcheck
diff --git a/board/sifive/common/genimage_sdcard.cfg b/board/sifive/common/genimage_sdcard.cfg
index 99e3525a8c..93355eaea9 100644
--- a/board/sifive/common/genimage_sdcard.cfg
+++ b/board/sifive/common/genimage_sdcard.cfg
@@ -18,7 +18,7 @@ image sdcard.img {
 	partition rootfs {
 		image = "rootfs.ext4"
 		offset = 4076K
-		partition-type-uuid = 0fc63daf-8483-4772-8e79-3d69d8477de4
+		partition-type-uuid = L
 		bootable = true
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
