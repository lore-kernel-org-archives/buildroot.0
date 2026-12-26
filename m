Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2836C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n8KF8px6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIA9feUR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0004560617;
	Sat, 26 Dec 2026 10:15:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m2UWbyPVvVnc; Sat, 26 Dec 2026 10:15:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1270D6062C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798280155;
	b=naPgwgTWJIxytAknwoC0xJEPKpVMjIdQa2NMtZTIVNo9dEAHraUNdSg8immq0ZZsXtjO
	 E6A4adEB6eoQ1hLKA8xyHXPL9Jpm9el7foxx5KwCpxYkVcR14aykUow6zYoQX/0QUCQbc
	 2enUQYIKRBIF1muYpq6MhFXaqZBE3s/EkuWQjVrikcJXkViRf/n53ImdzJcdcJs3ct7ab
	 3ub9kOi9G4ui0Q3CrvCQdzXdpOmvxPIkBa2MkkLTGHsbjCK+RCxVxTRb+SqCJ+BDU+sQZ
	 np2KxPz0jUDByILrhstTw/nPVTjnR4xWEiSrbNZxPCyZwBSM1+7xJerVFT6cme5pfoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2HOeVQlyddCOPvfF+1o4k8Ye+GMYoj5R4b3+dRuWRJc=;
	b=UxvHD9vy5cSn+6acdCxEQ/8NgWIRuDp6ePrvlS9IJHNNgiZXj5kHCRCcwiSgzYljKEFs
	 WOto9iv5kFHBcZbhDjAxNyeg66NNzST0P6HuYz9LXOzCoH9ro0eNVUj3dVRCgJtt7dYPL
	 OC4elhsx5ZPOUOMMhssMDDUKGEx0paeD6QaHh8aiJ04lXkCcckJg7oIxsxBBz5W3FU8ES
	 UA9RNjn6z8EoGFAmOESE2GFNMDVpgiL1vZCXDg17HQLjdjYtvRIE5al4fxD0ZNG00Arha
	 AZCWZN9QbFY+Sgqtbg8ArCakMn+bPfhwy/SzKTPa13JFnLxLJHRocXmEYVhRbGRWmQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIA9feUR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798280155;
	bh=2HOeVQlyddCOPvfF+1o4k8Ye+GMYoj5R4b3+dRuWRJc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n8KF8px6oadqc5bRS2IAA7IFfw7T3eClPzPUlxUR77ESet59SRTAmwXQh+5/Xemtd
	 4SqPQ5MkoSWLgc7LtjlDneham2bbDUxYvhWw5OyOUXtRmx7/Bzm2H+hzQesIwETeP4
	 EZv5V96fERYOw5kHrJfY1tLimrpR2+PtxusIZ9xbPgwTIguawa1SDG9oZo9Q7kQImy
	 RrEzbhuNQpfwQZQSwhHNd2xXjnXhYLf3yj0RxkCD6EcMlnnnLB9SqMMLE2v0VB7sUL
	 YkA9EkMFvvkJ4sTBW0/9uXl7cKG/yGzP7XbkyvBA6RulCACwg0uEsjsYn3+nWlpeVt
	 rUnVlpVyIdeLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1270D6062C;
	Sat, 26 Dec 2026 10:15:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 90B67D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7666860617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ax5S2IZJb_jL for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:15:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 627F960616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fIA9feUR
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 627F960616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:50 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so26485765e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798280149; x=1798884949; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f57p2Q9a6xXh6Tl10FZQblH0scAW5a5TfOwbAOR/de4=;
 b=fIA9feURpA5tdfCLYUM9Yn9XBW9AAQPZ6QVS48DkF/68Uof59WsZ3U4gK5LDG070Ht
 eEB9N+vbcCfMJ9iAUifCZwZX1CBnVldUspMeyQjuum/OTpDHxP9jSvADwpdXPeBQ399i
 dhmGiA+ZtZVhM4+esZeiLy4F7sigJ/70uda2C9sNhzmK4jWyZvtv5zc3MME5WhrlKm0V
 KabKjzuf+PmcfDdODDoAC6UTSKzlf9KQltUtoVLWE05m6ikxhOd/8L0/STKWY/ebOW37
 chgeEsdMQxilzNkZZOa5o8UDhka/qskggnEf9WDHFphLcRu8jgWibCVD0qo7ROFpzyYC
 DMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798280149; x=1798884949;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f57p2Q9a6xXh6Tl10FZQblH0scAW5a5TfOwbAOR/de4=;
 b=MG2SlLo+0YafEPgncpKk9zBwpJBr3gwbbBp7qtVRAiIEJ06Rbt6vjFIqkaOA8c3UBt
 AHZ0BtRmhkj+/XiJzDQSlXQOhfdNnkMjfhp9X0kzRzaCEZtQqi1tp61BLSsxfZbFDK7f
 avPS/OPb+TjnucunC9JvIOSkbJKl+cebYodiK1zvkCzCZK4ufevgbSQMsUxuytWEPDYG
 z+qRjgnWieUtZVF8Ar11N3pvMM4BUE4uWrcgHimBHsWvzhlMzlxSQE+rozbvwtSNc7h3
 VBhTK+Kdh9n2F9dr+vcNtQo1f2hjQh3eD+eqXizzS9ZWrbOb1oh7oh7p+0bxZsewm0UF
 TLOQ==
