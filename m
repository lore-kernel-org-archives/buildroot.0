Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112B5606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ChspdzUe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Fb6USbaA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C64F040CF9;
	Thu, 24 Dec 2026 06:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CQNDdeqlF4rW; Thu, 24 Dec 2026 06:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4429640B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095497;
	b=o6kAhX5PBJOaPSLJu6T0cBXptKToBd2gLh+2rB6uDIKArBwJBDFhpBLbcYu2mYVZP/TY
	 HImJwkXS17yoAi7JHAb/9HLGtwIbmEHI7Vu1V6JHylkt/a8keyAQLJnML+f2cQtEvUxJ6
	 70Kn79qRQ0I4EFDsvsuIlrGSHxzuTSyyir51h8AnSyHjjE4ym0YCc2pWzIs+BHl5O9KKU
	 NjWLVsEwhQMaTYDwPYgxle8MC6oN0Exde25vl5RKaiU6FB167gZfLyCyw2UioBeZZ9kEP
	 7E9zJw1Ltyr/XyJzKxz/gGFTHTK2jsb1SHI7reUR+/oiG7ZWsrNr+eKOYKuc3byNaag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VzU2XDRypgkBOkdTug8o2cOuI8bEJQjO/FrRfL1/kdM=;
	b=m3Xnd+BMFwKh/by7U8H9HDuYw0AQ6XUht8wnq91Z5yzOr82el5szuN2xNEMn9abSlkp/
	 w1YUyftnPmd6fMgqn2+HadGGHke0w6/GgCKjECu1Dzu7JMC0a/aLbQ3Pq/FwEO2g6JCQL
	 1wcP/ZcZLc8zhAQabA2TETWa6Uwk9CQpOEmCr4cTY/FplO1iPi/kkEY1LQxWoeEINA0Yb
	 YaZU1W8O6HbJdFdHdP/nvveo9NwdsH/BPVSygMbN+YzKXJJjC8qZ1dJRfuzu5P4RMsKUT
	 Y/wdPPydSAXcBUwGD+efKhK7bhvbYOdK2tOvQrPJJv7W0k0vwv6myoZvxFrCsFAQQNg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095497;
	bh=VzU2XDRypgkBOkdTug8o2cOuI8bEJQjO/FrRfL1/kdM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ChspdzUek3ZUb2EJ///pfba8kolbbK4YwYNM7xtQB57uk9dFNhgMZl+WmMsaNSr31
	 XdeSCLr7O5LDY+B3zG25Ec4iEy6KsHe/0PL2Dn7JeXwhedSSxeIJnieSfNzmsl0mXS
	 XSK4mY7q884hd+iVP9niY3R7wG4z7BBdblc2jBf5G4Ehm2zpEWoNHW15IRe8+cI2iA
	 nl7dNtNvOQK9J/8QO78D/DsEPVmkuhKA6LiaZxNn4PwPBHX1XJb5rucYgNkSluKsdf
	 R6TWy1lqjs8pzwTb4ARu++45sfoNXaXj9Q2gSFUYJU6dYoeT2aghJkw9/Kbyc9nLiV
	 1ujnXtsYoQyPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4429640B38;
	Thu, 24 Dec 2026 06:58:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6813B3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:58:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 64D3760B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:58:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NfHbEyvweQzx for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E63060BA6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Fb6USbaA
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7E63060BA6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:58:13 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcmCxIPKAiOfWgcmDx6MYF; Thu, 24 Dec 2026 07:58:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095493; bh=h/Vt6J6J0jlq0BCCxVNb7BpaevD+CW1mHh07QcfklkE=;
 h=From:To:Subject:Date:MIME-Version;
 b=Fb6USbaAJAAyhp3R2WnrTD39w3tQDfYSVtFhJFzYfT3l5Bo9Qm0ZGx5P2bCGteQYI
 jnmuT5GfvXjmwtdz6EBoFX/FRwd1dvgemR4np+Mz4woLmgpefigJESmOqKI7nJIU4R
 bnZClJAGkPNm/o8DaNu2cAWS0VO3bTujUnpptLmJDC9mu9FMVO2ZWEtrud9DCmt1vb
 hwBxOGQwVv7Y08kaNWy/ZRKqL92CCWRRPsKm4QjshpQutmn1PU2PDA9hUkV0P7t7Ff
 QNphnRUWy9Sjon8JgSxopyvnVanC5w5MJPW9E7r5pI4sLsz7ye0RyDHzeSTW1xKyYD
 +w9xEGTCOYqww==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:58:10 +0100
Message-ID: <ff1d85b2c00e68d5b6bad75d8f262ebd84105af2.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNJ7sNm8YXAz7RYPoT3kglJ960Sl1wN9gzPNgCr5n/LDE8q7eZBgEwt5BM1VQyZIwKLlsa6C1Ys1+rifH14WpQ5zwLeBxufVubLbzBtFyRcYy54CCWl5
 +E6a5OWwwi7e/o1zRb0bCFxXyGQKLI7S93PODtS3pDoseuuh/ipVXqnGw1xpB3sNK9FJMaB0X3C+Qu6J1dNtQpnKJXzBcFDqA+EcvNs+27ka9S9kDibyvuGC
 A3SuYcDdG3wg3T/fJABOXSwchsSfUTszNNsPc2uJUbE=
Subject: [Buildroot] [PATCH 21/21] configs/rockpro64: enable the Mali-T860
 GPU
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the rockchip-mali libraries for the Mali-T860 GPU, that select
mali-midgard-driver, the kbase kernel driver they need, and glmark2 to
test the GPU with glmark2-es2-drm. eudev loads the kernel modules.

The root filesystem grows from 128M to 512M to hold them.

Tested with glmark2-es2-drm on the RockPro64, with the r18p0 library.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/rockpro64_defconfig | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/configs/rockpro64_defconfig b/configs/rockpro64_defconfig
index dcbe244f69..d105d7ab3d 100644
--- a/configs/rockpro64_defconfig
+++ b/configs/rockpro64_defconfig
@@ -6,6 +6,7 @@ BR2_GLOBAL_PATCH_DIR="board/pine64/rockpro64/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="rockpro64"
 BR2_TARGET_GENERIC_ISSUE="Welcome to ROCKPRO64"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/pine64/rockpro64/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/pine64/rockpro64/genimage.cfg"
@@ -18,9 +19,12 @@ BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3399-rockpro64"
 BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
 BR2_LINUX_KERNEL_NEEDS_HOST_PYTHON3=y
+BR2_PACKAGE_GLMARK2=y
+BR2_PACKAGE_ROCKCHIP_MALI=y
+BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
-BR2_TARGET_ROOTFS_EXT2_SIZE="128M"
+BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
 # BR2_TARGET_ROOTFS_TAR is not set
 BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
