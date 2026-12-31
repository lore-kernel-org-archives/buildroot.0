Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D21606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KbCCU9cB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=X/NuvdJL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3C2C60743;
	Thu, 31 Dec 2026 16:25:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dsmdQmURtSKZ; Thu, 31 Dec 2026 16:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2DC3B606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798734356;
	b=CEqtGwkQxvCSSUPAQmUh4bYly69rawl2kI3E0XXoCT+iRvcOUpAB4YDNsF0Ehv1HPYNC
	 jg5ze6H6fomtjDUpFfylCEx4YSn4NTgP4jRC2FtQINKc5L8mu9tMNo1zfywSxir/7aOMo
	 JyQRlyemlKTRcTYDUanqZve45uRqtj9fLi8S8J+zT3VphyTMoICeYgIUQyagXh4rarMJ8
	 EeeUws8T43Wbl0NOIxLx43KWl4lrnkz/yPwANQYo/SjtEYBhSU1v0OuIWa0z293IO3mvw
	 y1u5+6ef/n6CZvDqbqlgkESW82++57pCwfycdrTTAPrxejMjLDCdMvpgW+gBS01UJqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798734356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/udlHGqBcMZ+KCWxj2fgizCSS9hQzu1VOYI/QErti94=;
	b=tcQA/JHj0aqEErVXHSoeDyYq760wL1WXq8ZT3C4yp+NfuyQK0+Z+xqzOhU2dN8WmWPI6
	 gyHUHcTZTh6aAP5SSJqbBELPzRKWt0d/hbVfoO99mQQpg063cVqeC1wIJb55T2/pY489+
	 14PzfdjlBwLkxBaETJkpV/4sNSdNHRY+hpV9HhJ1/Qefq7xcJQdJtO/rNmT3CoQIV60eX
	 BP0+BWtGP4f418nk3fVSQG53yZ/nr0KCmWXfiZxHlMyCb1nD4WgAlsND0nBZNz7DUmevG
	 bWeO2EzSHVTpSIO8HQd4XuYntZ6TDOsB5GnPVLX1W/pKTtODDbULTGxP+LQxstlhjyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798734356;
	bh=/udlHGqBcMZ+KCWxj2fgizCSS9hQzu1VOYI/QErti94=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KbCCU9cBm8MfFmpPtPWaS3/65LzY2h7+6iybFg/oGvFEjXBvj+vMFWJqija67ydLU
	 98GIazGHOwypxDRLWuAtS4Yt6q8tiTNvR1kJjV1lFHYLQpnXSNYZJtiQfB9KC4Yc8p
	 OdNA2LGIbF1uc1x552NsjmmO6oCS+pVhYgP4ZQIM3bOsvUWuCp0BrD7pAYnyfYbc5R
	 FKdMkT1ZsXKzg3tizvEuvcOHUYRvtCWl4TPjjoIwauKBPkVdcx84dwdFPUtFREPggO
	 9Pr3HzHYdTQo9UHKd1RnU6pyWxzP+fluApHBETf0tTYOhO16mHE83UmX8b2+o+921M
	 Ij8HPjRV05l9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DC3B606EC;
	Thu, 31 Dec 2026 16:25:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F9382F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:25:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 843BC40074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zkp4_6Imj5iP for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:25:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 180094018B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=X/NuvdJL
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 180094018B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:25:49 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jIyIx0Eo2LOpzjIyJxPpZm; Thu, 31 Dec 2026 17:25:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798734347; bh=hFeJUdpljEikG3emSdITr+CyLe2zmZ49ooF16pUPsks=;
 h=From:To:Subject:Date:MIME-Version;
 b=X/NuvdJL22NsCDbwf/SuFRLhOq0us9c172eA7XaDTex4DmmgYp4s2w+4JYtH7OaNU
 mYdbw861EXiwz2PJBraiGHHtVHtihd57sHa1H5dxlCfeL1YVxz2//5pOFvJsnaQBmk
 SvacYUz82HMFViWaUDh+m8YB+sC+WdXKog/fiHs9qKMt2iW2RyfnQ3IdJoJJnUKjWp
 c8q13xWcn5pnbhEuWVKZBDt6h1ELxw4/3INqDYIRQAdvbvn5ZhWFIVIddGBl/PRSgI
 /q/3jSHWYvK2qexT1wJQdfvyaSpil31iVIZMK6O3goT+vGkYTImDf+uOSlHC0AQ4tH
 TLywrd3W349+w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 17:25:46 +0100
Message-ID: <20261231162546.1086807-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFB4fYpf7XQWqsY1hXZVgoowRWSPjn/qhaJj5XRU0e4kk6asbASSqTM2MU77IRZH4Dn0jDv0+sygOW1JtjeB1ILRTtNSnVXVi2iUAo8XGpl8mb+FyffF
 QgQmhZK6FMv7XOq0VycHb1ePMrcCqvNPoToFzK+8bc5MMEAtoVNfvpy5VxHqJaxSQ1OkL7hwUp+wZtgYJa91qmcMhOGD6iS9lstYbr80J7WHHZTrsg78+AGD
Subject: [Buildroot] [PATCH] configs/rongpin_pro_t507: new defconfig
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rongpin PRO-T507 is a development board built around the Allwinner
T507, the industrial variant of the H616: a PRO-T507-C core board (T507,
LPDDR4, eMMC, AXP853T PMIC) on a PRO-T507-B base board.

Add a defconfig with TF-A, U-Boot 2026.10 and Linux 7.3.11, from the
latest long-term series. The board is not supported by U-Boot and Linux
yet, so carry the patches that add it:
- U-Boot: SPL support for the PMIC, which has to switch on several
  supplies, and the board itself;
- Linux, backported from mainline: the driver support for the second
  Ethernet controller, and a clock fix for random hangs of T507 boards
  when the CPU frequency changes;
- Linux, not merged yet: the device tree node of the second Ethernet
  controller, the board device tree, and the reset of the gigabit PHY
  after its clock is enabled, without which the link never comes up at
  1 Gbps.

HDMI, Wi-Fi, Bluetooth and hardware video decoding are left out: the
H616 display pipeline is not in Linux yet, the firmware of the AP6236
module is not packaged yet, and the H616 video engine is not supported
by Linux 7.3.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   2 +
 board/rongpin/pro-t507/genimage.cfg           |  17 +
 board/rongpin/pro-t507/linux.fragment         |  14 +
 .../arm-trusted-firmware.hash                 |   2 +
 ...6-register-CPU-PLL-notifier-before-m.patch |  57 ++
 ...-reset-the-MAC-after-PHY-initializat.patch | 130 ++++
 ...-add-support-for-Allwinner-H616-EMAC.patch |  70 ++
 ...-allwinner-h616-add-EMAC1-controller.patch |  69 ++
 ...4-dts-allwinner-Add-Rongpin-PRO-T507.patch | 603 ++++++++++++++++++
 ...phy-realtek-Reset-after-clock-enable.patch |  52 ++
 .../rongpin/pro-t507/patches/linux/linux.hash |   2 +
 ...001-power-axp-add-AXP858-SPL-support.patch | 274 ++++++++
 ...002-sunxi-add-Rongpin-PRO-T507-board.patch | 384 +++++++++++
 .../rongpin/pro-t507/patches/uboot/uboot.hash |   2 +
 board/rongpin/pro-t507/readme.txt             |  32 +
 .../boot/extlinux/extlinux.conf               |   4 +
 configs/rongpin_pro_t507_defconfig            |  43 ++
 17 files changed, 1757 insertions(+)
 create mode 100644 board/rongpin/pro-t507/genimage.cfg
 create mode 100644 board/rongpin/pro-t507/linux.fragment
 create mode 100644 board/rongpin/pro-t507/patches/arm-trusted-firmware/arm-trusted-firmware.hash
 create mode 100644 board/rongpin/pro-t507/patches/linux/0001-clk-sunxi-ng-h616-register-CPU-PLL-notifier-before-m.patch
 create mode 100644 board/rongpin/pro-t507/patches/linux/0002-net-stmmac-sun8i-reset-the-MAC-after-PHY-initializat.patch
 create mode 100644 board/rongpin/pro-t507/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC.patch
 create mode 100644 board/rongpin/pro-t507/patches/linux/0004-arm64-dts-allwinner-h616-add-EMAC1-controller.patch
 create mode 100644 board/rongpin/pro-t507/patches/linux/0005-arm64-dts-allwinner-Add-Rongpin-PRO-T507.patch
 create mode 100644 board/rongpin/pro-t507/patches/linux/0006-net-phy-realtek-Reset-after-clock-enable.patch
 create mode 100644 board/rongpin/pro-t507/patches/linux/linux.hash
 create mode 100644 board/rongpin/pro-t507/patches/uboot/0001-power-axp-add-AXP858-SPL-support.patch
 create mode 100644 board/rongpin/pro-t507/patches/uboot/0002-sunxi-add-Rongpin-PRO-T507-board.patch
 create mode 100644 board/rongpin/pro-t507/patches/uboot/uboot.hash
 create mode 100644 board/rongpin/pro-t507/readme.txt
 create mode 100644 board/rongpin/pro-t507/rootfs_overlay/boot/extlinux/extlinux.conf
 create mode 100644 configs/rongpin_pro_t507_defconfig

diff --git a/DEVELOPERS b/DEVELOPERS
index d7e3247948..d30e31745f 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1344,6 +1344,7 @@ F:	board/mangopi/mq1rdw2/
 F:	board/olimex/a*
 F:	board/pine64/rockpro64
 F:	board/rockchip/px30-evb/
+F:	board/rongpin/
 F:	configs/amarula_vyasa_rk3288_defconfig
 F:	configs/asus_tinker_rk3288_defconfig
 F:	configs/bananapi_m2_berry_defconfig
@@ -1355,6 +1356,7 @@ F:	configs/mangopi_mq1rdw2_defconfig
 F:	configs/olimex_a*
 F:	configs/rockchip_px30_evb_defconfig
 F:	configs/rockpro64_defconfig
+F:	configs/rongpin_pro_t507_defconfig
 F:	package/at/
 F:	package/bind/
 F:	package/binutils/
