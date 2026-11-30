Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFA6606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fAXH4vtk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OrPGtGBM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BE0160716;
	Mon, 30 Nov 2026 09:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BC-K3HydweUj; Mon, 30 Nov 2026 09:58:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38B7B60709
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032728;
	b=AOBCeKGDusxxUq92/EePjlqt6wsOf0pkiTe795m2ZO9Hb2Ck0QZ1LJKmHfeGVjbzbnDG
	 /ffHLYBGckCWGndG1XRgyhWGjcN/+kkUkeRRmv7jwNTlOc1nrDR/M1A00wHk0CMSrCsgz
	 +KGoLH7STrMofho2dL4pO1B1hXChsg5KMDe6IbAoY821SefweXGlrZ/Us2MqWkzDYNuYb
	 3ThdgvFGrJVvQRQ4kP+moAXMgDrJrDQAn2YMnIczxvIMJ4n9UXNLnHPiLXxKIbcvLIuiV
	 mrSpgCGt8zAm/DDRMq06pozqUgRM7DU1V9SlTZWIHXSrByieuVI924LYLjOHuMVIf4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=THQrxFVsD1G1f1/4l+JbtxsLxzyz+9x//wYmYGEyoYE=;
	b=fYzSxPa48L4SjsVDIOz1uKLeS6g2gEVKgjvJwFTyZhlJu1DdpGXe/smjoUnlEuUuj9Wy
	 aCiqNUIE9LlrMCITaNvQkHzVx9Hwg5ovtbVIe+kdODchMTpRtfQx2cuPO3JLIlDxGfesa
	 Kdga4bkzsyZ7+dio90gYGuIcqEhFr7KFOAdbRt/9RNOF4NPnPJ3vMHLIaNf8fRaoe3N/P
	 N2kvLIgmVvEzHdDpth63feoMkYQFY0U+WYw6mWmL7QQijSrc0Pzi4rrOmgNWojYnRoRkt
	 CPNFbzQyjOvnuuFZJokwmI4j0KnjTiM8Kb0xrtbnXUDelyicBcTrpavzEMzgCyShQoA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032728;
	bh=THQrxFVsD1G1f1/4l+JbtxsLxzyz+9x//wYmYGEyoYE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fAXH4vtk3jAexv1vllV0LzeKpBsg9ZgBZU825z908SD5RW18kEdBl9Y3q0MP7sXCB
	 YcZb1cfASySGpR+kv49GBzoKWMRXmV0Zyc8jLLKl1pVrCXfY0xNspukHpBGBmGshYO
	 JHT3AdukxwZr3sWGAKtd++6sx9vOenwVHvWTYy/9rhs+jc6AhlrVNkWDW35PEj0Snv
	 kwDs+Zm8hnVNopTVilo2TdiHnJhadedx8oM+uaVCoa++lj5C7YZ+0j7r5vfhcWTVCx
	 HcRGfO1gFp4662YbxJQIdnmbtmndbSTQW8aZwaZSji7ax0vNU9C2ruqeOS4rdji9N6
	 PuU3EpCU9Cczw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 38B7B60709;
	Mon, 30 Nov 2026 09:58:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4224E1184
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E7B28074B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQCelhJQTyCG for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 073BA80BE2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OrPGtGBM
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 073BA80BE2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4eB; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=AZ3a3pfkAwLzypgOuGaelmHqDO7UxVZo9QpUXzOoTpk=;
 h=From:To:Subject:Date:MIME-Version;
 b=OrPGtGBMXwtsjBztISkApFIu/xBIBDyLm6al6GxNylg1/T386Ojzru0myXWE//aYM
 xHt8UxaWX3gDoyZVP9xxwxnPrLhV3Z0OcI3rUDG09KcRkX7TAmaUPZ1o9LiVXvbsdf
 qMQBvczjGFizIjizxvEKA0b7p09v/rZPrLp47+ZBmwAScHZk4eazd2Z7vPM5VAOOSE
 h2swouyLbxINWaO/GcxcH20aZ0jW/iA0ivHPmoFvLcFgclcMgAFV4PSWSJimD4tcxx
 43tRfLnLrrjfwxtjnlwKye3x1KS83vaO9l3JmtehPGlXwN9tZGgOOZU9beC7zo3QHo
 5NJxlNihNk49g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:57 +0100
Message-ID: <20261130095825.2623265-15-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 18/46] board/kontron/smarc-sal28: set
 partition-type-uuid in genimage.cfg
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

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                    | 1 -
 board/kontron/smarc-sal28/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 21c168d431..6383e260a0 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -23,7 +23,6 @@ board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
 board/hardkernel/odroidc2/post-image.sh Shellcheck
 board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
-board/kontron/smarc-sal28/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/kontron/smarc-sal28/post-build.sh Shellcheck
 board/lego/ev3/genimage.cfg lib_genimage.CommentUnits lib_genimage.EmptyLineAfterNode
 board/lego/ev3/post-image.sh Shellcheck
diff --git a/board/kontron/smarc-sal28/genimage.cfg b/board/kontron/smarc-sal28/genimage.cfg
index 82bab26fec..fea94ffbc6 100644
--- a/board/kontron/smarc-sal28/genimage.cfg
+++ b/board/kontron/smarc-sal28/genimage.cfg
@@ -19,6 +19,7 @@ image sdcard-emmc.img {
 	partition rootfs {
 		offset = 4M
 		image = rootfs.ext4
+		partition-type-uuid = L
 		partition-uuid = %PARTUUID%
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
