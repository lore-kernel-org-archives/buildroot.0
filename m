Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F67606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 17:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kZ4vY+U6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAOs7UGH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33940821BB;
	Sat, 19 Dec 2026 17:25:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5C-aJZAxXjYo; Sat, 19 Dec 2026 17:25:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D54768216E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797701125;
	b=anwzHizHTV9F4Z8jJ6oHteK7WLqv7kJXvBjq76vcGinSHveCCkJlWF9IYkjeLfvW+q9D
	 JqJW/gXH1NjkcwmXubDlwi/uKRsjdlex7AkngvD0TpdgkxvWYR3LLrMbpps+fgoakBZaG
	 pU95kTj89HRJAL3iLqo6QwVJ1nBoXVIi9+jq0hL/KuORx/UmghCOsODZWLY+mvspibJM5
	 NHXGnxqVEFFN+5S38V5eWZrDyLojtcd/Cnk/wPbwACqNI+eDCeUtRpae+D3aNP0mmx3ak
	 ExPey4ePkxve9B+x+JvPcNGH7x187Soj6qWOg9OwwHKTbp1AtouGlCtI6EvcZCsDJgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797701125;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pWhqzHS3M4uUcnTD094J32ozsmxkkXn0/byiBAvuCQc=;
	b=L6Awk4ENG3VO5bDdwrGPL/E8qI71aTSWddPJufy6hUh275SVt0FKrqIwPusVjG56jpk/
	 F7RG57u+HFTeBd3IZzEEshXgJ+djsAvxeDSJvaJFaB3M50UboODyhOWOR//z/Cw2ecUr7
	 PPPY2uHmrUDLka4sCKvG4pi8Uao+dz/+QR6pt3tNGnrIi1lOyrnFvXQHTQcWE4giu5Pj8
	 6lqWXM7LPA1+FrpgiA470kHuEKaatL8Eu3rC3AOgFst1C/9EpHlHC3lH8SndMrJ+EPRf9
	 i1j+2FVrs+suX9QXDH6NxKIy0giwdAG0+SVe6xoeYnNvpHTxnC9Y/sdtc5BGRENTcUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797701124;
	bh=pWhqzHS3M4uUcnTD094J32ozsmxkkXn0/byiBAvuCQc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=kZ4vY+U6HUbF/D4BASvKMRoCbk6e1Idd1ylXSqAjxXytop8P7gXFVtRsMgECONfhN
	 GntwlaXRuarqS8k52sfEcO51H/fgM2Xlu57BTyAj/k6D73V+RsHTVtYlGHfbiIN/WW
	 fWVhCURgrwQu0t4iY801E7n+xer+WdnZz/LuokamgA9xYGZ1QlZtrr+ndqkgzpG2Ux
	 9EaJMxaJgmECAI9AON2kT5NMaijCiQqb4zuVVxouO0A7KTL7LoaCw+idNs8oC1FbOT
	 uD+2/8t8ogKZiUHNzyMU1HmSErpEc3dju1owOWVNuqBhYyRXeO3YuWv8m9D1pdFE4i
	 Mw8WqHowcEY0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D54768216E;
	Sat, 19 Dec 2026 17:25:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B613B6C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A801660662
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VAyCwh2b-3GN for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 17:25:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7E806065E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::235; helo=mail-lj1-x235.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cAOs7UGH
Received: from mail-lj1-x235.google.com (mail-lj1-x235.google.com
 [IPv6:2a00:1450:4864:20::235])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7E806065E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:18 +0000 (UTC)
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-3b04277e6f6so27773771fa.2
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 09:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797701116; x=1798305916; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TwlgxUMfbgdk4LLn0rHbw1YOp7rAiuwhGU2Cb+DNqLk=;
 b=cAOs7UGHvcjUysRvA3/Hk2TYQugPVfJERLqNsLqZ90xC1VtljyiNSr9LR6VIFcKFYL
 Js66ikuiCI5XTI5wociG1qlcpKdg5l9ZVB5fpdFXwIqwyf8LsNmKzBB6HUOBbHpqd68x
 mFlfd5oNGpNmI97Qb6en9N7OnMSA06Ng5G9Hcl2MaG8y6mXRngJTFWbo7h5M1ySkctor
 KrUz2gMjn/3+3xZTUygNLeOprivU86j2rEaJ7uZ8+3sISvdtDRTHsTCZGls9gu1yJl2f
 QOuWsugYCS4SsJpKVQSNxunrqsMWUHSIgNKoeakYsGEP3NLMI1VXBmm4wzSRIhXhMveI
 +u0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797701116; x=1798305916;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TwlgxUMfbgdk4LLn0rHbw1YOp7rAiuwhGU2Cb+DNqLk=;
 b=reKSXx//xaaRwwFfvY0ZT5WroZyql/y3bldUjj4xLlP6s6hO2YnMBxI+PDsAMaCVCi
 CVnF+MKyKKDpadTSiFoM6+x8x97F3bc0px5c4Cp8LErkza/lUAiT4vYdpsGXiPms+clI
 DoneX8kAj8ARNuabpTyQonb1AZUKhN+/YjZyu/E0ZiZSt+DXJyuyzqikWpyC3byJAvrZ
 oRVczMIcXeCgoFWV6Uw216m01xv5h9t4uVzFUitwIF2TpwBKfQwgcFsjPaOWoYexZCwn
 kgyZYFihaWt15QXrQrhe6k52arT+khJIQoumsccXJ81kiO6i2jRQDaU9tlNOMPKdz5mY
 CIlA==
X-Gm-Message-State: AB4q+uGJ3lA/5wLr4tsjXsq/GSA7FGcxNYoE3xkwiR3N675FTpmQY5pv
 IDjO3+lMRPCUVqXvUm3dcAJVo+mjFmX6jbnjo3Iem2l0Yh3crTjxTRwHO1AnmW8C
X-Gm-Gg: AZFdTZdE+So/HOnLDUxMCqE7d4eq1H7YvewQI43VrsT0IY2tIP/PyT4yjS4phCW8pLa
 jdf+n90QmcTsjGW8oQwZKPt5+NBwMlFoh5RDzwhLmfzFfhc1xSqrsNgB81DOGO7/DcWqWdScK7k
 ttxYgWSQsWAmLB2kT1mg670f0rCYBA1bNRWJCKtbFfEtjqVkXv8646BwnO6/BqLmIDisT1Yj5r2
 Gbf0rx1nuI4djQVRP5jXkGGN1C3eBvIONSSf+WX3MAX5Lri6jxnnFfWFLpCK53scP1qXATOmfYy
 KN74ghQTYPX7LoEmiyBofDcF4+bqlbueHAS92H8q3foYadxQo6rzp1CF2UCDLOMOyz60hmmR9MX
 EgxUjK8qAfYS8115YC2ZT3k4GjoQdM9m9BmZAo4wn6dJOU5WzkCJ56vhDWyHsXKCC/GSq50btS4
 QYf9epi0dvsUDNE1H8uJeCdWqk7oWCmOXNG0JRmTWVYYM6j1lkM0P3w1xvq1rMPJoQUumC0GF7h
 NxWkA24fWrGqBFRtK85VM5cUwSyb48lJ4SmLzNQjn4lpMmah+Ypk8OYQNRODUNkuOBKqz+pQiC+
 AEPYr8GFHNQhxiXD/GXSKBaNdlIZeIiRFOT5fzIS6UYvaN7Gx5nkmV2kRA==
X-Received: by 2002:a05:651c:a345:b0:3b0:3ea6:94b6 with SMTP id
 38308e7fff4ca-3be7d66ddeemr3907651fa.25.1797701115005; 
 Sat, 19 Dec 2026 09:25:15 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be48b2ccb9sm6134461fa.1.2026.12.19.09.25.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:25:14 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 22:25:06 +0500
Message-ID: <20261219172508.2533307-2-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219172508.2533307-1-anykey196@gmail.com>
References: <20261219172508.2533307-1-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/3] board/orangepi/orangepi-zero2w: add
 Linux patches for Ethernet support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@t-online.de>,
 Vladimir Savelev <anykey196@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OrangePi Zero 2W has no on-board Ethernet; a 100 Mbit port is
available on the optional 24-pin expansion board, whose X-Powers
AC200/AC300 EPHY is connected to EMAC1 in RMII mode.

Support for the H616 EMAC1, the AC200 MFD, the AC200/AC300 EPHY PHY
driver and the H616 PWM controller (providing the 24 MHz PHY reference
clock through PWM5) has been merged for Linux v7.4, except for the
H616 PWM driver and the DT enablement which are still under review.
Backport them to the 6.12 kernel used by this defconfig, with the
6.12 API adaptations and the fixes required to make the link come up
on the expansion board.

The expansion board is optional. When it is not fitted, the AC200 MFD
probe is skipped based on the SID variant selection (avoiding an I2C
timeout) and the PHY driver verifies the link PHY ID after powering the
control block, so probing fails cleanly instead of creating a phantom
Ethernet interface.

Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
---
 ...mfd-ac200-Add-X-Powers-AC200-support.patch |  310 +++
 ...add-X-Powers-AC200-AC300-EPHY-driver.patch | 1672 +++++++++++++++++
 ...add-support-for-Allwinner-H616-EMAC1.patch |  208 ++
 ...llwinner-H616-PWM-controller-support.patch | 1430 ++++++++++++++
 ...llwinner-h616-add-ACx00-EPHY-support.patch |  218 +++
 ...ro2w-enable-Ethernet-expansion-board.patch |   48 +
 6 files changed, 3886 insertions(+)
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0001-mfd-ac200-Add-X-Powers-AC200-support.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0002-net-phy-add-X-Powers-AC200-AC300-EPHY-driver.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC1.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0004-pwm-sun8i-add-Allwinner-H616-PWM-controller-support.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0005-arm64-dts-allwinner-h616-add-ACx00-EPHY-support.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0006-arm64-dts-allwinner-orangepi-zero2w-enable-Ethernet-expansion-board.patch

