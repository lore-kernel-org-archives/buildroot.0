Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68D6606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LhWJyYLo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C273380BF5;
	Wed, 30 Dec 2026 21:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0fu1XxIMdOJK; Wed, 30 Dec 2026 21:58:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C32A780C9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667928;
	b=rJSb7j+WVNcZkKi0Mkt6lWgIDoR+ib91Q1EuRvk0Jf2LkIonywnOJRLDX6eORqt/qQSC
	 WjtUrmaeCf+/jao/vTj2XXyxWgm9Y6bNWQU2i9Dek3c1cKdUSBRz/1VIeqorZxoP+Tdih
	 N2qevMvo/KVLgh9RdTnxY4z/QiMRRxXeLXIuRc6KuT6FmUV6/fPncOZavmpzW6WYSnCZr
	 5VvoKJLyIV1KIORamiwVomdnYgIYSiBdlGc/lTci8LsZ4gnTJXqMgjf4gfn/xLF9ytR4W
	 VVxsUz4N7B+ZG6VsjT9UCBYXBOJWdTKm5KlFSSNrG2Hrmzp8YpdGCeNj7Yue9OHDFyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667928;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aincwi4vrpyBQb5w4PgW/Tgy+T0bWoUr4GeGe/2KFwQ=;
	b=TjGUXPg0Pk1L2YzVw/1kgo6rqSrDBMAq/opIRIYm32A+2H51bWdSE/Xjq3tgH+NwPsaH
	 LTMdU1I/ZzQB/MbYl6xVt1ikDho64M9k+LGYNofOKG7mkrY93DRm1qwBzldTO5yl2JeXC
	 kU7Ehswuq7zKpQBKO0jaH7mG6W8UNf8Xf2UMQ4v5AdLE2Uh3dPWL63G7wacjqT9CiYL/E
	 IC6aHW6U3QLuEQpXyNHdIsXFdpYn2QYuLX4U9g2GTxafc+TDtFvxbubGeg3+ZFvqteGuW
	 /zdlAbPPg2IDm98adZnvo3lrJjo5KS8k7K8nG5QulkrXiak/jiTBWQYl7alnBGI2OPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667928;
	bh=aincwi4vrpyBQb5w4PgW/Tgy+T0bWoUr4GeGe/2KFwQ=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=LhWJyYLoUv4CD2V4tjWpEq8GeYURTYov1bF2Ei1SzQBRzDphe2ZNIVmM4S6DzXgZq
	 lx7+Fh04zQBqNfIGOazCCFy+IIeWu5/NI+0sE2xKxrlEdVhqzsz8o8N+RqPCZNJl/1
	 /qo02/xzIjKwl3eK2vfBaYy8rjiWbaMsdF0DRPrZ5kuw7Nh9bScBVfPbFoV8O0FPLz
	 K83vC5UEwtxKeKdphAJJgPUVN55ZNmRzvGR1IMuW5Cbpp2KcV+J/nax7hvEN1mCIFN
	 xjRVbqqCfnJVaG4iCrJGswxRaAk2fxM0FWgCp7uGMTMCM3nJu1Bby2tLdSZEqvWYhr
	 vnGY8uH6y34Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C32A780C9C;
	Wed, 30 Dec 2026 21:58:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 942951A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 85AD260702
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o-cL-b0YJdFp for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B0A6F606BD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1062; helo=mail-pj1-x1062.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1062.google.com (mail-pj1-x1062.google.com
 [IPv6:2607:f8b0:4864:20::1062])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B0A6F606BD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:43 +0000 (UTC)
Received: by mail-pj1-x1062.google.com with SMTP id
 98e67ed59e1d1-3bb88bc379dso3770088a91.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667923; x=1799272723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9prVBw5yrIbPY+u8Y2d4F5tltjKC3QCNJYEc8kNYgPc=;
 b=Sj1tISoBgOoTiso1aPB4AHF3o/GjNvTCgB5xPZKTfuLrBW5fCiN20fyifpyn5uewYT
 WDHkBaJCcufXL+Ww3wuzv82gCRcvvzSuJF56gEDjxTrcDR9YqOTCyfxRqXenXNmLyNl1
 qimEoHkPlCu4iwHKqFnCIhNdLX7Yo6EYF65zLGKJ5bhNmyloZi+a2SsqDIYPVQroRZxe
 Hy1cM7uNIG9lih9X65M/NmnJjGgpLZW7XNj+PE9zN+IASGc49C10Zq5Y7oVMpclg8vv6
 YsJMzYgVbxGTeCxyIQavHFN55zVwtAoXyFyjLPS1nH+A5b8h9GwM/7qKCkAS8/faJ+MQ
 zqfg==
