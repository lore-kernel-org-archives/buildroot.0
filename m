Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5DE606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 17:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rmaKMqh0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uF2DR4Z7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B83A38218C;
	Sat, 19 Dec 2026 17:25:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nzvI2QIowste; Sat, 19 Dec 2026 17:25:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0DA9821B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797701127;
	b=fTmnaRUBxKVy7PTty+DeytzMkBXE+6bwoQTbndwV4TxaAVV7mimg5zXj/02wGD/XPgRf
	 9AdsZxPX2arrYMMV11zVJSWOsyFv7dzXrMdV1bgbz4IdKh8Ava+AjvncCNAoUdNfMom/w
	 GZxLZQl3dmGX85RpLm/IO7Pe7QQRtEjgqJQekEu2oFmaaVZJ/n6n2y5S0T8OwNTDx53C4
	 O2Mvh/33s02YhjhhLOJOF1o5Nax1chh9FKGfO+Kxyme/Udn4AgnsQQcT+tZKNwhtQJazw
	 TNzvc9vMtDgB0maJT2ZVcLpwPCijfxNUA+FoUCntPyfgy3f9qV+kW4tMt4r0in5ofXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797701127;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=N+uEGNbBmuT8HyV0sP+9jrFxs33kE40f+cW8oI4Ltew=;
	b=axa+SXTEBdNee1TsdAc5jRGD/BwfOgfN2R1D9QnQ8CxUczDT9kb1/rU4XknEvLeWoZcd
	 2DWBqvCXn3LEDq6Bpd8W9hWan9cdC8d8kYwuzJKXQYU6fHAZJyCMu+EIG2e5RKiE41Apw
	 IRU2pHrmicZNIkclAKBTTP4WzJjpTelXwyI8L0qIBYwGpI3UilDQErw8nr4QiYCc2HheT
	 BvyIKAnYhINRrIeT3bZiwmo7bGkEmClN89TQZ1BFIeOBt7/u2igZfGIvrY6wOXuqGQ6TR
	 CRSyVxh1+NbOePdllw51eZ6eNFr+EeDK2aokQdY2lXfV92IydzxmSqc+qyGAm2ENBzQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797701127;
	bh=N+uEGNbBmuT8HyV0sP+9jrFxs33kE40f+cW8oI4Ltew=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=rmaKMqh0RLnQRx9yyGT133SselHo7M6sCuf+6F7hz6kcW2RCGEKoO5zWeUkv9BcMF
	 91Rg3muPzT76F/WAbqeqIJ5pBfoidJmOnB9gl1te3lHDE20oiAvqIVRNVEiSa3/GCE
	 iu6Y5i+PbK4Kwfei4GftmM0kZEvLjiauSa1tEmFWbFRP+/b04maezCuW6mn79Vqz4F
	 3eX7Z+45nqY1QljA0VroeCJAQfQxnCYvBjlJmN5bF3k4XmLae+XrpLiu54E1MJ9Ng0
	 02U5tIX08zW9UwPp3ECSURMzCM6+kHOi6/Sflx46XC0Ijr54L7KI9ed1KqST1AStWB
	 /Qpax7X5N6D5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0DA9821B6;
	Sat, 19 Dec 2026 17:25:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D356C6C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B93F8400AD
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xbHpRrSEdJm7 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 17:25:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B5D1840063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22a; helo=mail-lj1-x22a.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uF2DR4Z7
Received: from mail-lj1-x22a.google.com (mail-lj1-x22a.google.com
 [IPv6:2a00:1450:4864:20::22a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B5D1840063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:22 +0000 (UTC)
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so29086991fa.3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 09:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797701120; x=1798305920; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KHiO0u1QJTE3418ahjhoUpYmiiZkPYkmWnAcil87bxU=;
 b=uF2DR4Z7sbkkWhFouQB0GSi2JnqJ+2tJLA4GqAObWS2vitfBaRLwe2onmlVCoZ/uYM
 OAb3JPGZRpMAnpsyPKulsTRQ2l8ANbbaay+KejlQB8dXnqKNsrVKUTJKJl1jA4mCkBFn
 qD1cFNIo6r6eJI8Gqw4NAvzoPOx5xMSQecbxdRcphNkgyNcFakF/Q6Ucqv+S+TDf1/cZ
 UWJ/mBEuaLxCMNgEO30KFaZRUzplGz+LNPwyFQ5AhH7MvIsFN8zgvgQIdtztTQr+0MKX
 Hga+/kTygFCcKytm0TC5UQwjt4uiuFnlZvOY2aBEkr7lu6U+WPje3siVhhzUGw6blBoY
 ZunQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797701120; x=1798305920;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KHiO0u1QJTE3418ahjhoUpYmiiZkPYkmWnAcil87bxU=;
 b=GaevyckbnmIze9txnhOmt8QeWHzhMm+T1Vk7Fkdd/tnyPtlSzpy2wbwsFdqPHABHXj
 KEkPUus/oCglCn+bdRf+LhSqtUbcC76qc3fE4CqpkN07RkYVTwTuLFbTvQIX8kfdZcEc
 iydJg2DRo21vtBWzrDuYFGq0ESyyk1aEjWZ+2VTe7PUEHEQ7MBcdyOJA7vZwqUYjyTSB
 BNGioObKmZmGAqW86sBDQzkApQ/DAfi+ZhhaH5EXg8kyFLQpLgSWJBghzUwYigQXMQ4i
 I4IF9qL5dCLcIU2On78JKx1DwEr/Yj34+BdFMpDsO1RHOY6W/5ppBK/Fx1udWk0zRgVR
 P8aA==
X-Gm-Message-State: AB4q+uGaVMr2OzhxKm3h6qpLlaCfDthwdscC9wcQe97wD2wEWPC4sJWN
 79nq3jq12G6f52/sK+dERgKWTbJtgZdo/3Dlo0pU3s6wwV2HO6DR0WQfGNQH+/qP
X-Gm-Gg: AZFdTZdDyaAW2TEaiyGRVmsNsJXP2lm+2NctNUrJ7t26lqQiwlIV30tA5QVycUmP4LD
 TZcPbRB3Lx88zsOaGOdtqXaq80HVer3JSEMDhd0XagOFhBAQ8egT+Uw9mKBQ2TV7LqXognabIa/
 P0BlN9IsjinrAWscbdL9oFcuyRLdgzL0WyBRFXvQKPfAYbxzJMjjnXFluUVm4ZNBixIUrUZ4Fu/
 8ak4Ku/HWL/Ihi5vr+RDMXc9rDe3FMo807J98e+xW9zkoOl1wlZ34JS2dUmXTh91+YszELhBMWc
 WxNc0A6oETmQbGbmHXBct0kUBOIPoruNdTPNUdleYV+AUmQwzP905eGZFEhabf6L5n1snQeSvom
 tzYCgoIYc2tUHXbS2ImGH8eJxOcNsQyGFr0x4M7WrUS+DUbqRBOiWNfS+42tdrWCGbR2NJhpRD9
 IRazRrFdcvpd2JhwcTQ3msWSTpOsEDMLFIUQLv4mOgXgBwE/Mq61nTUupA7/Ny5DIYcnpaZGHGB
 YGwcF+r51CPHsYAbv7R4rQzekqG8hjx/QE2Am4JH9M8qJQpS8SffbgYR1SJYoQbRa9LDz6lg2xX
 5ldjKDy8jLjKNH1Bp9tJaPrbJ+M9eeXUnUsFMYCYmAWB+A6jiIrmuGx+xQ==
X-Received: by 2002:a05:651c:1601:b0:3a9:9b74:b035 with SMTP id
 38308e7fff4ca-3be730eb06bmr4355131fa.10.1797701120318; 
 Sat, 19 Dec 2026 09:25:20 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be48b2ccb9sm6134461fa.1.2026.12.19.09.25.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:25:19 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 22:25:08 +0500
Message-ID: <20261219172508.2533307-4-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219172508.2533307-1-anykey196@gmail.com>
References: <20261219172508.2533307-1-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/3] configs/orangepi_zero2w: enable DHCP on
 Ethernet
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the Ethernet expansion board is supported, configure eth0
through DHCP at boot. This matches the orangepi_zero3 defconfig.

The expansion board is optional; if it is not fitted, eth0 does not
exist and network initialisation fails quickly without affecting the
rest of the boot.

Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
---
 configs/orangepi_zero2w_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/orangepi_zero2w_defconfig b/configs/orangepi_zero2w_defconfig
index 4a28540a48..8dc752da73 100644
--- a/configs/orangepi_zero2w_defconfig
+++ b/configs/orangepi_zero2w_defconfig
@@ -5,6 +5,7 @@ BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_ISSUE="Welcome to Orangepi Zero2W"
 BR2_TARGET_GENERIC_HOSTNAME="orangepi-zero2w"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP="eth0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/orangepi/common/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
