Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9D8606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qnrXTRoE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=deeNYULp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33BE060B66;
	Wed, 23 Dec 2026 14:52:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JSIwf6nhECya; Wed, 23 Dec 2026 14:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F4FB60B43
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798037537;
	b=J1PhKk7izki5AIMtO0uDgDiNhDe+qQ3z2fqiwoYlBuSoHBJMMaXJZx8pTh4DL5cn6HXl
	 ZRxh3j+ruB+MTPfQ9gIzyINb6Cqg9S0LDIjMf600M2SGXdq2jCjn+pWtx/STsK9ZUOJDQ
	 VLqUcnMvDvr6c+Gag8NYendEoSC8JDWmG22qXDqyCZx/C4TDq+0MbOb4BSEjuS8V5uoN/
	 F5T7JQqnVAwLp7P/hM+vC6BQikFX075g5iKmeG1K7CHfg+VFUy9e8H1ksFmKrYynR3Ir9
	 MRKRvudhkLxR8zbYD0tp47pYOtN2TY0I3kBHPqlk1uphwaANNEz8DGQGt8LEr14TouQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798037537;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=rf8c2V2aStneIUJJRi7BsBLHNCfmwtwyhFB6dQMx6rM=;
	b=ZOaCTr5G5auzus5R5t4iNiZyeSFrJLrMJLklXhGN9wROvEVWnvrjLnn1wAbXte47p10g
	 RcAl0JRlmlCjID3i5sYM9iDl0uAsS1Puhbo1wvs2Ti1FFXh+leeg2NiEtN5BELpIJpQy+
	 QzlYdwRmLZ826trOXpj7njZ/MV+u9J7dvizhNipqet5ZVyx6sC0dBQMRPEvThCRpBYc8i
	 S6nrhGt0QTCKrUH17erfASz2UyOvcfKpaPx8zOMdmrDCGwkAkKYBLMFd3+Hs/eLVpaLfg
	 M1Nmccb8ExciHIn3fmhdtUZ7a3vFNkry2Q+vxEXyDpY3/7CX9rB4jZ48Cb+nIX4DW8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=deeNYULp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798037537;
	bh=rf8c2V2aStneIUJJRi7BsBLHNCfmwtwyhFB6dQMx6rM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qnrXTRoEbZPs+oKoXsRYYbC+BOr1/62iEFp00bmR0uG8+6R8msXszPHPmDHPud+0X
	 Jsw+NEGrV7/ZEcybcexeS7jwCd3ZdLUfKVrncE3ck7MPokZ47fARbPZvq1/REA03Jr
	 iYhfb/dVa1COrtYGbEwDCws+k8IwgbxTzLHqYlePb/G0FPhxDUlXcBo/khGpaWoj7d
	 5H55zlUGB9yg8EbCrDniQyC+mQnrg/91rgE3AMUwuWCKgwDs6zG9D/zcgWtUcEs6gn
	 4WGOZy1iK4cqiyESUhDZ11T926v+WHd4KKNLdwypcRhqNqofKwmU9b50+4QTI1Z37y
	 h3OtdBnKJCgNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F4FB60B43;
	Wed, 23 Dec 2026 14:52:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D8B72A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2F4EB60B43
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7x062AQ4bkeJ for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:52:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1A6060B3B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=deeNYULp
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E1A6060B3B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:12 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4f06b3122d6so1374523f8f.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798037530; x=1798642330;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+JPpxlQZtcYqGOHcGUFqICn0BEVWfKCrnzsAlWScVbA=;
 b=deeNYULpIfe0MX6MeoolBFmS9le+KGTXI6FTBhtzgIWL0A3cShZearJgSNevHyraBG
 MQvQwatSKdgUqXIyux+MVuRhNlr0h+bk/QEmD3915SOEsz0XNzxoYGJcu2zQMQmjmDOa
 CjV+8SApzK5iu0bALej5nZ+fN2bYXNkdntkw0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037530; x=1798642330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+JPpxlQZtcYqGOHcGUFqICn0BEVWfKCrnzsAlWScVbA=;
 b=uaSKrdIH1skHGRmZ3iSQeAQis/awFbhRMhYpJZcDyMVSBi0QlnQRpYjdsjdOEgSmoE
 Nz0/95sFGP6TPU0vr1q9oA6lxnSOzUy39jYp00OpRfIBkOHdw5cUllumsNnnRCXkJ9RX
 Aez94Y0R5av68WYAwMpusc0V8EorHriJEL/TDUZZeWwyo34z48BAD7+RpFg3EFEiWhar
 IUrZJ3nXa7f9KipPjA3O/8sNResbyGQBbMx6m8Lt74YLbeBwDNutDfqJGmLtCwfz6mNN
 UliR5BFK10q9McwWPRNzHRn0isbP+NaGtrMx/e8DgrSnSVhy0cjhZzvjb2OLxvzh4IsT
 ZrOw==
X-Gm-Message-State: AB4q+uHBMviwhJ4lr7PeOEAku0aOWyKT4FfJZ71okZCa1oZO9z3W1YA6
 d2HXZrEmaZAS/sVcdB17CzNunlBKpJkgtRhKdMtLu0iDgIAQ3uE9fjMO/79bTC2GWqU6fl+WdI6
 P61vpupw=
