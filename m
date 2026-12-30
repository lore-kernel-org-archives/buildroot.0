Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB49D606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KGbWl4Xl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C64D80C5D;
	Wed, 30 Dec 2026 21:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AbbDDF3SLTu7; Wed, 30 Dec 2026 21:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 250C980BB2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667870;
	b=Mg5KS1tNHt97cWCIAEerb/m0OU45FD4OpfXU/BKt1nKDQyRemCZ42jWM/Us39gAhzonI
	 wTL0YvldZeX03luIO4T7vsK41P7JnyoMm+yY23vJVgdbu8QslVjhHhLPsUe+4SDF4FP9y
	 AR2w1gDAkgnnAWwdNEeSKKvYcR2Bwv+XEjy2Fgy52DJRSFobP/3oIrhJN3fhap/laf6w3
	 5f3CF8CvrBPDKxjsrlxzNn84jFoM6HQewxUamgOdbScaSoWrajE0/NsFoSgWrAuigMwm9
	 Bu56Yh+FR+NgM/lDqBuYiWGk8dsGzNhfBlR06oaw8uqaJRyOsRm6w2FFZX1uR18gkOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667870;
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
	bh=CGUOZDE8EzzR0HwaO5Z9J9i0ySaUkg42aUuQcLcXpNY=;
	b=tbN12cWFxHgUZ+72i0D9oK66OwXAQWvX2cOILDBGiNBqESGdOHOSw+KZcSkPUDcjHhfr
	 0YRHW07FWpERY6Ajd8XpS1/XRFoY4cJgysIirzgdUwstDatmZZD4x28H1TBiLRSwMPqEx
	 9ZerXQHAU3xuDMIIKQkr5yqH6XMENhc9Yyp3He3MTZa7jVlvq0Q4B89bwxeEPjIHF7W6E
	 Lh9g6veFFksR1ZL7EBeUIstOLDmfDt+EfrSDlLS5Fh8F8zYOR8pMVfEmlRUZhOCIEJDi8
	 1AF7MnP5dSOdLztTmDThnFPtnRixuJWxoMQri36fqnBscyYWeaGod4jR58I97XDEX6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667870;
	bh=CGUOZDE8EzzR0HwaO5Z9J9i0ySaUkg42aUuQcLcXpNY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=KGbWl4Xlp0BLK9BqUG3OSVzr3DvSw8SI8T22vKUkujzHNstsNNgpOOynqNb9JHcY2
	 QDAMK/YQBxXxyUhYV5/hbZgj/+CeNLTtkdlxxtK/XFBSniDgW2gRfmMFpoK1kzIcxb
	 vn0gwpaPPYyOhKeZslF2c6v5sdhZoaybdQh2ps+2+sh7jpklLARMrrRSpXzKcHX2x9
	 CFGnpqkMzqlJnU4YDdr5tMuA9ZVn0ZF+J92o8pR/tQvd1IPBqDvLHf5JviZUgFzKxX
	 6wSUosi3gl3CuaWb99A5y2MFbOHpLUjLnRoo470OpvgfLTNHFvWzVZqb+PmWqmf/XM
	 +sRLhPyts6Ixw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 250C980BB2;
	Wed, 30 Dec 2026 21:57:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DC4A33D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C21F7405C4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id owCA-7F_bEwL for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7EAB34051A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1263; helo=mail-dl1-x1263.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-dl1-x1263.google.com (mail-dl1-x1263.google.com
 [IPv6:2607:f8b0:4864:20::1263])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7EAB34051A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:47 +0000 (UTC)
Received: by mail-dl1-x1263.google.com with SMTP id
 a92af1059eb24-1dc305320baso2233146c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667866; x=1799272666;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2qfOMATkKsNYY6sAMUg0ucNQ93F98ttxDt3n5gVqw4M=;
 b=QtnJ3hgPbbZs/aTu+KNs9XwY0Mn6JUFNhqt/lTHl+6VrHdk9t55Poiv2/XcjRWX3r2
 4AKoaa/QAoW6MnW2Aa7sioyB+KPby7gIK92J49BPcQD16gXRab+lGF1o80x+zKalLIa8
 1U4b2uNIprge+YvJJnP4UXFPfb4l9P709CLqXt3NljJ4qOQAetn8od25E9rSz3BZUuzH
 m2NWJXWHVqzyVOtVdHr8Ls5ynYY32tfB3jdJ7x9zgtU7TpsHk1PDOicrD4TBs2cKn0SL
 LT6n0MQIDL+sAWo6ugoUHzb/GxSJ4cRbVQVf66qPAxAZTlmjZEuYbFQUEZe7POa1xeeg
 3N9A==