X-Gm-Message-State: AB4q+uH4QVuO4wzUcZVSBDQ80CHGLiPJXGmjuXCpjzGAbiC0GjojJleC
 /vvlSitDr5ob49XfDEHPtZjU37KbmSffCqaX5veXHdSkMN8ZKTjLLUt+eADnVHTXdNLH+0s0PvK
 Ya1WiNEwTuHDY0LukMiNYqFwr+2Gzxvi5/rMBcAPN+Tk6GNoSz3mE+3GNsIEuea9IQ7MOoeEwEl
 K8IQS3IysClN4IEXk51hw/CBDnZhDa/zv0kVJfD/S4CWPM6MHmxNGpEzIkXDjiidLxErJ0jpMli
 /WCANKBVkXmjbecsA==
X-Gm-Gg: AZFdTZd1s8ekCKJJz6r0IuTTz6buBLzAwoJdJ1dcOGuPTNqVqMndtMjNjjz/AfBectW
 XpskXmwGLq/8MttcUhWuB6iTrsGVrM1w/mBfZjUKF4EbL7YN/2p7CDtRv85qTh5XB7JwRtxpqYr
 cTWwC05/Mcc8ic8GTd37QC7NsmcSGPvJjW4/3PBO2AKfT6CVeTartcuYEQbi/wNSbCzalOv3nIm
 jFcIh/MSXI+x0uoxdxJYzae4MLLIPR0lKs72L0qJruu3TMihrXiF8e712CIbUhTCpd8kkSdikDB
 SsBNWgxuUggf5I/F38j0ebCuUETIz1fVPb0fLtC6Pt7nEs5UYKq4J2ylJ8y9CM6ZsSD7rHD9gFY
 mRYHShmrSAO4yb2DCFpO8zcEmMDX4WkrafM4AB/rqg0ovOWIfZ03b39358+aQi0Y0buvE54+3UL
 5xkUGq9pqPpH90Omf4oIdxej5TFfV1HiuVb9uwIsLULOhBMOM8jXw=
X-Received: by 2002:a17:90a:741:b0:3b9:c8da:d017 with SMTP id
 98e67ed59e1d1-3bceeef754bmr1510671a91.24.1798667922581; 
 Wed, 30 Dec 2026 13:58:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c6c8b43fsm12258656a91.0.2026.12.30.13.58.42
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1c04a487203so16687532c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:41 -0800 (PST)
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id
 a92af1059eb24-1ddcca0faaemr6536702c88.21.1798667920744; 
 Wed, 30 Dec 2026 13:58:40 -0800 (PST)
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id
 a92af1059eb24-1ddcca0faaemr6536662c88.21.1798667919983; 
 Wed, 30 Dec 2026 13:58:39 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm99575619c88.9.2026.12.30.13.58.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:39 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:09 -0800
Message-ID: <20261230215713.2274237-22-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 21/25] packages: replace $(PKG)_DIR with @D
 where possible
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Gary Bisson <bisson.gary@gmail.com>, Romain Naour <romain.naour@gmail.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin.1998@free.fr>

Currently, packages that use $(FOO_DIR) (with FOO as the package name)
expect it to be unspecifically either the source or build directory,
with some packages even expecting that it is both. Because it currently
is both.

But when we introduce out-of-tree build and shared host-target source
trees, FOO_DIR will no longer exist, because it can no longer be both.

So, In preparation of that, replace all occurences of $(FOO_DIR) with
@(@D) which is always the dorectory that is the destination of the
current rule.

