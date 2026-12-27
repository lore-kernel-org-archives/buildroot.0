Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1C0606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RP334/ot;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Os2qIfgU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF7324054A;
	Sun, 27 Dec 2026 14:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2pJckLNOo5Q6; Sun, 27 Dec 2026 14:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A2B194054F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380940;
	b=K9ymeVLoU+K6xPzVfe41hcZZvtVv2xuYjH5oduEJ6i9nmdlUnUfsjCiXortMCtWaNYLI
	 sKVwA8X76cBTNLOoYoUMoBavKb9VXdPBBIWYIKmX23Sbz5PcMfI7zVqLKMkWHCMoTp4nH
	 UrFwRWaHB/lYyyM9IVCo2r9mJS0ui7bUuUj5y3LXg5bNQgn0Lefi7+fZMI6qHHinhZrXr
	 zpHZFUq/kQ9QO1mFDmhsh89QTGAOq7SFOTDC2n7ej3atWIlVNEV+bs/qZm/J4oslp3VfR
	 vrOHCqpXzjOjfJcSSlHGjkm9elNtoFHXmV37PpSZ0EOBCSlquNwnNWp+xVxB7ndR/qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380940;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:In-Reply-To:References:From:Date:To:Cc:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=tpSRXCU2HeL6WWmi7nBvU9CT21SU17VJHhjUMEy3Ed8=;
	b=g4W5+4ydjCv3+Tfe/mguQs4uDoIi0ZCTIBMaGWcMuJjsIo+eIigik3prO6k1pYQkGrQ4
	 dRiHF5doG45d/JnNm3M6WdPP6nRZ8WmJ0whBQk8j9YX0qe8KPXyyg0lTJ3WIUdMsjq7Lz
	 t4kgpwcwGbQO1UOICTmVYE/2r1KqJEljBUZNc9YIkJmqAMvsQN/uZdPrLeFHEBvMNAiLG
	 nP05HL294pgPHOJgZoIxOQ6z+kj/1r3IRylgRzw+MMfpl8IdJrzCSJJAIkpPYn76grjaU
	 /sq2cyOiRtzmhwR17ZsYfoMICbwJQs4wKOvzqb2zAPEKi9podBfuqU7oevATy7eNdpA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380940;
	bh=tpSRXCU2HeL6WWmi7nBvU9CT21SU17VJHhjUMEy3Ed8=;
	h=In-Reply-To:References:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RP334/otiq2s1c6AEWmrWvrd244wQs53kir/nasAG7R366YA8qgSbry1JCu3nw3CV
	 Gj4yIlEhIVZjtjGzahk1rDACmUGzf3PNSX6eiY20mk4mmyA4qt2erGhJmREQ2/PDuW
	 E4dAfgknUPy+PyeAxHdIyIBGDBpgHd6ia1nQ/811tnzo6X+UvCR+D4EiqnRCsHkWiF
	 YD/RVKM6caEnAPB5KqVHB2TTJ09MPVG1Ds7AzHWVeaiW5A8Xjbtt1XtCGfh+OmdsdO
	 1nbmHslwFh2D76JSdtSGvPM5b1e1RcWwZJt3zoh03qkYG64N++UM/ZCkVXVmg3Moo7
	 SSQCeGJjKifpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2B194054F;
	Sun, 27 Dec 2026 14:15:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89C7EBEC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7BFD24009D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xp0ariUmFIlb for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 517124007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Os2qIfgU
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 517124007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hp21xBsjYLOpzhp22x0GeE; Sun, 27 Dec 2026 15:15:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798380930; bh=NQAlRpRp6xQzDhxSWcklUVh/Oa6mi25jLd8VvSiUfX0=;
 h=From:Date:Subject:To;
 b=Os2qIfgUe2uo2t+0f2H77n42uP203PMWSoTo3x75/NCB8bmF+shPij6iOgSCd/MbY
 TlRy8YhVUmZ6DXQwNQNLPIVb9X+gJNCLnn6+xM5kbmBJ96niy5JuQJK8Sc9DiiGTMP
 HPirATcFWB+ECXLAHPWgYWqwbD9BXTNAPJYIox+BCom6vT3U2DzCIbIiUV1OdXooNx
 u0S7Qbj9WtaXm4Ho4l+0nt0c5uI+wxw8OPXO25yHBa68Q0sw4tuTR+pBcMLH9RafqX
 eoQkBoDJOd6kep5ac0zJjHxwTbOcQeCwA7ITCM46NfL63BuYR1/TRbdb7kPnTWS0ll
 jMRcfuIlFha+w==
Message-ID: <9002fc2c383e7b6cb78477853f9fe6f153200a6a.1798380928.git.giulio.benetti@benettiengineering.com>
In-Reply-To: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
References: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 27 Dec 2026 15:15:29 +0100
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
Subject: [Buildroot] [PATCH 2/3] configs: require pkg_resources for binman
 on boards with older U-Boot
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

