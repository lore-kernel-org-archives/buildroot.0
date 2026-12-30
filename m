Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE8A606A683
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QIG7V86U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D0F680BEC;
	Wed, 30 Dec 2026 21:57:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tl6f0tnXoQT1; Wed, 30 Dec 2026 21:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E3D5D80B91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667865;
	b=oZOLLJnfic2d8NJLmp/ZmxbII1xHfUwegah6LQ5ZQKDhIDhM07Dziiw6fIOHyQN5WNtL
	 ZBva30JVsftquyhjF+5LbyhDQm9o+xZrGM8A0BBnxulL2RJ4dlpRwLq3qV28qdpJc5pAL
	 1e6JCCYgVqAl91DntGxaYR/Q1mxsrhWSBAR/VcktLI3nKaCtGMHIDC7GkmDoJTFkRwVOq
	 WDjoT7YLWWxM2Uj3w+pOPwqpocjsLvGXA/wL/doOEObmTwDjslAipcOq2d2vNgQFBmPn5
	 0aGcboepTMMk3Z2NEx2pKGKBcIMt3qrNW/RudKOa/7HvYUvBglzEHge+2lJBiwPJiGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667865;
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
	bh=85sYKiUPBvlZW7TaVQmQhFd8f8SfPUCIGcI0xeKliUU=;
	b=Ms+4JuZaoIuV6o8jJo5R3QBpCRUiyM0khWPX1XCdRnxP8yu/8Nq5gq9Fih+j4ydZ07Hc
	 a6tqclxvF427m//3xxgEIdWhQKaWXWAfdIobvfsysN+ABkFfImoXU2YdYq+4aN5VxMj8x
	 lCXYSnPgsEFunCXpiR4GtfvkA2DHx52ODJRSdzM8LVQTRRg/X5evcs+Ads7uts9qOoaU7
	 Sh+BsRyTCn/yC2ihbqLDTWuFf14hiOj34+Ez9GfFCOIUsxA1+Cb5XQNJxIbLcTDDjTfiM
	 yDVKKSIhoX5/nDxG/CjvH2sNFLUSEdL1zFkn1KgIfEHO8Ikph7x0P1V1iOm+RPMEg7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667865;
	bh=85sYKiUPBvlZW7TaVQmQhFd8f8SfPUCIGcI0xeKliUU=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=QIG7V86USi1xwdKoDcUOJUNLnQZa3agKUACIOXYbWeGbCM6UAjJpGkdl4bk/nZXPS
	 FkpFQNudSaeDpcVu5fP7EZPn/nMjCgNLFuQAK6Hnah1U4dJwcRPUUoCRfoszx+T54J
	 0qxdTyzztDElAO7Us+gFaniExG2RMB6827pFhMFwXnUCD9eKKgPZxv1kQG7GbOGMyQ
	 fc5Sy3WIiTL8GDxCd9G3aVPMzCHG1dl1aYduBGhYRgFYNDJmUF35+9I+cUCEUDSNoQ
	 DUs0GP6ZWkak9qyQq/JMuSk70WxMipGlwkuTUMU6Qr5SzdrNre//RRhhBQr7RGlmO6
	 zltakTyKmCoyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3D5D80B91;
	Wed, 30 Dec 2026 21:57:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BEE6E1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B0D4F60702
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m7ttEJqqBErJ for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0D663606BD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::661; helo=mail-pl1-x661.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x661.google.com (mail-pl1-x661.google.com
 [IPv6:2607:f8b0:4864:20::661])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0D663606BD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:42 +0000 (UTC)
Received: by mail-pl1-x661.google.com with SMTP id
 d9443c01a7336-2f717c964faso61016435ad.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667862; x=1799272662;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZqmdIHfqXroLqofxD+dnYDdjpRpMHBqE8ZpLcfBeVQQ=;
 b=HbsGHX3hGUraPil35YvAq9/EgJlk2hsBo+9putf0Z8yOIJMGYhEcdfKr1Y+DCnTSip
 sBLpC79XxzU3JuiFcNXema178bbTuDJXeZEtHX7djhWWSF/PxTiit/1lvGF9u9MR6Y5f
 VnU9sY0w1gaQFgFQmdu+8w6PJJq/2atkLVotQ90B7rYwDvcbep2nQPCR8D9g/TMNgco0
 lSKhnChSUI1TOlI5/ot75K2HaSSa+5gRWj7rK4RJY7xE0vUfoP931qXOMoMsb19TF1cA
 0nNw2mgqz2vcn9JJxirl71FUv/zygKDnxO1nqV+IZjGNHA6Jp/feF+NijtJrS5nps208
 9iOA==