diff --git a/board/rongpin/pro-t507/genimage.cfg b/board/rongpin/pro-t507/genimage.cfg
new file mode 100644
index 0000000000..00856b3996
--- /dev/null
+++ b/board/rongpin/pro-t507/genimage.cfg
@@ -0,0 +1,17 @@
+image sdcard.img {
+	hdimage {
+	}
+
+	partition u-boot {
+		in-partition-table = "no"
+		image = "u-boot-sunxi-with-spl.bin"
+		offset = 8K
+		size = 1016K # 1MiB - 8KiB
+	}
+
+	partition rootfs {
+		partition-type = 0x83
+		bootable = "true"
+		image = "rootfs.ext4"
+	}
+}
diff --git a/board/rongpin/pro-t507/linux.fragment b/board/rongpin/pro-t507/linux.fragment
new file mode 100644
index 0000000000..456944805f
--- /dev/null
+++ b/board/rongpin/pro-t507/linux.fragment
@@ -0,0 +1,14 @@
+# IP101GR PHY of the second Ethernet port
+CONFIG_ICPLUS_PHY=m
+# CPU frequency scaling
+CONFIG_ARM_ALLWINNER_SUN50I_CPUFREQ_NVMEM=y
+# UART5 on header J412, as ttyS5
+CONFIG_SERIAL_8250_RUNTIME_UARTS=8
+# GPU power domain
+CONFIG_SUN50I_H6_PRCM_PPU=y
+# Line out of the internal audio codec
+CONFIG_SND_SUN4I_CODEC=m
+# ADC inputs
+CONFIG_SUN20I_GPADC=m
+# Power key of the AXP853T PMIC
+CONFIG_INPUT_AXP20X_PEK=m
diff --git a/board/rongpin/pro-t507/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/rongpin/pro-t507/patches/arm-trusted-firmware/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..dd51471322
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  3ab7e90d6fc3364815ad7770d7aa7af9cfd68edde43da7123f5f38f80e034c44  arm-trusted-firmware-lts-v2.12.1-git4.tar.gz
diff --git a/board/rongpin/pro-t507/patches/linux/0001-clk-sunxi-ng-h616-register-CPU-PLL-notifier-before-m.patch b/board/rongpin/pro-t507/patches/linux/0001-clk-sunxi-ng-h616-register-CPU-PLL-notifier-before-m.patch
new file mode 100644
index 0000000000..45a62defe9
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/0001-clk-sunxi-ng-h616-register-CPU-PLL-notifier-before-m.patch
@@ -0,0 +1,57 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Ilya Titov <ilya.titov@wirenboard.com>
+Date: Mon, 9 Nov 2026 12:09:14 +0300
+Subject: [PATCH] clk: sunxi-ng: h616: register CPU PLL notifier before mux
+ notifier
+
+Currently the CPU mux notifier is registered first, so on
+POST_RATE_CHANGE the CPU is switched back to PLL_CPUX before the PLL
+notifier re-locks it. The CPU then runs from the PLL while it is still
+settling. The comment for ccu_pll_notifier_cb() says it must be
+registered first, and the other sunxi-ng drivers (A33, H3, R40, A64,
+A100) do it in that order.
+
+We see random hangs and oopses on T507 based boards when cpufreq
+switches frequency often. In the oopses and JTAG dumps we captured, CPU0
+was always in ccu_mux_notifier_cb() or ccu_pll_notifier_cb(). Other
+CPUs were usually stuck on dsb after tlbi, waiting for CPU0.
+
+Running a random walk over all OPPs with some load on other cores, two
+boards hung 20+ times in about 3 days. With the PLL notifier registered
+first there were no hangs in the same time.
+
+Fixes: 087b4083d3f9 ("clk: sunxi-ng: h616: Reparent CPU clock during frequency changes")
+Cc: stable@vger.kernel.org
+Signed-off-by: Ilya Titov <ilya.titov@wirenboard.com>
+Link: https://patch.msgid.link/20261109090914.46872-1-ilya.titov@wirenboard.com
+Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
+Upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=0ec5e7572ddcb2b3c111cea8850585f1ec82b3db
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 9 ++++++---
+ 1 file changed, 6 insertions(+), 3 deletions(-)
+
+diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+index 955c61483..00b7811f3 100644
+--- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
++++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+@@ -1235,13 +1235,16 @@ static int sun50i_h616_ccu_probe(struct platform_device *pdev)
+ 	if (ret)
+ 		return ret;
+ 
++	/*
++	 * Re-lock the CPU PLL after any rate changes. Must be registered
++	 * before the mux notifier, so CPU goes back to a locked PLL.
++	 */
++	ccu_pll_notifier_register(&sun50i_h616_pll_cpu_nb);
++
+ 	/* Reparent CPU during CPU PLL rate changes */
+ 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+ 				  &sun50i_h616_cpu_nb);
+ 
+-	/* Re-lock the CPU PLL after any rate changes */
+-	ccu_pll_notifier_register(&sun50i_h616_pll_cpu_nb);
+-
+ 	/* Reparent GPU during GPU PLL rate changes */
+ 	ccu_mux_notifier_register(pll_gpu_clk.common.hw.clk,
+ 				  &sun50i_h616_gpu_nb);
diff --git a/board/rongpin/pro-t507/patches/linux/0002-net-stmmac-sun8i-reset-the-MAC-after-PHY-initializat.patch b/board/rongpin/pro-t507/patches/linux/0002-net-stmmac-sun8i-reset-the-MAC-after-PHY-initializat.patch
new file mode 100644
index 0000000000..8a0592804a
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/0002-net-stmmac-sun8i-reset-the-MAC-after-PHY-initializat.patch
@@ -0,0 +1,130 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sun, 27 Sep 2026 12:52:19 -0600
+Subject: [PATCH] net: stmmac: sun8i: reset the MAC after PHY initialization
+
+The MAC software reset needs a running receive clock from the PHY.
+Resetting the MAC at the end of probe therefore fails when the PHY driver
+has not been loaded or its probe has deferred on a missing supplier. The
+failure removes the MAC and its MDIO bus, so loading the missing driver
+later cannot recover the interface without reprobing the MAC.
+
+Perform the software reset in the DMA reset callback instead. The stmmac
+core calls it during hardware setup after attaching and initializing the
+PHY, and resumes a suspended PHY before reopening or resuming the MAC.
+Mask interrupts before requesting the reset and retain the existing
+DMA and interrupt-register clearing even if the reset times out. Return
+reset errors through the normal hardware-setup error path.
+
+Remove the unconditional reset from probe. Keep the separate H3 MDIO-mux
+reset after switching the mux and powering the selected PHY, since it is
+needed to latch the selected interface before MDIO accesses.
+
+Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
+Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Link: https://patch.msgid.link/20260927-submit-h616-emac1-v1-v6-1-e64971f4e414@gmail.com
+Signed-off-by: Jakub Kicinski <kuba@kernel.org>
+Upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=fee9c17671b6fc008398ad389434eeb134e028fe
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 53 +++++++++----------
+ 1 file changed, 26 insertions(+), 27 deletions(-)
+
+diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+index 48c52eb96..9598c386b 100644
+--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
++++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+@@ -269,11 +269,33 @@ static const struct emac_variant emac_variant_h6 = {
+ #define SYSCON_ETCS_EXT_GMII	0x1
+ #define SYSCON_ETCS_INT_GMII	0x2
+ 
++static int sun8i_dwmac_reset(void __iomem *ioaddr)
++{
++	u32 v;
++
++	v = readl(ioaddr + EMAC_BASIC_CTL1);
++	writel(v | 0x01, ioaddr + EMAC_BASIC_CTL1);
++
++	/* The timeout was previously set to 10ms, but some board (OrangePI0)
++	 * need more if no cable plugged. 100ms seems OK
++	 */
++	return readl_poll_timeout(ioaddr + EMAC_BASIC_CTL1, v,
++				  !(v & 0x01), 100, 100000);
++}
++
+ /* sun8i_dwmac_dma_reset() - reset the EMAC
+  * Called from stmmac via stmmac_dma_ops->reset
+  */
+ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
+ {
++	int ret;
++
++	writel(0, ioaddr + EMAC_INT_EN);
++
++	/* The PHY receive clock must be running for the reset to complete. */
++	ret = sun8i_dwmac_reset(ioaddr);
++
++	/* Leave DMA and interrupts disabled even if the reset timed out. */
+ 	writel(0, ioaddr + EMAC_RX_CTL1);
+ 	writel(0, ioaddr + EMAC_TX_CTL1);
+ 	writel(0, ioaddr + EMAC_RX_FRM_FLT);
+@@ -281,7 +303,7 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
+ 	writel(0, ioaddr + EMAC_TX_DESC_LIST);
+ 	writel(0, ioaddr + EMAC_INT_EN);
+ 	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
+-	return 0;
++	return ret;
+ }
+ 
+ /* sun8i_dwmac_dma_init() - initialize the EMAC
+@@ -738,27 +760,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
+ 	writel(v, ioaddr + EMAC_TX_FLOW_CTL);
+ }
+ 
+-static int sun8i_dwmac_reset(struct stmmac_priv *priv)
+-{
+-	u32 v;
+-	int err;
+-
+-	v = readl(priv->ioaddr + EMAC_BASIC_CTL1);
+-	writel(v | 0x01, priv->ioaddr + EMAC_BASIC_CTL1);
+-
+-	/* The timeout was previously set to 10ms, but some board (OrangePI0)
+-	 * need more if no cable plugged. 100ms seems OK
+-	 */
+-	err = readl_poll_timeout(priv->ioaddr + EMAC_BASIC_CTL1, v,
+-				 !(v & 0x01), 100, 100000);
+-
+-	if (err) {
+-		dev_err(priv->device, "EMAC reset timeout\n");
+-		return err;
+-	}
+-	return 0;
+-}
+-
+ /* Search in mdio-mux node for internal PHY node and get its clk/reset */
+ static int get_ephy_nodes(struct stmmac_priv *priv)
+ {
+@@ -895,7 +896,9 @@ static int mdio_mux_syscon_switch_fn(int current_child, int desired_child,
+ 		/* After changing syscon value, the MAC need reset or it will
+ 		 * use the last value (and so the last PHY set).
+ 		 */
+-		ret = sun8i_dwmac_reset(priv);
++		ret = sun8i_dwmac_reset(priv->ioaddr);
++		if (ret)
++			dev_err(priv->device, "EMAC reset timeout\n");
+ 	}
+ 	return ret;
+ }
+@@ -1217,10 +1220,6 @@ static int sun8i_dwmac_probe(struct platform_device *pdev)
+ 			dev_err(&pdev->dev, "Failed to register mux\n");
+ 			goto dwmac_mux;
+ 		}
+-	} else {
+-		ret = sun8i_dwmac_reset(priv);
+-		if (ret)
+-			goto dwmac_remove;
+ 	}
+ 
+ 	pm_runtime_put(&pdev->dev);
diff --git a/board/rongpin/pro-t507/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC.patch b/board/rongpin/pro-t507/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC.patch
new file mode 100644
index 0000000000..6caa945212
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC.patch
@@ -0,0 +1,70 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sun, 27 Sep 2026 12:52:21 -0600
+Subject: [PATCH] net: stmmac: sun8i: add support for Allwinner H616 EMAC1
+
+The H616 secondary EMAC uses a separate system-control clock register
+and supports only RMII at 10/100 Mbps. It connects internally to the
+co-packaged AC200 or AC300 EPHY and has no external PHY pins.
+
+Add an EMAC1 variant using the dedicated register and enable only RMII.
+Leave PHY initialization to the PHY driver instead of using the H3
+internal-PHY controls. No RX or TX clock delays are configured for this
+RMII-only variant.
+
+Co-developed-by: Richard Genoud <richard.genoud@bootlin.com>
+Signed-off-by: Richard Genoud <richard.genoud@bootlin.com>
+Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
+Reviewed-by: Andre Przywara <andre.przywara@arm.com>
+Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
+Tested-by: Alastair D'Silva <alastair@d-silva.org>
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Link: https://patch.msgid.link/20260927-submit-h616-emac1-v1-v6-3-e64971f4e414@gmail.com
+Signed-off-by: Jakub Kicinski <kuba@kernel.org>
+Upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=61240e48a67de166ddf29a93e0bdf603be04e0c8
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+index 9598c386b..0ea1860cf 100644
+--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
++++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+@@ -81,6 +81,13 @@ static const struct reg_field sun8i_syscon_reg_field = {
+ 	.msb = 31,
+ };
+ 
++/* EMAC1 clock register @ 0x34 in the "system control" address range */
++static const struct reg_field sun8i_syscon_reg_field_emac1 = {
++	.reg = 0x34,
++	.lsb = 0,
++	.msb = 31,
++};
++
+ /* EMAC clock register @ 0x164 in the CCU address range */
+ static const struct reg_field sun8i_ccu_reg_field = {
+ 	.reg = 0x164,
+@@ -143,6 +150,13 @@ static const struct emac_variant emac_variant_h6 = {
+ 	.tx_delay_max = 7,
+ };
+ 
++static const struct emac_variant emac_variant_h616_emac1 = {
++	.syscon_field = &sun8i_syscon_reg_field_emac1,
++	/* The co-packaged AC200/AC300 PHY does not use the H3 PHY controls. */
++	.soc_has_internal_phy = false,
++	.support_rmii = true,
++};
++
+ #define EMAC_BASIC_CTL0 0x00
+ #define EMAC_BASIC_CTL1 0x04
+ #define EMAC_INT_STA    0x08
+@@ -1277,6 +1291,8 @@ static const struct of_device_id sun8i_dwmac_match[] = {
+ 		.data = &emac_variant_a64 },
+ 	{ .compatible = "allwinner,sun50i-h6-emac",
+ 		.data = &emac_variant_h6 },
++	{ .compatible = "allwinner,sun50i-h616-emac1",
++		.data = &emac_variant_h616_emac1 },
+ 	{ }
+ };
+ MODULE_DEVICE_TABLE(of, sun8i_dwmac_match);
diff --git a/board/rongpin/pro-t507/patches/linux/0004-arm64-dts-allwinner-h616-add-EMAC1-controller.patch b/board/rongpin/pro-t507/patches/linux/0004-arm64-dts-allwinner-h616-add-EMAC1-controller.patch
new file mode 100644
index 0000000000..d12d88b509
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/0004-arm64-dts-allwinner-h616-add-EMAC1-controller.patch
@@ -0,0 +1,69 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Richard Genoud <richard.genoud@bootlin.com>
+Date: Wed, 23 Dec 2026 09:41:24 +0100
+Subject: [PATCH] arm64: dts: allwinner: h616: add EMAC1 controller
+
+The H616 has a secondary EMAC controller that supports only RMII at
+10/100 Mbps. It connects through PA0-PA9 to an EPHY in a companion
+AC200 or AC300 package.
+
+Add the EMAC1 controller and RMII pin group. Leave the controller
+disabled for boards to enable when the companion Ethernet hardware
+is present.
+
+Upstream: https://lore.kernel.org/linux-arm-kernel/20260802-submit-acx00-of-dynamic-v1-v1-3-0a53cd9e21cc@gmail.com/
+Signed-off-by: Richard Genoud <richard.genoud@bootlin.com>
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ .../arm64/boot/dts/allwinner/sun50i-h616.dtsi | 30 +++++++++++++++++++
+ 1 file changed, 30 insertions(+)
+
+diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi
+index 1598e8625..7171e5576 100644
+--- a/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi
++++ b/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi
+@@ -385,6 +385,14 @@ nand_rb1_pin: nand-rb1-pin {
+ 				bias-pull-up;
+ 			};
+ 
++			/omit-if-no-ref/
++			rmii_emac1_pins: rmii-emac1-pins {
++				pins = "PA0", "PA1", "PA2", "PA3", "PA4",
++					"PA5", "PA6", "PA7", "PA8", "PA9";
++				function = "emac1";
++				drive-strength = <40>;
++			};
++
+ 			/omit-if-no-ref/
+ 			spi0_pins: spi0-pins {
+ 				pins = "PC0", "PC2", "PC4";
+@@ -742,6 +750,28 @@ mdio0: mdio {
+ 			};
+ 		};
+ 
++		emac1: ethernet@5030000 {
++			compatible = "allwinner,sun50i-h616-emac1";
++			reg = <0x05030000 0x10000>;
++			interrupts = <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH>;
++			interrupt-names = "macirq";
++			clocks = <&ccu CLK_BUS_EMAC1>;
++			clock-names = "stmmaceth";
++			resets = <&ccu RST_BUS_EMAC1>;
++			reset-names = "stmmaceth";
++			syscon = <&syscon>;
++			pinctrl-names = "default";
++			pinctrl-0 = <&rmii_emac1_pins>;
++			phy-mode = "rmii";
++			status = "disabled";
++
++			mdio1: mdio {
++				compatible = "snps,dwmac-mdio";
++				#address-cells = <1>;
++				#size-cells = <0>;
++			};
++		};
++
+ 		gpadc: adc@5070000 {
+ 			compatible = "allwinner,sun50i-h616-gpadc",
+ 				     "allwinner,sun20i-d1-gpadc";
diff --git a/board/rongpin/pro-t507/patches/linux/0005-arm64-dts-allwinner-Add-Rongpin-PRO-T507.patch b/board/rongpin/pro-t507/patches/linux/0005-arm64-dts-allwinner-Add-Rongpin-PRO-T507.patch
new file mode 100644
index 0000000000..2aab30b051
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/0005-arm64-dts-allwinner-Add-Rongpin-PRO-T507.patch
@@ -0,0 +1,603 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 31 Dec 2026 15:51:56 +0100
+Subject: [PATCH] arm64: dts: allwinner: Add Rongpin PRO-T507
+
+The Rongpin PRO-T507 is a development board built around the Allwinner
+T507, a variant of the H616 die: a PRO-T507-C core board (T507, LPDDR4,
+eMMC, AXP853T PMIC) on a PRO-T507-B base board.
+
+Describe it from the base board schematic: the serial console on UART0
+(PH0/PH1), the TTL serial port on UART5, the microSD card slot, the
+eMMC, the Mali-G31 GPU, the RTL8211F gigabit Ethernet PHY on EMAC0, the
+IP101GR 10/100 Ethernet PHY on EMAC1, the USB OTG port, the GL850G USB
+hub, the mini-PCIe modem slot, the AP6236 Wi-Fi and Bluetooth, the
+HYM8563 RTC, the speaker amplifier on the line output, the ADC inputs and
+key, the I2C bus of the touch panel connector, the user LED and the fan.
+
+There is no schematic of the core board, so only the AXP853T outputs
+with a known use are described: the CPU and GPU supplies, the 3.3V I/O
+supply and the PE, PG and PI GPIO bank supplies. The bootloader
+switches on those that are off at power-up.
+
+The PHY reset times come from the datasheets: 10 ms low and at least
+72 ms before the first register access for the RTL8211F (rev. 1.7,
+section 7.17), 10 ms low and at most 10 ms until the clock output is
+ready for the IP101GR (IP101G-DS-R01, section 7.4.1).
+
+The RTL8211F gets its 25 MHz clock from the SoC, and its reset is released
+before the PHY driver enables that clock. To link at 1 Gbps it needs
+another reset with the clock running, which is up to the PHY driver and
+is not part of this patch.
+
+Keep the GPU supply always on, like the other H616 boards: the board
+hangs if the GPU driver loads after the kernel has switched the unused
+supply off. The vendor GPU driver enables this supply before it opens
+the GPU power gate in the PRCM, while in Linux the power domain is
+switched on first.
+
+The OTG connector has no ID pin: host mode needs PE9, which pulls the ID
+line low. PE9 is not described yet, so the port stays in device mode.
+
+Not described yet: the HDMI output, which needs the H616 display
+pipeline, LVDS, the AC107 microphone codec and the touch panel.
+
+Upstream: not yet submitted
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ arch/arm64/boot/dts/allwinner/Makefile        |   1 +
+ arch/arm64/boot/dts/allwinner/Makefile.orig   |  69 +++
+ .../sun50i-t507-rongpin-pro-t507.dts          | 456 ++++++++++++++++++
+ 3 files changed, 526 insertions(+)
+ create mode 100644 arch/arm64/boot/dts/allwinner/Makefile.orig
+ create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-t507-rongpin-pro-t507.dts
+
+diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
+index aa21f58a4..654d41e41 100644
+--- a/arch/arm64/boot/dts/allwinner/Makefile
++++ b/arch/arm64/boot/dts/allwinner/Makefile
+@@ -63,6 +63,7 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-2024.dtb
+ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-h.dtb
+ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-plus.dtb
+ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-sp.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-t507-rongpin-pro-t507.dtb
+ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-a527-cubie-a5e.dtb
+ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-h728-x96qpro+.dtb
+ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-avaota-a1.dtb
+diff --git a/arch/arm64/boot/dts/allwinner/Makefile.orig b/arch/arm64/boot/dts/allwinner/Makefile.orig
+new file mode 100644
+index 000000000..aa21f58a4
+--- /dev/null
++++ b/arch/arm64/boot/dts/allwinner/Makefile.orig
+@@ -0,0 +1,69 @@
++# SPDX-License-Identifier: GPL-2.0
++# Enables support for device-tree overlays for named devices
++DTC_FLAGS_sun50i-a64-pine64-lts := -@
++DTC_FLAGS_sun50i-a64-pine64 := -@
++DTC_FLAGS_sun50i-a64-pine64-plus := -@
++DTC_FLAGS_sun50i-a64-sopine-baseboard := -@
++
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-amarula-relic.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-bananapi-m64.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-nanopi-a64.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-oceanic-5205-5inmfd.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-olinuxino.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-olinuxino-emmc.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-orangepi-win.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pine64-lts.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pine64-plus.dtb sun50i-a64-pine64.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pinebook.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pinephone-1.0.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pinephone-1.1.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pinephone-1.2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pinetab.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-pinetab-early-adopter.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-sopine-baseboard.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-teres-i.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h64-remix-mini-pc.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a100-allwinner-perf1.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-helperboard.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-liontron-h-a133l.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-bananapi-m2-plus.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-bananapi-m2-plus-v1.2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-emlid-neutis-n5-devboard.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-libretech-all-h3-cc.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-libretech-all-h3-it.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-libretech-all-h5-cc.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-nanopi-neo2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-nanopi-neo-plus2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-nanopi-r1s-h5.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-orangepi-pc2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-orangepi-prime.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-orangepi-zero-plus.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-orangepi-zero-plus2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-beelink-gs1.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-orangepi-3.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-orangepi-lite2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-orangepi-one-plus.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-pine-h64.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-pine-h64-model-b.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-taiqicat-a01.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-tanix-tx6.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h6-tanix-tx6-mini.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h313-tanix-tx1.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h313-x96q.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h616-bigtreetech-cb1-manta.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h616-bigtreetech-pi.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h616-orangepi-zero2.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h616-x96-mate.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h618-longanpi-3h.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h618-orangepi-zero2w.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h618-orangepi-zero3.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h618-transpeed-8k618-t.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h618-yuzukihd-chameleon.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-2024.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-h.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-plus.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h700-anbernic-rg35xx-sp.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun55i-a527-cubie-a5e.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun55i-h728-x96qpro+.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-avaota-a1.dtb
++dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-orangepi-4a.dtb
+diff --git a/arch/arm64/boot/dts/allwinner/sun50i-t507-rongpin-pro-t507.dts b/arch/arm64/boot/dts/allwinner/sun50i-t507-rongpin-pro-t507.dts
+new file mode 100644
+index 000000000..ce9fe018e
+--- /dev/null
++++ b/arch/arm64/boot/dts/allwinner/sun50i-t507-rongpin-pro-t507.dts
+@@ -0,0 +1,456 @@
++// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
++/*
++ * Rongpin PRO-T507 development board: a PRO-T507-C core board (T507,
++ * LPDDR4, eMMC, AXP853T PMIC) on a PRO-T507-B base board.
++ *
++ * The Allwinner T507 is the industrial variant of the H616 die.
++ *
++ * The bootloader switches on the PMIC outputs that are off at power-up:
++ * DCDC4 (VDD-GPU), BLDO1 (VCC-HDMI), BLDO4 (VCC-PE), CLDO2 (VCC-PG) and
++ * CLDO3 (VCC-PI).
++ *
++ * Not described yet: the HDMI output (the H616 display pipeline is not
++ * supported yet), LVDS, the AC107 microphone codec and the touch panel.
++ * The CAN transceiver is not populated.
++ */
++
++/dts-v1/;
++
++#include "sun50i-h616.dtsi"
++#include "sun50i-h616-cpu-opp.dtsi"
++
++#include <dt-bindings/gpio/gpio.h>
++#include <dt-bindings/input/input.h>
++#include <dt-bindings/leds/common.h>
++#include <dt-bindings/thermal/thermal.h>
++
++/ {
++	model = "Rongpin PRO-T507";
++	compatible = "rongpin,pro-t507", "rongpin,pro-t507-c",
++		     "allwinner,sun50i-h616";
++
++	aliases {
++		ethernet0 = &emac0;
++		ethernet1 = &emac1;
++		mmc0 = &mmc0;
++		mmc1 = &mmc2;
++		mmc2 = &mmc1;
++		rtc0 = &hym8563;
++		rtc1 = &rtc;
++		serial0 = &uart0;
++		serial1 = &uart1;
++		serial5 = &uart5;
++	};
++
++	chosen {
++		stdout-path = "serial0:115200n8";
++	};
++
++	fan: fan {
++		compatible = "gpio-fan";
++		gpios = <&pio 4 10 GPIO_ACTIVE_HIGH>;	/* PE10 */
++		gpio-fan,speed-map = <0 0>, <5000 1>;
++		#cooling-cells = <2>;
++	};
++
++	leds {
++		compatible = "gpio-leds";
++
++		led-0 {
++			function = LED_FUNCTION_HEARTBEAT;
++			color = <LED_COLOR_ID_RED>;
++			gpios = <&pio 4 17 GPIO_ACTIVE_HIGH>;	/* PE17 */
++			linux,default-trigger = "heartbeat";
++		};
++	};
++
++	reg_vcc1v8: regulator-vcc1v8 {
++		/* PMIC output, left at its power-on default */
++		compatible = "regulator-fixed";
++		regulator-name = "vcc-1v8";
++		regulator-min-microvolt = <1800000>;
++		regulator-max-microvolt = <1800000>;
++		regulator-always-on;
++	};
++
++	reg_vdd_12v: regulator-vdd-12v {
++		/* 12V DC input */
++		compatible = "regulator-fixed";
++		regulator-name = "vdd-12v";
++		regulator-min-microvolt = <12000000>;
++		regulator-max-microvolt = <12000000>;
++		regulator-always-on;
++	};
++
++	reg_vdd_5v: regulator-vdd-5v {
++		/* SY8113B buck: HDMI, USB and LVDS 5V */
++		compatible = "regulator-fixed";
++		regulator-name = "vdd-5v";
++		regulator-min-microvolt = <5000000>;
++		regulator-max-microvolt = <5000000>;
++		vin-supply = <&reg_vdd_12v>;
++		gpio = <&pio 4 11 GPIO_ACTIVE_HIGH>;	/* PE11 */
++		enable-active-high;
++		regulator-always-on;
++	};
++
++	reg_usb0_vbus: regulator-usb0-vbus {
++		/* LPW5206 switch of the OTG port */
++		compatible = "regulator-fixed";
++		regulator-name = "usb0-vbus";
++		regulator-min-microvolt = <5000000>;
++		regulator-max-microvolt = <5000000>;
++		vin-supply = <&reg_vdd_5v>;
++		gpio = <&pio 4 2 GPIO_ACTIVE_HIGH>;	/* PE2 */
++		enable-active-high;
++	};
++
++	reg_usb_hub_vbus: regulator-usb-hub-vbus {
++		/* LPW5206 switches of the four ports of the USB hub */
++		compatible = "regulator-fixed";
++		regulator-name = "usb-hub-vbus";
++		regulator-min-microvolt = <5000000>;
++		regulator-max-microvolt = <5000000>;
++		vin-supply = <&reg_vdd_5v>;
++		gpio = <&pio 4 3 GPIO_ACTIVE_HIGH>;	/* PE3 */
++		enable-active-high;
++	};
++
++	wifi_pwrseq: pwrseq {
++		compatible = "mmc-pwrseq-simple";
++		clocks = <&rtc CLK_OSC32K_FANOUT>;
++		clock-names = "ext_clock";
++		pinctrl-0 = <&x32clk_fanout_pin>;
++		pinctrl-names = "default";
++		reset-gpios = <&pio 4 5 GPIO_ACTIVE_LOW>;	/* PE5 WL-REG-ON */
++	};
++};
++
++&{/thermal-zones/cpu-thermal/trips} {
++	cpu_fan: cpu-trip-fan {
++		temperature = <55000>;
++		type = "active";
++		hysteresis = <5000>;
++	};
++};
++
++&{/thermal-zones/cpu-thermal} {
++	cooling-maps {
++		map-fan {
++			trip = <&cpu_fan>;
++			cooling-device = <&fan THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
++		};
++	};
++};
++
++/* VA2213 speaker amplifier on the line output, enabled by PE13 */
++&codec {
++	allwinner,audio-routing = "Speaker", "LINEOUT";
++	allwinner,pa-gpios = <&pio 4 13 GPIO_ACTIVE_HIGH>;	/* PE13 */
++	status = "okay";
++};
++
++&cpu0 {
++	cpu-supply = <&reg_dcdc2>;
++};
++
++/* OTG port */
++&ehci0 {
++	status = "okay";
++};
++
++/* GL850G USB hub: two type-A ports and two headers */
++&ehci1 {
++	#address-cells = <1>;
++	#size-cells = <0>;
++	status = "okay";
++
++	hub@1 {
++		compatible = "usb5e3,608";
++		reg = <1>;
++		reset-gpios = <&pio 4 16 GPIO_ACTIVE_LOW>;	/* PE16 */
++	};
++};
++
++/* mini-PCIe slot for a 3G/4G modem */
++&ehci2 {
++	status = "okay";
++};
++
++/* RTL8211F gigabit PHY, clocked by the 25MHz output of the SoC (PI16) */
++&emac0 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&ext_rgmii_pins>;
++	phy-mode = "rgmii-id";
++	phy-handle = <&ext_rgmii_phy>;
++	phy-supply = <&reg_dcdc1>;
++	status = "okay";
++};
++
++/* IP101GR 10/100 PHY, with its own 25MHz crystal */
++&emac1 {
++	phy-handle = <&ext_rmii_phy>;
++	phy-supply = <&reg_dcdc1>;
++	status = "okay";
++};
++
++/* ADC inputs on header J415, 0 to 1.8V */
++&gpadc {
++	#address-cells = <1>;
++	#size-cells = <0>;
++	status = "okay";
++
++	channel@0 {
++		reg = <0>;
++	};
++
++	channel@1 {
++		reg = <1>;
++	};
++
++	channel@2 {
++		reg = <2>;
++	};
++};
++
++&gpu {
++	mali-supply = <&reg_dcdc4>;
++	status = "okay";
++};
++
++/* RTC behind a level shifter, also on the I2C2 header */
++&i2c2 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&i2c2_pe_pins>;
++	status = "okay";
++
++	hym8563: rtc@51 {
++		compatible = "haoyu,hym8563";
++		reg = <0x51>;
++		#clock-cells = <0>;
++		clock-output-names = "hym8563-clkout";
++	};
++};
++
++/* Touch panel connector, also wired to the AC107 microphone codec */
++&i2c3 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&i2c3_pa_pins>;
++	status = "okay";
++};
++
++/* Key SW3, shorts the input to ground */
++&lradc {
++	vref-supply = <&reg_vcc1v8>;
++	status = "okay";
++
++	button-0 {
++		label = "SW3";
++		linux,code = <KEY_PROG1>;
++		channel = <0>;
++		voltage = <0>;
++	};
++};
++
++&mdio0 {
++	ext_rgmii_phy: ethernet-phy@1 {
++		compatible = "ethernet-phy-id001c.c916";
++		reg = <1>;
++		clocks = <&ccu CLK_EMAC_25M>;
++		reset-gpios = <&pio 8 6 GPIO_ACTIVE_LOW>;	/* PI6 */
++		reset-assert-us = <10000>;
++		reset-deassert-us = <80000>;
++	};
++};
++
++&mdio1 {
++	ext_rmii_phy: ethernet-phy@1 {
++		compatible = "ethernet-phy-id0243.0c54";
++		reg = <1>;
++		reset-gpios = <&pio 0 12 GPIO_ACTIVE_LOW>;	/* PA12 */
++		reset-assert-us = <10000>;
++		reset-deassert-us = <10000>;
++	};
++};
++
++/* microSD card slot */
++&mmc0 {
++	vmmc-supply = <&reg_dcdc1>;
++	cd-gpios = <&pio 5 6 GPIO_ACTIVE_LOW>;	/* PF6 */
++	disable-wp;
++	bus-width = <4>;
++	status = "okay";
++};
++
++/* AP6236 Wi-Fi */
++&mmc1 {
++	vmmc-supply = <&reg_dcdc1>;
++	vqmmc-supply = <&reg_cldo2>;
++	mmc-pwrseq = <&wifi_pwrseq>;
++	bus-width = <4>;
++	non-removable;
++	status = "okay";
++
++	brcmf: wifi@1 {
++		compatible = "brcm,bcm4329-fmac";
++		reg = <1>;
++		interrupt-parent = <&pio>;
++		interrupts = <4 4 IRQ_TYPE_LEVEL_LOW>;	/* PE4 WL-HOST-WAKE */
++		interrupt-names = "host-wake";
++	};
++};
++
++/* on-module eMMC */
++&mmc2 {
++	vmmc-supply = <&reg_dcdc1>;
++	bus-width = <8>;
++	non-removable;
++	cap-mmc-hw-reset;
++	status = "okay";
++};
++
++&ohci0 {
++	status = "okay";
++};
++
++&ohci1 {
++	status = "okay";
++};
++
++&ohci2 {
++	status = "okay";
++};
++
++&pio {
++	vcc-pe-supply = <&reg_bldo4>;
++	vcc-pg-supply = <&reg_cldo2>;
++	vcc-pi-supply = <&reg_cldo3>;
++
++	i2c2_pe_pins: i2c2-pe-pins {
++		pins = "PE20", "PE21";
++		function = "i2c2";
++	};
++
++	i2c3_pa_pins: i2c3-pa-pins {
++		pins = "PA10", "PA11";
++		function = "i2c3";
++	};
++
++	uart5_ph_pins: uart5-ph-pins {
++		pins = "PH2", "PH3";
++		function = "uart5";
++	};
++};
++
++&r_i2c {
++	status = "okay";
++
++	axp853t: pmic@36 {
++		compatible = "x-powers,axp853t", "x-powers,axp15060";
++		reg = <0x36>;
++		interrupts-extended = <&nmi_intc 0 IRQ_TYPE_LEVEL_LOW>;
++		interrupt-controller;
++		#interrupt-cells = <1>;
++
++		/*
++		 * Only the outputs with a known use are described, the
++		 * others are left as the PMIC and the bootloader set them.
++		 */
++		regulators {
++			reg_dcdc1: dcdc1 {
++				regulator-name = "vcc-3v3";
++				regulator-min-microvolt = <3300000>;
++				regulator-max-microvolt = <3300000>;
++				regulator-always-on;
++			};
++
++			reg_dcdc2: dcdc2 {
++				regulator-name = "vdd-cpu";
++				regulator-min-microvolt = <810000>;
++				regulator-max-microvolt = <1100000>;
++				regulator-always-on;
++			};
++
++			/* The board hangs if the GPU driver loads with this off */
++			reg_dcdc4: dcdc4 {
++				regulator-name = "vdd-gpu";
++				regulator-min-microvolt = <810000>;
++				regulator-max-microvolt = <990000>;
++				regulator-always-on;
++			};
++
++			reg_bldo4: bldo4 {
++				regulator-name = "vcc-pe";
++				regulator-min-microvolt = <1800000>;
++				regulator-max-microvolt = <1800000>;
++				regulator-always-on;
++			};
++
++			reg_cldo2: cldo2 {
++				regulator-name = "vcc-pg";
++				regulator-min-microvolt = <1800000>;
++				regulator-max-microvolt = <1800000>;
++				regulator-always-on;
++			};
++
++			reg_cldo3: cldo3 {
++				regulator-name = "vcc-pi";
++				regulator-min-microvolt = <3300000>;
++				regulator-max-microvolt = <3300000>;
++				regulator-always-on;
++			};
++		};
++	};
++};
++
++/* debug console */
++&uart0 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&uart0_ph_pins>;
++	status = "okay";
++};
++
++/* AP6236 Bluetooth */
++&uart1 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&uart1_pins>, <&uart1_rts_cts_pins>;
++	uart-has-rtscts;
++	status = "okay";
++
++	bluetooth {
++		compatible = "brcm,bcm43438-bt";
++		clocks = <&rtc CLK_OSC32K_FANOUT>;
++		clock-names = "lpo";
++		vbat-supply = <&reg_dcdc1>;
++		vddio-supply = <&reg_cldo2>;
++		device-wakeup-gpios = <&pio 4 7 GPIO_ACTIVE_HIGH>;	/* PE7 */
++		host-wakeup-gpios = <&pio 4 6 GPIO_ACTIVE_HIGH>;	/* PE6 */
++		shutdown-gpios = <&pio 4 8 GPIO_ACTIVE_HIGH>;	/* PE8 */
++		max-speed = <1500000>;
++	};
++};
++
++/* 3.3V TTL serial port on header J412 */
++&uart5 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&uart5_ph_pins>;
++	status = "okay";
++};
++
++/*
++ * The OTG connector has no ID pin: PE9 pulls the ID line (PE0) low
++ * through a transistor to switch to host mode. PE9 is not described yet,
++ * so the port stays in device mode.
++ */
++&usbotg {
++	dr_mode = "otg";
++	status = "okay";
++};
++
++&usbphy {
++	usb0_id_det-gpios = <&pio 4 0 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>;	/* PE0 */
++	usb0_vbus_det-gpios = <&pio 4 1 GPIO_ACTIVE_HIGH>;	/* PE1 */
++	usb0_vbus-supply = <&reg_usb0_vbus>;
++	usb1_vbus-supply = <&reg_usb_hub_vbus>;
++	status = "okay";
++};
diff --git a/board/rongpin/pro-t507/patches/linux/0006-net-phy-realtek-Reset-after-clock-enable.patch b/board/rongpin/pro-t507/patches/linux/0006-net-phy-realtek-Reset-after-clock-enable.patch
new file mode 100644
index 0000000000..c4f897c7fd
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/0006-net-phy-realtek-Reset-after-clock-enable.patch
@@ -0,0 +1,52 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Sebastian Reichel <sebastian.reichel@collabora.com>
+Date: Wed, 30 Dec 2026 19:27:10 +0100
+Subject: [PATCH] net: phy: realtek: Reset after clock enable
+
+On Radxa ROCK 4D boards we are seeing some issues with PHY detection and
+stability (e.g. link loss or not capable of transceiving packages) after
+new board revisions switched from a dedicated crystal to providing the
+25 MHz PHY input clock from the SoC instead.
+
+This board is using a RTL8211F PHY, which is connected to an always-on
+regulator. Unfortunately the datasheet does not explicitly mention the
+power-up sequence regarding the clock, but it seems to assume that the
+clock is always-on (i.e. dedicated crystal).
+
+By doing an explicit reset after enabling the clock, the issue on the
+boards could no longer be observed.
+
+The Rongpin PRO-T507 has the same problem: the clock of its RTL8211F
+comes from the Allwinner T507, and the PHY is out of reset before the
+driver enables it. Autonegotiation completes, but the link drops within
+a second at 100 Mbps and never comes up at 1 Gbps. With a reset while
+the clock is running the link is stable at 1 Gbps.
+
+Fixes: 7300c9b574cc ("net: phy: realtek: Add optional external PHY clock")
+Cc: stable@vger.kernel.org
+Link: https://lore.kernel.org/r/20250724-phy-realtek-clock-fix-v2-1-ae53e341afb7@kernel.org
+Upstream: https://lore.kernel.org/r/20250724-phy-realtek-clock-fix-v2-1-ae53e341afb7@kernel.org (v2, changed as described above)
+Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
+[only reset if there is a clock, only at probe, add the PRO-T507]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/net/phy/realtek/realtek_main.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
+index 07d38451a..7d5cd0564 100644
+--- a/drivers/net/phy/realtek/realtek_main.c
++++ b/drivers/net/phy/realtek/realtek_main.c
+@@ -722,6 +722,12 @@ static int rtl821x_probe(struct phy_device *phydev)
+ 		return dev_err_probe(dev, PTR_ERR(priv->clk),
+ 				     "failed to get phy clock\n");
+ 
++	/* The PHY needs a reset once its input clock is running */
++	if (priv->clk) {
++		phy_device_reset(phydev, 1);
++		phy_device_reset(phydev, 0);
++	}
++
+ 	priv->enable_aldps = of_property_read_bool(dev->of_node,
+ 						   "realtek,aldps-enable");
+ 	priv->disable_clk_out = of_property_read_bool(dev->of_node,
diff --git a/board/rongpin/pro-t507/patches/linux/linux.hash b/board/rongpin/pro-t507/patches/linux/linux.hash
new file mode 100644
index 0000000000..5fd3ade857
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/linux/linux.hash
@@ -0,0 +1,2 @@
+# From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  8113b22d40f3b971283e134e5c666b3ad7f3874d9c1e9bbc0356ca3ff6cfc65e  linux-7.3.11.tar.xz
diff --git a/board/rongpin/pro-t507/patches/uboot/0001-power-axp-add-AXP858-SPL-support.patch b/board/rongpin/pro-t507/patches/uboot/0001-power-axp-add-AXP858-SPL-support.patch
new file mode 100644
index 0000000000..e6e60119b1
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/uboot/0001-power-axp-add-AXP858-SPL-support.patch
@@ -0,0 +1,274 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 21 Dec 2026 10:35:09 +0100
+Subject: [PATCH] power: axp: add AXP858 SPL support
+
+The AXP858, also sold as AXP853T, is used on T507 boards such as the
+Rongpin PRO-T507. It is reached on the R_I2C bus at address 0x36, like
+the AXP305 of other H616 boards, and its chip ID is 0x44 in register 3.
+
+Several of its outputs that a T507 board needs are off at power-up, so
+the SPL has to switch them on:
+- DCDC4, VDD-GPU: without it the GPU cannot be used;
+- BLDO1, VCC-HDMI in Allwinner's T507 reference design;
+- BLDO4, CLDO2 and CLDO3, which in that design supply the PE, PG and
+  PI GPIO banks (VCC-PE, VCC-PG, VCC-PI).
+
+Add the AXP858 to the generic SPL driver, with its DCDC1-DCDC5,
+BLDO1-BLDO5 and CLDO1-CLDO3 registers taken from the datasheet, and let
+the SPL program DCDC4 (0.9V by default), BLDO1, BLDO4, CLDO2 and CLDO3.
+The other regulators keep their power-up settings.
+
+Upstream: https://lore.kernel.org/u-boot/20261226004157.160312-1-giulio.benetti@benettiengineering.com/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ board/sunxi/board.c     |  9 +++++-
+ drivers/power/Kconfig   | 55 ++++++++++++++++++++++++++++++++++-
+ drivers/power/Makefile  |  1 +
+ drivers/power/axp_spl.c | 64 ++++++++++++++++++++++++++++++++++++-----
+ include/axp_pmic.h      |  2 ++
+ 5 files changed, 122 insertions(+), 9 deletions(-)
+
+diff --git a/board/sunxi/board.c b/board/sunxi/board.c
+index 3d1afec7..fa917103 100644
+--- a/board/sunxi/board.c
++++ b/board/sunxi/board.c
+@@ -586,7 +586,7 @@ void sunxi_board_init(void)
+ 	defined CONFIG_AXP221_POWER || defined CONFIG_AXP305_POWER || \
+ 	defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER || \
+ 	defined CONFIG_AXP313_POWER || defined CONFIG_AXP717_POWER || \
+-	defined CONFIG_AXP803_POWER
++	defined CONFIG_AXP803_POWER || defined CONFIG_AXP858_POWER
+ 	power_failed = axp_init();
+ 
+ 	if (IS_ENABLED(CONFIG_AXP_DISABLE_BOOT_ON_POWERON) && !power_failed) {
+@@ -648,6 +648,13 @@ void sunxi_board_init(void)
+ 	power_failed |= axp_set_fldo(3, CONFIG_AXP_FLDO3_VOLT);
+ #endif
+ 
++#ifdef CONFIG_AXP858_POWER
++	power_failed |= axp_set_bldo(1, CONFIG_AXP_BLDO1_VOLT);
++	power_failed |= axp_set_bldo(4, CONFIG_AXP_BLDO4_VOLT);
++	power_failed |= axp_set_cldo(2, CONFIG_AXP_CLDO2_VOLT);
++	power_failed |= axp_set_cldo(3, CONFIG_AXP_CLDO3_VOLT);
++#endif
++
+ #if defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER
+ 	power_failed |= axp_set_sw(IS_ENABLED(CONFIG_AXP_SW_ON));
+ #endif
+diff --git a/drivers/power/Kconfig b/drivers/power/Kconfig
+index 66c389d0..ad70a951 100644
+--- a/drivers/power/Kconfig
++++ b/drivers/power/Kconfig
+@@ -111,6 +111,15 @@ config AXP313_POWER
+ 	  Select this to enable support for the AXP313 PMIC found on some
+ 	  H616 boards.
+ 
++config AXP858_POWER
++	bool "axp858 pmic support"
++	depends on MACH_SUN50I_H616
++	select AXP_PMIC_BUS
++	select CMD_POWEROFF
++	help
++	  Select this to enable support for the AXP858 PMIC, also sold as
++	  AXP853T, found on some H616 and T507 boards.
++
+ config AXP717_POWER
+ 	bool "axp717 pmic support"
+ 	select AXP_PMIC_BUS
+@@ -163,6 +172,7 @@ config AXP_I2C_ADDRESS
+ 	depends on ARCH_SUNXI && !SUNXI_NO_PMIC
+ 	default 0x36 if AXP305_POWER
+ 	default 0x36 if AXP313_POWER
++	default 0x36 if AXP858_POWER
+ 	default 0x36 if AXP318W_POWER
+ 	default 0x30 if AXP152_POWER
+ 	default 0x34
+@@ -229,12 +239,13 @@ config AXP_DCDC3_VOLT
+ 
+ config AXP_DCDC4_VOLT
+ 	int "axp pmic dcdc4 voltage"
+-	depends on AXP152_POWER || AXP221_POWER || AXP809_POWER || AXP305_POWER
++	depends on AXP152_POWER || AXP221_POWER || AXP809_POWER || AXP305_POWER || AXP858_POWER
+ 	default 1250 if AXP152_POWER
+ 	default 1200 if MACH_SUN6I
+ 	default 0 if MACH_SUN8I
+ 	default 900 if MACH_SUN9I
+ 	default 1500 if AXP305_POWER
++	default 900 if AXP858_POWER
+ 	help
+ 	  Set the voltage (mV) to program the axp pmic dcdc4 at, set to 0 to
+ 	  disable dcdc4.
+@@ -244,6 +255,8 @@ config AXP_DCDC4_VOLT
+ 	  On A80 boards dcdc4 powers VDD-SYS, HDMI, USB OTG and should be 0.9V.
+ 	  On A83T boards dcdc4 is used for VDD-GPU.
+ 	  On H616 boards dcdcd is used for VCC-DRAM.
++	  On boards with an axp858 (axp853t) dcdc4 is usually VDD-GPU, which is
++	  off at power-up, and should be 0.9V.
+ 
+ config AXP_DCDC5_VOLT
+ 	int "axp pmic dcdc5 voltage"
+@@ -445,6 +458,46 @@ config AXP_FLDO3_VOLT
+ 	  Set the voltage (mV) to program the axp pmic fldo3 at, set to 0 to
+ 	  disable fldo3.
+ 
++config AXP_BLDO1_VOLT
++	int "axp pmic bldo1 voltage"
++	depends on AXP858_POWER
++	default 0
++	help
++	  Set the voltage (mV) to program the axp pmic bldo1 at, set to 0 to
++	  disable bldo1.
++	  On T507 boards following the Allwinner reference design, bldo1 is
++	  VCC-HDMI and should be 1.8V.
++
++config AXP_BLDO4_VOLT
++	int "axp pmic bldo4 voltage"
++	depends on AXP858_POWER
++	default 0
++	help
++	  Set the voltage (mV) to program the axp pmic bldo4 at, set to 0 to
++	  disable bldo4.
++	  On T507 boards following the Allwinner reference design, bldo4 is
++	  VCC-PE, the supply of the PE GPIO bank, and is usually 1.8V.
++
++config AXP_CLDO2_VOLT
++	int "axp pmic cldo2 voltage"
++	depends on AXP858_POWER
++	default 0
++	help
++	  Set the voltage (mV) to program the axp pmic cldo2 at, set to 0 to
++	  disable cldo2.
++	  On T507 boards following the Allwinner reference design, cldo2 is
++	  VCC-PG, the supply of the PG GPIO bank (SDIO Wi-Fi, UART1).
++
++config AXP_CLDO3_VOLT
++	int "axp pmic cldo3 voltage"
++	depends on AXP858_POWER
++	default 0
++	help
++	  Set the voltage (mV) to program the axp pmic cldo3 at, set to 0 to
++	  disable cldo3.
++	  On T507 boards following the Allwinner reference design, cldo3 is
++	  VCC-PI, the supply of the PI GPIO bank (RGMII Ethernet).
++
+ config AXP_SW_ON
+ 	bool "axp pmic sw on"
+ 	depends on AXP809_POWER || AXP818_POWER
+diff --git a/drivers/power/Makefile b/drivers/power/Makefile
+index 1a54898c..38e3e103 100644
+--- a/drivers/power/Makefile
++++ b/drivers/power/Makefile
+@@ -16,6 +16,7 @@ obj-$(CONFIG_AXP305_POWER)	+= axp_spl.o
+ obj-$(CONFIG_AXP313_POWER)	+= axp_spl.o
+ obj-$(CONFIG_AXP318W_POWER)	+= axp_spl.o
+ obj-$(CONFIG_AXP717_POWER)	+= axp_spl.o
++obj-$(CONFIG_AXP858_POWER)	+= axp_spl.o
+ obj-$(CONFIG_AXP809_POWER)	+= axp809.o
+ obj-$(CONFIG_AXP818_POWER)	+= axp818.o
+ obj-$(CONFIG_AXP803_POWER)	+= axp_spl.o
+diff --git a/drivers/power/axp_spl.c b/drivers/power/axp_spl.c
+index 0162ef5e..93501007 100644
+--- a/drivers/power/axp_spl.c
++++ b/drivers/power/axp_spl.c
+@@ -103,6 +103,36 @@ static const struct axp_reg_desc_spl axp_spl_dcdc_regulators[] = {
+ #define AXP_SHUTDOWN_REG	0x32
+ #define AXP_SHUTDOWN_MASK	BIT(7)
+ 
++#elif defined(CONFIG_AXP858_POWER)				/* AXP858 */
++
++static const struct axp_reg_desc_spl axp_spl_dcdc_regulators[] = {
++	{ 0x10, BIT(0), 0x13, 0x1f, 1500, 3400, 100, NA },
++	{ 0x10, BIT(1), 0x14, 0x7f,  500, 1540,  10, 70 },
++	{ 0x10, BIT(2), 0x15, 0x7f,  500, 1540,  10, 70 },
++	{ 0x10, BIT(3), 0x16, 0x7f,  500, 1540,  10, 70 },
++	{ 0x10, BIT(4), 0x17, 0x7f,  800, 1840,  10, 32 },
++};
++
++static const struct axp_reg_desc_spl axp_spl_bldo_regulators[] = {
++	{ 0x11, BIT(5), 0x24, 0x1f,  700, 3300, 100, NA },
++	{ 0x11, BIT(6), 0x25, 0x1f,  700, 3300, 100, NA },
++	{ 0x11, BIT(7), 0x26, 0x1f,  700, 3300, 100, NA },
++	{ 0x12, BIT(0), 0x27, 0x1f,  700, 3300, 100, NA },
++	{ 0x12, BIT(1), 0x28, 0x1f,  700, 3300, 100, NA },
++};
++
++static const struct axp_reg_desc_spl axp_spl_cldo_regulators[] = {
++	{ 0x12, BIT(2), 0x29, 0x1f,  700, 3300, 100, NA },
++	{ 0x12, BIT(3), 0x2a, 0x1f,  700, 3300, 100, NA },
++	{ 0x12, BIT(4), 0x2b, 0x1f,  700, 3300, 100, NA },
++};
++
++#define AXP_CHIP_VERSION	0x3
++#define AXP_CHIP_VERSION_MASK	0xcf
++#define AXP_CHIP_ID		0x44
++#define AXP_SHUTDOWN_REG	0x32
++#define AXP_SHUTDOWN_MASK	BIT(7)
++
+ #else
+ 
+ 	#error "Please define the regulator registers in axp_spl_regulators[]."
+@@ -127,16 +157,10 @@ static u8 axp_mvolt_to_cfg(int mvolt, const struct axp_reg_desc_spl *reg)
+ 	return reg->split + mvolt / (reg->step_mV * 2);
+ }
+ 
+-static int axp_set_dcdc(int dcdc_num, unsigned int mvolt)
++static int axp_set_reg(const struct axp_reg_desc_spl *reg, unsigned int mvolt)
+ {
+-	const struct axp_reg_desc_spl *reg;
+ 	int ret;
+ 
+-	if (dcdc_num < 1 || dcdc_num > ARRAY_SIZE(axp_spl_dcdc_regulators))
+-		return -EINVAL;
+-
+-	reg = &axp_spl_dcdc_regulators[dcdc_num - 1];
+-
+ 	if (mvolt == 0)
+ 		return pmic_bus_clrbits(reg->enable_reg, reg->enable_mask);
+ 
+@@ -147,6 +171,32 @@ static int axp_set_dcdc(int dcdc_num, unsigned int mvolt)
+ 	return pmic_bus_setbits(reg->enable_reg, reg->enable_mask);
+ }
+ 
++static int axp_set_dcdc(int dcdc_num, unsigned int mvolt)
++{
++	if (dcdc_num < 1 || dcdc_num > ARRAY_SIZE(axp_spl_dcdc_regulators))
++		return -EINVAL;
++
++	return axp_set_reg(&axp_spl_dcdc_regulators[dcdc_num - 1], mvolt);
++}
++
++#ifdef CONFIG_AXP858_POWER
++int axp_set_bldo(int bldo_num, unsigned int mvolt)
++{
++	if (bldo_num < 1 || bldo_num > ARRAY_SIZE(axp_spl_bldo_regulators))
++		return -EINVAL;
++
++	return axp_set_reg(&axp_spl_bldo_regulators[bldo_num - 1], mvolt);
++}
++
++int axp_set_cldo(int cldo_num, unsigned int mvolt)
++{
++	if (cldo_num < 1 || cldo_num > ARRAY_SIZE(axp_spl_cldo_regulators))
++		return -EINVAL;
++
++	return axp_set_reg(&axp_spl_cldo_regulators[cldo_num - 1], mvolt);
++}
++#endif
++
+ int axp_set_dcdc1(unsigned int mvolt)
+ {
+ 	return axp_set_dcdc(1, mvolt);
+diff --git a/include/axp_pmic.h b/include/axp_pmic.h
+index 2f547da7..f698e175 100644
+--- a/include/axp_pmic.h
++++ b/include/axp_pmic.h
+@@ -54,6 +54,8 @@ int axp_set_aldo4(unsigned int mvolt);
+ int axp_set_dldo(int dldo_num, unsigned int mvolt);
+ int axp_set_eldo(int eldo_num, unsigned int mvolt);
+ int axp_set_fldo(int fldo_num, unsigned int mvolt);
++int axp_set_bldo(int bldo_num, unsigned int mvolt);
++int axp_set_cldo(int cldo_num, unsigned int mvolt);
+ int axp_set_sw(bool on);
+ int axp_init(void);
+ int axp_get_sid(unsigned int *sid);
diff --git a/board/rongpin/pro-t507/patches/uboot/0002-sunxi-add-Rongpin-PRO-T507-board.patch b/board/rongpin/pro-t507/patches/uboot/0002-sunxi-add-Rongpin-PRO-T507-board.patch
new file mode 100644
index 0000000000..efdef30f71
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/uboot/0002-sunxi-add-Rongpin-PRO-T507-board.patch
@@ -0,0 +1,384 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 16 Dec 2026 23:51:24 +0100
+Subject: [PATCH] sunxi: add Rongpin PRO-T507 board
+
+The Rongpin PRO-T507 is a development board built around the Allwinner
+T507, the industrial variant of the H616 die.
+
+Add a defconfig and a device tree for U-Boot. It is a reduced version of
+the Linux one: the PMIC supplies are fixed regulators and the second
+Ethernet port is left out.
+
+The DRAM settings are the LPDDR4 ones of the [dram_para] section in
+Rongpin's SDK, which are also in the boot0 of its factory images. That
+boot0 always uses for LPDDR4 the DRAM PHY pin mapping that U-Boot calls
+address map 1.
+
+The board has an AXP853T PMIC on R_I2C. As Rongpin's SDK does, the SPL
+switches on the outputs that are off at power-up but that the board
+needs: DCDC4 at 0.9V (VDD-GPU), BLDO1 at 1.8V (VCC-HDMI), BLDO4 at
+1.8V (VCC-PE: the 5V/3.3V enable, USB VBUS switches, USB hub reset,
+I2C2), CLDO2 at 1.8V (VCC-PG: SDIO Wi-Fi and Bluetooth UART) and CLDO3
+at 3.3V (VCC-PI: RGMII). The other regulators keep their power-up
+settings.
+
+Upstream: not submitted yet, waits for the device tree to be merged in Linux
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ configs/rongpin_pro_t507_defconfig            |  29 ++
+ .../sun50i-t507-rongpin-pro-t507.dts          | 309 ++++++++++++++++++
+ 2 files changed, 338 insertions(+)
+ create mode 100644 configs/rongpin_pro_t507_defconfig
+ create mode 100644 dts/upstream/src/arm64/allwinner/sun50i-t507-rongpin-pro-t507.dts
+
+diff --git a/configs/rongpin_pro_t507_defconfig b/configs/rongpin_pro_t507_defconfig
+new file mode 100644
+index 00000000..423e7e14
+--- /dev/null
++++ b/configs/rongpin_pro_t507_defconfig
+@@ -0,0 +1,29 @@
++CONFIG_ARM=y
++CONFIG_ARCH_SUNXI=y
++CONFIG_DEFAULT_DEVICE_TREE="allwinner/sun50i-t507-rongpin-pro-t507"
++CONFIG_DRAM_CLK=720
++CONFIG_SPL=y
++CONFIG_DRAM_SUNXI_DX_ODT=0x0c0c0c0c
++CONFIG_DRAM_SUNXI_DX_DRI=0x0e0e0e0e
++CONFIG_DRAM_SUNXI_CA_DRI=0x0e0e
++CONFIG_DRAM_SUNXI_ODT_EN=0x7887bbbb
++CONFIG_DRAM_SUNXI_TPR6=0x37808080
++CONFIG_DRAM_SUNXI_TPR10=0x402f6633
++CONFIG_DRAM_SUNXI_TPR11=0x272b2b27
++CONFIG_DRAM_SUNXI_TPR12=0x09090909
++CONFIG_DRAM_SUNXI_PHY_ADDR_MAP_1=y
++CONFIG_MACH_SUN50I_H616=y
++CONFIG_SUNXI_DRAM_H616_LPDDR4=y
++CONFIG_MMC_SUNXI_SLOT_EXTRA=2
++CONFIG_R_I2C_ENABLE=y
++# CONFIG_SYS_MALLOC_CLEAR_ON_INIT is not set
++CONFIG_SPL_I2C=y
++CONFIG_SPL_SYS_I2C_LEGACY=y
++CONFIG_SYS_I2C_MVTWSI=y
++CONFIG_SYS_I2C_SLAVE=0x7f
++CONFIG_SYS_I2C_SPEED=400000
++CONFIG_AXP858_POWER=y
++CONFIG_AXP_BLDO1_VOLT=1800
++CONFIG_AXP_BLDO4_VOLT=1800
++CONFIG_AXP_CLDO2_VOLT=1800
++CONFIG_AXP_CLDO3_VOLT=3300
+diff --git a/dts/upstream/src/arm64/allwinner/sun50i-t507-rongpin-pro-t507.dts b/dts/upstream/src/arm64/allwinner/sun50i-t507-rongpin-pro-t507.dts
+new file mode 100644
+index 00000000..54fc5c33
+--- /dev/null
++++ b/dts/upstream/src/arm64/allwinner/sun50i-t507-rongpin-pro-t507.dts
+@@ -0,0 +1,309 @@
++// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
++/*
++ * Rongpin PRO-T507 development board: a PRO-T507-C core board (T507,
++ * LPDDR4, eMMC, AXP853T PMIC) on a PRO-T507-B base board.
++ *
++ * The Allwinner T507 is the industrial variant of the H616 die.
++ *
++ * Reduced version for U-Boot. The SPL switches on the PMIC (AXP853T)
++ * outputs that are off at power-up, so every supply is described as a
++ * fixed, always-on regulator. Not described: the second Ethernet port
++ * (IP101GR on EMAC1), HDMI, LVDS, the AC107 microphone codec, the touch
++ * panel and the CAN transceiver (not populated).
++ */
++
++/dts-v1/;
++
++#include "sun50i-h616.dtsi"
++
++#include <dt-bindings/gpio/gpio.h>
++#include <dt-bindings/input/input.h>
++#include <dt-bindings/leds/common.h>
++#include <dt-bindings/thermal/thermal.h>
++
++/ {
++	model = "Rongpin PRO-T507";
++	compatible = "rongpin,pro-t507", "allwinner,sun50i-h616";
++
++	aliases {
++		ethernet0 = &emac0;
++		mmc0 = &mmc0;
++		mmc1 = &mmc2;
++		mmc2 = &mmc1;
++		rtc0 = &hym8563;
++		rtc1 = &rtc;
++		serial0 = &uart0;
++		serial1 = &uart1;
++		serial5 = &uart5;
++	};
++
++	chosen {
++		stdout-path = "serial0:115200n8";
++	};
++
++	fan: fan {
++		compatible = "gpio-fan";
++		gpios = <&pio 4 10 GPIO_ACTIVE_HIGH>;	/* PE10 */
++		gpio-fan,speed-map = <0 0>, <5000 1>;
++		#cooling-cells = <2>;
++	};
++
++	leds {
++		compatible = "gpio-leds";
++
++		led-0 {
++			function = LED_FUNCTION_HEARTBEAT;
++			color = <LED_COLOR_ID_RED>;
++			gpios = <&pio 4 17 GPIO_ACTIVE_HIGH>;	/* PE17 */
++			linux,default-trigger = "heartbeat";
++		};
++	};
++
++	reg_vcc3v3: regulator-vcc3v3 {
++		/* PMIC output, left at its power-on default */
++		compatible = "regulator-fixed";
++		regulator-name = "vcc-3v3";
++		regulator-min-microvolt = <3300000>;
++		regulator-max-microvolt = <3300000>;
++		regulator-always-on;
++	};
++
++	reg_vdd_12v: regulator-vdd-12v {
++		/* 12V DC input */
++		compatible = "regulator-fixed";
++		regulator-name = "vdd-12v";
++		regulator-min-microvolt = <12000000>;
++		regulator-max-microvolt = <12000000>;
++		regulator-always-on;
++	};
++
++	reg_vdd_5v: regulator-vdd-5v {
++		/* SY8113B buck: HDMI, USB and LVDS 5V */
++		compatible = "regulator-fixed";
++		regulator-name = "vdd-5v";
++		regulator-min-microvolt = <5000000>;
++		regulator-max-microvolt = <5000000>;
++		vin-supply = <&reg_vdd_12v>;
++		gpio = <&pio 4 11 GPIO_ACTIVE_HIGH>;	/* PE11 */
++		enable-active-high;
++		regulator-always-on;
++	};
++
++	reg_usb0_vbus: regulator-usb0-vbus {
++		/* LPW5206 switch of the OTG port */
++		compatible = "regulator-fixed";
++		regulator-name = "usb0-vbus";
++		regulator-min-microvolt = <5000000>;
++		regulator-max-microvolt = <5000000>;
++		vin-supply = <&reg_vdd_5v>;
++		gpio = <&pio 4 2 GPIO_ACTIVE_HIGH>;	/* PE2 */
++		enable-active-high;
++	};
++
++	reg_usb_hub_vbus: regulator-usb-hub-vbus {
++		/* LPW5206 switches of the four ports of the USB hub */
++		compatible = "regulator-fixed";
++		regulator-name = "usb-hub-vbus";
++		regulator-min-microvolt = <5000000>;
++		regulator-max-microvolt = <5000000>;
++		vin-supply = <&reg_vdd_5v>;
++		gpio = <&pio 4 3 GPIO_ACTIVE_HIGH>;	/* PE3 */
++		enable-active-high;
++	};
++
++	wifi_pwrseq: pwrseq {
++		compatible = "mmc-pwrseq-simple";
++		clocks = <&rtc CLK_OSC32K_FANOUT>;
++		clock-names = "ext_clock";
++		pinctrl-0 = <&x32clk_fanout_pin>;
++		pinctrl-names = "default";
++		reset-gpios = <&pio 4 5 GPIO_ACTIVE_LOW>;	/* PE5 WL-REG-ON */
++	};
++};
++
++&{/thermal-zones/cpu-thermal/trips} {
++	cpu_fan: cpu-trip-fan {
++		temperature = <55000>;
++		type = "active";
++		hysteresis = <5000>;
++	};
++};
++
++&{/thermal-zones/cpu-thermal} {
++	cooling-maps {
++		map0 {
++			trip = <&cpu_fan>;
++			cooling-device = <&fan THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
++		};
++	};
++};
++
++/* VA2213 speaker amplifier on the line output, enabled by PE13 */
++&codec {
++	allwinner,audio-routing = "Speaker", "LINEOUT";
++	allwinner,pa-gpios = <&pio 4 13 GPIO_ACTIVE_HIGH>;	/* PE13 */
++	status = "okay";
++};
++
++/* OTG port */
++&ehci0 {
++	status = "okay";
++};
++
++/* GL850G USB hub: two type-A ports and two headers */
++&ehci1 {
++	status = "okay";
++};
++
++/* mini-PCIe slot for a 3G/4G modem */
++&ehci2 {
++	status = "okay";
++};
++
++/* RTL8211F gigabit PHY, clocked by the 25MHz output of the SoC (PI16) */
++&emac0 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&ext_rgmii_pins>;
++	phy-mode = "rgmii-id";
++	phy-handle = <&ext_rgmii_phy>;
++	phy-supply = <&reg_vcc3v3>;
++	status = "okay";
++};
++
++&gpu {
++	status = "okay";
++};
++
++/* RTC behind a level shifter, also on the I2C2 header */
++&i2c2 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&i2c2_pe_pins>;
++	status = "okay";
++
++	hym8563: rtc@51 {
++		compatible = "haoyu,hym8563";
++		reg = <0x51>;
++		#clock-cells = <0>;
++		clock-output-names = "hym8563-clkout";
++	};
++};
++
++&mdio0 {
++	ext_rgmii_phy: ethernet-phy@1 {
++		compatible = "ethernet-phy-id001c.c916";
++		reg = <1>;
++		clocks = <&ccu CLK_EMAC_25M>;
++		reset-gpios = <&pio 8 6 GPIO_ACTIVE_LOW>;	/* PI6 */
++		reset-assert-us = <10000>;
++		reset-deassert-us = <80000>;
++	};
++};
++
++/* microSD card slot */
++&mmc0 {
++	vmmc-supply = <&reg_vcc3v3>;
++	cd-gpios = <&pio 5 6 GPIO_ACTIVE_LOW>;	/* PF6 */
++	disable-wp;
++	bus-width = <4>;
++	status = "okay";
++};
++
++/* AP6236 Wi-Fi */
++&mmc1 {
++	vmmc-supply = <&reg_vcc3v3>;
++	mmc-pwrseq = <&wifi_pwrseq>;
++	bus-width = <4>;
++	non-removable;
++	status = "okay";
++
++	brcmf: wifi@1 {
++		compatible = "brcm,bcm4329-fmac";
++		reg = <1>;
++		interrupt-parent = <&pio>;
++		interrupts = <4 4 IRQ_TYPE_LEVEL_LOW>;	/* PE4 WL-HOST-WAKE */
++		interrupt-names = "host-wake";
++	};
++};
++
++/* on-module eMMC */
++&mmc2 {
++	vmmc-supply = <&reg_vcc3v3>;
++	bus-width = <8>;
++	non-removable;
++	cap-mmc-hw-reset;
++	status = "okay";
++};
++
++&ohci0 {
++	status = "okay";
++};
++
++&ohci1 {
++	status = "okay";
++};
++
++&ohci2 {
++	status = "okay";
++};
++
++&pio {
++	i2c2_pe_pins: i2c2-pe-pins {
++		pins = "PE20", "PE21";
++		function = "i2c2";
++	};
++
++	uart5_ph_pins: uart5-ph-pins {
++		pins = "PH2", "PH3";
++		function = "uart5";
++	};
++};
++
++/* debug console */
++&uart0 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&uart0_ph_pins>;
++	status = "okay";
++};
++
++/* AP6236 Bluetooth */
++&uart1 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&uart1_pins>, <&uart1_rts_cts_pins>;
++	uart-has-rtscts;
++	status = "okay";
++
++	bluetooth {
++		compatible = "brcm,bcm43438-bt";
++		clocks = <&rtc CLK_OSC32K_FANOUT>;
++		clock-names = "lpo";
++		vbat-supply = <&reg_vcc3v3>;
++		device-wakeup-gpios = <&pio 4 7 GPIO_ACTIVE_HIGH>;	/* PE7 */
++		host-wakeup-gpios = <&pio 4 6 GPIO_ACTIVE_HIGH>;	/* PE6 */
++		shutdown-gpios = <&pio 4 8 GPIO_ACTIVE_HIGH>;	/* PE8 */
++		max-speed = <1500000>;
++	};
++};
++
++/* 3.3V TTL serial port on header J412 */
++&uart5 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&uart5_ph_pins>;
++	status = "okay";
++};
++
++/*
++ * The OTG connector has no ID pin: PE9 pulls the ID line (PE0) low
++ * through a transistor to switch to host mode.
++ */
++&usbotg {
++	dr_mode = "otg";
++	status = "okay";
++};
++
++&usbphy {
++	usb0_id_det-gpios = <&pio 4 0 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>;	/* PE0 */
++	usb0_vbus_det-gpios = <&pio 4 1 GPIO_ACTIVE_HIGH>;	/* PE1 */
++	usb0_vbus-supply = <&reg_usb0_vbus>;
++	usb1_vbus-supply = <&reg_usb_hub_vbus>;
++	status = "okay";
++};
diff --git a/board/rongpin/pro-t507/patches/uboot/uboot.hash b/board/rongpin/pro-t507/patches/uboot/uboot.hash
new file mode 100644
index 0000000000..b535557b88
--- /dev/null
+++ b/board/rongpin/pro-t507/patches/uboot/uboot.hash
@@ -0,0 +1,2 @@
+# Locally computed
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/board/rongpin/pro-t507/readme.txt b/board/rongpin/pro-t507/readme.txt
new file mode 100644
index 0000000000..53fe26ba5b
--- /dev/null
+++ b/board/rongpin/pro-t507/readme.txt
@@ -0,0 +1,32 @@
+Rongpin PRO-T507
+================
+
+The PRO-T507 is a development board from Shenzhen Rongpin Electronic
+Technology: a PRO-T507-C core board (Allwinner T507, LPDDR4, eMMC, AXP853T
+PMIC) on a PRO-T507-B base board. The T507 is the industrial variant of the
+Allwinner H616.
+
+This configuration builds TF-A, U-Boot and the 7.3.x long-term Linux kernel
+from their upstream releases. The board support is not in U-Boot and Linux
+yet, it is added by the patches in board/rongpin/pro-t507/patches/.
+
+HDMI, Wi-Fi, Bluetooth and hardware video decoding are not supported by this
+configuration yet.
+
+How to build
+============
+
+    $ make rongpin_pro_t507_defconfig
+    $ make
+
+How to write the microSD card
+=============================
+
+The build produces output/images/sdcard.img. Write it to a microSD card,
+where sdX is the card:
+
+    $ sudo dd if=output/images/sdcard.img of=/dev/sdX bs=1M status=progress conv=fsync
+
+Insert the card and power the board up. The T507 tries the microSD card
+before the eMMC. The console is on UART0, 115200 8N1. Log in as root, there
+is no password.
diff --git a/board/rongpin/pro-t507/rootfs_overlay/boot/extlinux/extlinux.conf b/board/rongpin/pro-t507/rootfs_overlay/boot/extlinux/extlinux.conf
new file mode 100644
index 0000000000..f7f8db4f48
--- /dev/null
+++ b/board/rongpin/pro-t507/rootfs_overlay/boot/extlinux/extlinux.conf
@@ -0,0 +1,4 @@
+label PRO-T507 linux
+  kernel /boot/Image
+  fdt /boot/sun50i-t507-rongpin-pro-t507.dtb
+  append console=ttyS0,115200 root=/dev/mmcblk0p1 rootwait
diff --git a/configs/rongpin_pro_t507_defconfig b/configs/rongpin_pro_t507_defconfig
new file mode 100644
index 0000000000..0bc79f1695
--- /dev/null
+++ b/configs/rongpin_pro_t507_defconfig
@@ -0,0 +1,43 @@
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/rongpin/pro-t507/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_TARGET_GENERIC_HOSTNAME="pro-t507"
+BR2_TARGET_GENERIC_ISSUE="Welcome to the Rongpin PRO-T507"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP="eth0"
+BR2_ROOTFS_OVERLAY="board/rongpin/pro-t507/rootfs_overlay"
+BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
+BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/rongpin/pro-t507/genimage.cfg"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3.11"
+BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/rongpin/pro-t507/linux.fragment"
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun50i-t507-rongpin-pro-t507"
+BR2_LINUX_KERNEL_INSTALL_TARGET=y
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+BR2_TARGET_ROOTFS_EXT2=y
+BR2_TARGET_ROOTFS_EXT2_4=y
+BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
+# BR2_TARGET_ROOTFS_TAR is not set
+BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="lts-v2.12.1"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="sun50i_h616"
+BR2_TARGET_UBOOT=y
+BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
+BR2_TARGET_UBOOT_BOARD_DEFCONFIG="rongpin_pro_t507"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
+BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
+BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
+BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
+BR2_TARGET_UBOOT_NEEDS_ATF_BL31=y
+BR2_TARGET_UBOOT_SPL=y
+BR2_TARGET_UBOOT_SPL_NAME="u-boot-sunxi-with-spl.bin"
+BR2_TARGET_UBOOT_CUSTOM_MAKEOPTS="SCP=/dev/null"
+BR2_PACKAGE_HOST_GENIMAGE=y

base-commit: f1e8320ebea6722e3353d545b50c8122996bfdb7
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