Note that in some cases, $(@D) is used as the source of a copy or a sed,
and expected to be from the source directory. This will have to be
carefully identified when source and build dirs are separated.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
[yann.morin.1998@free.fr:
  - reabse on master, convert new packages, drop old ones
  - add a commit log
]
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit a7e38cf17ada495c3abc1f9bbb377c883a9b4c5a)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/linux-backports/linux-backports.mk | 2 +-
 package/ncftp/ncftp.mk                     | 2 +-
 package/pciutils/pciutils.mk               | 2 +-
 package/php/php.mk                         | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/linux-backports/linux-backports.mk b/package/linux-backports/linux-backports.mk
index 8513a84487a8..e14cd4a1706b 100644
--- a/package/linux-backports/linux-backports.mk
+++ b/package/linux-backports/linux-backports.mk
@@ -33,7 +33,7 @@ LINUX_BACKPORTS_DEPENDENCIES = \
 	$(BR2_FLEX_HOST_DEPENDENCY)
 
 ifeq ($(BR2_PACKAGE_LINUX_BACKPORTS_USE_DEFCONFIG),y)
-LINUX_BACKPORTS_KCONFIG_FILE = $(LINUX_BACKPORTS_DIR)/defconfigs/$(call qstrip,$(BR2_PACKAGE_LINUX_BACKPORTS_DEFCONFIG))
+LINUX_BACKPORTS_KCONFIG_FILE = $(LINUX_BACKPORTS_SRCDIR)/defconfigs/$(call qstrip,$(BR2_PACKAGE_LINUX_BACKPORTS_DEFCONFIG))
 else ifeq ($(BR2_PACKAGE_LINUX_BACKPORTS_USE_CUSTOM_CONFIG),y)
 LINUX_BACKPORTS_KCONFIG_FILE = $(call qstrip,$(BR2_PACKAGE_LINUX_BACKPORTS_CUSTOM_CONFIG_FILE))
 endif
diff --git a/package/ncftp/ncftp.mk b/package/ncftp/ncftp.mk
index 4075449c53e1..1f33270adb92 100644
--- a/package/ncftp/ncftp.mk
+++ b/package/ncftp/ncftp.mk
@@ -37,7 +37,7 @@ NCFTP_DEPENDENCIES += ncurses
 endif
 
 define NCFTP_INSTALL_TARGET_CMDS
-	$(INSTALL) -m 0755 $(addprefix $(NCFTP_DIR)/bin/, $(NCFTP_TARGET_BINS)) $(TARGET_DIR)/usr/bin
+	$(INSTALL) -m 0755 $(addprefix $(@D)/bin/, $(NCFTP_TARGET_BINS)) $(TARGET_DIR)/usr/bin
 	$(NCFTP_INSTALL_NCFTP_BATCH)
 endef
 
diff --git a/package/pciutils/pciutils.mk b/package/pciutils/pciutils.mk
index ad32713d579f..52f92db78505 100644
--- a/package/pciutils/pciutils.mk
+++ b/package/pciutils/pciutils.mk
@@ -46,7 +46,7 @@ PCIUTILS_MAKE_OPTS += SHARED=yes
 endif
 
 define PCIUTILS_CONFIGURE_CMDS
-	$(SED) 's/wget --no-timestamping/wget/' $(PCIUTILS_DIR)/update-pciids.sh
+	$(SED) 's/wget --no-timestamping/wget/' $(@D)/update-pciids.sh
 endef
 
 define PCIUTILS_BUILD_CMDS
diff --git a/package/php/php.mk b/package/php/php.mk
index 3c56498d42a9..e46715871ebb 100644
--- a/package/php/php.mk
+++ b/package/php/php.mk
@@ -348,7 +348,7 @@ PHP_POST_INSTALL_TARGET_HOOKS += PHP_EXTENSIONS_FIXUP
 define PHP_INSTALL_FIXUP
 	rm -rf $(TARGET_DIR)/usr/lib/php/build
 	rm -f $(TARGET_DIR)/usr/bin/phpize
-	$(INSTALL) -D -m 0755 $(PHP_DIR)/php.ini-production \
+	$(INSTALL) -D -m 0755 $(@D)/php.ini-production \
 		$(TARGET_DIR)/etc/php.ini
 	$(SED) 's%;date.timezone =.*%date.timezone = $(PHP_LOCALTIME)%' \
 		$(TARGET_DIR)/etc/php.ini
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
