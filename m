Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238D8606A32C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nolS/yd9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=agwFb/Iu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0090D606C7;
	Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eCAp52xTLTot; Mon, 30 Nov 2026 09:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15D1560749
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032752;
	b=DUSY8AzCW9Sr/2QTinGiVCtsFamu7tJX2jNVRfsdPkuKre0nleQa/jsAf/vNzHsw9zcQ
	 aEitqDZhXyUtTjJUKa3wE2v1/HE/XdFueVjXFfvARaon2cTwcfCd/bD5ecT1MhcytfMoY
	 4zvCBaVOLf8Bs67aQKaIZ60dUmVwUDQWt8StNDDR/XJsDC+1adMERDxia8MoRIIZ1lCXq
	 7PxmuvRg/jfr6lVUozorsFw0ajzxeHZH9NDMhjjUFU98lm5HxejLidfgNMzkivQBttUMf
	 aFVU+vFPee+Xk2K2duWBH3I/bsFZ/djitQ57Jx0vnhUg+1suU1ciuAafySfQUVT+bQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kimFSr2yOTnxw5IUmEbpQdZwWSZy2Wo1gUc9/fityAo=;
	b=nxcziekSJ698mQo+xPcNv3TAOE7nhkR61fBkMNKrul633b5XtkvZGWNSz9hKwbWYxgC4
	 mW7OZ/xkdtsNeXkz759EbgTxUxYAxPTtAGv/W9WeJLtNznik440tprYlsqEBZFkDjLd8o
	 sBFC4YPjdhga6hj3BchyHDBSEkCepi6pbIbjE0Fu/3Ge14aVI0ldP4d7P8JY/rNdkvdZV
	 DOtS3Cp7ezEBCyiFctEQgGfItqCmpUgz08PVsuisQW3/gT+Qm4qoNKFnjTsDGZS+tJ2hU
	 eCWHDT4zaWzfTtUdqt8U99xMAoHAzZDN9FXLRN/33G70tQvW9SEjl6HlS1RA6CgEZiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032752;
	bh=kimFSr2yOTnxw5IUmEbpQdZwWSZy2Wo1gUc9/fityAo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nolS/yd9fy8kRhQTQ3Ai/NVEe9HxPH7tsQJJOat1iZd0hDH90oUIj9EeBQXfTij/X
	 5ZlNyrrN97srS84M4UtOYnx81dYobu/ncZW0NUi9VbxuKnedZVkDC9+yXnLpllXsok
	 42MldCKS8G1LdQ59d36RzCUK8wE0EXbeNZ4K1+I1tulbEt5/z33tLevTwHJC0pvl12
	 9ts5u96MDcy//5p8yUA42/v5IArNOD4MZkKlVp5QNlxBVt9/AJObvGNGLyhBE5sejY
	 AfD6JTC7+sOk3m0NernYA7oVqnCF2lv1FV1YTmASpmbB4gq9JX9wBN/CKMcmVwvNNr
	 SLCvmhIouejFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15D1560749;
	Mon, 30 Nov 2026 09:59:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6716373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9CF9580BC4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id puhe87rIqd0o for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7648809BB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=agwFb/Iu
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A7648809BB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xP; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=tPWLXTEWogPBCXrfkRBba0d1gaPYkdIG0jHtdH68CHo=;
 h=From:To:Subject:Date:MIME-Version;
 b=agwFb/IutA9CCzIGr0BUfiMvM/fEedBj7ZzTmb4Ut5UVbEynFEs/xjDxLGQ/s06he
 D3Q/X0NrIyA2iuANjs1qqm8pLd81rM5nnlRLDvlc16SAFvOYsqLL1Nm0lY/bcINvpx
 QPGQnYi8rvj85dEyX2TyLd8f9hJKJAKovkh/q490SDPd1XH6IzfGnpk0Cgaf5taTwN
 X56BgTamHDsEc2Taivw/kgefRlCFXuF2pR4OO4hlh0slvdl0+xwC94y/dF4c0TVmO1
 fPEOFWlqH+TdMKRqG9fj9v6O356VVL3qViIjaeMGklmZ9kQgSvfk5TTKmXgKUoYRfR
 ugaRkJhqcFHFg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:39 +0100
Message-ID: <20261130095900.2656857-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 25/46] board/octavo/osd32mp1-brk: set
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 board/octavo/osd32mp1-brk/genimage.cfg | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 718df45d4d..3cac68c706 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -28,7 +28,6 @@ board/lego/ev3/post-image.sh Shellcheck
 board/minnowboard/post-build.sh Shellcheck
 board/nexbox/a95x/post-build.sh Shellcheck
 board/nexbox/a95x/post-image.sh Shellcheck
-board/octavo/osd32mp1-brk/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/octavo/osd32mp1-brk/patches/uboot/0001-Add-OSD32MP1-BRK-device-tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-brk/patches/uboot/0002-Add-OSD32MP1-BRK-build-config.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-red/genimage.cfg lib_genimage.GptPartitionTypeUuid
diff --git a/board/octavo/osd32mp1-brk/genimage.cfg b/board/octavo/osd32mp1-brk/genimage.cfg
index 40bde81e86..b296a2e4fb 100644
--- a/board/octavo/osd32mp1-brk/genimage.cfg
+++ b/board/octavo/osd32mp1-brk/genimage.cfg
@@ -5,19 +5,23 @@ image sdcard.img {
 
 	partition fsbl1 {
 		image = "tf-a-stm32mp157c-osd32mp1-brk.stm32"
+		partition-type-uuid = L
 	}
 
 	partition fsbl2 {
 		image = "tf-a-stm32mp157c-osd32mp1-brk.stm32"
+		partition-type-uuid = L
 	}
 
 	partition fip {
 		image = "fip.bin"
+		partition-type-uuid = L
 		size = 2M
 	}
 
 	partition rootfs {
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 		bootable = "yes"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
