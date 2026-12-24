Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F2F606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ljo/Xu9S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XRLYZShM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F065C606A8;
	Thu, 24 Dec 2026 08:06:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jNskHxFF4SL; Thu, 24 Dec 2026 08:06:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0F3A5606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798099598;
	b=daxaX1v4BOXzyE73D23dgAUnruR4DcWu4oNYtpGFlV9KqMjYx4b0PLB+xd1P4iP1kz1b
	 vIbo8+bFIO2cx7tyNWRNeThMwGlz2nYpiDg08O/B+nZzxbbuPKhjfp4PjCSIxIuZ/ohwg
	 O23vTjfn6JZAljHzw0vCnXR9DAE62Zrm0XEIbh5Kd3gBRZRvhEA8lLtBRxF/TlQqwTuk/
	 fGEwGSzcrku9kXGP99ammaRssk/F65cNfiC0rrxC4eaHtMsH3htrZ4LpToy1GTx3QgH9u
	 nf96Pd3igvvXCEW4X/V/s+4UQPLKWFPVqDYtPSdT5SSmACNq9mbjRGz59GRpA+HiWpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ibOXM6P/zPgH6rR4bZlq90Lb14jEv6ylmBGirQjhbTs=;
	b=S6W+Tkjc3v18yJ6WoxgP31EaLOoigy+wIcAuvLSqv1GpJCllaLD0Fy1AhCOWt1odJCmz
	 4XfSdgTeAf1MFkO78oHAcjsWg+PGHhRYURfcSKPEcFNUFyWjxjqH7sKLvtb0j258U4wOI
	 Ul/p/lbBo1zEsJ6EpeWt/A4oIx3wK5t2mx8U7Os3RXqgxXC0n4YYBrIokK/WHwCfYIbSJ
	 JZXjLfD8tQf194Ev3nu3glaVweHzSXr2yduzNTISOIqotDHmff8y8kAuPjwePw0TPFm2z
	 Hmbs2THl9Mgj9xxkCJ6NGm5yiKlUkz14BT5cACdh+pZnI5pqYRhxqOOzDynTkIKogng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798099598;
	bh=ibOXM6P/zPgH6rR4bZlq90Lb14jEv6ylmBGirQjhbTs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ljo/Xu9SPKVuBpa6YiYck0kW6lb9CPTlhCduM5UI9uDQ/z64GcuwPPGMoXCemhQR0
	 szn2I5PA703IiFaMVdHu+Fb6ztSEiF8c73DQQjghPePhD5in34pDE+KvN+/vjem5yB
	 Xv3OX5zqRnkiZpA+oWrGHHn+aw9DdXh0spNFggX0/z4tVVQynZkEvsxd6+yL5YHVJX
	 EqEHyj0J1+j7wuM7v+u5dUBtmJLhToNNQ0/pOaUGZ+mIxTRxSMDORoMeLLBX6gNP7Q
	 Nwu9s9tP8Etd72UzLCpcVIn2uWH0P33u76dkh0ZauhYa5TsTOXbDMzyEWap8nwzTyN
	 T4XHE84iSndww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F3A5606EB;
	Thu, 24 Dec 2026 08:06:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CBBA3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 023D040CE5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ftgrz-ND1Okq for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:06:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D269140CE2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XRLYZShM
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D269140CE2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:34 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdqIxFYmT6VShgdqKxmZ9A; Thu, 24 Dec 2026 09:06:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798099592; bh=Mp8/0+WJQcdlNjb7dyfub7FnNsQhbSpfoHQn7o5pwl8=;
 h=From:To:Subject:Date:MIME-Version;
 b=XRLYZShMB3j7alNgCJTQQ4h/j1NJjGkPtIAnxhF0L6SprVk5O6pPaqDOPOgnbYWEW
 w/zs+ZYu2h6yZ37ix9tlvORWy5cGxvM7+Z+Gx/bsqVwmo6wzX7ywaYHvJuUNwgIqLF
 D+14lF0skmbRK+il9BMIJ1quIbz2zCx0tF4Ias2tRKQU6IBZnv1tDUYJphE06Tdu7f
 GDV6r2KlEjFN2YIVQKeCCa9GRkFz0mc7UV1q6a6E7En8tOnP/A8BJNilErJNGTtAqQ
 3xEBv2zjIv1htYrkqHWrVpGq9qu4yeu9ejmh3vnwQRmLuXIjjjJN73K+69YcUfvatR
 Q1COylORQ4+LA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 24 Dec 2026 09:06:28 +0100