X-Gm-Message-State: AB4q+uEOTg40ckt2qXYDyRGXse/MqBgnNZR6dLqWWoqQzAxxNhQ5T/5N
 5DpNLXHBPKkLtWqw5xr0IcXFbo0x+WAXI8cj0dlvNvJwnklrkvh1Imt7HHbNgtyF
X-Gm-Gg: AZFdTZfGIaoY56f1Ba3rUVxHCOZpkLkxq6DFDsgkeBkRcdCMF3oWk/zDNGO0nRUrbIX
 EII16dHqhSNzcn4aEDb5aWPTd+yJEY2ZHsLNP3vHtK08YVkiT/7es4VRKOa50oElFzQms28pMYK
 nuJixzvpzD0QuhRP+/f5kqFKFfplJL3BaIBuqvWZV4j8Gh60edPtNugEAi7Dz3ZGl6BTJn9MF/8
 HvTnKJ0hMsY+rMwAwugyWHWusW/mn9L4eYDtmZ7/nZbL8kYx/lTsSNEF2W7zjJmbyKZfetwOaWQ
 3bGSU7kzJsMRGpAkVvctllTclSmvPGq7SKBJ6tmO4p0rxZV0IH935rJt/R1c1geiWA3/tgaV0gZ
 haVxcwhHw1VV/gVmuU/7o2uTg8p6gRb6f3iD31PG1FeojHge4ij8PuqFV6glETXRJeVO7JuubDN
 epieWjPFbjxFxuE+OT7VW2sQg07ZFKpEmH0qbFPr3WOQ0C9PHorw6sOguq7SDjzvHazCnr4a1md
 MetPGubBSPKJ2u05OQTO0MlVIrxLaGLAlKy/+Six3MNC0l4P8ZqUxmSiNm6IR1cIOTPvEtn5+0i
 STnLrCo6jc04WYmO2mqQIQydLYOiPNXxYMwwZ7vkQtmx9V7Ts4nLwi4EVvDJSy9K+zDDtfKO
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id
 5b1f17b1804b1-4bdd5cdbed0mr141737015e9.14.1798280149030; 
 Sat, 26 Dec 2026 02:15:49 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm417583555e9.2.2026.12.26.02.15.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:15:48 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Edgar Bonet <bonet@grenoble.cnrs.fr>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 11:15:43 +0100
Message-ID: <20261226101546.1825605-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
References: <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
 <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 2/4] configs/at91sam9x5ek*: bump
 AT91Bootstrap to 3.10.4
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bump the pinned AT91Bootstrap version from 3.10.3 to 3.10.4, the
latest 3.x release.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - keep the version pinned in the defconfigs, with the Git repository
    [Thomas Petazzoni]
  - rebase: the *_dev defconfigs are gone

Changes v2 -> v3:
  - none

Changes v1 -> v2:
  - none

 .../at91sam9x5ek/patches/at91bootstrap3/at91bootstrap3.hash     | 2 +-
 configs/at91sam9x5ek_defconfig                                  | 2 +-
 configs/at91sam9x5ek_mmc_defconfig                              | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/board/atmel/at91sam9x5ek/patches/at91bootstrap3/at91bootstrap3.hash b/board/atmel/at91sam9x5ek/patches/at91bootstrap3/at91bootstrap3.hash
index 6edf3d3345..66cf9fd29c 100644
--- a/board/atmel/at91sam9x5ek/patches/at91bootstrap3/at91bootstrap3.hash
+++ b/board/atmel/at91sam9x5ek/patches/at91bootstrap3/at91bootstrap3.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  5ea2a8fed1ba0024229c6f6d77176679e1b24791bdbce8e285634013d4a93551  at91bootstrap3-v3.10.3-git4.tar.gz
+sha256  18d8dedc0f27ec6506044b26260f08cb406c621e90b50acbcf847db8563582a5  at91bootstrap3-v3.10.4-git4.tar.gz
diff --git a/configs/at91sam9x5ek_defconfig b/configs/at91sam9x5ek_defconfig
index 246d34edef..bb088fff87 100644
--- a/configs/at91sam9x5ek_defconfig
+++ b/configs/at91sam9x5ek_defconfig
@@ -15,7 +15,7 @@ BR2_TARGET_ROOTFS_UBIFS_LEBSIZE=0x1f000
 BR2_TARGET_AT91BOOTSTRAP3=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
-BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.3"
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.4"
 BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
 BR2_TARGET_AT91BOOTSTRAP3_DEFCONFIG="at91sam9x5eknf_uboot"
 BR2_TARGET_UBOOT=y
diff --git a/configs/at91sam9x5ek_mmc_defconfig b/configs/at91sam9x5ek_mmc_defconfig
index 4c2a6255bc..b2270223c3 100644
--- a/configs/at91sam9x5ek_mmc_defconfig
+++ b/configs/at91sam9x5ek_mmc_defconfig
@@ -16,7 +16,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_AT91BOOTSTRAP3=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
-BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.3"
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.4"
 BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
 BR2_TARGET_AT91BOOTSTRAP3_DEFCONFIG="at91sam9x5eksd_uboot"
 BR2_TARGET_UBOOT=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
