Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1E4606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KhVhXPeQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ewqskNgQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58ACD40621;
	Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3BIpndxAzpAw; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C99E40603
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032743;
	b=rp0GQGVfYo1hvvV8eDER+BwffHlRzGNKrFM9s+oc1zrtwdAgLUS1X8d5DNffYRAcZ+m8
	 YOGIMqRxGUvQDap+2CSXDzMAbJvIn2TBcMVgOuVv7njQgE8LuUTXkQVW/fpN4HtzB9XYK
	 ++OvZ+Jg6QVyREx3HEaXN0JfZi2Qv+8vKby8bC5phEI8ns3hiZH4Y6FxMRBNeI/rGvydj
	 IJhs9+DjCd5EV6p8mt/0JfEbDQrStI6NgBhtfvw1Mnoq26GkrWOZoXYzq7/SbNCU3ee3v
	 3dbM+HP50X/0ot6qzuoTzSMX0Ap7xI0eOtFBPuNQpA8B8gFzonecYjFiXkAfx23XX0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032743;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nmhaWuufB1CLNauM4Vrt6sV8uH9iP6UUql0EpBcTmIM=;
	b=pKcYUAyktW+tzX0r5Qpj81/gouo4MtNldOLKD/PNndd6w+sZSuJjUNljMb0U7zoGQqk4
	 l8XtlQDnJw/nOlHc3x+ZYc5HqFnqIXt0RU2bCBcTvSNSi38d6r2LpUSO42HEsAFkkc9Zb
	 io3lh+jZMzLFUxLTYle8xZo7Vp18w/1EjBVDqBLc8DwqtScUW5MFFrC4oDGQsSIW8MQIJ
	 p079dM1/U3NBQ/c3WV4PGFX2DYcviHGe+yRqkzuwW2tqbh0ztJAKmL3N3jC07aHJyKrrv
	 yzR/GtXqjmaIsLfQHzYbmClBBvsFFtgJvg8iH9Bq9rvOplPyjPFX4weWTwWxxX6qa1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ewqskNgQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032743;
	bh=nmhaWuufB1CLNauM4Vrt6sV8uH9iP6UUql0EpBcTmIM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KhVhXPeQ1XzDWsiQ7u2+l8D9zq1FvCrh7cjsF/+f96kEPnDypB61TLhW4u4sbrSql
	 j26WRKhSef9dpbHh6qmJwxHjp9ntHSslnvawTWwg2COH2kfCDw4NUqGZHLHi3GKR7Q
	 HpdLDp+vGGimbs+1y1CO8k4Z33L/MVfvkinN8DkiQhvyO1/fTQN73zCdzGvjSmXCn7
	 lDgz53cyXFQ7L2GoD7RohUZeiSEF4ZdQXTQYz1mrQDfYivy6jePICtegnn+Y4sbw54
	 TZeW3gvFDY0B05cG6XHDcg81WhRB0ulYo9h+GrZY0AS/J+JMXBGwWUs/6wNmE6QBGC
	 lIBJ1JlTDmOyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C99E40603;
	Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 372A649D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1CD0D40607
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Gb8iRuZ1usn for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1DE7C405F3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ewqskNgQ
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1DE7C405F3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:00 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA0xu4x3; Mon, 30 Nov 2026 10:59:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032740; bh=Z8AMqvqPb4iqEdJlzdXWfUtl9BMvo2eMqTBksUVCUm4=;
 h=From:To:Subject:Date:MIME-Version;
 b=ewqskNgQKmWvHDfveoUTFYLq0HQjC1UHsiiprgciBv37shbsUCwYg0dEZGGPDRBQv
 AhUDYrBT7wVKUu9IDSYRmYPXVjeqziaZ7KxP5c3WoE1VfbCvT+HcYAyAYkWsbg+l6P
 TYmzYhM5rT5S0laQGULHTFapN1Bal+KcZZam687y4n4VIH9tqq/SwwElK0o3V4WuUJ
 9NJP/AEb4/CZLezPqSbt+l0old47UTrJY9yyV+RZd8SCtKg6n1edlTTiEPKUFD42xR
 +GjHbrmn3OaBnUhRJd1szh5TT20yWqTYJx8E5hG5N8vUGVHc1rCxd5MggEyNmjKHaC
 eJpjheY3sRz6Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:34 +0100
Message-ID: <20261130095900.2656857-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJEZdYcG8Mtf124ufLd8tIo5UkV1EqbRD1uaRwqJ/FlEECRpeuJxpGAErjpSAn6ConIHpv1Gd/hwI35p6Jmd2xlqXXq/1UqFBVmYdTvj3WzPquaYGyXN
 6CaEmR/d8+3HBwNp5+Zy/bcm/QkVxnSQtfqFQ0DPzDceh4dLYpLUMcqkMpgIZzfMrYMQKKB9DwFB/qHL2NYVem5dvYS61yDAoVMCOMNvDEHdT5+7TBDe6v5q
 GugRdAsOhwm7zTb2P5zOTpR/pruEO6uEXh6pBiO6lhW0qvVk1pEiQrQNDUdqvEyG
Subject: [Buildroot] [PATCH 20/46] board/loongarch64-efi: fix
 genimage-efi.cfg coding style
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

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                    | 1 -
 board/loongarch64-efi/genimage-efi.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index a84d553959..ecca2c16f4 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -25,7 +25,6 @@ board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sy
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/post-build.sh Shellcheck
 board/lego/ev3/post-image.sh Shellcheck
-board/loongarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
 board/mender/x86_64/genimage-efi.cfg lib_genimage.EmptyLineAfterNode lib_genimage.PartitionTypeUuidShortcut
 board/microchip/mpfs_icicle/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
 board/microchip/sama7g5ek/genimage.cfg lib_genimage.EmptyLineAfterNode
diff --git a/board/loongarch64-efi/genimage-efi.cfg b/board/loongarch64-efi/genimage-efi.cfg
index 24b9a8d943..50497de8b5 100644
--- a/board/loongarch64-efi/genimage-efi.cfg
+++ b/board/loongarch64-efi/genimage-efi.cfg
@@ -3,6 +3,7 @@ image efi-part.vfat {
 		file EFI {
 			image = "efi-part/EFI"
 		}
+
 		file vmlinux.efi {
 			image = "vmlinux.efi"
 		}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