X-Gm-Message-State: AB4q+uFW+qFBH+MB5vAGj22z6sLO62Dq6qrTXW0u9buk6tr9u4ib3QZC
 7PN1S5fCF6JGa6E0zzrjrOr3qQdjAQOOJVv/CstBasrihSncUMryRF0XKCyU+Zn5WnGpdz9FGDs
 tk+JseQrsYIlxhoYSFMf1bsr7lYcnw2sXsQnKE2fm+JgrYPc4Xvj4hpKQK1FrJmqauJegZh3zlw
 f6efWHR4gdvuz1CB/B8Mgx/3nDrXUvOSEnxuhMwLmTT/QxKs+ZN0egCBpSW2+TAc4M0SjT8cKh5
 X6PA3Sh0JlEYpzX4w==
X-Gm-Gg: AZFdTZfeOO7+hYVV+jA4WjT2+gGH4nlN1/YiGSRP3wx6q5660SD9bAbJ5BT8hlfUZSH
 gTd9gmum/oZMhUrMwSX7ohZq5kAMGHbRlJreKG07XdgwRzYEmFmD+QM7oO82714ZC/1fAAFYsih
 bCX0krw9AMIVV9ip2LizkUlIhvNa4qTsipQ2rP1fDCFIqJzDA8WnVo1w8W+o3r1Uc0FjJRJCr07
 /6L5sX0OQ/nxNyQ/6n6qBwMy9odaB8wYuSbdS3pNgyaq8zkSXpiZwymkdr1k1H+jFGcMzwBCaKc
 cRgnY3jSDPNpD6gfeFxRQXeJRdMUW/3SbvBoHaGVde1S1VooIcvVk7Ka72N7ZLrd7MfMUUPm2tf
 tiV6EAq6/Rv1oPwr3jhSzeLp3C/93++KUn52V1VpqQ7+V9Zl9OA8r9+HdN0hLgHwBJC5Mam5Zmm
 hELw2X5myiLP015tb50P/9AT6bgtxsSgHhAE20ck81SJHluucX
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:f62f:962c with SMTP id
 a92af1059eb24-1c9b60cecafmr24992164c88.5.1798667865944; 
 Wed, 30 Dec 2026 13:57:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 a92af1059eb24-1c15deae93fsm1390811c88.13.2026.12.30.13.57.45
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38aa8523538so8424942eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:44 -0800 (PST)
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id
 5a478bee46e88-38b27880cfbmr36641132eec.12.1798667864155; 
 Wed, 30 Dec 2026 13:57:44 -0800 (PST)
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id
 5a478bee46e88-38b27880cfbmr36641074eec.12.1798667863339; 
 Wed, 30 Dec 2026 13:57:43 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm64404676eec.27.2026.12.30.13.57.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:42 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:56 -0800
Message-ID: <20261230215713.2274237-9-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 08/25] boot/mxs-bootlets: needs (BAREBOX,
 LINUX, UBOOT)_BUILDDIR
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
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Arnout Vandecappelle <arnout@rnout.be>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Romain Naour <romain.naour@gmail.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Bernd Kuhls <bernd@kuhls.net>,
 Maxime Ripard <maxime.ripard@free-electrons.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin.1998@free.fr>

In preparation for the split between the source and build directories,
make mxs-bootlets look in the correct locations.

mxs-bootlets wants to access the generated images, so it must look in
the build directory of each package.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Maxime Ripard <maxime.ripard@free-electrons.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit 23a452e42840d5536dc1a24cae859da608003e29)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 boot/mxs-bootlets/mxs-bootlets.mk | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/boot/mxs-bootlets/mxs-bootlets.mk b/boot/mxs-bootlets/mxs-bootlets.mk
index 6e63d345cee8..4905db7c8afc 100644
--- a/boot/mxs-bootlets/mxs-bootlets.mk
+++ b/boot/mxs-bootlets/mxs-bootlets.mk
@@ -70,7 +70,7 @@ endif
 
 ifeq ($(BR2_TARGET_MXS_BOOTLETS_BAREBOX),y)
 define MXS_BOOTLETS_SED_BAREBOX
-	sed -i 's,[^ *]barebox.*;,\tbarebox="$(BAREBOX_DIR)/barebox";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
+	sed -i 's,[^ *]barebox.*;,\tbarebox="$(BAREBOX_BUILDDIR)/barebox";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
 endef
 endif
 
@@ -84,13 +84,13 @@ define MXS_BOOTLETS_SED_LINUX
 endef
 
 define MXS_BOOTLETS_SED_ZIMAGE
-	sed -i 's,[^ *]zImage.*;,\tzImage="$(LINUX_DIR)/arch/arm/boot/zImage$(1)";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
+	sed -i 's,[^ *]zImage.*;,\tzImage="$(LINUX_BUILDDIR)/arch/arm/boot/zImage$(1)";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
 endef
 endif
 
 ifeq ($(BR2_TARGET_MXS_BOOTLETS_UBOOT),y)
 define MXS_BOOTLETS_SED_UBOOT
-	sed -i 's,[^ *]u_boot.*;,\tu_boot="$(UBOOT_DIR)/u-boot";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
+	sed -i 's,[^ *]u_boot.*;,\tu_boot="$(UBOOT_BUILDDIR)/u-boot";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)
 endef
 endif
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