These boards use U-Boot versions before 2025.10, whose binman needs the
Python module pkg_resources, dropped from setuptools in version 82:

  ModuleNotFoundError: No module named 'pkg_resources'

Enable the option that provides it. It depends on
BR2_TARGET_UBOOT_USE_BINMAN, that selects pylibfdt and pyelftools.

Fixes: 2027954db7f5 ("package/python-setuptools: bump to version 84.2.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/andes_ae350_45_defconfig | 3 ++-
 configs/coolpi_4b_defconfig      | 4 ++--
 configs/orangepi_zero3_defconfig | 3 ++-
 configs/rock5b_defconfig         | 4 ++--
 4 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/configs/andes_ae350_45_defconfig b/configs/andes_ae350_45_defconfig
index 084ef416b3..30001ae66a 100644
--- a/configs/andes_ae350_45_defconfig
+++ b/configs/andes_ae350_45_defconfig
@@ -30,10 +30,11 @@ BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.07"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="ae350_rv64_spl_xip"
 BR2_TARGET_UBOOT_CONFIG_FRAGMENT_FILES="board/andes/ae350/uboot.config.fragment"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
-BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSBI=y
+BR2_TARGET_UBOOT_USE_BINMAN=y
+BR2_TARGET_UBOOT_BINMAN_NEEDS_HOST_PYTHON_PKG_RESOURCES=y
 # BR2_TARGET_UBOOT_FORMAT_BIN is not set
 BR2_TARGET_UBOOT_FORMAT_CUSTOM=y
 BR2_TARGET_UBOOT_FORMAT_CUSTOM_NAME="u-boot.itb"
diff --git a/configs/coolpi_4b_defconfig b/configs/coolpi_4b_defconfig
index 7bc5ece0b6..587f24c351 100644
--- a/configs/coolpi_4b_defconfig
+++ b/configs/coolpi_4b_defconfig
@@ -30,11 +30,11 @@ BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.04"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="coolpi-4b-rk3588s"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
-BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-BR2_TARGET_UBOOT_NEEDS_PYELFTOOLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
 BR2_TARGET_UBOOT_NEEDS_ROCKCHIP_RKBIN=y
+BR2_TARGET_UBOOT_USE_BINMAN=y
+BR2_TARGET_UBOOT_BINMAN_NEEDS_HOST_PYTHON_PKG_RESOURCES=y
 BR2_PACKAGE_HOST_DOSFSTOOLS=y
 BR2_PACKAGE_HOST_GENIMAGE=y
 BR2_PACKAGE_HOST_MTOOLS=y
diff --git a/configs/orangepi_zero3_defconfig b/configs/orangepi_zero3_defconfig
index fd70471553..3cc3e38d15 100644
--- a/configs/orangepi_zero3_defconfig
+++ b/configs/orangepi_zero3_defconfig
@@ -32,10 +32,11 @@ BR2_TARGET_UBOOT_CUSTOM_VERSION=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_zero3"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
-BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
 BR2_TARGET_UBOOT_NEEDS_ATF_BL31=y
+BR2_TARGET_UBOOT_USE_BINMAN=y
+BR2_TARGET_UBOOT_BINMAN_NEEDS_HOST_PYTHON_PKG_RESOURCES=y
 BR2_TARGET_UBOOT_SPL=y
 BR2_TARGET_UBOOT_SPL_NAME="u-boot-sunxi-with-spl.bin"
 BR2_TARGET_UBOOT_CUSTOM_MAKEOPTS="SCP=/dev/null"
diff --git a/configs/rock5b_defconfig b/configs/rock5b_defconfig
index 75e68a7673..93b3cc0fde 100644
--- a/configs/rock5b_defconfig
+++ b/configs/rock5b_defconfig
@@ -42,12 +42,12 @@ BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2025.01"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="rock5b-rk3588"
 BR2_TARGET_UBOOT_CONFIG_FRAGMENT_FILES="board/radxa/rock5b/u-boot.fragment"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
-BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-BR2_TARGET_UBOOT_NEEDS_PYELFTOOLS=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
 BR2_TARGET_UBOOT_NEEDS_UTIL_LINUX=y
 BR2_TARGET_UBOOT_NEEDS_ROCKCHIP_RKBIN=y
+BR2_TARGET_UBOOT_USE_BINMAN=y
+BR2_TARGET_UBOOT_BINMAN_NEEDS_HOST_PYTHON_PKG_RESOURCES=y
 BR2_PACKAGE_HOST_DOSFSTOOLS=y
 BR2_PACKAGE_HOST_DTC=y
 BR2_PACKAGE_HOST_GENIMAGE=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
