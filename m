Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB631606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b18rOq5O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eb5RVkVR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C25060766;
	Mon, 30 Nov 2026 09:59:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Zdc0N1O9jgJ; Mon, 30 Nov 2026 09:59:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D43F7607B6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032782;
	b=hD4L+f3bcZ9R3B7ENSB+piAziuUISf89W2e8Fh8ZiX6mpMUGDWYIvYiIKzHciyiKO2+B
	 ODs4kwT/Q4eBz+LFRpyJy7QIec/76wvQajI6yv29h6OiBU5Gdr+jn9PcP6v5dNeWXt4qU
	 i+ifqQDtGxPxtmNKjEZlBlSuK3ZpQq1VpeMkI5scWCiH9zbAef+E4BwFwAkH4W+ade0j/
	 nPCdC+nk+6uNOKigSRGGPJQ3yO1Tyjpxwzb2UGJhPd3sZlR/jl+9y4aeox5+Bz72MFQFi
	 PSauorj+QWyobTGZOfzofUEUgYw9t7ZC8AZjVogYCtz47A1Cc9RlXvTe3Zo+E4j1dAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+MCd6zESI6QSj1FSg8cFIPM5gHsuSpRVQJSOFSyjAvk=;
	b=L9hA8O5Xcw1r4Bp+c2DMcTrQJSCEhNC0gKxxTlWyYq5AiBMWKaa20KDPsTEzXYPGuEsz
	 RodpK29e4pXQRNnV2pXXTOyE+HGoRAb0CzNkkh5A8p40hpynr8ojfN9T2nTAELL19h2Aa
	 0z/EfMTtOd2OPp/huJp72gMbmXSbwxU3IGzWxIc1/peEsAWi97B0n3ta5HD6gvSIH9wLR
	 Cy/KgF4ypaY+fMM9gswQ/kJrr/AnKFIa6LvMKu0D1aCVuwzj3bzXREvrx+bK1WLke60Z8
	 MJBewQWeqqBHX4wyzQLxPOf7ZzaTfY2GHw69twePPWyVFUnzeRB1BISCg9X2b7AA+Bw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032781;
	bh=+MCd6zESI6QSj1FSg8cFIPM5gHsuSpRVQJSOFSyjAvk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b18rOq5OCrY0ihobNedFTNzf68nx0e/IDro7bA8zZ7ofg6mI8i6raWWbrEUyKDz5L
	 MCvUymOXuhQwUJZfauuC5/Am3zsI0dRZGVXms+5sfqgVHKVbIehMZZpLV+O3fHdNJm
	 /oDd1CBWTfymaOYREKJRwpY9k5eemp5aiSLwc3LMGjAqL/YvovgDENObop3MIEzPyG
	 xxxsYki5fYbROY9v7bwO48cLpR26ycFoYIkxT9CnWUcZLy/pVW4NV0vvqUBq279HUm
	 z38oehxtK8Ipz0QXbnNmmcQpACmMCgcz7m9mqT2drp1lYC7By/VISF8o0fvoXEcw4g
	 /y5/tVf2O9Qng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D43F7607B6;
	Mon, 30 Nov 2026 09:59:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E8FAFB6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DA937405ED
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZRwFubSILIJS for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A77A4062C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eb5RVkVR
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3A77A4062C
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54n; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=1JkNh8D7VGn/4LyHzKJ4QF9RI6PIq+n2A/Mk9bSZ2eU=;
 h=From:To:Subject:Date:MIME-Version;
 b=eb5RVkVR95FzkaVM7w02abP6QecfwzQxcT2F8KiJ/kqQmndkpt9ueuQrfKXo5K0LT
 5ITaLsm0x7s2sEd6/RCxkf5HNCMTjOaIxnt6EZvOxEqW5GEzDFZpvvJo/z4vluO5dM
 /XlY4yVt8l9Exn1d+X0eWMXedvQZtzhRVgqud9iYNo5EiDrc82PUN250AACboIT3Iy
 7FLjaQMi8r0w5+3RU2c5nHZ/ppjiAjdD+OH7HENo+GDIk8U2oM7kRJQ35Pb6K64LfY
 +eDhlqtDyJt+zBJbeDWmpCbmWsuOoEQy8+KI4JRqIL+1N59F3/vaRISSORZ6Gij62T
 BemUgQgj4beDQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:58 +0100
Message-ID: <20261130095900.2656857-25-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 44/46] board/visionfive2: fix genimage.cfg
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

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore            | 1 -
 board/visionfive2/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 4db5f636e6..512815443d 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -53,7 +53,6 @@ board/stmicroelectronics/stm32f469-disco/flash_sd.sh Shellcheck
 board/stmicroelectronics/stm32f469-disco/flash_xip.sh Shellcheck
 board/synopsys/axs10x/post-build.sh Shellcheck
 board/udoo/common/post-build.sh Shellcheck
-board/visionfive2/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 boot/afboot-stm32/0003-Makefile-disable-stack-protector.patch lib_patch.Upstream
 boot/optee-os/3.13.0/0001-core-zlib-fix-build-warning-when-_LFS64_LARGEFILE-is.patch lib_patch.Upstream
 boot/syslinux/0001-bios-Fix-alignment-change-with-gcc-5.patch lib_patch.Upstream
diff --git a/board/visionfive2/genimage.cfg b/board/visionfive2/genimage.cfg
index af7bc70d1a..93c533e38c 100644
--- a/board/visionfive2/genimage.cfg
+++ b/board/visionfive2/genimage.cfg
@@ -6,7 +6,7 @@ image sdcard.img {
 	}
 
 	partition rootfs {
-		partition-type-uuid = 0FC63DAF-8483-4772-8E79-3D69D8477DE4
+		partition-type-uuid = L
 		bootable = true
 		image = "rootfs.ext4"
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