X-Gm-Message-State: AB4q+uG8ZiNquhW88ldoeDaeV7ZeJVehQAzK5nKzvxznUfcnPeU2aVi3
 VfXVSvDZgLRrqkqSKnNkJDpJhSZ1hh9IEEDRl3kLPb8Kbj50Ng8lYrccn7FMXrRv97+Ofx6NQFs
 WwBvYqk5thY2lKggksFeTKK09rHGKHy63VkD+QWi5bBhcmmCLyr86rYwFQWaDD1m3DN4uz2PCPV
 x1MnuiKDHHctM8i3yy0WMv/URdSqecxe4i32OKoyi/mAI7TkTRj0cP+B0xkhSJ1/DfQd2brYTcZ
 qkYlnnJJmzHKxgGCQ==
X-Gm-Gg: AZFdTZfGteCZsMF6o9LSprvlJeoDxPoiYSi/WiSPQSkPtCv3bjEVE8QcFdxuZSk+/s5
 zF5AviMrySs+LJ0TyX+hGX5gxDCgmvEAoWyY2oP/Gy10u+RzXO5DGIzWDSPgwMK9iHyOGuFB5op
 CVuIBL8xUD/gddgUepucJefC99wpQbQJn78lKoAmG4JDxBZgv7I8r0kHyxpSRMCPd3cx4hOlPFY
 wjLTwkF7MU5iF0FlwD/tr5IKOt2NubhvKurk69Xc31GtA1BQTq4j7T3qk8IdmTigzVZzSqs1G44
 Gt2k35EIF/aZpEKH7BxN3PeubF4nuKz4h9n9aYI5HdMoFoEB5xrYq5pPTIe4NpFEOYLHb8iZwU4
 FwC+Ei4EWsIEIc0/DYQwH/gKkNQNzAy00EidGDHTlszeEhZqsegPzrAgHd2mvKdQx86Vc6W5BDm
 dQNwukAf376/e0GncNP3DwDcH9DDodKnXB2bRn/AQMjEG2yPrq
X-Received: by 2002:a17:903:3708:b0:2e4:b112:14d with SMTP id
 d9443c01a7336-2f772383b46mr231370635ad.54.1798667862028; 
 Wed, 30 Dec 2026 13:57:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 d9443c01a7336-2f71f794165sm10572585ad.12.2026.12.30.13.57.41
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso10581425eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:40 -0800 (PST)
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38b278334a5mr41426712eec.20.1798667860011; 
 Wed, 30 Dec 2026 13:57:40 -0800 (PST)
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38b278334a5mr41426660eec.20.1798667859137; 
 Wed, 30 Dec 2026 13:57:39 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm64404676eec.27.2026.12.30.13.57.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:38 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:54 -0800
Message-ID: <20261230215713.2274237-7-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 06/25] boot/boot-wrapper-aarch64: drop unused
 configure cache variables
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
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Gary Bisson <bisson.gary@gmail.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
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
 Romain Naour <romain.naour@gmail.com>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BOOT_WRAPPER_AARCH64_CONF_ENV presets the result of the AC_CHECK_FILE
tests for the kernel directory, the DTB and the kernel Image, because
these tests always fail when cross-compiling.

However, the boot-wrapper no longer uses AC_CHECK_FILE since its commit
1396ef76ee6e ("configure: fix file detection when cross-compiling"),
which replaced it with plain 'test -f' checks. We have been using a
version that has this commit since d3c7dd69e56c
("boot/boot-wrapper-aarch64: bump version"), so these variables have had
no effect since then.

This is also why nobody noticed that the variable for the DTB is wrong
since a294a343a20e ("boot/boot-wrapper-aarch64: improve dtb handling"):
BOOT_WRAPPER_AARCH64_DTB is now an absolute path, so the path to the
kernel directory is there twice.

Drop them.

Reported-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk b/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk
index 75be23f24333..1f43540626c8 100644
--- a/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk
+++ b/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk
@@ -33,16 +33,6 @@ ifeq ($(BR2_TARGET_BOOT_WRAPPER_AARCH64_GICV3),y)
 BOOT_WRAPPER_AARCH64_CONF_OPTS += --enable-gicv3
 endif
 
-# We need to convince the configure script that the Linux kernel tree
-# exists, as well as the DTB and the kernel Image. Even though those
-# are available on the build machine, the configure script uses
-# AC_CHECK_FILE tests, which are always disabled in cross-compilation
-# situations.
-BOOT_WRAPPER_AARCH64_CONF_ENV = \
-	$(call AUTOCONF_AC_CHECK_FILE_VAL,$(LINUX_DIR))=yes \
-	$(call AUTOCONF_AC_CHECK_FILE_VAL,$(LINUX_DIR)$(BOOT_WRAPPER_AARCH64_DTB))=yes \
-	$(call AUTOCONF_AC_CHECK_FILE_VAL,$(LINUX_DIR)/arch/arm64/boot/Image)=yes
-
 define BOOT_WRAPPER_AARCH64_INSTALL_IMAGES_CMDS
 	cp $(@D)/linux-system.axf $(BINARIES_DIR)
 endef
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