diff --git a/board/orangepi/orangepi-zero2w/patches/linux/0001-mfd-ac200-Add-X-Powers-AC200-support.patch b/board/orangepi/orangepi-zero2w/patches/linux/0001-mfd-ac200-Add-X-Powers-AC200-support.patch
new file mode 100644
index 0000000000..ee79be0b10
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/patches/linux/0001-mfd-ac200-Add-X-Powers-AC200-support.patch
@@ -0,0 +1,310 @@
+From 32718be0778fa50218b72551990d339f9ad415b8 Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sat, 19 Dec 2026 22:22:03 +0500
+Subject: [PATCH] mfd: ac200: Add X-Powers AC200 support
+
+Backport of the upstream commit merged for Linux v7.4 to Linux 6.12,
+needed by the X-Powers AC200/AC300 Ethernet PHY driver of the OrangePi
+Zero 2W 24-pin expansion board.
+
+Add an optional nvmem cell lookup for the controller configuration: when
+the supplied cell selects the AC300 variant, return -ENODEV before any
+I2C transfer. This avoids a two second I2C bus timeout on AC300 boards
+and on boards where the optional Ethernet expansion board is absent.
+
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
+Upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1d53aa3f574b77525a39c5d9c5a32882c6f699e7
+---
+ .../bindings/mfd/x-powers,ac200.yaml          |  59 ++++++
+ drivers/mfd/Kconfig                           |  11 ++
+ drivers/mfd/Makefile                          |   1 +
+ drivers/mfd/ac200.c                           | 176 ++++++++++++++++++
+ 4 files changed, 247 insertions(+)
+ create mode 100644 Documentation/devicetree/bindings/mfd/x-powers,ac200.yaml
+ create mode 100644 drivers/mfd/ac200.c
+
+diff --git a/Documentation/devicetree/bindings/mfd/x-powers,ac200.yaml b/Documentation/devicetree/bindings/mfd/x-powers,ac200.yaml
+new file mode 100644
+index 0000000..75277a3
+--- /dev/null
++++ b/Documentation/devicetree/bindings/mfd/x-powers,ac200.yaml
+@@ -0,0 +1,59 @@
++# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
++%YAML 1.2
++---
++$id: http://devicetree.org/schemas/mfd/x-powers,ac200.yaml#
++$schema: http://devicetree.org/meta-schemas/core.yaml#
++
++title: X-Powers AC200 mixed-signal IC
++
++maintainers:
++  - James Hilliard <james.hilliard1@gmail.com>
++
++description:
++  The AC200 is a mixed-signal companion IC containing audio, video, RTC and
++  Fast Ethernet PHY functions. Its control registers are accessed over I2C.
++
++properties:
++  compatible:
++    const: x-powers,ac200
++
++  reg:
++    maxItems: 1
++
++  clocks:
++    maxItems: 1
++    description:
++      AC200 input clock. When using the Ethernet PHY, its configured rate must
++      be 24 or 27 MHz, matching the rates encoded by the documented EPHY clock
++      selector.
++
++  nvmem-cells:
++    maxItems: 1
++    description:
++      Optional SoC eFuse configuration cell selecting the AC200/AC300 EPHY
++      variant. When present and the AC300 variant bit is set, the AC200 I2C
++      device is not probed.
++
++  nvmem-cell-names:
++    const: configuration
++
++required:
++  - compatible
++  - reg
++  - clocks
++
++additionalProperties: false
++
++examples:
++  - |
++    i2c {
++        #address-cells = <1>;
++        #size-cells = <0>;
++
++        mixed-signal@10 {
++            compatible = "x-powers,ac200";
++            reg = <0x10>;
++            clocks = <&pwm 5>;
++        };
++    };
++...
+diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
+index f9325bc..60d65f2 100644
+--- a/drivers/mfd/Kconfig
++++ b/drivers/mfd/Kconfig
+@@ -203,6 +203,17 @@ config MFD_AC100
+ 	  This driver include only the core APIs. You have to select individual
+ 	  components like codecs or RTC under the corresponding menus.
+ 
++config MFD_AC200
++	tristate "X-Powers AC200"
++	depends on I2C
++	depends on OF
++	select REGMAP_I2C
++	help
++	  Support for the X-Powers AC200 mixed-signal companion IC. The AC200
++	  contains audio, video, RTC and Fast Ethernet PHY functions and is
++	  co-packaged with some Allwinner H6 and H616 SoCs. This driver provides
++	  the shared register access used by the individual function drivers.
++
+ config MFD_AXP20X
+ 	tristate
+ 	select MFD_CORE
+diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
+index 2a9f91e..4e29796 100644
+--- a/drivers/mfd/Makefile
++++ b/drivers/mfd/Makefile
+@@ -145,6 +145,7 @@ obj-$(CONFIG_MFD_DA9052_SPI)	+= da9052-spi.o
+ obj-$(CONFIG_MFD_DA9052_I2C)	+= da9052-i2c.o
+ 
+ obj-$(CONFIG_MFD_AC100)		+= ac100.o
++obj-$(CONFIG_MFD_AC200)		+= ac200.o
+ obj-$(CONFIG_MFD_AXP20X)	+= axp20x.o
+ obj-$(CONFIG_MFD_AXP20X_I2C)	+= axp20x-i2c.o
+ obj-$(CONFIG_MFD_AXP20X_RSB)	+= axp20x-rsb.o
+diff --git a/drivers/mfd/ac200.c b/drivers/mfd/ac200.c
+new file mode 100644
+index 0000000..2f40cb8
+--- /dev/null
++++ b/drivers/mfd/ac200.c
+@@ -0,0 +1,176 @@
++// SPDX-License-Identifier: GPL-2.0-only
++/*
++ * MFD core driver for the X-Powers AC200
++ *
++ * Copyright (C) 2019 Jernej Skrabec <jernej.skrabec@gmail.com>
++ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
++ */
++
++#include <linux/clk.h>
++#include <linux/delay.h>
++#include <linux/i2c.h>
++#include <linux/module.h>
++#include <linux/nvmem-consumer.h>
++#include <linux/of.h>
++#include <linux/regmap.h>
++
++#define AC200_SYS_CONTROL_REG			0x0002
++#define AC200_SYS_CONTROL_CHIP_RESET_DEASSERT	BIT(0)
++
++/* Interface register accessible from every register page. */
++#define AC200_TWI_REG_ADDR_H	0x00fe
++#define AC200_MAX_REG		0xa1f2
++
++static const struct regmap_range_cfg ac200_range_cfg[] = {
++	{
++		.range_max = AC200_MAX_REG,
++		.selector_reg = AC200_TWI_REG_ADDR_H,
++		.selector_mask = 0xff,
++		.window_len = 256,
++	},
++};
++
++/*
++ * Each AC200 sub-block can reset independently, invalidating its register
++ * contents without regmap's knowledge. Cache only the common page selector;
++ * this avoids a selector read-modify-write for every access on the same page
++ * without ever returning stale functional-register values.
++ */
++static bool ac200_volatile_reg(struct device *dev, unsigned int reg)
++{
++	return reg != AC200_TWI_REG_ADDR_H;
++}
++
++static const struct regmap_config ac200_regmap_config = {
++	.name = "ac200",
++	.reg_bits = 8,
++	.reg_stride = 2,
++	.val_bits = 16,
++	.ranges = ac200_range_cfg,
++	.num_ranges = ARRAY_SIZE(ac200_range_cfg),
++	.max_register = AC200_MAX_REG,
++	.volatile_reg = ac200_volatile_reg,
++	.cache_type = REGCACHE_MAPLE,
++};
++
++static void ac200_disable(struct regmap *regmap)
++{
++	regmap_write(regmap, AC200_SYS_CONTROL_REG, 0);
++}
++
++static int ac200_skip_ac300_variant(struct device *dev)
++{
++	struct nvmem_cell *cell;
++	u8 *buf;
++	size_t len;
++	u16 configuration;
++
++	if (!dev->of_node ||
++	    !of_find_property(dev->of_node, "nvmem-cell-names", NULL))
++		return 0;
++
++	cell = nvmem_cell_get(dev, "configuration");
++	if (IS_ERR(cell))
++		return PTR_ERR(cell);
++	buf = nvmem_cell_read(cell, &len);
++	nvmem_cell_put(cell);
++	if (IS_ERR(buf))
++		return PTR_ERR(buf);
++	if (len < 1 || len > 2) {
++		kfree(buf);
++		return -EINVAL;
++	}
++	configuration = buf[0];
++	if (len == 2)
++		configuration |= (u16)buf[1] << 8;
++	kfree(buf);
++
++	if (configuration & BIT(8)) {
++		dev_dbg(dev, "AC300 variant selected, skipping AC200 MFD\n");
++		return -ENODEV;
++	}
++	return 0;
++}
++
++static int ac200_probe(struct i2c_client *client)
++{
++	struct device *dev = &client->dev;
++	struct regmap *regmap;
++	struct clk *clk;
++	int ret;
++
++	ret = ac200_skip_ac300_variant(dev);
++	if (ret)
++		return ret;
++
++	clk = devm_clk_get_enabled(dev, NULL);
++	if (IS_ERR(clk))
++		return dev_err_probe(dev, PTR_ERR(clk),
++				     "failed to enable input clock\n");
++
++	ret = devm_clk_rate_exclusive_get(dev, clk);
++	if (ret)
++		return dev_err_probe(dev, ret, "failed to lock clock rate\n");
++
++	regmap = devm_regmap_init_i2c(client, &ac200_regmap_config);
++	if (IS_ERR(regmap))
++		return dev_err_probe(dev, PTR_ERR(regmap),
++				     "failed to initialize regmap\n");
++
++	i2c_set_clientdata(client, regmap);
++
++	/*
++	 * No minimum delay is documented. Match the vendor driver's 40 ms delay
++	 * before its first AC200 register access after enabling the input clock.
++	 */
++	msleep(40);
++
++	ret = regmap_write(regmap, AC200_SYS_CONTROL_REG, 0);
++	if (ret)
++		return ret;
++
++	ret = regmap_write(regmap, AC200_SYS_CONTROL_REG,
++			   AC200_SYS_CONTROL_CHIP_RESET_DEASSERT);
++	if (ret)
++		return ret;
++
++	return 0;
++}
++
++static void ac200_remove(struct i2c_client *client)
++{
++	ac200_disable(i2c_get_clientdata(client));
++}
++
++static void ac200_shutdown(struct i2c_client *client)
++{
++	ac200_disable(i2c_get_clientdata(client));
++}
++
++static const struct of_device_id ac200_of_match[] = {
++	{ .compatible = "x-powers,ac200" },
++	{ }
++};
++MODULE_DEVICE_TABLE(of, ac200_of_match);
++
++static const struct i2c_device_id ac200_i2c_ids[] = {
++	{ .name = "ac200" },
++	{ }
++};
++MODULE_DEVICE_TABLE(i2c, ac200_i2c_ids);
++
++static struct i2c_driver ac200_driver = {
++	.driver = {
++		.name = "ac200",
++		.of_match_table = ac200_of_match,
++	},
++	.probe = ac200_probe,
++	.remove = ac200_remove,
++	.shutdown = ac200_shutdown,
++	.id_table = ac200_i2c_ids,
++};
++module_i2c_driver(ac200_driver);
++
++MODULE_AUTHOR("James Hilliard <james.hilliard1@gmail.com>");
++MODULE_DESCRIPTION("X-Powers AC200 MFD core driver");
++MODULE_LICENSE("GPL");
+-- 
+2.53.0
+
diff --git a/board/orangepi/orangepi-zero2w/patches/linux/0002-net-phy-add-X-Powers-AC200-AC300-EPHY-driver.patch b/board/orangepi/orangepi-zero2w/patches/linux/0002-net-phy-add-X-Powers-AC200-AC300-EPHY-driver.patch
new file mode 100644
index 0000000000..373d1cb400
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/patches/linux/0002-net-phy-add-X-Powers-AC200-AC300-EPHY-driver.patch
@@ -0,0 +1,1672 @@
+From 93fe1c61852cc65e9cb8d2745251daf100e3a107 Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sat, 19 Dec 2026 22:22:03 +0500
+Subject: [PATCH] net: phy: add X-Powers AC200/AC300 EPHY driver
+
+Backport of the upstream commit merged for Linux v7.4 to Linux 6.12.
+The driver is shared by the AC200 (I2C-controlled) and AC300
+(MDIO-controlled) Ethernet PHYs used on Allwinner H6/H616 boards.
+
+Changes needed for 6.12:
+- use phy_id_compare() and the 6.12 phy_driver match_phy_device()
+  signature;
+- drop the disable_autonomous_eee hook, which does not exist in 6.12;
+- add a local regulator lookup helper instead of devm_of_regulator_get();
+- power-cycle the AC300 package when the interface changes, as updating
+  RMII_SEL while running does not restart the xMII clock on the AC300;
+- verify the link PHY ID after powering the control block so probing
+  fails cleanly when the optional expansion board is not present.
+
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
+Upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=6cc2fbceb49be43e4280599162e2dd73d1b40fd9
+---
+ .../net/x-powers,acx00-ephy-package.yaml      | 170 +++++
+ drivers/net/phy/Kconfig                       |  10 +
+ drivers/net/phy/Makefile                      |   1 +
+ drivers/net/phy/xpowers/Makefile              |   3 +
+ drivers/net/phy/xpowers/ac200.c               | 314 +++++++++
+ drivers/net/phy/xpowers/ac300.c               | 389 +++++++++++
+ drivers/net/phy/xpowers/acx00.c               | 654 ++++++++++++++++++
+ drivers/net/phy/xpowers/acx00.h               |  33 +
+ 8 files changed, 1574 insertions(+)
+ create mode 100644 Documentation/devicetree/bindings/net/x-powers,acx00-ephy-package.yaml
+ create mode 100644 drivers/net/phy/xpowers/Makefile
+ create mode 100644 drivers/net/phy/xpowers/ac200.c
+ create mode 100644 drivers/net/phy/xpowers/ac300.c
+ create mode 100644 drivers/net/phy/xpowers/acx00.c
+ create mode 100644 drivers/net/phy/xpowers/acx00.h
+
+diff --git a/Documentation/devicetree/bindings/net/x-powers,acx00-ephy-package.yaml b/Documentation/devicetree/bindings/net/x-powers,acx00-ephy-package.yaml
+new file mode 100644
+index 0000000..781695d
+--- /dev/null
++++ b/Documentation/devicetree/bindings/net/x-powers,acx00-ephy-package.yaml
+@@ -0,0 +1,170 @@
++# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
++%YAML 1.2
++---
++$id: http://devicetree.org/schemas/net/x-powers,acx00-ephy-package.yaml#
++$schema: http://devicetree.org/meta-schemas/core.yaml#
++
++title: X-Powers AC200 and AC300 Ethernet PHY packages
++
++maintainers:
++  - James Hilliard <james.hilliard1@gmail.com>
++
++description:
++  The AC200 and AC300 contain compatible Fast Ethernet PHY blocks which report
++  the same Clause 22 PHY ID and use the same link-side register layout. The
++  package control paths differ. AC200 package control registers are accessed
++  through the companion IC's I2C register interface, while AC300 control
++  registers occupy a second Clause 22 address fixed at 16 plus the link PHY
++  address.
++
++  Systems with a known package use the corresponding AC200 or AC300 compatible.
++  Systems which can contain either package use the ACx00 compatible and a
++  packed NVMEM configuration field to select the backend at runtime.
++
++  The link PHY cannot report its ID until the package control sequence has
++  completed, so its child node supplies the documented PHY ID. The package and
++  child use the same base address. The AC200 driver programs that address into
++  the package, while the AC300 driver derives its control address from it.
++
++properties:
++  compatible:
++    enum:
++      - x-powers,ac200-ephy-package
++      - x-powers,ac300-ephy-package
++      - x-powers,acx00-ephy-package
++
++  reg:
++    maximum: 31
++
++  clocks:
++    maxItems: 1
++    description: AC300 input clock, running at 24, 25, or 27 MHz
++
++  vcc-supply:
++    description:
++      3.3 V package supply. This is connected to EPHY_VCC on AC200 and VCC1
++      on AC300.
++
++  nvmem-cells:
++    maxItems: 1
++    description:
++      Packed little-endian EPHY configuration value, with the least-significant
++      byte first. Bits 3 through 0 contain the analog calibration code, bits 7
++      through 4 are reserved, bit 8 selects AC300 when set and AC200 when clear,
++      and bit 9 requests the AC300 low-calibration tuning sequence. Bits 15
++      through 10 are reserved.
++
++      AC300 and selectable ACx00 packages require the full configuration
++      field, including bits 8 and 9 even when their values are zero, returned
++      as two bytes. A fixed AC200 package may provide a one-byte calibration
++      value or a two-byte configuration with bit 8 clear, or omit the cell
++      and use its internal eFuse calibration copy.
++
++  nvmem-cell-names:
++    const: configuration
++
++  x-powers,ac200:
++    $ref: /schemas/types.yaml#/definitions/phandle
++    description:
++      Phandle to the AC200 companion IC described by the x-powers,ac200 MFD
++      binding. Its I2C interface provides access to the package control
++      registers used to power and configure the Ethernet PHY.
++
++  x-powers,xmii-rx-clock-inverted:
++    type: boolean
++    description:
++      Invert the xMII receive clock inside the PHY. This is required by some
++      SoC integrations, including the Allwinner H6 AC200 connection.
++
++patternProperties:
++  ^ethernet-phy@[a-f0-9]+$:
++    $ref: ethernet-phy.yaml#
++    properties:
++      compatible:
++        const: ethernet-phy-id0044.1400
++    required:
++      - compatible
++    unevaluatedProperties: false
++
++required:
++  - compatible
++  - vcc-supply
++
++dependentRequired:
++  nvmem-cells: [ nvmem-cell-names ]
++
++allOf:
++  - $ref: ethernet-phy-package.yaml#
++  - if:
++      properties:
++        compatible:
++          const: x-powers,ac200-ephy-package
++    then:
++      properties:
++        clocks: false
++      required:
++        - x-powers,ac200
++  - if:
++      properties:
++        compatible:
++          const: x-powers,ac300-ephy-package
++    then:
++      properties:
++        x-powers,ac200: false
++      required:
++        - clocks
++        - nvmem-cells
++        - nvmem-cell-names
++  - if:
++      properties:
++        compatible:
++          const: x-powers,acx00-ephy-package
++    then:
++      required:
++        - clocks
++        - nvmem-cells
++        - nvmem-cell-names
++        - x-powers,ac200
++  - if:
++      properties:
++        compatible:
++          enum:
++            - x-powers,ac300-ephy-package
++            - x-powers,acx00-ephy-package
++    then:
++      properties:
++        reg:
++          maximum: 7
++      patternProperties:
++        ^ethernet-phy@[a-f0-9]+$:
++          properties:
++            reg:
++              maximum: 7
++
++unevaluatedProperties: false
++
++examples:
++  - |
++    mdio {
++        #address-cells = <1>;
++        #size-cells = <0>;
++
++        ethernet-phy-package@0 {
++            compatible = "x-powers,acx00-ephy-package";
++            reg = <0>;
++            #address-cells = <1>;
++            #size-cells = <0>;
++            clocks = <&pwm 5>;
++            vcc-supply = <&reg_3v3>;
++            nvmem-cells = <&ephy_configuration>;
++            nvmem-cell-names = "configuration";
++            x-powers,ac200 = <&ac200>;
++
++            ethernet-phy@0 {
++                compatible = "ethernet-phy-id0044.1400";
++                reg = <0>;
++            };
++        };
++    };
++
++...
+diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
+index 01b235b..ddb39af 100644
+--- a/drivers/net/phy/Kconfig
++++ b/drivers/net/phy/Kconfig
+@@ -441,6 +441,16 @@ config VITESSE_PHY
+ 	help
+ 	  Currently supports the vsc8244
+ 
++config XPOWERS_ACX00_PHY
++	tristate "X-Powers AC200/AC300 Ethernet PHY"
++	depends on COMMON_CLK && NVMEM && OF_MDIO && REGULATOR
++	depends on I2C || !I2C
++	help
++	  Enable the Fast Ethernet PHY driver shared by the X-Powers AC200
++	  and AC300 companion ICs. The driver configures their common MDIO PHY
++	  registers and the package-specific AC200 I2C or AC300 MDIO control
++	  registers.
++
+ config XILINX_GMII2RGMII
+ 	tristate "Xilinx GMII2RGMII converter driver"
+ 	help
+diff --git a/drivers/net/phy/Makefile b/drivers/net/phy/Makefile
+index 90f8868..b785f24 100644
+--- a/drivers/net/phy/Makefile
++++ b/drivers/net/phy/Makefile
+@@ -102,4 +102,5 @@ obj-$(CONFIG_SMSC_PHY)		+= smsc.o
+ obj-$(CONFIG_STE10XP)		+= ste10Xp.o
+ obj-$(CONFIG_TERANETICS_PHY)	+= teranetics.o
+ obj-$(CONFIG_VITESSE_PHY)	+= vitesse.o
++obj-$(CONFIG_XPOWERS_ACX00_PHY)	+= xpowers/
+ obj-$(CONFIG_XILINX_GMII2RGMII) += xilinx_gmii2rgmii.o
+diff --git a/drivers/net/phy/xpowers/Makefile b/drivers/net/phy/xpowers/Makefile
+new file mode 100644
+index 0000000..ae977a7
+--- /dev/null
++++ b/drivers/net/phy/xpowers/Makefile
+@@ -0,0 +1,3 @@
++# SPDX-License-Identifier: GPL-2.0
++xpowers-acx00-y := acx00.o ac200.o ac300.o
++obj-$(CONFIG_XPOWERS_ACX00_PHY) += xpowers-acx00.o
+diff --git a/drivers/net/phy/xpowers/ac200.c b/drivers/net/phy/xpowers/ac200.c
+new file mode 100644
+index 0000000..708bea4
+--- /dev/null
++++ b/drivers/net/phy/xpowers/ac200.c
+@@ -0,0 +1,314 @@
++// SPDX-License-Identifier: GPL-2.0-only
++/*
++ * X-Powers AC200 Ethernet PHY package backend
++ *
++ * Copyright (c) 2022 Arm Ltd. (Andre Przywara <andre.przywara@arm.com>)
++ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
++ */
++
++#include <linux/bitfield.h>
++#include <linux/clk.h>
++#include <linux/i2c.h>
++#include <linux/of.h>
++#include <linux/phy.h>
++#include <linux/regmap.h>
++#include <linux/regulator/consumer.h>
++#include <linux/slab.h>
++
++#include "acx00.h"
++
++#define AC200_EPHY_BPS_EFFUSE_OFFSET	3
++#define AC200_EPHY_CLK_RATE_24_MHZ	24000000
++#define AC200_EPHY_CLK_RATE_27_MHZ	27000000
++
++#define AC200_SYS_EPHY_CTL0_REG			0x0014
++#define AC200_EPHY_RESET_DEASSERT		BIT(0)
++#define AC200_EPHY_SYSCLK_ENABLE			BIT(1)
++
++#define AC200_SYS_EPHY_CTL1_REG			0x0016
++#define AC200_EPHY_MII_IO_ENABLE			BIT(0)
++
++/* AC200-internal copy of the Ethernet PHY calibration eFuse. */
++#define AC200_EFUSE_EPHY_REG			0x8004
++
++#define AC200_EPHY_CTL_REG			0x6000
++#define AC200_EPHY_SHUTDOWN			BIT(0)
++#define AC200_EPHY_CLK_SEL_24_MHZ		BIT(2)
++#define AC200_EPHY_PHY_ADDR_MASK			GENMASK(8, 4)
++#define AC200_EPHY_RMII_SEL			BIT(11)
++#define AC200_EPHY_BPS_EFFUSE_MASK		GENMASK(15, 12)
++
++struct ac200_ephy_ctl {
++	struct acx00_ephy_control control;
++	struct regmap *regmap;
++	struct regulator *vcc;
++	struct device *dev;
++	u16 ephy_ctl;
++	unsigned int phy_addr;
++	phy_interface_t interface;
++	bool supply_enabled;
++	bool powered;
++};
++
++static u16 ac200_ephy_ctl_config(const struct ac200_ephy_ctl *priv)
++{
++	return priv->ephy_ctl |
++		(priv->interface == PHY_INTERFACE_MODE_RMII ?
++		 AC200_EPHY_RMII_SEL : 0) |
++		FIELD_PREP(AC200_EPHY_PHY_ADDR_MASK, priv->phy_addr);
++}
++
++static int ac200_ephy_ctl_write(struct ac200_ephy_ctl *priv,
++				unsigned int reg, u16 value)
++{
++	int ret;
++
++	ret = regmap_write(priv->regmap, reg, value);
++	if (ret)
++		dev_err(priv->dev, "failed to write register %#x: %pe\n",
++			reg, ERR_PTR(ret));
++
++	return ret;
++}
++
++static int ac200_ephy_ctl_disable(struct ac200_ephy_ctl *priv)
++{
++	int err;
++	int ret = 0;
++
++	if (priv->powered) {
++		ret = ac200_ephy_ctl_write(priv, AC200_EPHY_CTL_REG,
++					   ac200_ephy_ctl_config(priv) |
++					   AC200_EPHY_SHUTDOWN);
++		err = ac200_ephy_ctl_write(priv, AC200_SYS_EPHY_CTL1_REG, 0);
++		if (!ret)
++			ret = err;
++		err = ac200_ephy_ctl_write(priv, AC200_SYS_EPHY_CTL0_REG, 0);
++		if (!ret)
++			ret = err;
++
++		priv->powered = false;
++	}
++
++	if (priv->supply_enabled) {
++		err = regulator_disable(priv->vcc);
++		if (!err)
++			priv->supply_enabled = false;
++		else if (!ret)
++			ret = err;
++	}
++
++	return ret;
++}
++
++static int ac200_ephy_ctl_power_off(struct acx00_ephy_control *control)
++{
++	struct ac200_ephy_ctl *priv =
++		container_of(control, struct ac200_ephy_ctl, control);
++
++	return ac200_ephy_ctl_disable(priv);
++}
++
++static int
++ac200_ephy_ctl_set_interface(struct acx00_ephy_control *control,
++			     phy_interface_t interface)
++{
++	struct ac200_ephy_ctl *priv =
++		container_of(control, struct ac200_ephy_ctl, control);
++	int ret = 0;
++
++	if (interface != PHY_INTERFACE_MODE_MII &&
++	    interface != PHY_INTERFACE_MODE_RMII)
++		return -EINVAL;
++
++	if (priv->interface == interface)
++		return 0;
++
++	if (priv->powered)
++		ret = regmap_update_bits(priv->regmap, AC200_EPHY_CTL_REG,
++					 AC200_EPHY_RMII_SEL,
++					 interface == PHY_INTERFACE_MODE_RMII ?
++					 AC200_EPHY_RMII_SEL : 0);
++	if (!ret)
++		priv->interface = interface;
++
++	return ret;
++}
++
++static int ac200_ephy_ctl_power_on(struct acx00_ephy_control *control,
++				   unsigned int phy_addr)
++{
++	struct ac200_ephy_ctl *priv =
++		container_of(control, struct ac200_ephy_ctl, control);
++	u16 ephy_ctl;
++	int ret;
++
++	if (phy_addr > FIELD_MAX(AC200_EPHY_PHY_ADDR_MASK))
++		return -EINVAL;
++
++	if (priv->powered && priv->phy_addr == phy_addr)
++		return 0;
++
++	if (priv->powered) {
++		ret = ac200_ephy_ctl_disable(priv);
++		if (ret)
++			return ret;
++	}
++	priv->phy_addr = phy_addr;
++
++	if (!priv->supply_enabled) {
++		ret = regulator_enable(priv->vcc);
++		if (ret)
++			return ret;
++		priv->supply_enabled = true;
++	}
++
++	ephy_ctl = ac200_ephy_ctl_config(priv);
++
++	/*
++	 * Start from a disabled state before applying the configuration. AC200
++	 * specifies no additional delay between these controls. The companion
++	 * MFD provider has completed its input-clock startup delay before
++	 * publishing the regmap.
++	 */
++	ret = ac200_ephy_ctl_write(priv, AC200_SYS_EPHY_CTL0_REG, 0);
++	if (ret)
++		goto err_disable;
++
++	ret = ac200_ephy_ctl_write(priv, AC200_SYS_EPHY_CTL1_REG,
++				   AC200_EPHY_MII_IO_ENABLE);
++	if (ret)
++		goto err_disable;
++
++	ret = ac200_ephy_ctl_write(priv, AC200_EPHY_CTL_REG,
++				   ephy_ctl | AC200_EPHY_SHUTDOWN);
++	if (ret)
++		goto err_disable;
++
++	ret = ac200_ephy_ctl_write(priv, AC200_SYS_EPHY_CTL0_REG,
++				   AC200_EPHY_RESET_DEASSERT |
++				   AC200_EPHY_SYSCLK_ENABLE);
++	if (ret)
++		goto err_disable;
++
++	ret = ac200_ephy_ctl_write(priv, AC200_EPHY_CTL_REG, ephy_ctl);
++	if (ret)
++		goto err_disable;
++
++	priv->powered = true;
++	return 0;
++
++err_disable:
++	/* Attempt every step of the shutdown sequence after a partial start. */
++	priv->powered = true;
++	ac200_ephy_ctl_disable(priv);
++
++	return ret;
++}
++
++struct acx00_ephy_control *
++ac200_ephy_ctl_create(struct phy_device *phydev,
++		      struct device_node *package_node,
++		      bool has_calibration, u8 calibration)
++{
++	struct device *dev = &phydev->mdio.dev;
++	unsigned int internal_calibration;
++	struct device_node *ac200_node;
++	struct ac200_ephy_ctl *priv;
++	struct i2c_client *client;
++	unsigned long clk_rate;
++	u8 bps_effuse_code;
++	struct clk *clk;
++	int ret;
++
++	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
++	if (!priv)
++		return ERR_PTR(-ENOMEM);
++	priv->dev = dev;
++	priv->vcc = acx00_regulator_get(dev, package_node, "vcc");
++	if (IS_ERR(priv->vcc))
++		return ERR_PTR(dev_err_probe(dev, PTR_ERR(priv->vcc),
++					     "failed to get package supply\n"));
++
++	ac200_node = of_parse_phandle(package_node, "x-powers,ac200", 0);
++	if (!ac200_node)
++		return ERR_PTR(dev_err_probe(dev, -EINVAL,
++					     "missing x-powers,ac200 reference\n"));
++	client = of_find_i2c_device_by_node(ac200_node);
++	of_node_put(ac200_node);
++	if (!client) {
++		ret = IS_ENABLED(CONFIG_I2C) ? -EPROBE_DEFER : -ENODEV;
++		return ERR_PTR(dev_err_probe(dev, ret,
++					     "AC200 device is not registered\n"));
++	}
++
++	if (!device_link_add(dev, &client->dev,
++			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
++		ret = dev_err_probe(dev, -EINVAL,
++				    "failed to link AC200 device\n");
++		goto out_put_client;
++	}
++
++	device_lock(&client->dev);
++	if (device_is_bound(&client->dev))
++		priv->regmap = dev_get_regmap(&client->dev, NULL);
++	device_unlock(&client->dev);
++	if (!priv->regmap) {
++		ret = dev_err_probe(dev, -EPROBE_DEFER,
++				    "AC200 driver is not ready\n");
++		goto out_put_client;
++	}
++
++	if (!has_calibration) {
++		ret = regmap_read(priv->regmap, AC200_EFUSE_EPHY_REG,
++				  &internal_calibration);
++		if (ret)
++			goto out_error;
++		calibration = internal_calibration;
++	}
++
++	/* The vendor driver supplies no transfer function beyond this offset. */
++	bps_effuse_code = (calibration + AC200_EPHY_BPS_EFFUSE_OFFSET) &
++			   FIELD_MAX(AC200_EPHY_BPS_EFFUSE_MASK);
++	priv->ephy_ctl =
++		FIELD_PREP(AC200_EPHY_BPS_EFFUSE_MASK, bps_effuse_code);
++	/* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
++
++	clk = clk_get(&client->dev, NULL);
++	if (IS_ERR(clk)) {
++		ret = PTR_ERR(clk);
++		goto out_error;
++	}
++
++	/* The bound AC200 provider enables and exclusively pins this rate. */
++	clk_rate = clk_get_rate(clk);
++	clk_put(clk);
++
++	switch (clk_rate) {
++	case AC200_EPHY_CLK_RATE_24_MHZ:
++		priv->ephy_ctl |= AC200_EPHY_CLK_SEL_24_MHZ;
++		break;
++	case AC200_EPHY_CLK_RATE_27_MHZ:
++		break;
++	default:
++		ret = dev_err_probe(dev, -EINVAL,
++				    "unsupported AC200 clock rate %lu Hz\n",
++				    clk_rate);
++		goto out_put_client;
++	}
++
++	priv->control.power_on = ac200_ephy_ctl_power_on;
++	priv->control.power_off = ac200_ephy_ctl_power_off;
++	priv->control.set_interface = ac200_ephy_ctl_set_interface;
++	/* MII is the reset default used until the MAC supplies its interface. */
++	priv->interface = PHY_INTERFACE_MODE_MII;
++	put_device(&client->dev);
++
++	return &priv->control;
++
++out_error:
++	ret = dev_err_probe(dev, ret, "failed to initialize AC200 control\n");
++out_put_client:
++	put_device(&client->dev);
++	return ERR_PTR(ret);
++}
+diff --git a/drivers/net/phy/xpowers/ac300.c b/drivers/net/phy/xpowers/ac300.c
+new file mode 100644
+index 0000000..bd44217
+--- /dev/null
++++ b/drivers/net/phy/xpowers/ac300.c
+@@ -0,0 +1,389 @@
++// SPDX-License-Identifier: GPL-2.0-only
++/*
++ * X-Powers AC300 Ethernet PHY package backend
++ *
++ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
++ */
++
++#include <linux/bitfield.h>
++#include <linux/clk.h>
++#include <linux/delay.h>
++#include <linux/of.h>
++#include <linux/phy.h>
++#include <linux/regulator/consumer.h>
++
++#include "acx00.h"
++
++#define AC300_EPHY_BGS_EFFUSE_OFFSET	3
++#define AC300_EPHY_CLK_RATE_24_MHZ	24000000
++#define AC300_EPHY_CLK_RATE_25_MHZ	25000000
++#define AC300_EPHY_CLK_RATE_27_MHZ	27000000
++#define AC300_SYS_CONTROL_REG			0x00
++#define AC300_PACKAGE_STATUS_MASK		GENMASK(11, 8)
++#define AC300_EPHY_CLK_SEL_MASK			GENMASK(7, 6)
++#define AC300_EPHY_CLK_SEL_25_MHZ		FIELD_PREP(AC300_EPHY_CLK_SEL_MASK, 0)
++#define AC300_EPHY_CLK_SEL_27_MHZ		FIELD_PREP(AC300_EPHY_CLK_SEL_MASK, 1)
++#define AC300_EPHY_CLK_SEL_24_MHZ		FIELD_PREP(AC300_EPHY_CLK_SEL_MASK, 2)
++#define AC300_EFUSE_CLK_ENABLE			BIT(5)
++#define AC300_EPHY_REG_CLK_ENABLE		BIT(4)
++#define AC300_CLKIN_GATING_ENABLE		BIT(2)
++#define AC300_EPHY_RESET_DEASSERT		BIT(1)
++#define AC300_CHIP_RESET_DEASSERT		BIT(0)
++
++#define AC300_PACKAGE_POR_INTERNAL_DLDO		BIT(3)
++#define AC300_PACKAGE_PHY_ADDR_MASK		GENMASK(2, 0)
++
++#define AC300_SYS_BIAS1_REG			0x02
++#define AC300_INTERNAL_DLDO_ENABLE		BIT(15)
++
++#define AC300_SYS_IO_REG			0x05
++#define AC300_MDIO_DRV_MASK			GENMASK(15, 14)
++#define AC300_MII_DRV_MASK			GENMASK(11, 10)
++#define AC300_IO_DRV_LEVEL_2			2
++#define AC300_CLKIN_PAD_ENABLE			BIT(4)
++#define AC300_EPHY_MII_IO_ENABLE			BIT(0)
++
++#define AC300_EPHY_CONFIG_REG			0x06
++#define AC300_EPHY_BGS_EFFUSE_MASK		GENMASK(15, 12)
++#define AC300_EPHY_RMII_SEL			BIT(11)
++#define AC300_EPHY_SHUTDOWN			BIT(0)
++
++#define AC300_SYS_CONTROL_ENABLE_BITS \
++	(AC300_EFUSE_CLK_ENABLE | AC300_EPHY_REG_CLK_ENABLE | \
++	 AC300_CLKIN_GATING_ENABLE | AC300_EPHY_RESET_DEASSERT | \
++	 AC300_CHIP_RESET_DEASSERT)
++
++#define AC300_SYS_IO_VALUE \
++	(FIELD_PREP(AC300_MDIO_DRV_MASK, AC300_IO_DRV_LEVEL_2) | \
++	 FIELD_PREP(AC300_MII_DRV_MASK, AC300_IO_DRV_LEVEL_2) | \
++	 AC300_CLKIN_PAD_ENABLE | AC300_EPHY_MII_IO_ENABLE)
++
++struct ac300_ephy_ctl {
++	struct acx00_ephy_control control;
++	struct phy_device *phydev;
++	struct regulator *vcc;
++	struct clk *clk;
++	u16 sys_control;
++	u16 ephy_config;
++	phy_interface_t interface;
++	bool package_known;
++	bool internal_dldo;
++	bool supply_enabled;
++	bool powered;
++};
++
++static unsigned int
++ac300_ephy_ctl_link_addr(const struct ac300_ephy_ctl *priv)
++{
++	return priv->phydev->mdio.addr;
++}
++
++static int ac300_ephy_ctl_read(struct ac300_ephy_ctl *priv, u32 regnum)
++{
++	int ret;
++
++	phy_lock_mdio_bus(priv->phydev);
++	ret = __phy_package_read(priv->phydev,
++				 AC300_EPHY_CONTROL_ADDR_OFFSET, regnum);
++	phy_unlock_mdio_bus(priv->phydev);
++
++	return ret;
++}
++
++static int ac300_ephy_ctl_write(struct ac300_ephy_ctl *priv, u32 regnum,
++				u16 val)
++{
++	int ret;
++
++	phy_lock_mdio_bus(priv->phydev);
++	ret = __phy_package_write(priv->phydev,
++				  AC300_EPHY_CONTROL_ADDR_OFFSET, regnum, val);
++	phy_unlock_mdio_bus(priv->phydev);
++
++	return ret;
++}
++
++static int ac300_ephy_ctl_modify(struct ac300_ephy_ctl *priv, u32 regnum,
++				 u16 mask, u16 set)
++{
++	int ret;
++
++	phy_lock_mdio_bus(priv->phydev);
++	ret = __phy_package_read(priv->phydev,
++				 AC300_EPHY_CONTROL_ADDR_OFFSET, regnum);
++	if (ret >= 0) {
++		u16 val = (ret & ~mask) | (set & mask);
++
++		ret = val == ret ? 0 :
++			__phy_package_write(priv->phydev,
++					    AC300_EPHY_CONTROL_ADDR_OFFSET,
++					    regnum, val);
++	}
++	phy_unlock_mdio_bus(priv->phydev);
++
++	return ret;
++}
++
++static u16 ac300_ephy_ctl_config(const struct ac300_ephy_ctl *priv)
++{
++	return priv->ephy_config |
++		(priv->interface == PHY_INTERFACE_MODE_RMII ?
++		 AC300_EPHY_RMII_SEL : 0);
++}
++
++static u16 ac300_ephy_ctl_reset_value(const struct ac300_ephy_ctl *priv)
++{
++	/*
++	 * A chip reset restores DLDOEN to one. Until PKG_STATUS has identified
++	 * the supply arrangement, preserve any external-VDD setup left by the
++	 * bootloader by asserting only the EPHY reset.
++	 */
++	return !priv->package_known || !priv->internal_dldo ?
++		AC300_CHIP_RESET_DEASSERT : 0;
++}
++
++static int ac300_ephy_ctl_disable(struct ac300_ephy_ctl *priv)
++{
++	int err;
++	int ret = 0;
++
++	if (priv->powered) {
++		ret = ac300_ephy_ctl_write(priv, AC300_EPHY_CONFIG_REG,
++					   ac300_ephy_ctl_config(priv) |
++					   AC300_EPHY_SHUTDOWN);
++		err = ac300_ephy_ctl_write(priv, AC300_SYS_IO_REG, 0);
++		if (!ret)
++			ret = err;
++		err = ac300_ephy_ctl_write(priv, AC300_SYS_CONTROL_REG,
++					   ac300_ephy_ctl_reset_value(priv));
++		if (!ret)
++			ret = err;
++
++		clk_disable_unprepare(priv->clk);
++		priv->powered = false;
++	}
++
++	if (priv->supply_enabled) {
++		err = regulator_disable(priv->vcc);
++		if (!err)
++			priv->supply_enabled = false;
++		else if (!ret)
++			ret = err;
++	}
++
++	return ret;
++}
++
++static int ac300_ephy_ctl_power_off(struct acx00_ephy_control *control)
++{
++	struct ac300_ephy_ctl *priv =
++		container_of(control, struct ac300_ephy_ctl, control);
++
++	return ac300_ephy_ctl_disable(priv);
++}
++
++static int
++ac300_ephy_ctl_set_interface(struct acx00_ephy_control *control,
++			     phy_interface_t interface)
++{
++	struct ac300_ephy_ctl *priv =
++		container_of(control, struct ac300_ephy_ctl, control);
++	int ret = 0;
++
++	if (interface != PHY_INTERFACE_MODE_MII &&
++	    interface != PHY_INTERFACE_MODE_RMII)
++		return -EINVAL;
++
++	if (priv->interface == interface)
++		return 0;
++
++	/* Changing RMII_SEL while the EPHY is running does not restart the
++	 * xMII clock reliably; cycle the package so power_on programs the new
++	 * interface from scratch.
++	 */
++	priv->interface = interface;
++	if (priv->powered) {
++		ac300_ephy_ctl_disable(priv);
++		return priv->control.power_on(&priv->control,
++					      priv->phydev->mdio.addr);
++	}
++
++	return ret;
++}
++
++static int ac300_ephy_ctl_power_on(struct acx00_ephy_control *control,
++				   unsigned int phy_addr)
++{
++	struct ac300_ephy_ctl *priv =
++		container_of(control, struct ac300_ephy_ctl, control);
++	u8 package_status;
++	u16 reset_value;
++	int sys_control;
++	int ret;
++
++	if (phy_addr != ac300_ephy_ctl_link_addr(priv))
++		return -EINVAL;
++
++	if (priv->powered)
++		return 0;
++
++	if (!priv->supply_enabled) {
++		ret = regulator_enable(priv->vcc);
++		if (ret)
++			return ret;
++		priv->supply_enabled = true;
++
++		/* Wait for the power-on reset interval specified by the manual. */
++		fsleep(10000);
++	}
++
++	ret = clk_prepare_enable(priv->clk);
++	if (ret)
++		goto err_power_off;
++	priv->powered = true;
++
++	/* Keep the external-supply configuration across chip resets. */
++	reset_value = ac300_ephy_ctl_reset_value(priv);
++	ret = ac300_ephy_ctl_write(priv, AC300_SYS_CONTROL_REG, reset_value);
++	if (ret)
++		goto err_power_off;
++
++	/* The manual requires both resets to be released before the clocks. */
++	ret = ac300_ephy_ctl_write(priv, AC300_SYS_CONTROL_REG,
++				   AC300_EPHY_RESET_DEASSERT |
++				  AC300_CHIP_RESET_DEASSERT);
++	if (ret)
++		goto err_power_off;
++
++	/* Retain the vendor clock-enable defaults, including the eFuse clock. */
++	ret = ac300_ephy_ctl_write(priv, AC300_SYS_CONTROL_REG,
++				   priv->sys_control);
++	if (ret)
++		goto err_power_off;
++
++	sys_control = ac300_ephy_ctl_read(priv, AC300_SYS_CONTROL_REG);
++	if (sys_control < 0) {
++		ret = sys_control;
++		goto err_power_off;
++	}
++
++	package_status = FIELD_GET(AC300_PACKAGE_STATUS_MASK, sys_control);
++	if ((~package_status & AC300_PACKAGE_PHY_ADDR_MASK) !=
++	    ac300_ephy_ctl_link_addr(priv)) {
++		ret = -EINVAL;
++		goto err_power_off;
++	}
++
++	priv->internal_dldo = package_status & AC300_PACKAGE_POR_INTERNAL_DLDO;
++	priv->package_known = true;
++	ret = ac300_ephy_ctl_modify(priv, AC300_SYS_BIAS1_REG,
++				    AC300_INTERNAL_DLDO_ENABLE,
++				   priv->internal_dldo ?
++				   AC300_INTERNAL_DLDO_ENABLE : 0);
++	if (ret)
++		goto err_power_off;
++
++	/* Keep the documented default drive level and leave the IRQ disabled. */
++	ret = ac300_ephy_ctl_write(priv, AC300_SYS_IO_REG,
++				   AC300_SYS_IO_VALUE);
++	if (ret)
++		goto err_power_off;
++
++	fsleep(10000);
++
++	ret = ac300_ephy_ctl_write(priv, AC300_EPHY_CONFIG_REG,
++				   ac300_ephy_ctl_config(priv) |
++				  AC300_EPHY_SHUTDOWN);
++	if (ret)
++		goto err_power_off;
++
++	fsleep(10000);
++
++	ret = ac300_ephy_ctl_write(priv, AC300_EPHY_CONFIG_REG,
++				   ac300_ephy_ctl_config(priv));
++	if (ret)
++		goto err_power_off;
++
++	return 0;
++
++err_power_off:
++	ac300_ephy_ctl_disable(priv);
++
++	return ret;
++}
++
++static void ac300_ephy_clk_put(void *data)
++{
++	clk_put(data);
++}
++
++struct acx00_ephy_control *
++ac300_ephy_ctl_create(struct phy_device *phydev,
++		      struct device_node *package_node, u8 calibration)
++{
++	struct device *dev = &phydev->mdio.dev;
++	struct ac300_ephy_ctl *priv;
++	unsigned long clk_rate;
++	u8 bgs_effuse_code;
++	int ret;
++
++	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
++	if (!priv)
++		return ERR_PTR(-ENOMEM);
++	if (phydev->mdio.addr > FIELD_MAX(AC300_PACKAGE_PHY_ADDR_MASK))
++		return ERR_PTR(dev_err_probe(dev, -EINVAL,
++					     "link address is outside the package range\n"));
++	priv->phydev = phydev;
++
++	priv->vcc = acx00_regulator_get(dev, package_node, "vcc");
++	if (IS_ERR(priv->vcc))
++		return ERR_PTR(dev_err_probe(dev, PTR_ERR(priv->vcc),
++					     "failed to get package supply\n"));
++
++	priv->clk = of_clk_get(package_node, 0);
++	if (IS_ERR(priv->clk))
++		return ERR_PTR(dev_err_probe(dev, PTR_ERR(priv->clk),
++					     "failed to get input clock\n"));
++
++	ret = devm_add_action_or_reset(dev, ac300_ephy_clk_put, priv->clk);
++	if (ret)
++		return ERR_PTR(ret);
++
++	ret = devm_clk_rate_exclusive_get(dev, priv->clk);
++	if (ret)
++		return ERR_PTR(dev_err_probe(dev, ret,
++					     "failed to lock clock rate\n"));
++
++	clk_rate = clk_get_rate(priv->clk);
++	switch (clk_rate) {
++	case AC300_EPHY_CLK_RATE_24_MHZ:
++		priv->sys_control = AC300_EPHY_CLK_SEL_24_MHZ;
++		break;
++	case AC300_EPHY_CLK_RATE_25_MHZ:
++		priv->sys_control = AC300_EPHY_CLK_SEL_25_MHZ;
++		break;
++	case AC300_EPHY_CLK_RATE_27_MHZ:
++		priv->sys_control = AC300_EPHY_CLK_SEL_27_MHZ;
++		break;
++	default:
++		return ERR_PTR(dev_err_probe(dev, -EINVAL,
++					     "unsupported input clock rate %lu Hz\n",
++					     clk_rate));
++	}
++	priv->sys_control |= AC300_SYS_CONTROL_ENABLE_BITS;
++
++	/* The vendor driver supplies no transfer function beyond this offset. */
++	bgs_effuse_code = (calibration + AC300_EPHY_BGS_EFFUSE_OFFSET) &
++			   FIELD_MAX(AC300_EPHY_BGS_EFFUSE_MASK);
++	priv->ephy_config =
++		FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK, bgs_effuse_code);
++	/* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
++
++	priv->control.power_on = ac300_ephy_ctl_power_on;
++	priv->control.power_off = ac300_ephy_ctl_power_off;
++	priv->control.set_interface = ac300_ephy_ctl_set_interface;
++	/* MII is the reset default used until the MAC supplies its interface. */
++	priv->interface = PHY_INTERFACE_MODE_MII;
++
++	return &priv->control;
++}
+diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/acx00.c
+new file mode 100644
+index 0000000..5490ed8
+--- /dev/null
++++ b/drivers/net/phy/xpowers/acx00.c
+@@ -0,0 +1,654 @@
++// SPDX-License-Identifier: GPL-2.0-only
++/*
++ * X-Powers AC200/AC300 Ethernet PHY driver
++ *
++ * Copyright (C) 2019 Jernej Skrabec <jernej.skrabec@gmail.com>
++ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
++ */
++
++#include <linux/bitfield.h>
++#include <linux/device.h>
++#include <linux/module.h>
++#include <linux/mutex.h>
++#include <linux/nvmem-consumer.h>
++#include <linux/of.h>
++#include <linux/phy.h>
++#include <linux/regulator/consumer.h>
++#include <linux/slab.h>
++
++#include "acx00.h"
++
++#define ACX00_EPHY_ID				0x00441400
++
++#define ACX00_EPHY_CONFIG_CALIBRATION_MASK	GENMASK(3, 0)
++#define ACX00_EPHY_CONFIG_VARIANT_AC300		BIT(8)
++#define ACX00_EPHY_CONFIG_CALIBRATION_LOW	BIT(9)
++
++#define ACX00_PAGE_SELECT_REG			0x1f
++#define ACX00_PAGE_SELECT_MASK			GENMASK(12, 8)
++#define ACX00_PAGE_0				0
++#define ACX00_PAGE_1				1
++#define ACX00_PAGE_2				2
++#define ACX00_PAGE_6				6
++#define ACX00_PAGE_8				8
++
++#define ACX00_PAGE0_GLOBAL_CONFIG_REG		0x13
++#define ACX00_PAGE0_XMII_RX_CLOCK_INVERT	BIT(12)
++#define ACX00_PAGE0_MDI_MODE_MASK		GENMASK(1, 0)
++#define ACX00_PAGE0_MDI_MODE_AUTO		2
++
++#define ACX00_PAGE1_APS_CONTROL_REG		0x12
++#define ACX00_PAGE1_APS_DISABLED_4S_VALUE	0x4824
++#define ACX00_PAGE1_UAPS_CONTROL_REG		0x13
++#define ACX00_PAGE1_UAPS_ENABLE			BIT(15)
++#define ACX00_PAGE1_INTELLIGENT_EEE_CONTROL_REG	0x17
++#define ACX00_PAGE1_INTELLIGENT_EEE_ENABLE	BIT(3)
++
++#define ACX00_PAGE2_TX_DATA_CONTROL_REG		0x18
++#define ACX00_PAGE2_10BT_FIR_SELECT_MASK		GENMASK(14, 12)
++#define ACX00_PAGE2_10BT_FIR_SELECT_DEFAULT	0
++
++#define ACX00_PAGE6_ADC_CONTROL_REG		0x10
++#define ACX00_PAGE6_ADC_CONTROL_LOW_CAL_VALUE	0x5523
++#define ACX00_PAGE6_AFE_RX_CONTROL_REG		0x13
++#define ACX00_PAGE6_AFE_RX_CONTROL_VALUE		0xf000
++#define ACX00_PAGE6_AFE_EQ_RX_DETECT_CONTROL_REG	0x14
++#define AC200_PAGE6_AFE_EQ_RX_DETECT_VALUE	0x708f
++#define AC300_PAGE6_AFE_EQ_RX_DETECT_VALUE	0x708b
++#define ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE 0x7809
++#define ACX00_PAGE6_TX_LEVEL_REG			0x15
++#define ACX00_PAGE6_TX_LEVEL_100M_MASK		GENMASK(15, 8)
++#define ACX00_PAGE6_TX_LEVEL_10M_MASK		GENMASK(7, 0)
++#define ACX00_PAGE6_TX_LEVEL_VALUE(_100m, _10m) \
++	(FIELD_PREP(ACX00_PAGE6_TX_LEVEL_100M_MASK, (_100m)) | \
++	 FIELD_PREP(ACX00_PAGE6_TX_LEVEL_10M_MASK, (_10m)))
++#define ACX00_PAGE6_TX_LEVEL_DEFAULT_VALUE \
++	ACX00_PAGE6_TX_LEVEL_VALUE(0x15, 0x30)
++#define ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE \
++	ACX00_PAGE6_TX_LEVEL_VALUE(0x35, 0x33)
++
++#define ACX00_PAGE8_AFE_CONTROL_REG		0x18
++#define ACX00_PAGE8_AFE_CONTROL_VALUE		0x00bc
++#define ACX00_PAGE8_AUTO_CAL_CONTROL_REG		0x1d
++#define ACX00_PAGE8_AUTO_CAL_TX_LEVEL_ADJUST_BYPASS BIT(11)
++#define ACX00_PAGE8_AUTO_CAL_LOW_CAL_OPAQUE_BITS	0x0044
++#define ACX00_PAGE8_AUTO_CAL_LOW_VALUE \
++	(ACX00_PAGE8_AUTO_CAL_TX_LEVEL_ADJUST_BYPASS | \
++	 ACX00_PAGE8_AUTO_CAL_LOW_CAL_OPAQUE_BITS)
++
++/*
++ * Another integration of this exact-ID PHY documents its digital vendor
++ * register map, which also matches the observed ACx00 reset values. The ACx00
++ * analog-page field encodings remain unpublished, so keep those as opaque
++ * vendor initialization values instead of inventing bit definitions.
++ */
++
++struct regulator *acx00_regulator_get(struct device *dev,
++				     struct device_node *node,
++				     const char *id)
++{
++	struct device_node *saved = dev->of_node;
++	struct regulator *reg;
++
++	dev->of_node = node;
++	reg = devm_regulator_get(dev, id);
++	dev->of_node = saved;
++
++	return reg;
++}
++
++struct acx00_ephy_priv {
++	struct phy_device *phydev;
++	struct acx00_ephy_control *control;
++	/* Serializes package state and multi-register power sequences. */
++	struct mutex state_lock;
++	bool is_ac300;
++	bool use_low_calibration_tuning;
++	bool xmii_rx_clock_inverted;
++};
++
++static int acx00_ephy_read_page(struct phy_device *phydev)
++{
++	int ret;
++
++	ret = __phy_read(phydev, ACX00_PAGE_SELECT_REG);
++	if (ret < 0)
++		return ret;
++
++	return FIELD_GET(ACX00_PAGE_SELECT_MASK, ret);
++}
++
++static int acx00_ephy_write_page(struct phy_device *phydev, int page)
++{
++	return __phy_write(phydev, ACX00_PAGE_SELECT_REG,
++			   FIELD_PREP(ACX00_PAGE_SELECT_MASK, page));
++}
++
++static int acx00_ephy_control_power_on(struct acx00_ephy_priv *priv)
++{
++	lockdep_assert_held(&priv->state_lock);
++
++	return priv->control->power_on(priv->control,
++				       priv->phydev->mdio.addr);
++}
++
++static int acx00_ephy_control_power_off(struct acx00_ephy_priv *priv)
++{
++	lockdep_assert_held(&priv->state_lock);
++
++	return priv->control->power_off(priv->control);
++}
++
++static int acx00_ephy_set_interface(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++
++	lockdep_assert_held(&priv->state_lock);
++
++	if (phydev->interface == PHY_INTERFACE_MODE_NA)
++		return 0;
++	if (phydev->interface != PHY_INTERFACE_MODE_MII &&
++	    phydev->interface != PHY_INTERFACE_MODE_RMII)
++		return -EINVAL;
++
++	return priv->control->set_interface(priv->control,
++					    phydev->interface);
++}
++
++static void acx00_ephy_control_power_off_warn(struct acx00_ephy_priv *priv)
++{
++	int ret;
++
++	ret = acx00_ephy_control_power_off(priv);
++	if (ret)
++		phydev_warn(priv->phydev,
++			    "failed to power off control block: %pe\n",
++			    ERR_PTR(ret));
++}
++
++static void acx00_ephy_control_release(void *data)
++{
++	struct acx00_ephy_priv *priv = data;
++
++	mutex_lock(&priv->state_lock);
++	acx00_ephy_control_power_off_warn(priv);
++	mutex_unlock(&priv->state_lock);
++}
++
++static int acx00_ephy_read_nvmem_u16(struct device_node *node,
++				     const char *name, size_t min_len,
++				     u16 *value)
++{
++	struct nvmem_cell *cell;
++	size_t i;
++	size_t len;
++	u8 *buf;
++	u16 val = 0;
++
++	cell = of_nvmem_cell_get(node, name);
++	if (IS_ERR(cell))
++		return PTR_ERR(cell);
++
++	buf = nvmem_cell_read(cell, &len);
++	nvmem_cell_put(cell);
++	if (IS_ERR(buf))
++		return PTR_ERR(buf);
++	if (len < min_len || len > sizeof(*value)) {
++		kfree(buf);
++		return len > sizeof(*value) ? -ERANGE : -EINVAL;
++	}
++
++	for (i = 0; i < len; i++)
++		val |= (u16)buf[i] << (8 * i);
++	kfree(buf);
++	*value = val;
++
++	return 0;
++}
++
++static int acx00_ephy_init_package(struct phy_device *phydev,
++				   struct acx00_ephy_priv *priv)
++{
++	struct device *dev = &phydev->mdio.dev;
++	struct device_node *package_node;
++	bool selectable;
++	bool fixed_ac300;
++	bool has_configuration;
++	u8 calibration;
++	u32 base_addr;
++	u16 configuration = 0;
++	int ret;
++
++	package_node = of_get_parent(dev->of_node);
++	if (!package_node)
++		return -EINVAL;
++	if (!of_node_name_eq(package_node, "ethernet-phy-package")) {
++		ret = dev_err_probe(dev, -EINVAL,
++				    "PHY is not in an Ethernet PHY package\n");
++		goto out_put_node;
++	}
++
++	ret = of_property_read_u32(package_node, "reg", &base_addr);
++	if (ret || base_addr != phydev->mdio.addr) {
++		ret = dev_err_probe(dev, -EINVAL,
++				    "package and link PHY addresses differ\n");
++		goto out_put_node;
++	}
++
++	selectable = of_device_is_compatible(package_node,
++					     "x-powers,acx00-ephy-package");
++	fixed_ac300 = of_device_is_compatible(package_node,
++					      "x-powers,ac300-ephy-package");
++	if (!selectable && !fixed_ac300 &&
++	    !of_device_is_compatible(package_node,
++				     "x-powers,ac200-ephy-package")) {
++		ret = dev_err_probe(dev, -EINVAL,
++				    "unsupported Ethernet PHY package\n");
++		goto out_put_node;
++	}
++
++	ret = devm_of_phy_package_join(dev, phydev, 0);
++	if (ret)
++		goto out_put_node;
++
++	has_configuration =
++		of_property_match_string(package_node, "nvmem-cell-names",
++					 "configuration") >= 0;
++	if (has_configuration) {
++		ret = acx00_ephy_read_nvmem_u16(package_node, "configuration",
++						selectable || fixed_ac300 ? 2 : 1,
++						&configuration);
++		if (ret) {
++			ret = dev_err_probe(dev, ret,
++					    "failed to read package configuration\n");
++			goto out_put_node;
++		}
++	} else if (selectable || fixed_ac300) {
++		ret = dev_err_probe(dev, -EINVAL,
++				    "package configuration is required\n");
++		goto out_put_node;
++	}
++
++	if (selectable) {
++		priv->is_ac300 =
++			configuration & ACX00_EPHY_CONFIG_VARIANT_AC300;
++	} else {
++		priv->is_ac300 = fixed_ac300;
++		if (has_configuration &&
++		    !!(configuration & ACX00_EPHY_CONFIG_VARIANT_AC300) !=
++		    priv->is_ac300) {
++			ret = dev_err_probe(dev, -EINVAL,
++					    "configuration does not match package\n");
++			goto out_put_node;
++		}
++	}
++
++	calibration = FIELD_GET(ACX00_EPHY_CONFIG_CALIBRATION_MASK,
++				configuration);
++
++	priv->use_low_calibration_tuning =
++		priv->is_ac300 &&
++		!!(configuration & ACX00_EPHY_CONFIG_CALIBRATION_LOW);
++	priv->xmii_rx_clock_inverted =
++		of_property_read_bool(package_node,
++				      "x-powers,xmii-rx-clock-inverted");
++
++	if (priv->is_ac300)
++		priv->control =
++			ac300_ephy_ctl_create(phydev, package_node,
++					      calibration);
++	else
++		priv->control =
++			ac200_ephy_ctl_create(phydev, package_node,
++					      has_configuration,
++					      calibration);
++	ret = PTR_ERR_OR_ZERO(priv->control);
++
++out_put_node:
++	of_node_put(package_node);
++	return ret;
++}
++
++static int acx00_ephy_check_phy_id(struct phy_device *phydev)
++{
++	int id1, id2;
++
++	id1 = __phy_read(phydev, MII_PHYSID1);
++	if (id1 < 0)
++		return id1;
++	id2 = __phy_read(phydev, MII_PHYSID2);
++	if (id2 < 0)
++		return id2;
++
++	if (!phy_id_compare((id1 << 16) | id2, ACX00_EPHY_ID, GENMASK(31, 4)))
++		return -ENODEV;
++
++	return 0;
++}
++
++static int acx00_ephy_probe(struct phy_device *phydev)
++{
++	struct device *dev = &phydev->mdio.dev;
++	struct acx00_ephy_priv *priv;
++	int ret;
++
++	if (!dev->of_node)
++		return -ENODEV;
++
++	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
++	if (!priv)
++		return -ENOMEM;
++
++	priv->phydev = phydev;
++	mutex_init(&priv->state_lock);
++	ret = acx00_ephy_init_package(phydev, priv);
++	if (ret)
++		return ret;
++
++	phydev->priv = priv;
++	ret = devm_add_action_or_reset(dev, acx00_ephy_control_release, priv);
++	if (ret)
++		return ret;
++
++	mutex_lock(&priv->state_lock);
++	ret = acx00_ephy_control_power_on(priv);
++	mutex_unlock(&priv->state_lock);
++	if (ret)
++		return dev_err_probe(dev, ret,
++				     "failed to power on control block\n");
++
++	ret = acx00_ephy_check_phy_id(phydev);
++	if (ret)
++		return dev_err_probe(dev, ret,
++				     "ACx00 EPHY is not responding\n");
++
++	return 0;
++}
++
++static int acx00_ephy_soft_reset(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++	int ret;
++
++	mutex_lock(&priv->state_lock);
++
++	ret = acx00_ephy_set_interface(phydev);
++	if (ret)
++		goto out_power_off;
++
++	ret = acx00_ephy_control_power_on(priv);
++	if (ret)
++		goto out_power_off;
++
++	/* ACx00 can acknowledge reset in power-down without restarting. */
++	ret = genphy_resume(phydev);
++	if (ret)
++		goto out_power_off;
++
++	ret = genphy_soft_reset(phydev);
++	if (ret)
++		goto out_power_off;
++
++	goto out_unlock;
++
++out_power_off:
++	acx00_ephy_control_power_off_warn(priv);
++out_unlock:
++	mutex_unlock(&priv->state_lock);
++
++	return ret;
++}
++
++static int __acx00_ephy_config_init(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++	u16 afe_eq_rx_detect = priv->is_ac300 ?
++		AC300_PAGE6_AFE_EQ_RX_DETECT_VALUE :
++		AC200_PAGE6_AFE_EQ_RX_DETECT_VALUE;
++	u16 tx_level_value = ACX00_PAGE6_TX_LEVEL_DEFAULT_VALUE;
++	u16 global_config;
++	int oldpage;
++	int ret;
++
++	lockdep_assert_held(&priv->state_lock);
++
++	global_config = FIELD_PREP(ACX00_PAGE0_MDI_MODE_MASK,
++				   ACX00_PAGE0_MDI_MODE_AUTO);
++	if (priv->xmii_rx_clock_inverted)
++		global_config |= ACX00_PAGE0_XMII_RX_CLOCK_INVERT;
++
++	ret = phy_modify_paged(phydev, ACX00_PAGE_0,
++			       ACX00_PAGE0_GLOBAL_CONFIG_REG,
++			       ACX00_PAGE0_XMII_RX_CLOCK_INVERT |
++			       ACX00_PAGE0_MDI_MODE_MASK, global_config);
++	if (ret)
++		return ret;
++
++	if (priv->is_ac300 && priv->use_low_calibration_tuning) {
++		afe_eq_rx_detect =
++			ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE;
++		tx_level_value = ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE;
++	}
++
++	oldpage = phy_select_page(phydev, ACX00_PAGE_1);
++	if (oldpage < 0)
++		return phy_restore_page(phydev, oldpage, oldpage);
++
++	ret = __phy_write(phydev, ACX00_PAGE1_APS_CONTROL_REG,
++			  ACX00_PAGE1_APS_DISABLED_4S_VALUE);
++	if (ret)
++		goto out_restore_page;
++	ret = __phy_modify(phydev, ACX00_PAGE1_UAPS_CONTROL_REG,
++			   ACX00_PAGE1_UAPS_ENABLE, 0);
++	if (ret)
++		goto out_restore_page;
++	ret = __phy_modify(phydev, ACX00_PAGE1_INTELLIGENT_EEE_CONTROL_REG,
++			   ACX00_PAGE1_INTELLIGENT_EEE_ENABLE, 0);
++	if (ret)
++		goto out_restore_page;
++
++	ret = acx00_ephy_write_page(phydev, ACX00_PAGE_2);
++	if (ret)
++		goto out_restore_page;
++	ret = __phy_modify(phydev, ACX00_PAGE2_TX_DATA_CONTROL_REG,
++			   ACX00_PAGE2_10BT_FIR_SELECT_MASK,
++			   FIELD_PREP(ACX00_PAGE2_10BT_FIR_SELECT_MASK,
++				      ACX00_PAGE2_10BT_FIR_SELECT_DEFAULT));
++	if (ret)
++		goto out_restore_page;
++
++	ret = acx00_ephy_write_page(phydev, ACX00_PAGE_6);
++	if (ret)
++		goto out_restore_page;
++	ret = __phy_write(phydev, ACX00_PAGE6_AFE_EQ_RX_DETECT_CONTROL_REG,
++			  afe_eq_rx_detect);
++	if (ret)
++		goto out_restore_page;
++	ret = __phy_write(phydev, ACX00_PAGE6_AFE_RX_CONTROL_REG,
++			  ACX00_PAGE6_AFE_RX_CONTROL_VALUE);
++	if (ret)
++		goto out_restore_page;
++	if (priv->is_ac300 && priv->use_low_calibration_tuning) {
++		ret = __phy_write(phydev, ACX00_PAGE6_ADC_CONTROL_REG,
++				  ACX00_PAGE6_ADC_CONTROL_LOW_CAL_VALUE);
++		if (ret)
++			goto out_restore_page;
++	}
++	ret = __phy_write(phydev, ACX00_PAGE6_TX_LEVEL_REG, tx_level_value);
++	if (ret)
++		goto out_restore_page;
++
++	ret = acx00_ephy_write_page(phydev, ACX00_PAGE_8);
++	if (ret)
++		goto out_restore_page;
++	if (priv->is_ac300 && priv->use_low_calibration_tuning) {
++		ret = __phy_write(phydev, ACX00_PAGE8_AUTO_CAL_CONTROL_REG,
++				  ACX00_PAGE8_AUTO_CAL_LOW_VALUE);
++		if (ret)
++			goto out_restore_page;
++	}
++	ret = __phy_write(phydev, ACX00_PAGE8_AFE_CONTROL_REG,
++			  ACX00_PAGE8_AFE_CONTROL_VALUE);
++
++out_restore_page:
++	ret = phy_restore_page(phydev, oldpage, ret);
++	if (ret)
++		return ret;
++
++	/* Restore the standard EEE policy retained by phylib across resets. */
++	ret = genphy_c45_an_config_eee_aneg(phydev);
++	if (ret <= 0)
++		return ret;
++
++	return genphy_restart_aneg(phydev);
++}
++
++static int acx00_ephy_config_init(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++	int ret;
++
++	mutex_lock(&priv->state_lock);
++	ret = __acx00_ephy_config_init(phydev);
++	if (ret)
++		acx00_ephy_control_power_off_warn(priv);
++	mutex_unlock(&priv->state_lock);
++
++	return ret;
++}
++
++static int __acx00_ephy_power_on_and_resume(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++	int ret;
++
++	lockdep_assert_held(&phydev->lock);
++	lockdep_assert_held(&priv->state_lock);
++
++	ret = acx00_ephy_set_interface(phydev);
++	if (ret)
++		goto out_power_off;
++
++	ret = acx00_ephy_control_power_on(priv);
++	if (ret)
++		goto out_power_off;
++
++	ret = genphy_resume(phydev);
++	if (ret)
++		goto out_power_off;
++
++	/* Powering off the control block loses the vendor-page state. */
++	ret = __acx00_ephy_config_init(phydev);
++	if (ret)
++		goto out_power_off;
++
++	return 0;
++
++out_power_off:
++	acx00_ephy_control_power_off_warn(priv);
++
++	return ret;
++}
++
++static int acx00_ephy_resume(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++	int ret;
++
++	mutex_lock(&priv->state_lock);
++	ret = __acx00_ephy_power_on_and_resume(phydev);
++	mutex_unlock(&priv->state_lock);
++
++	return ret;
++}
++
++static int acx00_ephy_suspend(struct phy_device *phydev)
++{
++	struct acx00_ephy_priv *priv = phydev->priv;
++	int resume_ret;
++	int ret;
++
++	/* The suspend callback is invoked without the phylib lock held. */
++	mutex_lock(&phydev->lock);
++	mutex_lock(&priv->state_lock);
++
++	ret = genphy_suspend(phydev);
++	if (ret)
++		goto out_unlock;
++
++	ret = acx00_ephy_control_power_off(priv);
++	if (ret) {
++		resume_ret = __acx00_ephy_power_on_and_resume(phydev);
++		if (!resume_ret) {
++			/*
++			 * The package reset also loses the standard link settings.
++			 * A failed suspend is not followed by resume, so restore
++			 * advertisement or forced speed/duplex before returning.
++			 */
++			resume_ret = genphy_config_aneg(phydev);
++			if (resume_ret)
++				acx00_ephy_control_power_off_warn(priv);
++		}
++		if (resume_ret)
++			phydev_warn(phydev,
++				    "failed to recover from suspend error: %pe\n",
++				    ERR_PTR(resume_ret));
++	}
++
++out_unlock:
++	mutex_unlock(&priv->state_lock);
++	mutex_unlock(&phydev->lock);
++
++	return ret;
++}
++
++static int acx00_ephy_match_phy_device(struct phy_device *phydev)
++{
++	struct device_node *node = phydev->mdio.dev.of_node;
++	struct device_node *package_node;
++	bool match;
++
++	if (!phy_id_compare(phydev->phy_id, ACX00_EPHY_ID, GENMASK(31, 4)) ||
++	    !node)
++		return 0;
++
++	/* RK630 reports the same PHY ID, so also match the package identity. */
++	package_node = of_get_parent(node);
++	if (!package_node)
++		return 0;
++	match = of_device_is_compatible(package_node,
++					"x-powers,ac200-ephy-package") ||
++		of_device_is_compatible(package_node,
++					"x-powers,ac300-ephy-package") ||
++		of_device_is_compatible(package_node,
++					"x-powers,acx00-ephy-package");
++	of_node_put(package_node);
++
++	return match;
++}
++
++static struct phy_driver acx00_ephy_driver[] = {
++	{
++		PHY_ID_MATCH_MODEL(ACX00_EPHY_ID),
++		.name = "X-Powers AC200/AC300 EPHY",
++		.match_phy_device = acx00_ephy_match_phy_device,
++		.probe = acx00_ephy_probe,
++		.read_page = acx00_ephy_read_page,
++		.write_page = acx00_ephy_write_page,
++		.soft_reset = acx00_ephy_soft_reset,
++		.config_init = acx00_ephy_config_init,
++		.suspend = acx00_ephy_suspend,
++		.resume = acx00_ephy_resume,
++	},
++};
++module_phy_driver(acx00_ephy_driver);
++
++static const struct mdio_device_id __maybe_unused acx00_ephy_tbl[] = {
++	{ PHY_ID_MATCH_MODEL(ACX00_EPHY_ID) },
++	{ }
++};
++MODULE_DEVICE_TABLE(mdio, acx00_ephy_tbl);
++
++MODULE_AUTHOR("James Hilliard <james.hilliard1@gmail.com>");
++MODULE_DESCRIPTION("X-Powers AC200/AC300 Ethernet PHY driver");
++MODULE_LICENSE("GPL");
+diff --git a/drivers/net/phy/xpowers/acx00.h b/drivers/net/phy/xpowers/acx00.h
+new file mode 100644
+index 0000000..6a2fed4
+--- /dev/null
++++ b/drivers/net/phy/xpowers/acx00.h
+@@ -0,0 +1,33 @@
++/* SPDX-License-Identifier: GPL-2.0-only */
++#ifndef __DRIVERS_NET_PHY_XPOWERS_ACX00_H
++#define __DRIVERS_NET_PHY_XPOWERS_ACX00_H
++
++#include <linux/err.h>
++#include <linux/phy.h>
++
++#define AC300_EPHY_CONTROL_ADDR_OFFSET	16
++
++struct device_node;
++struct regulator;
++
++struct regulator *acx00_regulator_get(struct device *dev,
++				     struct device_node *node,
++				     const char *id);
++
++struct acx00_ephy_control {
++	int (*power_on)(struct acx00_ephy_control *control,
++			unsigned int phy_addr);
++	int (*power_off)(struct acx00_ephy_control *control);
++	int (*set_interface)(struct acx00_ephy_control *control,
++			     phy_interface_t interface);
++};
++
++struct acx00_ephy_control *
++ac200_ephy_ctl_create(struct phy_device *phydev,
++		      struct device_node *package_node,
++		      bool has_calibration, u8 calibration);
++struct acx00_ephy_control *
++ac300_ephy_ctl_create(struct phy_device *phydev,
++		      struct device_node *package_node, u8 calibration);
++
++#endif
+-- 
+2.53.0
+
diff --git a/board/orangepi/orangepi-zero2w/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC1.patch b/board/orangepi/orangepi-zero2w/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC1.patch
new file mode 100644
index 0000000000..74be490134
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC1.patch
@@ -0,0 +1,208 @@
+From 1ac2f8e784761870f98cc5f02d405ddb3966a591 Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sat, 19 Dec 2026 22:22:03 +0500
+Subject: [PATCH] net: stmmac: sun8i: add support for Allwinner H616 EMAC1
+
+Backport of the two upstream commits merged for Linux v7.4 to Linux
+6.12: reset the MAC after PHY initialization and add the H616 EMAC1
+variant (with its syscon clock register and internal RMII PHY wiring).
+
+The EMAC1 reset timeout is raised to 1 s so that the co-packaged
+AC200/AC300 PHY has time to start its RMII receive clock after reset.
+
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
+Upstream: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=61240e48a67de166ddf29a93e0bdf603be04e0c8
+---
+ .../net/allwinner,sun8i-a83t-emac.yaml        | 12 ++++
+ .../devicetree/bindings/net/snps,dwmac.yaml   |  2 +
+ .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 69 ++++++++++++-------
+ 3 files changed, 57 insertions(+), 26 deletions(-)
+
+diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
+index 7fe0352..bbfe63e 100644
+--- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
++++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
+@@ -18,6 +18,7 @@ properties:
+       - const: allwinner,sun8i-r40-gmac
+       - const: allwinner,sun8i-v3s-emac
+       - const: allwinner,sun50i-a64-emac
++      - const: allwinner,sun50i-h616-emac1
+       - items:
+           - enum:
+               - allwinner,sun20i-d1-emac
+@@ -64,6 +65,17 @@ required:
+ 
+ allOf:
+   - $ref: snps,dwmac.yaml#
++  - if:
++      properties:
++        compatible:
++          contains:
++            const: allwinner,sun50i-h616-emac1
++
++    then:
++      properties:
++        phy-mode:
++          const: rmii
++
+   - if:
+       properties:
+         compatible:
+diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+index 4e2ba1b..1df0bf4 100644
+--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
++++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+@@ -54,6 +54,7 @@ properties:
+         - allwinner,sun8i-r40-gmac
+         - allwinner,sun8i-v3s-emac
+         - allwinner,sun50i-a64-emac
++        - allwinner,sun50i-h616-emac1
+         - amlogic,meson6-dwmac
+         - amlogic,meson8b-dwmac
+         - amlogic,meson8m2-dwmac
+@@ -611,6 +612,7 @@ allOf:
+                 - allwinner,sun8i-r40-gmac
+                 - allwinner,sun8i-v3s-emac
+                 - allwinner,sun50i-a64-emac
++                - allwinner,sun50i-h616-emac1
+                 - loongson,ls2k-dwmac
+                 - loongson,ls7a-dwmac
+                 - ingenic,jz4775-mac
+diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+index 4a0ae92..18c5a66 100644
+--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
++++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+@@ -86,6 +86,13 @@ static const struct reg_field sun8i_syscon_reg_field = {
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
+@@ -154,6 +161,13 @@ static const struct emac_variant emac_variant_h6 = {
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
+@@ -280,11 +294,34 @@ static const struct emac_variant emac_variant_h6 = {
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
++	 * need more if no cable plugged. 1s gives the co-packaged AC200/AC300
++	 * PHY time to start its RMII receive clock after reset.
++	 */
++	return readl_poll_timeout(ioaddr + EMAC_BASIC_CTL1, v,
++				  !(v & 0x01), 100, 1000000);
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
+@@ -292,7 +329,7 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
+ 	writel(0, ioaddr + EMAC_TX_DESC_LIST);
+ 	writel(0, ioaddr + EMAC_INT_EN);
+ 	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
+-	return 0;
++	return ret;
+ }
+ 
+ /* sun8i_dwmac_dma_init() - initialize the EMAC
+@@ -749,26 +786,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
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
+-	/* The timeout was previoulsy set to 10ms, but some board (OrangePI0)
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
+ 
+ /* Search in mdio-mux node for internal PHY node and get its clk/reset */
+ static int get_ephy_nodes(struct stmmac_priv *priv)
+@@ -906,7 +923,9 @@ static int mdio_mux_syscon_switch_fn(int current_child, int desired_child,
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
+@@ -1274,10 +1293,6 @@ static int sun8i_dwmac_probe(struct platform_device *pdev)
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
+@@ -1337,6 +1352,8 @@ static const struct of_device_id sun8i_dwmac_match[] = {
+ 		.data = &emac_variant_a64 },
+ 	{ .compatible = "allwinner,sun50i-h6-emac",
+ 		.data = &emac_variant_h6 },
++	{ .compatible = "allwinner,sun50i-h616-emac1",
++		.data = &emac_variant_h616_emac1 },
+ 	{ }
+ };
+ MODULE_DEVICE_TABLE(of, sun8i_dwmac_match);
+-- 
+2.53.0
+
diff --git a/board/orangepi/orangepi-zero2w/patches/linux/0004-pwm-sun8i-add-Allwinner-H616-PWM-controller-support.patch b/board/orangepi/orangepi-zero2w/patches/linux/0004-pwm-sun8i-add-Allwinner-H616-PWM-controller-support.patch
new file mode 100644
index 0000000000..ae18f72c3f
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/patches/linux/0004-pwm-sun8i-add-Allwinner-H616-PWM-controller-support.patch
@@ -0,0 +1,1430 @@
+From 8238ca53d87834823ca08b669b8bb304f8b25a27 Mon Sep 17 00:00:00 2001
+From: Richard Genoud <richard.genoud@bootlin.com>
+Date: Sat, 19 Dec 2026 22:22:03 +0500
+Subject: [PATCH] pwm: sun8i: add Allwinner H616 PWM controller support
+
+Backport of the v10 series "pwm: Introduce Allwinner H616 PWM
+controller" to Linux 6.12. The AC200/AC300 EPHY needs the 24 MHz bypass
+output of PWM channel 5 as its reference clock.
+
+Changes needed for 6.12:
+- the waveform API and its pwm_ops hooks do not exist in 6.12; stub
+  apply()/get_state() and hide the waveform code behind #if 0;
+- use reset_control_deassert() instead of
+  devm_reset_control_get_shared_deasserted();
+- cast away const in sun8i_pwm_from_chip() as pwmchip_get_drvdata()
+  takes a non-const argument in 6.12.
+
+Signed-off-by: Richard Genoud <richard.genoud@bootlin.com>
+Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
+Upstream: https://lore.kernel.org/all/20260922-h616-pwm-v8-v10-2-dccebbe1aabf@gmail.com/
+---
+ .../bindings/pwm/allwinner,sun4i-a10-pwm.yaml |   33 +-
+ MAINTAINERS                                   |    5 +
+ drivers/pwm/Kconfig                           |   12 +
+ drivers/pwm/Makefile                          |    1 +
+ drivers/pwm/pwm-sun8i.c                       | 1276 +++++++++++++++++
+ 5 files changed, 1326 insertions(+), 1 deletion(-)
+ create mode 100644 drivers/pwm/pwm-sun8i.c
+
+diff --git a/Documentation/devicetree/bindings/pwm/allwinner,sun4i-a10-pwm.yaml b/Documentation/devicetree/bindings/pwm/allwinner,sun4i-a10-pwm.yaml
+index 1b192e1..d01dbd9 100644
+--- a/Documentation/devicetree/bindings/pwm/allwinner,sun4i-a10-pwm.yaml
++++ b/Documentation/devicetree/bindings/pwm/allwinner,sun4i-a10-pwm.yaml
+@@ -14,6 +14,13 @@ properties:
+   "#pwm-cells":
+     const: 3
+ 
++  "#clock-cells":
++    const: 1
++    description:
++      The cell selects the PWM channel whose hardware bypass path is exported
++      as a clock. Its rate follows the selected shared pair source and divider;
++      the PWM period, duty-cycle and polarity logic is bypassed.
++
+   compatible:
+     oneOf:
+       - const: allwinner,sun4i-a10-pwm
+@@ -36,6 +43,7 @@ properties:
+           - const: allwinner,sun50i-h5-pwm
+           - const: allwinner,sun5i-a13-pwm
+       - const: allwinner,sun50i-h6-pwm
++      - const: allwinner,sun50i-h616-pwm
+ 
+   reg:
+     maxItems: 1
+@@ -63,7 +71,9 @@ allOf:
+       properties:
+         compatible:
+           contains:
+-            const: allwinner,sun50i-h6-pwm
++            enum:
++              - allwinner,sun50i-h6-pwm
++              - allwinner,sun50i-h616-pwm
+ 
+     then:
+       properties:
+@@ -84,6 +94,27 @@ allOf:
+         clocks:
+           maxItems: 1
+ 
++  - if:
++      properties:
++        compatible:
++          contains:
++            const: allwinner,sun50i-h616-pwm
++
++    then:
++      properties:
++        clocks:
++          minItems: 2
++
++        clock-names:
++          minItems: 2
++
++      required:
++        - "#clock-cells"
++
++    else:
++      properties:
++        "#clock-cells": false
++
+ required:
+   - compatible
+   - reg
+diff --git a/MAINTAINERS b/MAINTAINERS
+index 6bb4ec0..7f3d86f 100644
+--- a/MAINTAINERS
++++ b/MAINTAINERS
+@@ -865,6 +865,11 @@ S:	Maintained
+ F:	Documentation/devicetree/bindings/hwlock/allwinner,sun6i-a31-hwspinlock.yaml
+ F:	drivers/hwspinlock/sun6i_hwspinlock.c
+ 
++ALLWINNER SUN8I PWM DRIVER
++M:	Richard Genoud <richard.genoud@bootlin.com>
++S:	Maintained
++F:	drivers/pwm/pwm-sun8i.c
++
+ ALLWINNER THERMAL DRIVER
+ M:	Vasily Khoruzhick <anarsoul@gmail.com>
+ M:	Yangtao Li <tiny.windzz@gmail.com>
+diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
+index 0915c1e..4764444 100644
+--- a/drivers/pwm/Kconfig
++++ b/drivers/pwm/Kconfig
+@@ -652,6 +652,18 @@ config PWM_SUN4I
+ 	  To compile this driver as a module, choose M here: the module
+ 	  will be called pwm-sun4i.
+ 
++config PWM_SUN8I
++	tristate "Allwinner sun8i/sun50i PWM support"
++	depends on ARCH_SUNXI || COMPILE_TEST
++	depends on HAS_IOMEM && COMMON_CLK
++	help
++	  PWM framework driver for Allwinner controllers whose channels share
++	  paired source clocks. In addition to PWM operation, each channel's
++	  hardware bypass path can be exported as a clock output.
++
++	  To compile this driver as a module, choose M here: the module
++	  will be called pwm-sun8i.
++
+ config PWM_SUNPLUS
+ 	tristate "Sunplus PWM support"
+ 	depends on ARCH_SUNPLUS || COMPILE_TEST
+diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
+index 9081e0c..0ca1730 100644
+--- a/drivers/pwm/Makefile
++++ b/drivers/pwm/Makefile
+@@ -60,6 +60,7 @@ obj-$(CONFIG_PWM_STM32)		+= pwm-stm32.o
+ obj-$(CONFIG_PWM_STM32_LP)	+= pwm-stm32-lp.o
+ obj-$(CONFIG_PWM_STMPE)		+= pwm-stmpe.o
+ obj-$(CONFIG_PWM_SUN4I)		+= pwm-sun4i.o
++obj-$(CONFIG_PWM_SUN8I)		+= pwm-sun8i.o
+ obj-$(CONFIG_PWM_SUNPLUS)	+= pwm-sunplus.o
+ obj-$(CONFIG_PWM_TEGRA)		+= pwm-tegra.o
+ obj-$(CONFIG_PWM_TIECAP)	+= pwm-tiecap.o
+diff --git a/drivers/pwm/pwm-sun8i.c b/drivers/pwm/pwm-sun8i.c
+new file mode 100644
+index 0000000..1b64f38
+--- /dev/null
++++ b/drivers/pwm/pwm-sun8i.c
+@@ -0,0 +1,1276 @@
++// SPDX-License-Identifier: GPL-2.0-only
++/*
++ * Driver for Allwinner sun8i Pulse Width Modulation Controller
++ *
++ * (C) Copyright 2025 Richard Genoud, Bootlin <richard.genoud@bootlin.com>
++ * (C) Copyright 2026 James Hilliard <james.hilliard1@gmail.com>
++ *
++ * Based on drivers/pwm/pwm-sun4i.c with Copyright:
++ *
++ * Copyright (C) 2014 Alexandre Belloni <alexandre.belloni@bootlin.com>
++ *
++ * Channels are paired (0/1, 2/3, 4/5). Each pair shares a clock source and
++ * first prescaler (div_m), while each channel has its own second prescaler
++ * (div_k) and bypass path.
++ *
++ */
++
++#include <linux/bitfield.h>
++#include <linux/bits.h>
++#include <linux/cleanup.h>
++#include <linux/clk.h>
++#include <linux/clk-provider.h>
++#include <linux/device.h>
++#include <linux/err.h>
++#include <linux/io.h>
++#include <linux/iopoll.h>
++#include <linux/limits.h>
++#include <linux/math64.h>
++#include <linux/module.h>
++#include <linux/notifier.h>
++#include <linux/of.h>
++#include <linux/platform_device.h>
++#include <linux/pwm.h>
++#include <linux/reset.h>
++#include <linux/slab.h>
++#include <linux/spinlock.h>
++#include <linux/time.h>
++
++#define SUN8I_PWM_NPWM			6
++#define SUN8I_PWM_NPAIRS			(SUN8I_PWM_NPWM / 2)
++
++/* PWMCC Pairs Clock Configuration Registers */
++#define SUN8I_PWM_PCCR(pair)		(0x20 + ((pair) * 0x4))
++#define SUN8I_PWM_PCCR_SRC_SHIFT	7
++#define SUN8I_PWM_PCCR_SRC_MASK		GENMASK(1, 0)
++#define SUN8I_PWM_PCCR_GATE_BIT		4
++#define SUN8I_PWM_PCCR_GATE		BIT(SUN8I_PWM_PCCR_GATE_BIT)
++#define SUN8I_PWM_PCCR_BYPASS_BIT(chan)	((chan) % 2 + 5)
++#define SUN8I_PWM_PCCR_DIV_M_SHIFT	0
++#define SUN8I_PWM_PCCR_DIV_M_WIDTH	4
++
++/* PWM Enable Register */
++#define SUN8I_PWM_PER			0x40
++#define SUN8I_PWM_ENABLE(chan)		BIT(chan)
++
++/* PWM Control Register */
++#define SUN8I_PWM_PCR(chan)		(0x60 + (chan) * 0x20)
++#define SUN8I_PWM_PCR_PRESCAL_K_MASK	GENMASK(7, 0)
++#define SUN8I_PWM_PCR_ACTIVE_STATE	BIT(8)
++#define SUN8I_PWM_PCR_MODE		BIT(9)
++#define SUN8I_PWM_PCR_PULSE_START	BIT(10)
++#define SUN8I_PWM_PCR_PERIOD_READY	BIT(11) /* 0: ready, 1: busy */
++#define SUN8I_PWM_PCR_WAVEFORM_MASK	(SUN8I_PWM_PCR_PRESCAL_K_MASK | \
++					 SUN8I_PWM_PCR_ACTIVE_STATE)
++
++/* PWM Period Register */
++#define SUN8I_PWM_PPR(chan)		(0x64 + (chan) * 0x20)
++#define SUN8I_PWM_PPR_PERIOD_MASK	GENMASK(31, 16)
++#define SUN8I_PWM_PPR_DUTY_MASK		GENMASK(15, 0)
++#define SUN8I_PWM_PPR_PERIOD_VALUE(reg)	(FIELD_GET(SUN8I_PWM_PPR_PERIOD_MASK, reg) + 1)
++#define SUN8I_PWM_PPR_DUTY_VALUE(reg)	FIELD_GET(SUN8I_PWM_PPR_DUTY_MASK, reg)
++#define SUN8I_PWM_PPR_PERIOD(prd)	FIELD_PREP(SUN8I_PWM_PPR_PERIOD_MASK, (prd) - 1)
++#define SUN8I_PWM_PPR_DUTY(dty)		FIELD_PREP(SUN8I_PWM_PPR_DUTY_MASK, dty)
++#define SUN8I_PWM_PPR_PERIOD_MAX	(FIELD_MAX(SUN8I_PWM_PPR_PERIOD_MASK) + 1)
++
++/* PWM pair dead-zone control registers. */
++#define SUN8I_PWM_PDZCR(pair)		(0x30 + ((pair) * 0x4))
++#define SUN8I_PWM_PDZCR_ENABLE		BIT(0)
++
++#define SUN8I_PWM_PERIOD_READY_MARGIN_US	50
++#define SUN8I_PWM_PERIOD_READY_MIN_POLL_US	10
++#define SUN8I_PWM_PERIOD_READY_MAX_POLL_US	10000
++#define SUN8I_PWM_PERIOD_READY_POLL_COUNT	1024
++
++#define SUN8I_PWM_PAIR_IDX(chan)	((chan) >> 1)
++
++/*
++ * Block diagram of the PWM clock controller:
++ *
++ *             _____      ______      ________
++ * OSC24M --->|     |    |      |    |        |
++ * APB1 ----->| Mux |--->| Gate |--->| /div_m |-----> SUN8I_PWM_clock_src_xy
++ *            |_____|    |______|    |________|
++ *                               ________
++ *                              |        |
++ *                           +->| /div_k |---> SUN8I_PWM_clock_x
++ *                           |  |________|
++ *                           |    ______
++ *                           |   |      |
++ *                           +-->| Gate |----> SUN8I_PWM_bypass_clock_x
++ *                           |   |______|
++ * SUN8I_PWM_clock_src_xy ---+   ________
++ *                           |  |        |
++ *                           +->| /div_k |---> SUN8I_PWM_clock_y
++ *                           |  |________|
++ *                           |    ______
++ *                           |   |      |
++ *                           +-->| Gate |----> SUN8I_PWM_bypass_clock_y
++ *                               |______|
++ *
++ * NB: when the bypass is set, all the PWM logic is bypassed.
++ * So, the duty cycle and polarity can't be modified (we just have a clock).
++ * The bypass in PWM mode is used to achieve a 1/2 relative duty cycle with the
++ * fastest clock.
++ *
++ * SUN8I_PWM_clock_x/y serve for the PWM purpose.
++ * SUN8I_PWM_bypass_clock_x/y serve for the clock-provider purpose.
++ *
++ */
++
++/* /div_m is a power-of-two divider limited to /256. */
++static const struct clk_div_table sun8i_pwm_div_m_table[] = {
++	{ .val = 0, .div = 1 },
++	{ .val = 1, .div = 2 },
++	{ .val = 2, .div = 4 },
++	{ .val = 3, .div = 8 },
++	{ .val = 4, .div = 16 },
++	{ .val = 5, .div = 32 },
++	{ .val = 6, .div = 64 },
++	{ .val = 7, .div = 128 },
++	{ .val = 8, .div = 256 },
++	{ /* sentinel */ }
++};
++
++enum sun8i_pwm_mode {
++	SUN8I_PWM_MODE_NONE,
++	SUN8I_PWM_MODE_PWM,
++	SUN8I_PWM_MODE_CLK,
++};
++
++struct sun8i_pwm_chip;
++
++struct sun8i_pwm_pair {
++	struct clk_mux mux;
++	struct clk_hw gate_hw;
++	struct clk_divider divider;
++	struct clk_hw *hw;
++	struct notifier_block rate_nb;
++	struct sun8i_pwm_chip *chip;
++	unsigned int index;
++};
++
++struct sun8i_pwm_channel {
++	struct clk_hw bypass_hw;
++	struct sun8i_pwm_chip *chip;
++	unsigned int index;
++	/* Separate CCF consumer, held only from PWM request to free. */
++	struct clk *pair_clk;
++	enum sun8i_pwm_mode mode;
++	u64 pending_period_ns;
++	bool rate_exclusive;
++};
++
++struct sun8i_pwm_chip {
++	struct sun8i_pwm_pair pairs[SUN8I_PWM_NPAIRS];
++	struct sun8i_pwm_channel channels[SUN8I_PWM_NPWM];
++	struct clk *bus_clk;
++	void __iomem *base;
++	/* Protects shared registers, channel ownership and rate_exclusive. */
++	spinlock_t lock;
++};
++
++struct sun8i_pwm_waveform {
++	u32 pcr;
++	u32 ppr;
++	u32 pair_rate;
++	bool enabled;
++	bool bypass_en;
++};
++
++static inline struct sun8i_pwm_chip *sun8i_pwm_from_chip(const struct pwm_chip *chip)
++{
++	return pwmchip_get_drvdata((struct pwm_chip *)chip);
++}
++
++static __maybe_unused unsigned long sun8i_pwm_get_pair_rate(struct sun8i_pwm_chip *sun8i_chip,
++					     unsigned int idx)
++{
++	struct sun8i_pwm_pair *pair = &sun8i_chip->pairs[SUN8I_PWM_PAIR_IDX(idx)];
++
++	/* Readback also runs on channels without a PWM request. */
++	return clk_get_rate(pair->hw->clk);
++}
++
++static inline u32 sun8i_pwm_readl(struct sun8i_pwm_chip *sun8i_chip,
++				  unsigned long offset)
++{
++	return readl(sun8i_chip->base + offset);
++}
++
++static inline void sun8i_pwm_writel(struct sun8i_pwm_chip *sun8i_chip,
++				    u32 val, unsigned long offset)
++{
++	writel(val, sun8i_chip->base + offset);
++}
++
++static void sun8i_pwm_set_bypass_locked(struct sun8i_pwm_chip *sun8i_chip,
++					unsigned int idx, bool enable)
++{
++	unsigned long reg_offset;
++	u32 val;
++
++	lockdep_assert_held(&sun8i_chip->lock);
++
++	reg_offset = SUN8I_PWM_PCCR(SUN8I_PWM_PAIR_IDX(idx));
++	val = sun8i_pwm_readl(sun8i_chip, reg_offset);
++	if (enable)
++		val |= BIT(SUN8I_PWM_PCCR_BYPASS_BIT(idx));
++	else
++		val &= ~BIT(SUN8I_PWM_PCCR_BYPASS_BIT(idx));
++
++	sun8i_pwm_writel(sun8i_chip, val, reg_offset);
++}
++
++static void sun8i_pwm_set_enabled_locked(struct sun8i_pwm_chip *sun8i_chip,
++					 unsigned int idx, bool enable)
++{
++	u32 val;
++
++	lockdep_assert_held(&sun8i_chip->lock);
++
++	val = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++	if (enable)
++		val |= SUN8I_PWM_ENABLE(idx);
++	else
++		val &= ~SUN8I_PWM_ENABLE(idx);
++	sun8i_pwm_writel(sun8i_chip, val, SUN8I_PWM_PER);
++}
++
++static bool
++sun8i_pwm_channel_is_enabled_locked(struct sun8i_pwm_chip *sun8i_chip,
++				    unsigned int idx)
++{
++	unsigned int pair = SUN8I_PWM_PAIR_IDX(idx);
++	u32 pccr, per;
++
++	lockdep_assert_held(&sun8i_chip->lock);
++
++	pccr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCCR(pair));
++	per = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++
++	return (pccr & SUN8I_PWM_PCCR_GATE) &&
++	       (per & SUN8I_PWM_ENABLE(idx));
++}
++
++static u32 sun8i_pwm_pair_enable_mask(unsigned int pair)
++{
++	return GENMASK(pair * 2 + 1, pair * 2);
++}
++
++static inline struct sun8i_pwm_pair *
++sun8i_pwm_pair_from_gate_hw(struct clk_hw *hw)
++{
++	return container_of(hw, struct sun8i_pwm_pair, gate_hw);
++}
++
++static int sun8i_pwm_pair_gate_enable(struct clk_hw *hw)
++{
++	struct sun8i_pwm_pair *pair = sun8i_pwm_pair_from_gate_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = pair->chip;
++	u32 pccr;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	pccr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCCR(pair->index));
++	pccr |= SUN8I_PWM_PCCR_GATE;
++	sun8i_pwm_writel(sun8i_chip, pccr, SUN8I_PWM_PCCR(pair->index));
++
++	return 0;
++}
++
++static void sun8i_pwm_pair_gate_disable(struct clk_hw *hw)
++{
++	struct sun8i_pwm_pair *pair = sun8i_pwm_pair_from_gate_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = pair->chip;
++	unsigned long reg = SUN8I_PWM_PCCR(pair->index);
++	u32 pccr, per;
++
++	/* CCF counts do not include outputs awaiting firmware-state handoff. */
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	per = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++	if (!(per & sun8i_pwm_pair_enable_mask(pair->index))) {
++		pccr = sun8i_pwm_readl(sun8i_chip, reg);
++		pccr &= ~SUN8I_PWM_PCCR_GATE;
++		sun8i_pwm_writel(sun8i_chip, pccr, reg);
++	}
++}
++
++static int sun8i_pwm_pair_gate_is_enabled(struct clk_hw *hw)
++{
++	struct sun8i_pwm_pair *pair = sun8i_pwm_pair_from_gate_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = pair->chip;
++	unsigned long reg = SUN8I_PWM_PCCR(pair->index);
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++
++	return !!(sun8i_pwm_readl(sun8i_chip, reg) & SUN8I_PWM_PCCR_GATE);
++}
++
++static const struct clk_ops sun8i_pwm_pair_gate_ops = {
++	.enable = sun8i_pwm_pair_gate_enable,
++	.disable = sun8i_pwm_pair_gate_disable,
++	.is_enabled = sun8i_pwm_pair_gate_is_enabled,
++};
++
++static int sun8i_pwm_pair_rate_notifier(struct notifier_block *nb,
++					unsigned long event, void *data)
++{
++	struct sun8i_pwm_pair *pair =
++		container_of(nb, struct sun8i_pwm_pair, rate_nb);
++	struct sun8i_pwm_chip *sun8i_chip = pair->chip;
++	bool active;
++
++	if (event != PRE_RATE_CHANGE)
++		return NOTIFY_DONE;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	active = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER) &
++		 sun8i_pwm_pair_enable_mask(pair->index);
++
++	return active ? NOTIFY_BAD : NOTIFY_OK;
++}
++
++static inline struct sun8i_pwm_channel *
++sun8i_pwm_channel_from_hw(struct clk_hw *hw)
++{
++	return container_of(hw, struct sun8i_pwm_channel, bypass_hw);
++}
++
++static int sun8i_pwm_bypass_prepare(struct clk_hw *hw)
++{
++	struct sun8i_pwm_channel *chan = sun8i_pwm_channel_from_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = chan->chip;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	if (chan->mode != SUN8I_PWM_MODE_NONE)
++		return -EBUSY;
++
++	chan->mode = SUN8I_PWM_MODE_CLK;
++	return 0;
++}
++
++static void sun8i_pwm_bypass_unprepare(struct clk_hw *hw)
++{
++	struct sun8i_pwm_channel *chan = sun8i_pwm_channel_from_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = chan->chip;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	if (chan->mode != SUN8I_PWM_MODE_CLK)
++		return;
++
++	chan->mode = SUN8I_PWM_MODE_NONE;
++}
++
++static int sun8i_pwm_bypass_enable(struct clk_hw *hw)
++{
++	struct sun8i_pwm_channel *chan = sun8i_pwm_channel_from_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = chan->chip;
++	unsigned int pair = SUN8I_PWM_PAIR_IDX(chan->index);
++	u32 pccr, per;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	if (chan->mode != SUN8I_PWM_MODE_CLK)
++		return -EBUSY;
++
++	pccr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCCR(pair));
++	per = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++	if (!(pccr & BIT(SUN8I_PWM_PCCR_BYPASS_BIT(chan->index))) ||
++	    !(per & SUN8I_PWM_ENABLE(chan->index))) {
++		sun8i_pwm_set_enabled_locked(sun8i_chip, chan->index, false);
++		sun8i_pwm_set_bypass_locked(sun8i_chip, chan->index, true);
++		sun8i_pwm_set_enabled_locked(sun8i_chip, chan->index, true);
++	}
++
++	return 0;
++}
++
++static void sun8i_pwm_bypass_disable(struct clk_hw *hw)
++{
++	struct sun8i_pwm_channel *chan = sun8i_pwm_channel_from_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = chan->chip;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	if (chan->mode != SUN8I_PWM_MODE_CLK)
++		return;
++
++	sun8i_pwm_set_enabled_locked(sun8i_chip, chan->index, false);
++	sun8i_pwm_set_bypass_locked(sun8i_chip, chan->index, false);
++}
++
++static int sun8i_pwm_bypass_is_enabled(struct clk_hw *hw)
++{
++	struct sun8i_pwm_channel *chan = sun8i_pwm_channel_from_hw(hw);
++	struct sun8i_pwm_chip *sun8i_chip = chan->chip;
++	unsigned int pair = SUN8I_PWM_PAIR_IDX(chan->index);
++	bool enabled;
++	u32 val;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++
++	val = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCCR(pair));
++	enabled = (val & SUN8I_PWM_PCCR_GATE) &&
++		  (val & BIT(SUN8I_PWM_PCCR_BYPASS_BIT(chan->index)));
++
++	val = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++	enabled = enabled && (val & SUN8I_PWM_ENABLE(chan->index));
++
++	return enabled;
++}
++
++static const struct clk_ops sun8i_pwm_bypass_ops = {
++	.prepare = sun8i_pwm_bypass_prepare,
++	.unprepare = sun8i_pwm_bypass_unprepare,
++	.enable = sun8i_pwm_bypass_enable,
++	.disable = sun8i_pwm_bypass_disable,
++	.is_enabled = sun8i_pwm_bypass_is_enabled,
++};
++
++static void sun8i_pwm_put_rate(struct sun8i_pwm_chip *sun8i_chip,
++			       unsigned int idx)
++{
++	struct sun8i_pwm_channel *chan = &sun8i_chip->channels[idx];
++	bool exclusive;
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		exclusive = chan->rate_exclusive;
++		chan->rate_exclusive = false;
++	}
++	/* CCF takes the prepare mutex and may call back into this driver. */
++	if (exclusive)
++		clk_rate_exclusive_put(chan->pair_clk);
++}
++
++static int sun8i_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
++{
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	struct sun8i_pwm_channel *chan = &sun8i_chip->channels[pwm->hwpwm];
++	unsigned int idx = pwm->hwpwm;
++	struct clk_hw *parent = sun8i_chip->pairs[SUN8I_PWM_PAIR_IDX(idx)].hw;
++	bool was_enabled;
++	int ret;
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		if (chan->mode != SUN8I_PWM_MODE_NONE)
++			return -EBUSY;
++
++		was_enabled =
++			sun8i_pwm_channel_is_enabled_locked(sun8i_chip, idx);
++		chan->mode = SUN8I_PWM_MODE_PWM;
++	}
++
++	chan->pair_clk = clk_hw_get_clk(parent, NULL);
++	if (IS_ERR(chan->pair_clk)) {
++		ret = PTR_ERR(chan->pair_clk);
++		goto err_clear_clock;
++	}
++
++	if (was_enabled) {
++		ret = clk_rate_exclusive_get(chan->pair_clk);
++		if (ret)
++			goto err_put_clock;
++		scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++			chan->rate_exclusive = true;
++	}
++
++	ret = clk_prepare_enable(chan->pair_clk);
++	if (ret) {
++		sun8i_pwm_put_rate(sun8i_chip, idx);
++		goto err_put_clock;
++	}
++
++	return 0;
++
++err_put_clock:
++	clk_put(chan->pair_clk);
++err_clear_clock:
++	chan->pair_clk = NULL;
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++		chan->mode = SUN8I_PWM_MODE_NONE;
++
++	return ret;
++}
++
++static void sun8i_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
++{
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	struct sun8i_pwm_channel *chan = &sun8i_chip->channels[pwm->hwpwm];
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		if (chan->mode != SUN8I_PWM_MODE_PWM)
++			return;
++
++		sun8i_pwm_set_enabled_locked(sun8i_chip, pwm->hwpwm, false);
++		sun8i_pwm_set_bypass_locked(sun8i_chip, pwm->hwpwm, false);
++	}
++
++	sun8i_pwm_put_rate(sun8i_chip, pwm->hwpwm);
++	clk_disable_unprepare(chan->pair_clk);
++	clk_put(chan->pair_clk);
++	chan->pair_clk = NULL;
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++		chan->mode = SUN8I_PWM_MODE_NONE;
++}
++
++#if 0 /* waveform API is newer than 6.12 */
++static int sun8i_pwm_read_waveform(struct pwm_chip *chip,
++				   struct pwm_device *pwm,
++				   void *_wfhw)
++{
++	struct sun8i_pwm_waveform *wfhw = _wfhw;
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	unsigned int pair = SUN8I_PWM_PAIR_IDX(pwm->hwpwm);
++	unsigned long pair_rate;
++	u32 pccr, pcr, pdzcr, per, ppr;
++
++	pair_rate = sun8i_pwm_get_pair_rate(sun8i_chip, pwm->hwpwm);
++	if (pair_rate > U32_MAX)
++		return -ERANGE;
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		pccr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCCR(pair));
++		per = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++		pcr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCR(pwm->hwpwm));
++		ppr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PPR(pwm->hwpwm));
++		pdzcr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PDZCR(pair));
++	}
++
++	*wfhw = (struct sun8i_pwm_waveform) {
++		.enabled = !!(pccr & SUN8I_PWM_PCCR_GATE) &&
++			   !!(per & SUN8I_PWM_ENABLE(pwm->hwpwm)),
++		.bypass_en = !!(pccr &
++				 BIT(SUN8I_PWM_PCCR_BYPASS_BIT(pwm->hwpwm))),
++		.pcr = pcr & SUN8I_PWM_PCR_WAVEFORM_MASK,
++		.ppr = ppr,
++		.pair_rate = pair_rate,
++	};
++
++	/* The waveform API cannot describe coupled dead-zone or pulse mode. */
++	if (wfhw->enabled && !wfhw->bypass_en &&
++	    ((pdzcr & SUN8I_PWM_PDZCR_ENABLE) || (pcr & SUN8I_PWM_PCR_MODE)))
++		return -EOPNOTSUPP;
++
++	return 0;
++}
++
++static u64 sun8i_pwm_ticks_to_ns(u32 ticks, u16 div_k, u32 pair_rate)
++{
++	return DIV_ROUND_UP_ULL(NSEC_PER_SEC * (u64)ticks * div_k,
++				pair_rate);
++}
++
++static u64 sun8i_pwm_period_ns(const struct sun8i_pwm_waveform *wfhw)
++{
++	if (wfhw->bypass_en)
++		return DIV_ROUND_UP_ULL(NSEC_PER_SEC, wfhw->pair_rate);
++
++	return sun8i_pwm_ticks_to_ns(SUN8I_PWM_PPR_PERIOD_VALUE(wfhw->ppr),
++		FIELD_GET(SUN8I_PWM_PCR_PRESCAL_K_MASK, wfhw->pcr) + 1,
++		wfhw->pair_rate);
++}
++
++static void
++__sun8i_pwm_round_waveform_fromhw(const struct sun8i_pwm_waveform *wfhw,
++				  struct pwm_waveform *wf)
++{
++	u32 pair_rate = wfhw->pair_rate;
++	u32 period_ticks = SUN8I_PWM_PPR_PERIOD_VALUE(wfhw->ppr);
++	u32 duty_ticks = SUN8I_PWM_PPR_DUTY_VALUE(wfhw->ppr);
++	u16 div_k = FIELD_GET(SUN8I_PWM_PCR_PRESCAL_K_MASK, wfhw->pcr) + 1;
++
++	wf->duty_offset_ns = 0;
++
++	if (!wfhw->enabled || !pair_rate) {
++		wf->period_length_ns = 0;
++		wf->duty_length_ns = 0;
++		return;
++	}
++
++	wf->period_length_ns = sun8i_pwm_period_ns(wfhw);
++	if (wfhw->bypass_en) {
++		wf->duty_length_ns =
++			DIV_ROUND_UP_ULL(NSEC_PER_SEC,
++					 2ULL * pair_rate);
++		return;
++	}
++
++	duty_ticks = min(duty_ticks, period_ticks);
++	if (!(wfhw->pcr & SUN8I_PWM_PCR_ACTIVE_STATE)) {
++		/* Constant outputs have no edge and therefore no offset. */
++		if (duty_ticks && duty_ticks < period_ticks)
++			wf->duty_offset_ns =
++				sun8i_pwm_ticks_to_ns(duty_ticks, div_k, pair_rate);
++		duty_ticks = period_ticks - duty_ticks;
++	}
++	wf->duty_length_ns = sun8i_pwm_ticks_to_ns(duty_ticks, div_k, pair_rate);
++}
++
++static int sun8i_pwm_round_waveform_fromhw(struct pwm_chip *chip,
++					   struct pwm_device *pwm,
++					   const void *_wfhw,
++					   struct pwm_waveform *wf)
++{
++	const struct sun8i_pwm_waveform *wfhw = _wfhw;
++
++	__sun8i_pwm_round_waveform_fromhw(wfhw, wf);
++
++	dev_dbg(pwmchip_parent(chip),
++		"pwm#%u: pair-rate=%u, pcr=%#x, ppr=%#x, bypass=%u -> %llu/%llu [+%llu]\n",
++		pwm->hwpwm, wfhw->pair_rate, wfhw->pcr, wfhw->ppr,
++		wfhw->bypass_en,
++		wf->duty_length_ns, wf->period_length_ns,
++		wf->duty_offset_ns);
++
++	return 0;
++}
++
++static bool
++sun8i_pwm_pair_rate_constrained(struct sun8i_pwm_chip *sun8i_chip,
++				unsigned int idx)
++{
++	unsigned int sibling = idx ^ 1;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	return sun8i_chip->channels[sibling].mode == SUN8I_PWM_MODE_CLK ||
++	       sun8i_chip->channels[sibling].rate_exclusive ||
++	       sun8i_pwm_channel_is_enabled_locked(sun8i_chip, sibling);
++}
++
++static int sun8i_pwm_clear_idle_deadzone(struct sun8i_pwm_chip *sun8i_chip,
++					 unsigned int idx)
++{
++	unsigned int pair = SUN8I_PWM_PAIR_IDX(idx);
++	u32 pdzcr, per;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	pdzcr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PDZCR(pair));
++	if (!(pdzcr & SUN8I_PWM_PDZCR_ENABLE))
++		return 0;
++
++	per = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++	if (per & sun8i_pwm_pair_enable_mask(pair))
++		return -EOPNOTSUPP;
++
++	pdzcr &= ~SUN8I_PWM_PDZCR_ENABLE;
++	sun8i_pwm_writel(sun8i_chip, pdzcr, SUN8I_PWM_PDZCR(pair));
++
++	return 0;
++}
++
++static u64 sun8i_pwm_max_period_ns(struct sun8i_pwm_chip *sun8i_chip,
++				   unsigned int idx)
++{
++	unsigned long pair_rate;
++	u32 pcr;
++	u16 div_k;
++
++	pair_rate = sun8i_pwm_get_pair_rate(sun8i_chip, idx);
++	if (!pair_rate || pair_rate > U32_MAX)
++		return 0;
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		pcr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCR(idx));
++	}
++	div_k = FIELD_GET(SUN8I_PWM_PCR_PRESCAL_K_MASK, pcr) + 1;
++
++	return sun8i_pwm_ticks_to_ns(SUN8I_PWM_PPR_PERIOD_MAX, div_k,
++				     pair_rate);
++}
++
++static int sun8i_pwm_wait_period_ready(struct pwm_chip *chip, unsigned int idx)
++{
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	struct sun8i_pwm_channel *chan = &sun8i_chip->channels[idx];
++	unsigned long poll_us;
++	u64 period_ns, timeout_us;
++	u32 val;
++	int ret;
++
++	/* PPR contains the pending value, not necessarily the active period. */
++	period_ns = chan->pending_period_ns;
++	if (!period_ns)
++		period_ns = sun8i_pwm_max_period_ns(sun8i_chip, idx);
++	timeout_us = DIV_ROUND_UP_ULL(period_ns, NSEC_PER_USEC) +
++		     SUN8I_PWM_PERIOD_READY_MARGIN_US;
++	poll_us = clamp_t(u64,
++			  DIV_ROUND_UP_ULL(timeout_us,
++					   SUN8I_PWM_PERIOD_READY_POLL_COUNT),
++			  SUN8I_PWM_PERIOD_READY_MIN_POLL_US,
++			  SUN8I_PWM_PERIOD_READY_MAX_POLL_US);
++
++	ret = readl_poll_timeout(sun8i_chip->base + SUN8I_PWM_PCR(idx), val,
++				 !(val & SUN8I_PWM_PCR_PERIOD_READY), poll_us,
++				 timeout_us);
++	if (!ret)
++		chan->pending_period_ns = 0;
++	else
++		dev_err_ratelimited(pwmchip_parent(chip),
++				    "pwm#%u: update timeout after %llu us\n",
++				    idx, timeout_us);
++
++	return ret;
++}
++
++/*
++ * Protect the rate and quiesce the output if a live update is unsafe. On
++ * failure restore the old clock before restarting an output we stopped.
++ * CCF operations must stay outside the register lock.
++ */
++static int sun8i_pwm_prepare_update(struct pwm_chip *chip, unsigned int idx,
++				    const struct sun8i_pwm_waveform *wfhw,
++				  struct sun8i_pwm_waveform *old)
++{
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	struct sun8i_pwm_channel *chan = &sun8i_chip->channels[idx];
++	unsigned long rate, bus_rate;
++	bool had_exclusive, stop;
++	u32 pccr;
++	int ret, restore_ret;
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++		had_exclusive = chan->rate_exclusive;
++
++	if (!had_exclusive) {
++		ret = clk_rate_exclusive_get(chan->pair_clk);
++		if (ret)
++			return ret;
++		scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++			chan->rate_exclusive = true;
++	}
++
++	/* Sample the old rate only after excluding other rate changes. */
++	rate = sun8i_pwm_get_pair_rate(sun8i_chip, idx);
++	if (!rate || rate > U32_MAX) {
++		ret = -ERANGE;
++		goto put_rate;
++	}
++	old->pair_rate = rate;
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		old->enabled = sun8i_pwm_channel_is_enabled_locked(sun8i_chip, idx);
++		pccr = sun8i_pwm_readl(sun8i_chip,
++				       SUN8I_PWM_PCCR(SUN8I_PWM_PAIR_IDX(idx)));
++		old->bypass_en = !!(pccr & BIT(SUN8I_PWM_PCCR_BYPASS_BIT(idx)));
++		old->pcr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCR(idx));
++		old->ppr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PPR(idx));
++	}
++
++	if (rate != wfhw->pair_rate &&
++	    sun8i_pwm_pair_rate_constrained(sun8i_chip, idx)) {
++		ret = -EBUSY;
++		goto put_rate;
++	}
++
++	/* Live PPR updates require unchanged configuration and a faster PCLK. */
++	bus_rate = clk_get_rate(sun8i_chip->bus_clk);
++	stop = old->enabled &&
++		(old->bypass_en != wfhw->bypass_en || rate != wfhw->pair_rate ||
++		 (!wfhw->bypass_en &&
++		  (((old->pcr ^ wfhw->pcr) &
++		    (SUN8I_PWM_PCR_WAVEFORM_MASK | SUN8I_PWM_PCR_MODE)) ||
++		   bus_rate <= DIV_ROUND_UP_ULL(wfhw->pair_rate,
++			FIELD_GET(SUN8I_PWM_PCR_PRESCAL_K_MASK, wfhw->pcr) + 1))));
++	if (stop) {
++		scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++			sun8i_pwm_set_enabled_locked(sun8i_chip, idx, false);
++	}
++
++	if (rate == wfhw->pair_rate)
++		return 0;
++
++	ret = clk_set_rate(chan->pair_clk, wfhw->pair_rate);
++	if (!ret && sun8i_pwm_get_pair_rate(sun8i_chip, idx) == wfhw->pair_rate)
++		return 0;
++	if (!ret)
++		ret = -EINVAL;
++
++	if (sun8i_pwm_get_pair_rate(sun8i_chip, idx) != rate) {
++		restore_ret = clk_set_rate(chan->pair_clk, rate);
++		if (restore_ret || sun8i_pwm_get_pair_rate(sun8i_chip, idx) != rate) {
++			dev_err(pwmchip_parent(chip),
++				"pwm#%u: failed to restore pair clock rate %lu\n",
++				idx, rate);
++			goto put_rate;
++		}
++	}
++	if (stop) {
++		scoped_guard(spinlock_irqsave, &sun8i_chip->lock)
++			sun8i_pwm_set_enabled_locked(sun8i_chip, idx, true);
++	}
++put_rate:
++	if (!had_exclusive)
++		sun8i_pwm_put_rate(sun8i_chip, idx);
++
++	return ret;
++}
++
++static int sun8i_pwm_write_waveform(struct pwm_chip *chip,
++				    struct pwm_device *pwm, const void *_wfhw)
++{
++	const struct sun8i_pwm_waveform *wfhw = _wfhw;
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	struct sun8i_pwm_channel *chan = &sun8i_chip->channels[pwm->hwpwm];
++	struct sun8i_pwm_waveform old;
++	u64 old_ns = 0, new_ns;
++	u32 pcr;
++	int ret;
++
++	if (!wfhw->enabled) {
++		scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++			sun8i_pwm_set_enabled_locked(sun8i_chip, pwm->hwpwm, false);
++			sun8i_pwm_set_bypass_locked(sun8i_chip, pwm->hwpwm, false);
++		}
++		sun8i_pwm_put_rate(sun8i_chip, pwm->hwpwm);
++		return 0;
++	}
++
++	if (!wfhw->bypass_en) {
++		ret = sun8i_pwm_clear_idle_deadzone(sun8i_chip, pwm->hwpwm);
++		if (ret)
++			return ret;
++		ret = sun8i_pwm_wait_period_ready(chip, pwm->hwpwm);
++		if (ret)
++			return ret;
++	}
++
++	ret = sun8i_pwm_prepare_update(chip, pwm->hwpwm, wfhw, &old);
++	if (ret)
++		return ret;
++
++	if (!wfhw->bypass_en) {
++		/* Apply only waveform fields; never replay status or W1S bits. */
++		pcr = old.pcr & ~(SUN8I_PWM_PCR_WAVEFORM_MASK |
++				  SUN8I_PWM_PCR_MODE | SUN8I_PWM_PCR_PULSE_START |
++				  SUN8I_PWM_PCR_PERIOD_READY);
++		sun8i_pwm_writel(sun8i_chip, pcr | wfhw->pcr,
++				 SUN8I_PWM_PCR(pwm->hwpwm));
++
++		if (old.enabled && !old.bypass_en)
++			old_ns = sun8i_pwm_period_ns(&old);
++		new_ns = sun8i_pwm_period_ns(wfhw);
++		chan->pending_period_ns = max(old_ns, new_ns);
++		sun8i_pwm_writel(sun8i_chip, wfhw->ppr, SUN8I_PWM_PPR(pwm->hwpwm));
++	}
++
++	scoped_guard(spinlock_irqsave, &sun8i_chip->lock) {
++		sun8i_pwm_set_bypass_locked(sun8i_chip, pwm->hwpwm, wfhw->bypass_en);
++		sun8i_pwm_set_enabled_locked(sun8i_chip, pwm->hwpwm, true);
++	}
++
++	return 0;
++}
++
++#if 0 /* waveform API is newer than 6.12 */
++struct sun8i_pwm_rounding {
++	const struct pwm_waveform *requested;
++	struct sun8i_pwm_waveform best;
++	struct pwm_waveform best_wf;
++	u32 current_pair_rate;
++	bool have_best;
++};
++
++static void
++sun8i_pwm_choose_waveform(struct sun8i_pwm_rounding *rounding,
++			  const struct sun8i_pwm_waveform *candidate)
++{
++	const struct pwm_waveform *requested = rounding->requested;
++	const struct pwm_waveform *best = &rounding->best_wf;
++	struct pwm_waveform wf;
++	bool better;
++
++	__sun8i_pwm_round_waveform_fromhw(candidate, &wf);
++	/* A zero-duty, zero-offset cycle-mode candidate always exists. */
++	if (wf.duty_length_ns > requested->duty_length_ns ||
++	    wf.duty_offset_ns > requested->duty_offset_ns)
++		return;
++
++	if (!rounding->have_best) {
++		better = true;
++	} else if (wf.period_length_ns != best->period_length_ns) {
++		/* Prefer the longest period below the request, else the shortest. */
++		if (wf.period_length_ns > requested->period_length_ns)
++			better = wf.period_length_ns < best->period_length_ns;
++		else
++			better = best->period_length_ns > requested->period_length_ns ||
++				 wf.period_length_ns > best->period_length_ns;
++	} else if (wf.duty_length_ns != best->duty_length_ns) {
++		better = wf.duty_length_ns > best->duty_length_ns;
++	} else if (wf.duty_offset_ns != best->duty_offset_ns) {
++		better = wf.duty_offset_ns > best->duty_offset_ns;
++	} else {
++		/* Prefer the current pair rate when waveforms are equivalent. */
++		better = candidate->pair_rate == rounding->current_pair_rate &&
++			 rounding->best.pair_rate != rounding->current_pair_rate;
++	}
++	if (!better)
++		return;
++
++	rounding->best = *candidate;
++	rounding->best_wf = wf;
++	rounding->have_best = true;
++}
++
++static struct sun8i_pwm_waveform
++sun8i_pwm_round_cycle(const struct pwm_waveform *requested, u32 pair_rate,
++		      u16 div_k)
++{
++	struct sun8i_pwm_waveform candidate = {
++		.enabled = true,
++		.pair_rate = pair_rate,
++		.pcr = FIELD_PREP(SUN8I_PWM_PCR_PRESCAL_K_MASK, div_k - 1),
++	};
++	u64 denominator = NSEC_PER_SEC * (u64)div_k;
++	u64 duty_ticks, period_ticks;
++	u32 inactive_ticks;
++
++	/* Floor division rounds down, except for the minimum one-tick period. */
++	period_ticks = mul_u64_u64_div_u64(requested->period_length_ns,
++					   pair_rate, denominator);
++	period_ticks = clamp_t(u64, period_ticks, 1, SUN8I_PWM_PPR_PERIOD_MAX);
++	duty_ticks = mul_u64_u64_div_u64(requested->duty_length_ns,
++					 pair_rate, denominator);
++	duty_ticks = min(duty_ticks, period_ticks);
++
++	/*
++	 * Zero active ticks encode either constant level. For a toggling
++	 * waveform, active-low mode places the rising edge after the inactive
++	 * part, which is the only non-zero offset supported by the hardware.
++	 */
++	if (!duty_ticks) {
++		candidate.pcr |= SUN8I_PWM_PCR_ACTIVE_STATE;
++	} else if (duty_ticks == period_ticks) {
++		duty_ticks = 0;
++	} else {
++		inactive_ticks = period_ticks - duty_ticks;
++		if (sun8i_pwm_ticks_to_ns(inactive_ticks, div_k, pair_rate) <=
++		    requested->duty_offset_ns)
++			duty_ticks = inactive_ticks;
++		else
++			candidate.pcr |= SUN8I_PWM_PCR_ACTIVE_STATE;
++	}
++
++	candidate.ppr = SUN8I_PWM_PPR_PERIOD(period_ticks) |
++			SUN8I_PWM_PPR_DUTY(duty_ticks);
++
++	return candidate;
++}
++
++static void
++sun8i_pwm_consider_pair_rate(struct sun8i_pwm_rounding *rounding, u32 pair_rate)
++{
++	struct sun8i_pwm_waveform candidate;
++
++	for (unsigned int div_k = 1; div_k <= 256; div_k++) {
++		candidate = sun8i_pwm_round_cycle(rounding->requested, pair_rate, div_k);
++		sun8i_pwm_choose_waveform(rounding, &candidate);
++	}
++
++	candidate = (struct sun8i_pwm_waveform) {
++		.pair_rate = pair_rate,
++		.enabled = true,
++		.bypass_en = true,
++	};
++	sun8i_pwm_choose_waveform(rounding, &candidate);
++}
++
++static int sun8i_pwm_round_waveform_tohw(struct pwm_chip *chip,
++					 struct pwm_device *pwm,
++					 const struct pwm_waveform *wf,
++					 void *_wfhw)
++{
++	struct sun8i_pwm_chip *sun8i_chip = sun8i_pwm_from_chip(chip);
++	struct sun8i_pwm_pair *pair =
++		&sun8i_chip->pairs[SUN8I_PWM_PAIR_IDX(pwm->hwpwm)];
++	struct sun8i_pwm_waveform *wfhw = _wfhw;
++	struct sun8i_pwm_rounding rounding = {
++		.requested = wf,
++	};
++	unsigned long current_rate;
++
++	if (!wf->period_length_ns) {
++		*wfhw = (struct sun8i_pwm_waveform) {
++			.enabled = false,
++		};
++		return 0;
++	}
++
++	current_rate = sun8i_pwm_get_pair_rate(sun8i_chip, pwm->hwpwm);
++	if (!current_rate || current_rate > U32_MAX)
++		return -ERANGE;
++	rounding.current_pair_rate = current_rate;
++
++	if (sun8i_pwm_pair_rate_constrained(sun8i_chip, pwm->hwpwm)) {
++		sun8i_pwm_consider_pair_rate(&rounding, current_rate);
++	} else {
++		for (unsigned int parent_idx = 0;
++		     parent_idx < clk_hw_get_num_parents(pair->hw);
++		     parent_idx++) {
++			struct clk_hw *parent;
++			unsigned long parent_rate;
++
++			parent = clk_hw_get_parent_by_index(pair->hw, parent_idx);
++			if (!parent)
++				continue;
++			parent_rate = clk_hw_get_rate(parent);
++			if (!parent_rate)
++				continue;
++
++			for (unsigned int i = 0; sun8i_pwm_div_m_table[i].div;
++			     i++) {
++				u16 div_m = sun8i_pwm_div_m_table[i].div;
++				u64 pair_rate;
++
++				pair_rate = DIV_ROUND_UP_ULL(parent_rate, div_m);
++				if (!pair_rate || pair_rate > U32_MAX)
++					continue;
++				sun8i_pwm_consider_pair_rate(&rounding, pair_rate);
++			}
++		}
++	}
++
++	if (!rounding.have_best)
++		return -EINVAL;
++	*wfhw = rounding.best;
++
++	dev_dbg(pwmchip_parent(chip),
++		"pwm#%u: %llu/%llu [+%llu] -> pair-rate=%u, pcr=%#x, ppr=%#x, bypass=%u\n",
++		pwm->hwpwm, wf->duty_length_ns, wf->period_length_ns,
++		wf->duty_offset_ns, wfhw->pair_rate, wfhw->pcr, wfhw->ppr,
++		wfhw->bypass_en);
++
++	return rounding.best_wf.period_length_ns > wf->period_length_ns;
++}
++
++#endif
++
++#endif
++
++static int sun8i_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
++			   const struct pwm_state *state)
++{
++	return -EOPNOTSUPP;
++}
++
++static int sun8i_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
++			       struct pwm_state *state)
++{
++	return -EOPNOTSUPP;
++}
++
++static const struct pwm_ops sun8i_pwm_ops = {
++	.request = sun8i_pwm_request,
++	.free = sun8i_pwm_free,
++	.apply = sun8i_pwm_apply,
++	.get_state = sun8i_pwm_get_state,
++};
++
++/* Register the shared mux, gate and /div_m clock for each channel pair. */
++static int sun8i_pwm_register_pair_clocks(struct device *dev,
++					  struct sun8i_pwm_chip *sun8i_chip)
++{
++	static const struct clk_parent_data parent_data[] = {
++		{ .index = 0 },
++		{ .index = 1 },
++	};
++
++	for (unsigned int i = 0; i < SUN8I_PWM_NPAIRS; i++) {
++		struct sun8i_pwm_pair *pair = &sun8i_chip->pairs[i];
++		void __iomem *reg = sun8i_chip->base + SUN8I_PWM_PCCR(i);
++		const char *name;
++		int ret;
++
++		name = devm_kasprintf(dev, GFP_KERNEL,
++				      "%s#pwm-clk-src%u%u", dev_name(dev),
++				       i * 2, i * 2 + 1);
++		if (!name)
++			return -ENOMEM;
++
++		pair->mux.reg = reg;
++		pair->mux.shift = SUN8I_PWM_PCCR_SRC_SHIFT;
++		pair->mux.mask = SUN8I_PWM_PCCR_SRC_MASK;
++		pair->mux.flags = CLK_MUX_ROUND_CLOSEST;
++		pair->mux.lock = &sun8i_chip->lock;
++
++		pair->chip = sun8i_chip;
++		pair->index = i;
++
++		pair->divider.reg = reg;
++		pair->divider.shift = SUN8I_PWM_PCCR_DIV_M_SHIFT;
++		pair->divider.width = SUN8I_PWM_PCCR_DIV_M_WIDTH;
++		pair->divider.table = sun8i_pwm_div_m_table;
++		pair->divider.lock = &sun8i_chip->lock;
++
++		pair->hw = devm_clk_hw_register_composite_pdata(dev, name,
++								parent_data,
++								ARRAY_SIZE(parent_data),
++			&pair->mux.hw, &clk_mux_ops,
++			&pair->divider.hw, &clk_divider_ops,
++			&pair->gate_hw, &sun8i_pwm_pair_gate_ops, 0);
++		if (IS_ERR(pair->hw))
++			return dev_err_probe(dev, PTR_ERR(pair->hw),
++					     "Failed to register pair %u clock\n", i);
++
++		/* Borrow CCF's handle so registration cannot pin this module. */
++		pair->rate_nb.notifier_call = sun8i_pwm_pair_rate_notifier;
++		ret = devm_clk_notifier_register(dev, pair->hw->clk, &pair->rate_nb);
++		if (ret)
++			return dev_err_probe(dev, ret,
++					     "Failed to protect pair %u clock rate\n", i);
++	}
++
++	return 0;
++}
++
++/* Register the bypass clock for each channel. */
++static int sun8i_pwm_register_bypass_clocks(struct device *dev,
++					    struct sun8i_pwm_chip *sun8i_chip)
++{
++	for (unsigned int i = 0; i < SUN8I_PWM_NPWM; i++) {
++		struct sun8i_pwm_channel *chan = &sun8i_chip->channels[i];
++		struct clk_hw *parent = sun8i_chip->pairs[SUN8I_PWM_PAIR_IDX(i)].hw;
++		const char *name;
++		int ret;
++
++		name = devm_kasprintf(dev, GFP_KERNEL, "%s#pwm-bypass%u",
++				      dev_name(dev), i);
++		if (!name)
++			return -ENOMEM;
++
++		chan->chip = sun8i_chip;
++		chan->index = i;
++		/*
++		 * Protect the shared rate while prepared. Preserve unclaimed
++		 * firmware outputs through CCF's unused-clock cleanup, as for
++		 * PWM waveforms; only a consumer may turn them off.
++		 */
++		chan->bypass_hw.init =
++			CLK_HW_INIT_HW(name, parent, &sun8i_pwm_bypass_ops,
++				       CLK_SET_RATE_PARENT | CLK_SET_RATE_GATE |
++				       CLK_IGNORE_UNUSED);
++
++		ret = devm_clk_hw_register(dev, &chan->bypass_hw);
++		if (ret)
++			return dev_err_probe(dev, ret,
++					     "Failed to register bypass clock %u\n", i);
++	}
++
++	return 0;
++}
++
++/*
++ * A disabled pair gate makes any set PER bits ineffective. Clear those stale
++ * enables before a clock consumer can turn the shared gate on and expose an
++ * unrequested output.
++ */
++static void
++sun8i_pwm_sanitize_disabled_pairs(struct sun8i_pwm_chip *sun8i_chip)
++{
++	u32 per;
++
++	guard(spinlock_irqsave)(&sun8i_chip->lock);
++	per = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PER);
++	for (unsigned int pair = 0; pair < SUN8I_PWM_NPAIRS; pair++) {
++		unsigned int first = pair * 2;
++		u32 pccr;
++
++		pccr = sun8i_pwm_readl(sun8i_chip, SUN8I_PWM_PCCR(pair));
++		if (pccr & SUN8I_PWM_PCCR_GATE)
++			continue;
++
++		per &= ~sun8i_pwm_pair_enable_mask(pair);
++		pccr &= ~BIT(SUN8I_PWM_PCCR_BYPASS_BIT(first));
++		pccr &= ~BIT(SUN8I_PWM_PCCR_BYPASS_BIT(first + 1));
++		sun8i_pwm_writel(sun8i_chip, pccr, SUN8I_PWM_PCCR(pair));
++	}
++	sun8i_pwm_writel(sun8i_chip, per, SUN8I_PWM_PER);
++}
++
++static struct clk_hw *sun8i_pwm_get_clk_hw(struct of_phandle_args *clkspec,
++					   void *data)
++{
++	struct sun8i_pwm_chip *sun8i_chip = data;
++
++	if (clkspec->args_count != 1 || clkspec->args[0] >= SUN8I_PWM_NPWM)
++		return ERR_PTR(-EINVAL);
++
++	return &sun8i_chip->channels[clkspec->args[0]].bypass_hw;
++}
++
++static int sun8i_pwm_probe(struct platform_device *pdev)
++{
++	struct device *dev = &pdev->dev;
++	struct sun8i_pwm_chip *sun8i_chip;
++	struct reset_control *rst;
++	struct pwm_chip *chip;
++	int ret;
++
++	chip = devm_pwmchip_alloc(dev, SUN8I_PWM_NPWM, sizeof(*sun8i_chip));
++	if (IS_ERR(chip))
++		return dev_err_probe(dev, PTR_ERR(chip),
++				     "Failed to allocate pwmchip\n");
++
++	sun8i_chip = sun8i_pwm_from_chip(chip);
++	spin_lock_init(&sun8i_chip->lock);
++	sun8i_chip->base = devm_platform_ioremap_resource(pdev, 0);
++	if (IS_ERR(sun8i_chip->base))
++		return dev_err_probe(dev, PTR_ERR(sun8i_chip->base),
++				     "Failed to get PWM base address\n");
++
++	sun8i_chip->bus_clk = devm_clk_get_enabled(dev, "bus");
++	if (IS_ERR(sun8i_chip->bus_clk))
++		return dev_err_probe(dev, PTR_ERR(sun8i_chip->bus_clk),
++				     "Failed to get bus clock\n");
++
++	rst = devm_reset_control_get_shared(dev, NULL);
++	if (IS_ERR(rst))
++		return dev_err_probe(dev, PTR_ERR(rst),
++				     "Failed to get reset control\n");
++
++	ret = reset_control_deassert(rst);
++	if (ret)
++		return dev_err_probe(dev, ret,
++				     "Failed to deassert reset control\n");
++
++	chip->ops = &sun8i_pwm_ops;
++
++	sun8i_pwm_sanitize_disabled_pairs(sun8i_chip);
++
++	ret = sun8i_pwm_register_pair_clocks(dev, sun8i_chip);
++	if (ret)
++		return ret;
++
++	ret = sun8i_pwm_register_bypass_clocks(dev, sun8i_chip);
++	if (ret)
++		return ret;
++
++	ret = devm_of_clk_add_hw_provider(dev, sun8i_pwm_get_clk_hw, sun8i_chip);
++	if (ret)
++		return dev_err_probe(dev, ret, "Failed to add HW clock provider\n");
++
++	ret = devm_pwmchip_add(dev, chip);
++	if (ret < 0)
++		return dev_err_probe(dev, ret, "Failed to add PWM chip\n");
++
++	return 0;
++}
++
++static const struct of_device_id sun8i_pwm_dt_ids[] = {
++	{
++		.compatible = "allwinner,sun50i-h616-pwm",
++	}, {
++		/* sentinel */
++	}
++};
++MODULE_DEVICE_TABLE(of, sun8i_pwm_dt_ids);
++
++static struct platform_driver sun8i_pwm_driver = {
++	.driver = {
++		.name = "sun8i-pwm",
++		.of_match_table = sun8i_pwm_dt_ids,
++	},
++	.probe = sun8i_pwm_probe,
++};
++module_platform_driver(sun8i_pwm_driver);
++
++MODULE_AUTHOR("Richard Genoud <richard.genoud@bootlin.com>");
++MODULE_DESCRIPTION("Allwinner sun8i PWM driver");
++MODULE_LICENSE("GPL");
+-- 
+2.53.0
+
diff --git a/board/orangepi/orangepi-zero2w/patches/linux/0005-arm64-dts-allwinner-h616-add-ACx00-EPHY-support.patch b/board/orangepi/orangepi-zero2w/patches/linux/0005-arm64-dts-allwinner-h616-add-ACx00-EPHY-support.patch
new file mode 100644
index 0000000000..dd117efff3
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/patches/linux/0005-arm64-dts-allwinner-h616-add-ACx00-EPHY-support.patch
@@ -0,0 +1,218 @@
+From bf0ca2cbcaa68a5f73890e379a72a2b38e4c8468 Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sat, 19 Dec 2026 22:22:03 +0500
+Subject: [PATCH] arm64: dts: allwinner: h616: add ACx00 EPHY support
+
+Backport of the DT part of the ACx00 v1 series to Linux 6.12: add the
+H616 EMAC1 controller, the H616 PWM controller, the SID cells and pin
+groups used by the AC200/AC300 EPHY, and the shared ACx00 EPHY
+description.
+
+Compared to the posted series, mux PA12 as pwm5 on the PWM controller
+and point phy-handle at the MDIO child PHY node, both required for the
+link to come up on the OrangePi Zero 2W expansion board. Pass the SID
+configuration cell to the AC200 MFD node so its probe can skip the
+I2C device when the AC300 variant is selected or no expansion board is
+fitted.
+
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
+Upstream: https://lore.kernel.org/all/20260802-submit-acx00-of-dynamic-v1-v1-17-0a53cd9e21cc@gmail.com/
+---
+ .../dts/allwinner/sun50i-h616-acx00-ephy.dtsi | 47 +++++++++
+ .../arm64/boot/dts/allwinner/sun50i-h616.dtsi | 97 +++++++++++++++++++
+ 2 files changed, 144 insertions(+)
+ create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h616-acx00-ephy.dtsi
+
+diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h616-acx00-ephy.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h616-acx00-ephy.dtsi
+new file mode 100644
+index 0000000..a828658
+--- /dev/null
++++ b/arch/arm64/boot/dts/allwinner/sun50i-h616-acx00-ephy.dtsi
+@@ -0,0 +1,47 @@
++// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
++/*
++ * Common X-Powers AC200/AC300 Ethernet PHY support for H616-family SoCs
++ */
++
++&emac1 {
++	phy-handle = <&acx00_ephy_phy>;
++	status = "okay";
++};
++
++&i2c3 {
++	pinctrl-names = "default";
++	pinctrl-0 = <&i2c3_pa_pins>;
++	status = "okay";
++
++	ac200: mixed-signal@10 {
++		compatible = "x-powers,ac200";
++		reg = <0x10>;
++		clocks = <&pwm 5>;
++		nvmem-cells = <&ephy_config>;
++		nvmem-cell-names = "configuration";
++	};
++};
++
++&mdio1 {
++	acx00_ephy: ethernet-phy-package@0 {
++		compatible = "x-powers,acx00-ephy-package";
++		reg = <0>;
++		#address-cells = <1>;
++		#size-cells = <0>;
++		clocks = <&pwm 5>;
++		nvmem-cells = <&ephy_config>;
++		nvmem-cell-names = "configuration";
++		x-powers,ac200 = <&ac200>;
++
++		acx00_ephy_phy: ethernet-phy@0 {
++			compatible = "ethernet-phy-id0044.1400";
++			reg = <0>;
++		};
++	};
++};
++
++&pwm {
++	pinctrl-names = "default";
++	pinctrl-0 = <&pwm5_pin>;
++	status = "okay";
++};
+diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi
+index e88c1fb..91d35f6 100644
+--- a/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi
++++ b/arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi
+@@ -211,6 +211,19 @@
+ 			cpu_speed_grade: cpu-speed-grade@0 {
+ 				reg = <0x0 2>;
+ 			};
++
++			ephy_calibration: ethernet-phy-calibration@2c,0 {
++				reg = <0x2c 1>;
++				bits = <0 4>;
++			};
++
++			ephy_config: ethernet-phy-configuration@2c {
++				reg = <0x2c 2>;
++			};
++
++			ac200_bandgap: bandgap@30 {
++				reg = <0x30 2>;
++			};
+ 		};
+ 
+ 		watchdog: watchdog@30090a0 {
+@@ -221,6 +234,17 @@
+ 			clocks = <&osc24M>;
+ 		};
+ 
++		pwm: pwm@300a000 {
++			compatible = "allwinner,sun50i-h616-pwm";
++			reg = <0x0300a000 0x400>;
++			clocks = <&osc24M>, <&ccu CLK_BUS_PWM>;
++			clock-names = "mod", "bus";
++			resets = <&ccu RST_BUS_PWM>;
++			#pwm-cells = <3>;
++			#clock-cells = <1>;
++			status = "disabled";
++		};
++
+ 		pio: pinctrl@300b000 {
+ 			compatible = "allwinner,sun50i-h616-pinctrl";
+ 			reg = <0x0300b000 0x400>;
+@@ -253,6 +277,13 @@
+ 				function = "i2c0";
+ 			};
+ 
++			/omit-if-no-ref/
++			i2c3_pa_pins: i2c3-pa-pins {
++				pins = "PA10", "PA11";
++				function = "i2c3";
++				bias-pull-up;
++			};
++
+ 			i2c3_ph_pins: i2c3-ph-pins {
+ 				pins = "PH4", "PH5";
+ 				function = "i2c3";
+@@ -289,6 +320,50 @@
+ 				bias-pull-up;
+ 			};
+ 
++			/omit-if-no-ref/
++			pwm0_pin: pwm0-pin {
++				pins = "PD28";
++				function = "pwm0";
++			};
++
++			/omit-if-no-ref/
++			pwm1_pin: pwm1-pin {
++				pins = "PG19";
++				function = "pwm1";
++			};
++
++			/omit-if-no-ref/
++			pwm2_pin: pwm2-pin {
++				pins = "PH2";
++				function = "pwm2";
++			};
++
++			/omit-if-no-ref/
++			pwm3_pin: pwm3-pin {
++				pins = "PH0";
++				function = "pwm3";
++			};
++
++			/omit-if-no-ref/
++			pwm4_pin: pwm4-pin {
++				pins = "PI14";
++				function = "pwm4";
++			};
++
++			/omit-if-no-ref/
++			pwm5_pin: pwm5-pin {
++				pins = "PA12";
++				function = "pwm5";
++			};
++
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
+@@ -645,6 +720,28 @@
+ 			status = "disabled";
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
+-- 
+2.53.0
+
diff --git a/board/orangepi/orangepi-zero2w/patches/linux/0006-arm64-dts-allwinner-orangepi-zero2w-enable-Ethernet-expansion-board.patch b/board/orangepi/orangepi-zero2w/patches/linux/0006-arm64-dts-allwinner-orangepi-zero2w-enable-Ethernet-expansion-board.patch
new file mode 100644
index 0000000000..6db4dc3a3f
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/patches/linux/0006-arm64-dts-allwinner-orangepi-zero2w-enable-Ethernet-expansion-board.patch
@@ -0,0 +1,48 @@
+From 471f4e24e40c8494030b1f7dccd5a99129adfc8a Mon Sep 17 00:00:00 2001
+From: James Hilliard <james.hilliard1@gmail.com>
+Date: Sat, 19 Dec 2026 22:22:03 +0500
+Subject: [PATCH] arm64: dts: allwinner: orangepi-zero2w: enable Ethernet
+
+Backport of the board DT part of the ACx00 v1 series to Linux 6.12.
+The optional 24-pin expansion board wires the X-Powers AC200/AC300 EPHY
+to EMAC1 in RMII mode; include the shared ACx00 description, add the
+ethernet0 alias and supply the PHY package from the board 3.3 V rail.
+
+Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
+Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
+Upstream: https://lore.kernel.org/all/20260802-submit-acx00-of-dynamic-v1-v1-18-0a53cd9e21cc@gmail.com/
+---
+ .../boot/dts/allwinner/sun50i-h618-orangepi-zero2w.dts      | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h618-orangepi-zero2w.dts b/arch/arm64/boot/dts/allwinner/sun50i-h618-orangepi-zero2w.dts
+index 6a4f0da..d701365 100644
+--- a/arch/arm64/boot/dts/allwinner/sun50i-h618-orangepi-zero2w.dts
++++ b/arch/arm64/boot/dts/allwinner/sun50i-h618-orangepi-zero2w.dts
+@@ -6,6 +6,7 @@
+ /dts-v1/;
+ 
+ #include "sun50i-h616.dtsi"
++#include "sun50i-h616-acx00-ephy.dtsi"
+ #include "sun50i-h616-cpu-opp.dtsi"
+ 
+ #include <dt-bindings/gpio/gpio.h>
+@@ -17,6 +18,7 @@
+ 	compatible = "xunlong,orangepi-zero2w", "allwinner,sun50i-h618";
+ 
+ 	aliases {
++		ethernet0 = &emac1;
+ 		serial0 = &uart0;
+ 	};
+ 
+@@ -179,3 +181,7 @@
+ 	usb1_vbus-supply = <&reg_vcc5v>;
+ 	status = "okay";
+ };
++
++&acx00_ephy {
++	vcc-supply = <&reg_vcc3v3>;
++};
+-- 
+2.53.0
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