Message-ID: <20261224080630.1883925-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
References: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP3g0HGgeGdTxlOxI6d08Fc4SMz+ZfujreHXgG3PVfdiKDk4BQnNuLX0kZUS/+kd4G9UrEzgb0FW/CNybwJ+5a+GypF6x0xoEjJrcfXGTaC1WQKUynvz
 ctSIEszAnadHR7grgQr5JT62vBMU/reB6MG1wV1oj5H1ciL6huCsjPEVij/575WzNpS9ujh9MMps/mF/Njhef3y0hGJtVsnvyxMHlf6Xj0XOubAbvnKUrLsh
 ox9afctu3ocOGYItLFe2b+xMDGaUIxqk+47Xv76m+4GvockZ9Rq2R9xle1XIsQOo0k6zG9vxH/pYT9yzQ8YvL3Y1/5S21NPwxKXgYShcdj7EnCpA1GqDb4rN
 zHXmmTrP
Subject: [Buildroot] [PATCH 3/3] configs/olimex_a20_olinuxino_lime{,
 2}: drop the lima fragment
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sunxi-mali-utgard-driver now disables CONFIG_DRM_LIMA in the kernel
configuration, so the linux-disable-lima.fragment file used by these two
defconfigs is not needed anymore. The resulting kernel configuration
doesn't change.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/olimex/a20_olinuxino/linux-disable-lima.fragment | 2 --
 configs/olimex_a20_olinuxino_lime2_defconfig           | 1 -
 configs/olimex_a20_olinuxino_lime_defconfig            | 1 -
 3 files changed, 4 deletions(-)
 delete mode 100644 board/olimex/a20_olinuxino/linux-disable-lima.fragment

diff --git a/board/olimex/a20_olinuxino/linux-disable-lima.fragment b/board/olimex/a20_olinuxino/linux-disable-lima.fragment
deleted file mode 100644
index 4c36f8aab3..0000000000
--- a/board/olimex/a20_olinuxino/linux-disable-lima.fragment
+++ /dev/null
@@ -1,2 +0,0 @@
-# Disable LIMA in favour of Mali
-# CONFIG_DRM_LIMA is not set
diff --git a/configs/olimex_a20_olinuxino_lime2_defconfig b/configs/olimex_a20_olinuxino_lime2_defconfig
index 4e8686615b..8a8c1a7b47 100644
--- a/configs/olimex_a20_olinuxino_lime2_defconfig
+++ b/configs/olimex_a20_olinuxino_lime2_defconfig
@@ -16,7 +16,6 @@ BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.8"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
-BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/olimex/a20_olinuxino/linux-disable-lima.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun7i-a20-olinuxino-lime2"
 BR2_LINUX_KERNEL_INSTALL_TARGET=y
diff --git a/configs/olimex_a20_olinuxino_lime_defconfig b/configs/olimex_a20_olinuxino_lime_defconfig
index 7edbdcf369..3c45bd5d31 100644
--- a/configs/olimex_a20_olinuxino_lime_defconfig
+++ b/configs/olimex_a20_olinuxino_lime_defconfig
@@ -16,7 +16,6 @@ BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.8"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
-BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/olimex/a20_olinuxino/linux-disable-lima.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun7i-a20-olinuxino-lime"
 BR2_LINUX_KERNEL_INSTALL_TARGET=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
