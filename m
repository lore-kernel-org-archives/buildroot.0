Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC67D606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AzPnpoMw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=au5jeADA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4167840634;
	Sun, 27 Dec 2026 14:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4f6SOlZQvbiH; Sun, 27 Dec 2026 14:15:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A25574055C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380938;
	b=MJE61oT8bD03Yf0EN6fn9KRPyl1Lrux4jEFCgcWl0z8d4KvY6wFjwbo3MsF7UGnlPyr0
	 NFFvVnJ2xWtDpLMdwAX0IqQkBZxCtZCw9VV45kwWOSmTROihYOAtDKNwPbR2hR5DVH6FT
	 p/Rsx8p2ub3Alt9rF139kdIBec29wBCkTK5FycCwJwVXiw6E0HhPStnpq3XuPCFZ/p3iR
	 r4OjyJaFhtNUXmJy7mk55WVCf+lYNhJAj/an4ib8C0bWpZdZHRrEgS20A67OSCHzRvJBX
	 iQHD/rhH6ZqxYLCevqCBMVrYmSc+oGqhs0u4luPjjcYAYQDFzzM7u/4JwBn4vg0wGlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:From:Date:To:Cc:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/yMKVTIx0khzVOZb5Ai+Dc3WMfKL9Z/SXuPWy136sdI=;
	b=MT4lWyX8T8V36Svb7gClJ6UDcK3cLZj24rz36jLSlbH5r+s7qbfOTShS5FMEoMeMXm1n
	 9iyHp9NbeY3ZaUPDOo2k6ENBbyJzPUZZ1DjUFiFTYNhO7Rher1JT1QGLeu6bz3HsM409C
	 ABUOFie/5nfVndUxfACOc/bE+8nxZRb9BsInIjc2rJ0Iec9Jc/ScMSMaMbrflWrCzizyt
	 Eg/FO+G6NX9mXvNZa9CIai7DZpZZajtTia/PJCuYmED41lAwrK6iwH8jGpakEMeMEjQFb
	 cdt8mzxsjBuMkAys+K7vKjbOE594SdZYf3j+uS0ajxE5qIZN4aLn0Pg+EKGu4UiepzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=au5jeADA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380938;
	bh=/yMKVTIx0khzVOZb5Ai+Dc3WMfKL9Z/SXuPWy136sdI=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AzPnpoMwaEIIyQkE9FJNl4pn+/8OC9MgNrlb4lusKVgzcB9ySkdDPlOzOSAUC2Boq
	 O3lZsuUt9PNdxJ0QR7kbJfObARxZvENqZIcps+tS1THJV6GMx5pGrhMIrmLARlok9e
	 lHNBKpB7qTEkY4L0RtB4HQLP1Np2aWv081GR6O7U04CVMlDpMWPNIS4h+kqtIM8oy/
	 XGM/U2ZPCLxMuRqCu+3mIe9iTJJIcx/cq5Z4BsiCJRSzVcJ7pTn50U5ur5d6S177rL
	 xRy7dfX1R//C5clIpsxKv3+g6R5debIcrnrkcgnw/s+/pKwgqQtzs6JnDWQq4qQLsN
	 jkSZdq8BPAS+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A25574055C;
	Sun, 27 Dec 2026 14:15:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E0AE2A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6FB234054A
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wYqlCxhcMpSv for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 51DC340525
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=au5jeADA
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 51DC340525
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hp21xBsjYLOpzhp21x0Ge6; Sun, 27 Dec 2026 15:15:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798380930; bh=G3J7X9Xw0jIbs9QN6fzyo+77ygqtWOJBRoP3vZZZtlQ=;
 h=From:Date:Subject:To;
 b=au5jeADAGo3Flq6BrI9My6GCaZZVK/BtgQsYawl9B/nY5dJmYWPYmHEYQiOgzSU2h
 rdm6HqPY77c0QgVQCo3U3OCB3w13WQO7FbgakaSleZBQBDAy22H1AKljWZsPWQQzEe
 z9DYFV3SyW8Y2/mLL9XTqi3+RPcqzDcj0Vf30XdpZty4v4/mRntexBeZ5mHM7gNEqX
 Q4KjXyFqZz0odZjEOK28OgbsSdzO+jRWEhxbi0znCnYJoALz3nfzP4WlNmPUxYzlt5
 DfrqoVtnZeAJVrhDnCjcsCDc57qXR3diHEjEZN98vIb2122a80WENiDYpNpntMzGtq
 JwFMynrDpgi7w==