X-Gm-Gg: AZFdTZfM+OYZa8yDStZZ2M55zKU9NHo/rJyn8wAUIxW3Uk8ATfXjXGK+EfN8t+nLkIx
 wnQQ4QTOMOJXnS/9azyQd8F9hSDrI028h6Be12e/aXOfPUVh9YE9mocqL5WnYS151t1QvGd3Zva
 ibOUtIqIz6GNVSBSJsblLVdgYcmTZ9KIRkPeK66bQTaF+ntXlK46oTxvQuumyNE+o5Bkn6aOxLj
 hv+W9SKTjzew14fyAsDTdUUlSYEaWigZ5oArkhnTsUXMYcUaXIqoBdk28lHXiT0gC3NwUmR2ir7
 Nfag54KyORO3OACAxdXQ0F5wtLLJrJbjSSDnFK8y6fuAjeN0IeWY4ZKejGwPu3/kEY5I+Zfccwo
 +F7ANkN1+bn16LXdmVp4M15hRwNrGbgTV3WAT0Ui1Dv9mHb8b5B9JzTvwfdbGHzynZY/7xhVFAo
 dgFVrGFnYcBjJB5AGK+hdlhs5fyv+asTPMzJgHsem8V7ag9g9fbJ7bEqZX5MWven2onoXiqeTn2
 5wVlj/6UpHSEWa1gp6nkf+ww29RfWZqyPabvzsROa444ltvuD0TAjvbFWBjfo+PuAE0IzhoM1kp
 TQtIT4ilfdYSDZfNKjyoEmVoOW+aorAIrKwBs+gse0xkCREJ+yKzm0PqwhoLtG+aaZggOg2EL0Y
 mHHqtFftrjztlOxS59W3E8frmBlZQTfoZFcudGnX5jI9m6n8nSGl7Wn2nZNiG3c3aVe954d7peO
 o7JmHw5OY0ySNKsgAX4N98RyMAM/cXhWfH7VjM0iXv82VD1NRr2w==
X-Received: by 2002:a05:6000:3cf:b0:4f1:497b:82f7 with SMTP id
 ffacd0b85a97d-4f1497b87admr3000092f8f.33.1798037530530; 
 Wed, 23 Dec 2026 06:52:10 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29884135f8f.30.2026.12.23.06.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:52:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 15:51:50 +0100
Message-ID: <20261223145152.30176-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
References: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 3/5] boot/stm32-ddr-phy-binary: new package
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DDR PHY firmware binaries of the STMicroelectronics STM32MP2 SoCs
are not part of the upstream TF-A sources: they must be retrieved from
a separate repository and are packed in the FIP by TF-A.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
---
 DEVELOPERS                                          |  1 +
 boot/Config.in                                      |  1 +
 boot/stm32-ddr-phy-binary/Config.in                 |  9 +++++++++
 boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.hash |  3 +++
 boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.mk   | 13 +++++++++++++
 5 files changed, 27 insertions(+)
 create mode 100644 boot/stm32-ddr-phy-binary/Config.in
 create mode 100644 boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.hash
 create mode 100644 boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 4dad46012e39..e142706eddef 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -826,6 +826,7 @@ F:	board/bsh/
 F:	board/stmicroelectronics/stm32f746-disco/
 F:	board/stmicroelectronics/stm32f769-disco/
 F:	board/stmicroelectronics/stm32h747-disco/
+F:	boot/stm32-ddr-phy-binary/
 F:	boot/ti-k3-boot-firmware/
 F:	configs/imx6ulz_bsh_smm_m2_defconfig
 F:	configs/imx8mn_bsh_smm_s2_defconfig
diff --git a/boot/Config.in b/boot/Config.in
index 8de57276dd5b..8f9ab7f152e5 100644
--- a/boot/Config.in
+++ b/boot/Config.in
@@ -22,6 +22,7 @@ source "boot/optee-os/Config.in"
 source "boot/opensbi/Config.in"
 source "boot/palo/Config.in"
 source "boot/shim/Config.in"
+source "boot/stm32-ddr-phy-binary/Config.in"
 source "boot/syslinux/Config.in"
 source "boot/ti-k3-boot-firmware/Config.in"
 source "boot/ti-k3-r5-loader/Config.in"
diff --git a/boot/stm32-ddr-phy-binary/Config.in b/boot/stm32-ddr-phy-binary/Config.in
new file mode 100644
index 000000000000..1a8def0d22ff
--- /dev/null
+++ b/boot/stm32-ddr-phy-binary/Config.in
@@ -0,0 +1,9 @@
+config BR2_TARGET_STM32_DDR_PHY_BINARY
+	bool "stm32-ddr-phy-binary"
+	depends on BR2_aarch64
+	help
+	  DDR PHY firmware binaries for the STMicroelectronics STM32MP2
+	  SoCs. They are not built, they are needed as a dependency to
+	  build the TF-A firmware for these SoCs.
+
+	  https://github.com/STMicroelectronics/stm32-ddr-phy-binary
diff --git a/boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.hash b/boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.hash
new file mode 100644
index 000000000000..5826a483cbc9
--- /dev/null
+++ b/boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  519595ae24b44d70b0c0ac1e776bf1b871da00b615b9bffa83573e45b806eedc  stm32-ddr-phy-binary-1.0-stm32mp.tar.gz
+sha256  6b6a3968253466c776a660e916c67c7207c42fcd5bf02895e50215f923dae29d  LICENSE.md
diff --git a/boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.mk b/boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.mk
new file mode 100644
index 000000000000..d90980544a8c
--- /dev/null
+++ b/boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.mk
@@ -0,0 +1,13 @@
+################################################################################
+#
+# stm32-ddr-phy-binary
+#
+################################################################################
+
+STM32_DDR_PHY_BINARY_VERSION = 1.0-stm32mp
+STM32_DDR_PHY_BINARY_SITE = $(call github,STMicroelectronics,stm32-ddr-phy-binary,v$(STM32_DDR_PHY_BINARY_VERSION))
+STM32_DDR_PHY_BINARY_LICENSE = SLA0044
+STM32_DDR_PHY_BINARY_LICENSE_FILES = LICENSE.md
+STM32_DDR_PHY_BINARY_INSTALL_TARGET = NO
+
+$(eval $(generic-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
