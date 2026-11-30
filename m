Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822BC606A325
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Geq8Tnt6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cOIO8jAR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 599804062D;
	Mon, 30 Nov 2026 09:59:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhgvq2tqD-Gp; Mon, 30 Nov 2026 09:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 64074405F3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032748;
	b=OA55ToMPjI+1F8wIOUy/4PVcjgaeYMe0IrikKpq+FT35dloxKV1J8vpxgk2DmZpuyU/S
	 dNrsHU50V4bY7lBZZdP70Nx4/FItKaw40ft9K8h2Lk8eDEuOQM3Yq0D+sqkmFAAnoQ8ai
	 /V7UMPtxtpjkSRiw87OtOQfvE6gc3r9PyImTz8jJQ62W5MiZIPgHMfZgg1YYfsTj6rq8j
	 duwMrhMfiE8x13YOeo+wHMtSw5hszl5NQtmNT4noC2FpBZnQHq557pUW4f9NdeLE12ap4
	 1utS0HkEOgfomozrQ4GPTnDbHHF8eL+vYntQzzJT6wdSaLDVH1RRubw27O9N0DAutyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032748;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TF6UFySgD1MDxcj+kj+p9jISzbnDLFZj4XsK+9AYJFs=;
	b=FEr9pe+/NCrXA7M6ef+wAl5LwwfngZ4lYQ8goyn1dF0/jpy783mrs7M0e+Mz5AHosDxk
	 CM6JIqMe4Bw1ocIMfhlXmYJZmP9gEcZ8BSVeW+mDGFZftaxPtd7zVS47f6HkyJLOZUwDq
	 s0nBr1AqAHeQUhQ8zCtsa49mswo8vvMOwoN3yCcmJduP8GOAFuKWi20WKC/qzxVDCE59z
	 UGigIt0qGXvv18C+2aSQjT4kHU9SQxZ01k5R2S1AIDO0crvxZqaBJ3+/Jv5jwmHGC/bNT
	 e+HXmZ9uruvv2a7ggNQAqaozSsH+8+DXkbsw4gTR9Vhh5HgIQ6XBDCNIYihv/yGIAjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cOIO8jAR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032748;
	bh=TF6UFySgD1MDxcj+kj+p9jISzbnDLFZj4XsK+9AYJFs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Geq8Tnt6ptPie5qKIcIdyGxuUkCJltOO6qXGe6F83grMVzyfnmcpGb2r875HdDAKk
	 GIglgYoFbCbmwJcSWb+PM1V/hzGUTr8UnLG2DCjmh5DAQCqQTpXx1vBhvcv8h62LhP
	 anZ2bbgbeDD2PzKcjC6ps24VJxcKZdxMmq53LcnVdtyy6eIR/1v88YeK4Pl3+GcCjV
	 WvnHu6WQt12059WYC6uRUHawfETo02eMe3gdV9AtxrdgYre3FASgR+iZKT2Dn9EY84
	 5qtuFY34KDk53vKMF0TXOcqHtWkaJepUW4pDjVAiT2qq7HeRm0x3XKQNdQxN/l0bXV
	 wVNO/ByWYIFVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64074405F3;
	Mon, 30 Nov 2026 09:59:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D54CBF4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4EB8640603
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UfsOvDK3AkVt for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4CCFF40600
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cOIO8jAR
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4CCFF40600
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA0xu4xA; Mon, 30 Nov 2026 10:59:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032740; bh=j+I9wzfCtQN/5H7/xvT3D1mpnC1zh72lTLSgnR0Zikw=;
 h=From:To:Subject:Date:MIME-Version;
 b=cOIO8jARaa/0PM4nqD1Iatl8/9xr+S+cDdRyrBcEz2VMY6qGznP4cZ3jeUHLLAdFp
 T2bOj8Z+PclHUbj50ijsSbaN/LpU42mALnTz6oRjwBkXM5L65VgJ3q0q8gXrxLJT0f
 0fl7JXyPVkCrgi6t6EYWkkA6IsF2Va4WvUKrkh9e1tieoxfUt3A0LE01e1le2EPsXg
 NxpXt826ECXCjDuANTnEJBNr75yY1tKGel+DdOd3bAoYjyG8f2+qnmNAZpG68XW4Mt
 dEi/HAbhmoxNWZyix9m59fkH9yLlnpvCkvxanWJqoCnI1w9XGNdUZ9teAxwaM5OH6H
 xgmXJD/Wc/OgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:36 +0100
Message-ID: <20261130095900.2656857-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJEZdYcG8Mtf124ufLd8tIo5UkV1EqbRD1uaRwqJ/FlEECRpeuJxpGAErjpSAn6ConIHpv1Gd/hwI35p6Jmd2xlqXXq/1UqFBVmYdTvj3WzPquaYGyXN
 6CaEmR/d8+3HBwNp5+Zy/bcm/QkVxnSQtfqFQ0DPzDceh4dLYpLUMcqkMpgIZzfMrYMQKKB9DwFB/qHL2NYVem5dvYS61yDAoVMCOMNvDEHdT5+7TBDe6v5q
 GugRdAsOhwm7zTb2P5zOTpR/pruEO6uEXh6pBiO6lhW0qvVk1pEiQrQNDUdqvEyG
Subject: [Buildroot] [PATCH 22/46] board/microchip/mpfs_icicle: fix style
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
 - use lower-case GUIDs for partition-type-uuid
 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                      | 1 -
 board/microchip/mpfs_icicle/genimage.cfg | 7 +++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index a77b4b47a4..a1a19a21af 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -25,7 +25,6 @@ board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sy
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/post-build.sh Shellcheck
 board/lego/ev3/post-image.sh Shellcheck
-board/microchip/mpfs_icicle/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
 board/microchip/sama7g5ek/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/minnowboard/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/minnowboard/post-build.sh Shellcheck
diff --git a/board/microchip/mpfs_icicle/genimage.cfg b/board/microchip/mpfs_icicle/genimage.cfg
index 9282c9ce5f..2ed37dbbd6 100644
--- a/board/microchip/mpfs_icicle/genimage.cfg
+++ b/board/microchip/mpfs_icicle/genimage.cfg
@@ -3,13 +3,14 @@
 image boot.vfat {
 	vfat {
 		files = {
-			 "mpfs_icicle.itb",
+			"mpfs_icicle.itb",
 		}
 
 		file boot.scr {
 			image = "boot.scr"
 		}
 	}
+
 	size = 60M
 }
 
@@ -19,16 +20,18 @@ image sdcard.img {
 	}
 
 	partition uboot {
-		partition-type-uuid = 21686148-6449-6E6F-744E-656564454649
+		partition-type-uuid = 21686148-6449-6e6f-744e-656564454649
 		image = "payload.bin"
 	}
 
 	partition kernel {
 		bootable = "true"
 		image = "boot.vfat"
+		partition-type-uuid = L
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
