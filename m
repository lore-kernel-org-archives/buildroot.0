Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C2C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bo8WuHXt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fU4ubT6N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C225280D0B;
	Sat, 26 Dec 2026 10:15:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oZYCkZWkccEo; Sat, 26 Dec 2026 10:15:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D082B80D07
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798280152;
	b=eEUB0G8NpZuT9fF+UtWX6AiCbABw6hXKipXfh8Is3msKJAEuiLcZETZIk1Q08jqw/dVp
	 wvsIbfo1Wr6Yur0sAVQv0mbs1mgTLVOQHy9q09rcKNFT2qeO4g9qElHMGSt+RQQq6nqSS
	 8USqe+4SLg+480X9GWNsjmC+bww/9RElKiHXmTWA4szTObswfCpzscZlwo6oQOA56yrvI
	 s14DwwZ/Ku9MJqOO58tKoEKtnDujPame5kQGjjANcIj7ACi+7HHdVQoetQxEs+OWbUfEO
	 TlYAAODCpvDpKGyovqwTyuls1ZVhb9697hTTGcZLgjokk0iDivZsE++UmPBeivjHcwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hltkiqHfokCR7inVW0EVPehDWMCb/IX3qBinBZKfj08=;
	b=JNwknbYjpdwXUYUfmlEI3p79yEIUomiJ42JoMNOvCb7hdhb9haZNGSyUg5n1pKucs/YC
	 6x4ebiBLJJyqIIcI1zin1nBFnDYER1qjA5btS+ATFLrtcHUCSg3ucp+rD38yCVsGOCmYK
	 /6ntyoyC2cBPXbVPFDrxSRN3oXb+4MKeRavB8JRNMHqXTbPijO2Jm2gN0CCZAlUq3oxRc
	 ZxxYAbbkg0BFdCrq3S4EFXoHwDEgK4fNF75JYS6hnBsLEVxePOHoKcoyliVT4FIDKa42P
	 MROtMZIKBR4RJXd492N/Gc/cDzWmW9SaYD+6lScR2YGy7xfoucmCVjBJjbmtMBbj2Qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798280152;
	bh=hltkiqHfokCR7inVW0EVPehDWMCb/IX3qBinBZKfj08=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bo8WuHXtdorFdwAMs3bUXY40GOAKHxlg2miOuJdZ+zKBHJTArUUcQaSvDL3RLJA4a
	 Dpi7RVgsknAGkMdRY1Q1gcF1At0XvvMEBZlGc6mZte7IzgtkuVdTUHMWxtEmWqy7eF
	 Ebn2mlQaK8GxWDi8WXhNUD563u6nHOeWKBRO2PG25we7ZfzRMOH5zsUSBanLA3VFwm
	 JCSVU8Oj1BUM5+Su9NOma6OpbL2V0kbLW0xRmPfE4fx1urVcb2vEbEQr0Lc4SGh9f3
	 tK8oyXoaqvX9GF/we4yCCj12IvZCbdFKBvLylW939lRwsQunwqKCG9Gy00pDNyYpL+
	 b+nFQCmddTVVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D082B80D07;
	Sat, 26 Dec 2026 10:15:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E31722B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8027440668
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1I1yg3SBf30S for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 56E0B4064E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fU4ubT6N
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 56E0B4064E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:49 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso30286115e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798280148; x=1798884948; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2tnzoLtekCjzNSlTIQw2OJ/zglUQd1xwN9OOxu7UarI=;
 b=fU4ubT6NtuFH7IYOqkJJGiJO5v8nc6ni4qs2lYRsqZMoHfLv5qzCLGu5N4NtQ3Jxpe
 X2JQHW1UyG9O7fiquprM1bHm+DpjhBvNL11BMLb7kSFOMe6SxGwRZkkt3/9QQZFLjjD5
 6zxSWO8tntVJhsdJly3jpDW2kr96V4wEPb9l50uP1kuNBW4KvgLzTmt0PPqvIjCavdWr
 sFWvYhbufrkWul1PpekW5j0ygD2hDUT759gKu8eXp7d/ia6Aumlad/d5NJ+WW29me2Hr
 snpEd4+CoQjuanXsS2gBqLLJjzaVBvczrEeUEN+bru6TiEV8gArWgC/XTI3T9emHjWSf
 SstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798280148; x=1798884948;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2tnzoLtekCjzNSlTIQw2OJ/zglUQd1xwN9OOxu7UarI=;
 b=HHHkuz1QALl6HCseVTbNZIEFnyJ+7y0W1xcO18bV0mN5sGBWA688ddDE2QXZG9pQLK
 gFbD0vf83OyNAih1BUwP/hmrAQkfdfZQbPrOYGOE3l02+10/LkLx0ELM7+KgIu1U5O7p
 2QhiIw80oU9EHP/9SbFGYmKEKatRYdamMZGjxq3eKxY6BFwgdjCj80WJkdDYUUC0Edny
 nQMYDyarAxA8VRK3uWmjbhLCMS7F8T1s/zfhVDaKAFmg42ghxQV+XoDTdXLDywgWyg7a
 nHZr2hpalOtb6P3U4JqP7xErP6AWnuCcWu8V9+KHVIHD5tV3gvkq+COPnLA/6kmk8+VK
 9FkQ==
