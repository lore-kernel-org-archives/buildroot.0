Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B07606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=li4OgWV1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PxkHiWG+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CF8A606C9;
	Mon, 30 Nov 2026 09:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QHpnuE-8NsYV; Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0E0E606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032744;
	b=Wu8qUGWEeqLNqr06KfDNhF76S1Yj58t1DAx9kzDVtamKD+BUfA0i9/sqd3L0UhHi9kR6
	 yQDbwS1GhotvJxYtbDsvcfRU6U6186ZbrAKmOdWSasq4qWBtwEirEh2bSrq5rULonTL4x
	 ay7b1CKTJWNo48XVBcAAJW5Yw9QoKy7zL/jrixPma4ZKgWmfn6rZeQvbL8rmwejnkmCN2
	 4KTK65h89yRIC4MS4UzzCWgebsYln5JGhRbWMGZFqFqRw7UU6PW8q/iPNEyLd+8/2aRdL
	 DED9tN1l9KPvqOGzdf/SoLZeJID0Mt5mVo28v6awastGBfBH/rIyQ/nTH4ZlqIokzug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032744;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=t47esE1kezekK/dT4RiL9HnumGBSAX4p1SbTZx4WtYE=;
	b=goO+BiknZt4pSLd6EiJWwvdR1DGtaX6EuhObQZveRSm9/8UbuMxX5cKSiSSUmEflbJRP
	 YRdJxX0ynwVLE522GrTH++ERDCU1N2oTAQgH6ovmfzCq0CGdo3ippKGFGe82YfsR2GSkL
	 IWaDNPSFFOOOxkmF923mZ1y6ElxKOrEelaYBDy+VsK/Oy19wn6X3RmaYOxke3gmpLIoKv
	 F+yjZz/aZJsWIUNN1vT5Y1CPejKkXdqnLTrzV99Q0UIdWYjj/wBpZ9pTzoBG4Fek/BvRa
	 OAXmG8gB5ijt5UBSDoS2Tfvi/8n3cMwMd2SAau/ZxM7novTRtRoBkxwuWUnwuikUc5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PxkHiWG+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032744;
	bh=t47esE1kezekK/dT4RiL9HnumGBSAX4p1SbTZx4WtYE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=li4OgWV1csSaxal3sqXBpmGBbckXdT9+gHdCWz8lPVRe6zcCxHRuNCUQvD63pbc5q
	 1GAfeseY6rCm05pn5o6ZjZu2QP/IT/4znhpIjDqGJdT6NIG8ODZ7zjZri55PokFBjq
	 sZcNecVUIAgBgUeNIcyzKB54sWGeSnI4No7uiLaFlNW4ceDOgOXn+xvAd/XO8TFzjd
	 cOpyKk70H+v5F/tQzstMPK0BPtaCeOXUcMhzVy6o+uAwwlAI5aEDaMcZPLM7cX8cvT
	 qaWIXHXV5xXQ6NzERCTeNtKEWcoJhc7i3swmna2m3BfzPUYXqf7/OAf6eVEJp2vN+o
	 jr7grKftdWPIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0E0E606D7;
	Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EBAC49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 34B9860697
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XZxauYW8dZG7 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 35C0C606C6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PxkHiWG+
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 35C0C606C6
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:00 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA0xu4x6; Mon, 30 Nov 2026 10:59:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032740; bh=vex9g+8uJF/wFo3icooOqtjlUrDCiBDxoioycm/i1LI=;
 h=From:To:Subject:Date:MIME-Version;
 b=PxkHiWG+fHI4SOxQnC2VxDOxEkDZr28iGQ502amgcgtvhiGBfPSSRA7cpkK1nEUS8
 ED0FZ48U6f/JfRW10WVMxlDk26Pc549qi1LMXHMTAN5Tww4tRXp10jSF8nlDLoxKza
 f2WFsJcNBLIh32UtgLJNg2Hi5RheLhD+O7rZ5P2YqFXYYN9mrzwzwROq15Wf4Nmp+Y
 qj79fw6GUtl0p8k1WXD/kkHYgYdQGHfQYdniysAc3+DeAjW9Ox6hnMgqTKGf7uAKBc
 KC1Xefn94zChbbjO8BOcNc3WY+n9IufJBoBHDT211B72h49t81BHwQL43QcyF3ouD1
 evG0HUgI2IXnQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:35 +0100
Message-ID: <20261130095900.2656857-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJEZdYcG8Mtf124ufLd8tIo5UkV1EqbRD1uaRwqJ/FlEECRpeuJxpGAErjpSAn6ConIHpv1Gd/hwI35p6Jmd2xlqXXq/1UqFBVmYdTvj3WzPquaYGyXN
 6CaEmR/d8+3HBwNp5+Zy/bcm/QkVxnSQtfqFQ0DPzDceh4dLYpLUMcqkMpgIZzfMrYMQKKB9DwFB/qHL2NYVem5dvYS61yDAoVMCOMNvDEHdT5+7TBDe6v5q
 GugRdAsOhwm7zTb2P5zOTpR/pruEO6uEXh6pBiO6lhW0qvVk1pEiQrQNDUdqvEyG
Subject: [Buildroot] [PATCH 21/46] board/mender/x86_64: fix genimage-efi.cfg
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

 - add the missing empty lines after nodes
 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                  | 1 -
 board/mender/x86_64/genimage-efi.cfg | 6 ++++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index ecca2c16f4..a77b4b47a4 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -25,7 +25,6 @@ board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sy
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/post-build.sh Shellcheck
 board/lego/ev3/post-image.sh Shellcheck
-board/mender/x86_64/genimage-efi.cfg lib_genimage.EmptyLineAfterNode lib_genimage.PartitionTypeUuidShortcut
 board/microchip/mpfs_icicle/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
 board/microchip/sama7g5ek/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/minnowboard/genimage.cfg lib_genimage.EmptyLineAfterNode
diff --git a/board/mender/x86_64/genimage-efi.cfg b/board/mender/x86_64/genimage-efi.cfg
index 9c2723d8fb..c21f2e4575 100644
--- a/board/mender/x86_64/genimage-efi.cfg
+++ b/board/mender/x86_64/genimage-efi.cfg
@@ -3,9 +3,11 @@ image efi-part.vfat {
 		file EFI {
 			image = "efi-part/EFI"
 		}
+
 		file grub-mender-grubenv {
 			image = "efi-part/grub-mender-grubenv"
 		}
+
 		file bzImage {
 			image = "bzImage"
 		}
@@ -27,12 +29,12 @@ image disk.img {
 	}
 
 	partition roota {
-		partition-type-uuid = 4F68BCE3-E8CD-4DB1-96E7-FBCAF984B709
+		partition-type-uuid = root-x86-64
 		image = "rootfs.ext2"
 	}
 
 	partition rootb {
-		partition-type-uuid = 4F68BCE3-E8CD-4DB1-96E7-FBCAF984B709
+		partition-type-uuid = root-x86-64
 		image = "rootfs.ext2"
 	}
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
