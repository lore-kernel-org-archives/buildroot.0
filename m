Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59689606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d8PqWGdT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=S/ySVUNO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3388C40600;
	Mon, 30 Nov 2026 09:58:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id taWlaRXpsWbZ; Mon, 30 Nov 2026 09:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 39ED0405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032730;
	b=aG4xPUBXqqpgIbZUmch5dP4mgWP60+K+N2VEryHqnc/xmaMgl+8q4kJXPUJUV8Xt+lVP
	 SWYP5BQ+5HFcEXexAdM/cdHC0ZdOxvNst+dMbgPUeCaMsaYDYudYGZJpaIpp9TqgboHtl
	 +HdjgYsUb40hWQZ90ke29vWLkpMBhuAxpL24HHlbQ4pPLBpOj9eQf9gcutU3g11enrBVo
	 aAKFH9CDhtmxs9PiMWIm35E2h49me1oPc9qmt0qVbfcU82eBC3S2PK684LqHTMzC/2uP0
	 ue3qi5+6QnJYUS+IKDV2lLUFlGZRIqln2Zw4mp45Pj0V4i0vuMVwEh3p0xj5qtw4Qgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bGEmZT1REbaSuGpg2NEnm5QPbhJSzD/cadrHZaW2xEM=;
	b=DEdLC48a2hcCthiwN+yg8W86XbljOCcfn/5GTm7z/DaN88UJf8UoJalAVA+Cxh3mF01S
	 MAAYGD0rd26IZazFwBR2SSP4cEh+gruvL00AIyG84xQCjAm6uMwlRZEUWD/PlU9mxIt6N
	 STFdJVJpaynJTVVINSsiBVOX0NGkVprK+8LwOaXEe+DoIMQBi5dDmu9+IF+MTqPvmcD1J
	 BWr1cP0IY6jqLHfNX+9pdSytz8kXYRXrm+/Us3nltSJeih61jwI5EtVbyLpzcod5Oa04/
	 9clb2w/kOWYIiILrPjJe1NF3kik+HBYk/IM79t0AaDLZY818Ra/eGt/pZPFoLw+Ttgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="S/ySVUNO";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032730;
	bh=bGEmZT1REbaSuGpg2NEnm5QPbhJSzD/cadrHZaW2xEM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d8PqWGdTIQpoDlvh0Skzj2TDikIboE4FANKac7VLDfAKweYzNddFgJ81aCGeowE9z
	 l5q1Y+GXk1vuUpy75O3XXovhuB+fquypkobchSeBE2zQYhvWoFm3n0TmCX1uPaJRuy
	 ei2VuvJOxKGnMDLpUFgoJsLY4T4EB+PibxvwKDqmA6cxlVjgQ4DtQ1WjB7M49Ase6U
	 TST346o72HWbBTEUmGB8dhcUJTHzUuBcuc1jWpB8OU/ixLjBUIgTPqDHkcRBn3TcC4
	 ARDtCxUDlnX/CJzYfNyW5zVpPsHVUGdUf0s7Mmd0sUQEIS7E/RlILf241GWT3iY6xO
	 +AzTkJfiX2R/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39ED0405F1;
	Mon, 30 Nov 2026 09:58:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 12DC4D41
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EC5CC405E2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6V_FF9km_0h for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD39B405E0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=S/ySVUNO
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD39B405E0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dS; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=N0ly/jk362NdmOCmv19epCG6JajZPw+e6rnYw8FHBEw=;
 h=From:To:Subject:Date:MIME-Version;
 b=S/ySVUNOWDOQ64FRpt1xP+jfeLKnX/HCpVurwZk73eeTbnHpIpdvoh80l8jlAfFiO
 W1j57N5So1hwQLv036TU1TeZP9VrPaeVMjaEjVRVmboc+LaWqdyn2AIUKTWDZAn4vw
 uGVp8kw4OdaCPHUJVByjHczpUzxAosPd9wNSqExb+h3cRkOq5EZDYuggEY0NPbq4Rt
 /Scm5FXwcD5AaGFmu9e3ozui0651HQYFJS4seDY2KoVY0Lo//J2yJy5rCyqViYKewx
 wZvwW4bqQgfXdmMMMum2knpwB+v0pOP5hbo0siPEujy02kL3dP1EF87gg/tPSySxqj
 PkKxamoa286AA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:49 +0100
Message-ID: <20261130095825.2623265-7-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 10/46] board/beagleboard/beaglev_fire: fix style
 and set partition-type-uuid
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

 - indent with tabs
 - add the missing empty lines after nodes
 - use the genimage shortcuts for partition-type-uuid
 - use lower-case GUIDs for partition-type-uuid
 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                         | 1 -
 board/beagleboard/beaglev_fire/genimage.cfg | 8 +++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 29bc4b7dd3..dc1e93b851 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -5,7 +5,6 @@ board/aspeed/common/post-image.sh Shellcheck
 board/asus/tinker/post-build.sh Shellcheck
 board/atmel/flasher.sh Shellcheck
 board/beagleboard/beaglebone-qt5/patches/linux/0001-keep-jtag-clock-alive-for-debugger.patch lib_patch.Upstream
-board/beagleboard/beaglev_fire/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase lib_genimage.PartitionTypeUuidShortcut
 board/boundarydevices/common/post-build.sh Shellcheck
 board/boundarydevices/common/post-image.sh Shellcheck
 board/broadcom/northstar/post-image.sh Shellcheck
diff --git a/board/beagleboard/beaglev_fire/genimage.cfg b/board/beagleboard/beaglev_fire/genimage.cfg
index ef650704c6..7b2e84e857 100644
--- a/board/beagleboard/beaglev_fire/genimage.cfg
+++ b/board/beagleboard/beaglev_fire/genimage.cfg
@@ -3,13 +3,14 @@
 image boot.vfat {
 	vfat {
 		files = {
-			 "beaglev_fire.itb",
+			"beaglev_fire.itb",
 		}
 
 		file boot.scr {
 			image = "boot.scr"
 		}
 	}
+
 	size = 60M
 }
 
@@ -19,17 +20,18 @@ image sdcard.img {
 	}
 
 	partition uboot {
-		partition-type-uuid = 21686148-6449-6E6F-744E-656564454649
+		partition-type-uuid = 21686148-6449-6e6f-744e-656564454649
 		image = "payload.bin"
 	}
 
 	partition kernel {
-		partition-type-uuid = 0FC63DAF-8483-4772-8E79-3D69D8477DE4
+		partition-type-uuid = L
 		bootable = "true"
 		image = "boot.vfat"
 	}
 
 	partition root {
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
