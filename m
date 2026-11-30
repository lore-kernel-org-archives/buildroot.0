Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8476606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r/a0IIk9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P6M2qxyr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DCAB606F5;
	Mon, 30 Nov 2026 09:58:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hko5IpfxQN_h; Mon, 30 Nov 2026 09:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2CEF6606E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032723;
	b=VkXGt6jA1F2budCCWET3V1h8OfjmQoivXAijjWTUWWqEGjGr8jUvpKCfbhiGQxkGn+PS
	 QVtvL93jsaQ1pZXznViiMgFuifPRs+AOqxIaZCOwXdpBujG/OAlVf3HFIaaSAtVgPLpk0
	 NjhGZEsUw5ZuonblrK0RUY4fO1k6ucGVuVKBV9xQsIClLl9Xk7tzWRjGUS99pbDxWjZh6
	 fXn3Ym2PiB+TtXwZfEHG/I+QqOQp9kSQ5fvQGC4oQRTTh6c8vJBDMoLg14pVKmtEgiAos
	 RfCGrWdFNC3g6Vl/i1gfX9fbzNkrCJp/iYYo71kceIaG0mHpIxLWAHexlwkS66k/7RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q35w5qYpqRnwN+wO/C+RsWblE99EWiIgbOUElOLdSSg=;
	b=qL/p5kU2/dfFyhASkTwEobz+J205TfIDA39pND5smJ3COi6DuJsboEyAbtGGksxpBHGh
	 jlVjZzQPGTmr3eAywZsFAPlsVss6J440mqqI0mELl/as6BRjab11IgKzdv4m+K7SUvhfB
	 kpC30PRuRGfVw0k/PzGPSKkGywRwFS3hNpzIj+pjaK8jB2RtOEVY0hlb78LqqUoZ3qI2v
	 Sg6qalq8zn7sFE1oCmkr01g8Eq30t/EZ+WsdcfTWhAW6zxzVHsToiAa06MVTsCPPLKDVV
	 ZRyR5xKwxIs96CeMf/gEXuuygZhlrzby4NC4uO8o3EZvqYeZy5+T8ONiHcAjyjk0lZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032723;
	bh=Q35w5qYpqRnwN+wO/C+RsWblE99EWiIgbOUElOLdSSg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r/a0IIk99EgEv/jteIXXxfBnFqAM/RgsXo91Oj/al4/yND7Rs4zJsFv0wllFxqLV+
	 Wldf096I6SlfXmBM2dQPB8UppTGQHUxJzXklMLbueBJgUAvMU0kEk2ROedJ0VhchJk
	 bc9PMWqLIG+WYH/h3RnvEGIuGlUQ2zNoHnriLLd2jp3Sh0zP/hJ6ximQHrbNq+FbEc
	 e1LTdhEf6Di9xpVqHmKAY0iup7QdHtpM/6kQNr1leEt7v2zVehb9Jjj8DWYGRqHl++
	 A4YzvHInwBhzyjIlG9he8eNgc86KA6KGbU64Y+zTXLc5vsfyCKpDLoSRhiY1lDpSbJ
	 P5W1pGwJi6zbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CEF6606E6;
	Mon, 30 Nov 2026 09:58:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C67F49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F2DB8405E0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y1-dpfhj6_kT for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD1F7405D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=P6M2qxyr
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD1F7405D8
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dq; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=RR2sxBIz3MuSx5t7YZM/uPNksKn0V/mPXsPIylmGLHg=;
 h=From:To:Subject:Date:MIME-Version;
 b=P6M2qxyrP7s2qXgaSatN+H50Hz20Jijj0aL3bGSQBh0yfBqHJnOL0aOhpzLAVl/4i
 zn2iYMzRbKbMfwMABaqL8v67duZ3POvJJMTmw3evEykZaru0XNgEgX8zUpLm/G8hMh
 qyA1oyXfKLPkeGD4rTSFGkO6xWumEx87l1Xi2eBpwmGLikgfdAQ/ilvMfJmt7rzawO
 5T+NIjCsgvzm8AUGfyCZXnbWPoFi4kInVbhg1BpxYt1TvcLvpqSfMhHIig/k8Hxm8m
 SOZnhRuRlDUkivz3SI+8eLoEB/uRW8Vr3aJBY2dcFF2P7CEFegiUkzaRd4AJkdT5a5
 oQ7jwUStONvxA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:53 +0100
Message-ID: <20261130095825.2623265-11-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 14/46] board/coolpi/coolpi-4b: fix style and set
 partition-type-uuid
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

 - add the missing empty lines after nodes
 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                 | 1 -
 board/coolpi/coolpi-4b/genimage.cfg | 3 +++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 2409d4dd40..b9a7da93e6 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -17,7 +17,6 @@ board/canaan/k210-soc/post-build.sh Shellcheck
 board/chromebook/elm/sign.sh Shellcheck
 board/chromebook/mksd.sh Shellcheck
 board/ci20/patches/uboot/0001-mips-Remove-default-endiannes.patch lib_patch.Upstream
-board/coolpi/coolpi-4b/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
 board/freescale/common/imx/imx8-bootloader-prepare.sh Shellcheck
 board/freescale/common/mxs/post-image.sh Shellcheck
 board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
diff --git a/board/coolpi/coolpi-4b/genimage.cfg b/board/coolpi/coolpi-4b/genimage.cfg
index 826d899c95..4cbcd23198 100644
--- a/board/coolpi/coolpi-4b/genimage.cfg
+++ b/board/coolpi/coolpi-4b/genimage.cfg
@@ -8,6 +8,7 @@ image boot.vfat {
 			"extlinux"
 		}
 	}
+
 	size = 32M
 }
 
@@ -26,10 +27,12 @@ image sdcard.img {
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
