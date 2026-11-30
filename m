Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A20606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WshpJR7A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UOn2wz93
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D519405FB;
	Mon, 30 Nov 2026 09:58:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpuv1jssNgAr; Mon, 30 Nov 2026 09:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AF6F405F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032715;
	b=Dhg61s/8nshW4we9PfmA3pPXRV2KTkwQfF0c25KtjuuWw6AtaGKtyCmKNyXgUG35AQEM
	 UaxLfQIaLqRPH2NylUYx5ohyxI06jFCbXzykYpd1edS+nVkT8csYYA7yHKWpDRzbyOTS6
	 gpXWJH0CGP0Vr6H//JdZtXgyNu7fAyVuM/0aP3OzvlvANnJ9NEk/7Y5Xfj12KTR6DA3mP
	 7FCLA/mf9Vtw9d+Mn+aZFe27AxMSl4cdscQa1an2Fd5J1M8vKhvJEeKAo/WFcPfy5Sx1o
	 BnkJeezv1JqDHEJcwG5x4Hv/9yv1GW373JqNyKQZ4GlSS2PW3XyUdGLjRlsCDfmwasg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ziAMXx181K1d7pT554wTo6GDzu+wwI1Gh5pK+xe6IqM=;
	b=YcaAF9i8dQBsX88Feh1Bf9+a4/bhzVuq82c/BrgLcpn+VdTmtq9zxosKhKyS1aS34jTi
	 6G4/nDy5+OXV0dlKj8cISxMXSa0crU6eoxGcTI7qjbvTNGCgFlnUkv6SBL4dW2koWV3qZ
	 4WLWpveVyoFFpuK6o+SwE5WicJtqKMI6Bssr/UQ1ckVXlyP5kv8ckWFMDvpfG9PB1lO16
	 6Wj3hEDnUsGns+Pik+WxGNYgFxhGRyFE3IjkIh7UYpu+gLP4Z76sFtjt+LkndN37un3uD
	 XNGZAVLNZMCJRCW1rm5GVFkAmr0FWtiwCi2bIWcbWKQz8bJEDZQ3L7Gx5GFRaYU5WSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032715;
	bh=ziAMXx181K1d7pT554wTo6GDzu+wwI1Gh5pK+xe6IqM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WshpJR7AWua4QAfInOWIE7/9cOzm4/ixqgKfiWVndVkRzzfzZGvZ2rF0Fc0s3MRwG
	 bENhOT4jZ4B70EPsYSZq+1kKIfn9uT3WFyM8N0CHvJi8CB/LVmOy1OXx2Ryet3eFz6
	 MKS0+3niCg1g/bW2qI0AZqnbFCemLr12swLqPVl/p/1St8/JgERcjFGDiIMtcIB9Gl
	 sMQMoOJNuDqzCU7lCHfbZ4WgQlmmL8ubL32IwYW9J1lJOZoG93dkPoQrB6sZAKKgiw
	 AMk/32MTPheIGPRPkbBqBk2ENcfGeHD3HTgecIltfKYhD7o9bZeOsh9kCuAxxMnj/7
	 lic7wOkQctL/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AF6F405F4;
	Mon, 30 Nov 2026 09:58:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D8FDEBF4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C9EE380A56
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DxBkGyS-9XNu for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF38E80BC4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UOn2wz93
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DF38E80BC4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dx; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=MFc/jE2Ij1XNvwniIgFAFBSHLha3WpQn6xYd3ZgZEkI=;
 h=From:To:Subject:Date:MIME-Version;
 b=UOn2wz93G9jlQtHzYBKro2Tc6KNFPv7scozne8T197hRJmZR3Bz0tA69B5xjganRd
 enxYLl3Aid9VYlvHZxiUvMR+65R876enbN508FPbB4e2l/UYIZsIFf8/fgZbVN4IF0
 BT6TYs0f35pan/DAhhTUmRdLVlOdIasnAaEX3jfQjuIgQ64I0TFxqungRUOtToaDXv
 U98iRU0B6FOmIjUHvwTyUUkwQdHKE/mGi3IRZ/Qb+5IZTvWKGli8zsxiLnGuGWLNDn
 8FrvkgQvY8v/hni+Osiq3MsRlATKUHESYQXMGFT+sb0t9tr+VedPMP6dFfRmfttyOl
 0rrUXh3U4NSEQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:54 +0100
Message-ID: <20261130095825.2623265-12-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 15/46] board/grinn/liteboard: fix genimage.cfg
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use KB and MB in comments

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                | 1 -
 board/grinn/liteboard/genimage.cfg | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index b9a7da93e6..56b7b57b1d 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -20,7 +20,6 @@ board/ci20/patches/uboot/0001-mips-Remove-default-endiannes.patch lib_patch.Upst
 board/freescale/common/imx/imx8-bootloader-prepare.sh Shellcheck
 board/freescale/common/mxs/post-image.sh Shellcheck
 board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
-board/grinn/liteboard/genimage.cfg lib_genimage.CommentUnits
 board/hardkernel/odroidc2/post-image.sh Shellcheck
 board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
 board/khadas/vim3/genimage.cfg lib_genimage.OptionAssignment
diff --git a/board/grinn/liteboard/genimage.cfg b/board/grinn/liteboard/genimage.cfg
index d0b29819d8..b502a4a54f 100644
--- a/board/grinn/liteboard/genimage.cfg
+++ b/board/grinn/liteboard/genimage.cfg
@@ -1,9 +1,9 @@
 # Minimal microSD card image for Grinn's liteBoard
 #
 # We mimic the .sdcard Freescale's image format for i.MX6UL:
-# * the microSD card must have 1 kB free space at the beginning,
+# * the microSD card must have 1 KB free space at the beginning,
 # * SPL is dumped as is,
-# * U-Boot is dumped at 69K offset, as configured in SPL
+# * U-Boot is dumped at 69KB offset, as configured in SPL
 # * a FAT partition at offset 8 MB is containing zImage and dtbs,
 # * a single root filesystem partition is required (Ext4 in this case).
 #
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