Message-ID: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 27 Dec 2026 15:15:28 +0100
To: buildroot@buildroot.org
Cc: Jesse Taube <Mr.Bossman075@gmail.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-CMAE-Envelope: MS4xfC8Kk39pGnChSnf4zxpECCWLLRMMmnpfia3+/JEApZwRtuAxCB5JEdITijpOe+JQkZ+v9e5p2IcJ4la+1c26xpYHhjUA3C3Rg7qsBuz/yJgxwGHEPEIX
 NWt+62x2S9NTWJ1CIAake87rXVZjeSAoZ6BGI8/QECRzZQ1QSn3OfeR/jv57tPT1IEZhJM2wpFcotbfVrtpGsrqgrx/XPC9NO1tCNIytJTaBhn0o2Ovv4Tki
 3aA8nfSmvd1Py3sAm2KGZfw6osVo2ojxgn4tNlr3biTGEFwLgWA26oTVRT5t47Qlh04Av7tlms72QZoIxrtsw5XhPcB1XWHOgumY4C0YFOCC9D53oU2NsGYI
 IRdH9XtdmnAA8TSmu6lhtAF1968HK/pfDK97HemiOY+O4OENvAzbWD+9KEPcfTME3ELlIZOC
Subject: [Buildroot] [PATCH 1/3] configs: use host dtc for U-Boot on boards
 that need pylibfdt
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since swig was bumped to 4.5, the pylibfdt built by U-Boot before 2026.10
cannot be loaded by binman, because swig dropped the Python 2
compatibility macros:

  ImportError: [...]/_libfdt.so: undefined symbol: PyInt_AsLong

U-Boot builds its own dtc and pylibfdt only if DTC is not passed to it.
Enable BR2_TARGET_UBOOT_NEEDS_DTC, so that it uses host-dtc and
host-python-pylibfdt, that already supports swig 4.5.

Fixes: f8a1acdb6c30 ("package/swig: bump version to 4.5.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/andes_ae350_45_defconfig         | 1 +
 configs/coolpi_4b_defconfig              | 1 +
 configs/friendlyarm_nanopi_r3s_defconfig | 1 +
 configs/imxrt1050-evk_defconfig          | 1 +
 configs/pine64_star64_defconfig          | 1 +
 configs/rock5b_defconfig                 | 1 +
 6 files changed, 6 insertions(+)

diff --git a/configs/andes_ae350_45_defconfig b/configs/andes_ae350_45_defconfig
index 80b780b6e0..084ef416b3 100644
--- a/configs/andes_ae350_45_defconfig
+++ b/configs/andes_ae350_45_defconfig
@@ -29,6 +29,7 @@ BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.07"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="ae350_rv64_spl_xip"
 BR2_TARGET_UBOOT_CONFIG_FRAGMENT_FILES="board/andes/ae350/uboot.config.fragment"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
diff --git a/configs/coolpi_4b_defconfig b/configs/coolpi_4b_defconfig
index 85ee513b3a..7bc5ece0b6 100644
--- a/configs/coolpi_4b_defconfig
+++ b/configs/coolpi_4b_defconfig
@@ -29,6 +29,7 @@ BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.04"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="coolpi-4b-rk3588s"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_PYELFTOOLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
diff --git a/configs/friendlyarm_nanopi_r3s_defconfig b/configs/friendlyarm_nanopi_r3s_defconfig
index 5bbc2de911..8eccebd734 100644
--- a/configs/friendlyarm_nanopi_r3s_defconfig
+++ b/configs/friendlyarm_nanopi_r3s_defconfig
@@ -36,6 +36,7 @@ BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.01"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="nanopi-r3s-rk3566"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_PYELFTOOLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
diff --git a/configs/imxrt1050-evk_defconfig b/configs/imxrt1050-evk_defconfig
index 813be65e52..f56a0493f9 100644
--- a/configs/imxrt1050-evk_defconfig
+++ b/configs/imxrt1050-evk_defconfig
@@ -23,6 +23,7 @@ BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.01"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="imxrt1050-evk"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_FORMAT_IMG=y
diff --git a/configs/pine64_star64_defconfig b/configs/pine64_star64_defconfig
index a0356447d5..90b62a052f 100644
--- a/configs/pine64_star64_defconfig
+++ b/configs/pine64_star64_defconfig
@@ -24,6 +24,7 @@ BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="starfive_visionfive2"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSBI=y
diff --git a/configs/rock5b_defconfig b/configs/rock5b_defconfig
index 87aa1e74b5..75e68a7673 100644
--- a/configs/rock5b_defconfig
+++ b/configs/rock5b_defconfig
@@ -41,6 +41,7 @@ BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.01"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="rock5b-rk3588"
 BR2_TARGET_UBOOT_CONFIG_FRAGMENT_FILES="board/radxa/rock5b/u-boot.fragment"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_PYELFTOOLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