X-Gm-Message-State: AB4q+uGmmB/PVg+3WOUuzK8oFMa20oMlGn3qLntiQllTXnjcSPdLOLoV
 /gFAqN9y2m9eI/BBq+xmH30m3PzPuLO8bE/IStsqLA1UrTigC7lFlR4OSi4XGDwu
X-Gm-Gg: AZFdTZcO/Ejcv1w9UmbwBYomviJApV2x9qbNSe4lIlYJBjdK5Ly4+72IOMhVCZNDMKZ
 FZascGd2c0nZrsmsrni+tWfthv9zXglqT3NvlDZTCvn68xcfnCiWrnIU+hhEzayRl8MM5nM/bB/
 +NNAXaaItN+AWhYvS8UShH2VHvE86u3uv8IsA66/+jWS6v4F6CA+O578mCA+yUUDo67apOg1jTo
 MAdRRKt6mOgiO36/HZmOuxk1yVMbbiVdtdgYGJjX2dlvMVDBQLiP2UHOjhE0rzlc/XVZoIPq4Ez
 ED9DizJ3IbRHm9Uavu7xY5npfLtBLF24RWLquxrvGb5Iy4qZCirSKiemUt3OMnDP8tHUro8jbNB
 suqvI3sNEegkrq5Ii6Fmpk/bd6EtI2Qjl69DGYauTecD6o8wGCYmYNus/Ka//J/oHF98OwvtdEb
 WNTgqcIDqG+jlEfIztlbXVqBHrlqleL6dLH/3/kdevcYFndrwxi08CsYuxjGVMG6oDRnxQfd62F
 ssB0wRLfRVOcGbn+J2Jl4U5HsIZyDMnt/DRIakACfl1OXs2bGAAnh1IYHMI1AaoV+1ySs4D+dBK
 RkMRc0xM/jGuDA5SdgWk4gqNTVpQEOoWfVW4d+HmnaoDvDU2VKb1n4j7I6nK21HkkJd8LGl1tI3
 wiA5YKTr26bFuC9tTrw==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id
 5b1f17b1804b1-4bdcf8d6685mr238805975e9.23.1798280147984; 
 Sat, 26 Dec 2026 02:15:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm417583555e9.2.2026.12.26.02.15.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:15:47 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Edgar Bonet <bonet@grenoble.cnrs.fr>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 11:15:42 +0100
Message-ID: <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
References: <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 1/4] configs/acmesystems_acqua_a5_*: bump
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
Tested-by: Edgar Bonet <bonet@grenoble.cnrs.fr>
Acked-by: Edgar Bonet <bonet@grenoble.cnrs.fr>
---
Changes v3 -> v4:
  - keep the version pinned in the defconfigs, with the Git repository
    [Thomas Petazzoni]

Changes v2 -> v3:
  - none

Changes v1 -> v2:
  - collect Tested-by and Acked-by [Edgar Bonet]

 .../acqua-a5/patches/at91bootstrap3/at91bootstrap3.hash         | 2 +-
 configs/acmesystems_acqua_a5_256mb_defconfig                    | 2 +-
 configs/acmesystems_acqua_a5_512mb_defconfig                    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/board/acmesystems/acqua-a5/patches/at91bootstrap3/at91bootstrap3.hash b/board/acmesystems/acqua-a5/patches/at91bootstrap3/at91bootstrap3.hash
index 6edf3d3345..66cf9fd29c 100644
--- a/board/acmesystems/acqua-a5/patches/at91bootstrap3/at91bootstrap3.hash
+++ b/board/acmesystems/acqua-a5/patches/at91bootstrap3/at91bootstrap3.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  5ea2a8fed1ba0024229c6f6d77176679e1b24791bdbce8e285634013d4a93551  at91bootstrap3-v3.10.3-git4.tar.gz
+sha256  18d8dedc0f27ec6506044b26260f08cb406c621e90b50acbcf847db8563582a5  at91bootstrap3-v3.10.4-git4.tar.gz
diff --git a/configs/acmesystems_acqua_a5_256mb_defconfig b/configs/acmesystems_acqua_a5_256mb_defconfig
index 5b31f4c692..9b23bbaac6 100644
--- a/configs/acmesystems_acqua_a5_256mb_defconfig
+++ b/configs/acmesystems_acqua_a5_256mb_defconfig
@@ -24,7 +24,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_AT91BOOTSTRAP3=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
-BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.3"
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.4"
 BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
 BR2_TARGET_AT91BOOTSTRAP3_DEFCONFIG="acqua-256m"
 BR2_PACKAGE_HOST_DOSFSTOOLS=y
diff --git a/configs/acmesystems_acqua_a5_512mb_defconfig b/configs/acmesystems_acqua_a5_512mb_defconfig
index ed74dd30d6..a6f09b1dbf 100644
--- a/configs/acmesystems_acqua_a5_512mb_defconfig
+++ b/configs/acmesystems_acqua_a5_512mb_defconfig
@@ -24,7 +24,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_AT91BOOTSTRAP3=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
 BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
-BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.3"
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.4"
 BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
 BR2_TARGET_AT91BOOTSTRAP3_DEFCONFIG="acqua-512m"
 BR2_PACKAGE_HOST_DOSFSTOOLS=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
