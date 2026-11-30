Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFB4606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SO2Wd4gI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Dcu+vq+K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15B656069D;
	Mon, 30 Nov 2026 09:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k6DjKgh-08-3; Mon, 30 Nov 2026 09:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 402A160660
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032712;
	b=CFHgM2MImnUdAKfCmqCfxlF6xqLGp8CPYRTEm/OEcYC7SU5K4YvKK9nI6IKNUH1nYu9y
	 jXb9JgTh2TF8eXakV/fSm4OfAtsLe7ZPLwApoxTyLMrg1O1W7c00hdFALlV5t8w/7vI8I
	 BbGEimaco4IlBUWFM4V3/fxT722GoEMio4dU3Oyeva9qtvMQU0vurYapsYaH/5fBR86ao
	 Gp2L26czsRtT/sQztBG9kNgUFIVNUPTsZmDNdU9gFzE12MYUjnOWNefbgfq1MboErtCak
	 1FrY9Vm3ypJAD2fQVNrlaTMc0l72bBdvjULbi2Lytq4XvgphjJUH0CbOuwVSLIlAOBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032712;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=89n+ZNodaQ16nJMkulW7U7x6DDburJx+XfHDoVutEl0=;
	b=FKiy+1BC2j620xD/+7beXgcCWjN3JDa+rZhREsL4MPQGN5lL78IbIeB9h73Z2nUMqBfp
	 IpBDfUbHmnI8MDqpeI9yc+cDbRALpZ6uZn04ZhX3QFQRErbt0fCUQYXHS6bfMVtqbsABq
	 SSsWIj8LNjEmOj5J7FWIex1HiERgkbW4O/rQ8JAAEVgtbqxUPnIOeW1VCv0at2Ftf+ix1
	 XwSQVPeQITEUsijb8x9QilCPup2QzfAMe7Z9gwOrViLLG9m0iz9htBxbxER1WHafDRPla
	 YQn2PTU35xVxcA29L5+8V+cS1TN7W9cyiG/vO07AryyfX27vhVkkZS9sfDiiMxumMtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032712;
	bh=89n+ZNodaQ16nJMkulW7U7x6DDburJx+XfHDoVutEl0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SO2Wd4gIiITfyeO20eWEbe5VYHrvNxxKLwFwrLvv96l7jT4S9BBqHyHP/e9xbQ32s
	 OhMjd/lKJZKYg0baqi/UvocPYoKoAyyxG59yFl8jtz+VQ69bWTTV1Sw4o90mmjeMbk
	 D4tZTXDaH3qfQRZQ9GUXPqADMlMYkkhb6sHU1/Sy8gvCff8c7e4E4grAdh1/fsuijy
	 NzUF3IuF+o9Gn5QIQOh0K1vJ2WIcB7XiFd4Bs0is9jUXGZ6eNq1DhV8tKH5G/mkPEG
	 zDhtHM6Np5KMM9mEzoL529V/Pup/lan4Vt8XCjfCOhMxoVaWe+4CTgCAO4fZSrIgbj
	 Tb1TDzkay6mAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 402A160660;
	Mon, 30 Nov 2026 09:58:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CD3C249D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B3DAE40198
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NWnhcmz0_Aox for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AB74940064
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Dcu+vq+K
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB74940064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:27 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dL; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=nq7idDX1usGSu33ghwywDRddprduIHtfNfHJQ6lbTG8=;
 h=From:To:Subject:Date:MIME-Version;
 b=Dcu+vq+KcM1mSxSdA8EQB3gPtnUpB/EwIAp1c/RKU05gyis1+HJp/YoyGYrQ1gcUl
 3hJAn3hi/zI8FCvegVtRcaiKa20mllgTxj0Cj06eK6fsnGulv0np3IQAPslVfLLWbl
 rkRAb/PTtPhURK5NkLQ4/mxw8wGbWXpbS/zaRN5yo2vJ4mbMrCD59xMEAr6zJyhbyi
 1JgSnFm3yYk6ChlQW/bJor21GNqZ9q6OSMe/Rs3RJCrayXig3KQOimpJbZzH9v4pOk
 gTJpsyPXHNTELP9lLG9sz3K746swXpC7/yX4nIhE5laJ5fWXGJIgTTlb5zTXMny0hI
 hU3Rtyt9RR6tA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:47 +0100
Message-ID: <20261130095825.2623265-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 08/46] board/avnet/rzboard_v2l: fix style and
 set partition-type-uuid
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
 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                  | 1 -
 board/avnet/rzboard_v2l/genimage.cfg | 3 +++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 8cda23284a..9ee18efd17 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -4,7 +4,6 @@ board/arcturus/aarch64-ucls1012a/post-image.sh Shellcheck
 board/aspeed/common/post-image.sh Shellcheck
 board/asus/tinker/post-build.sh Shellcheck
 board/atmel/flasher.sh Shellcheck
-board/avnet/rzboard_v2l/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
 board/beagleboard/beaglebone-qt5/patches/linux/0001-keep-jtag-clock-alive-for-debugger.patch lib_patch.Upstream
 board/beagleboard/beagleplay/genimage.cfg lib_genimage.Indent
 board/beagleboard/beaglev_fire/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/avnet/rzboard_v2l/genimage.cfg b/board/avnet/rzboard_v2l/genimage.cfg
index 94f35cb360..765dca2850 100644
--- a/board/avnet/rzboard_v2l/genimage.cfg
+++ b/board/avnet/rzboard_v2l/genimage.cfg
@@ -8,6 +8,7 @@ image boot.vfat {
 			"uEnv.txt"
 		}
 	}
+
 	size = 24M
 }
 
@@ -20,10 +21,12 @@ image sdcard.img {
 		partition-type = "0xC"
 		bootable = "true"
 		image = "boot.vfat"
+		partition-type-uuid = L
 	}
 
 	partition rootfs {
 		partition-type = 0x83
 		image = "rootfs.ext2"
+		partition-type-uuid = L
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
