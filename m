Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196E8606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 16:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a5UGCIeA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVAqwB0L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB1A8821E9;
	Sat, 19 Dec 2026 16:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3J1kioo9eFmP; Sat, 19 Dec 2026 16:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 230D2821CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797699207;
	b=LTX9twGcH81oFJJHoPY+bx39So65e+59dD4LiQmAH6QK6EoBNTslwRIe19TJk3yFOS9L
	 f6tPoIU8J4tDrApySg0dr0hX2GAt/Xza4ndaJYjpGrrj/Cn2UaQiSW/9PP1M+G8IZ59aq
	 KK6JMv01E83kJKmjPDD4+/PuoK9b1kpi96unIEWt6d9zoFqLKF9VO0YQBCjxtMDYKP+Lx
	 13t4L3diwrwyacmR6PImS92+UlOUXcC2xwhVXaDJVXvmoTi/DTdMn5NgJ/AvEZHzY1CW3
	 ewaN5bRk/d0v7DAHeFvlpyuQV8DIwNieG+SCC+5S4UoOA2Gqup1Na3qCn2ZxRlkR4rA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797699207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kiMN/DsqelM4CEfV1aqTYQ1I3nkECqAbBdxpBLJbqIc=;
	b=n0F8HQug8cXy/XWPHpZ2JREUqW092i21r9gT2BCffvVVK4/FQdOs99lV6nGhmTU2g9RT
	 uoWyfxvKkZ3QYKZFDL+abF3V+RTxpIEjJIbZ8zte+Z9qErpNisWCuQnjzSOpcp6Ul7Jcd
	 MAdgIvL6YiGpIOTizJaC1u+4qLyUwsj6c1dHwzXqFXDRAwcKZhnxxWIliojzfyMhdciiT
	 eahK6sFrgsJu8xuAwjUtcz6oR6Z3FqF5hIFDKDbDnK1JHoJNbE2rsnYpyJNUnwgSfdwCF
	 ueRnkEP8UracrXJDYLQEPEg3QFV+rBP/JECM3HfNL7MeCizHdSTvA1SlEVimAgfB+lA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVAqwB0L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797699207;
	bh=kiMN/DsqelM4CEfV1aqTYQ1I3nkECqAbBdxpBLJbqIc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=a5UGCIeAJlDbE0QZVhY5vRs02sp5wv3ClLXwxwJNknhM+HaHLy3vTh3YHv70B7gXB
	 qBGM2VX0xb3g23UkdLmTYtwYKrCc4gCvfj1MVu6JIrMnnpW1tNSHDVA0UbsdM8/UOH
	 oNA9XinxJl9AXUcFLpv/rGsyxenlputsL71WTabJH/WYEX54Oh+iiKiJQTN8gtmmi2
	 LA0XcGlOh7SPI+du96IigzEjtyySLc4idhp5tIGb8w/L7NcT4QL2RJH2EKnTO/TyRC
	 7vWE0fJjEPjteCSdCJwBy+8+iYgj6WJlkQLNvD/WFX9WTYPL1n/V1hQy9s66O3LyV6
	 PoVBdjYUUuqqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 230D2821CB;
	Sat, 19 Dec 2026 16:53:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E168E1A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D15DE81F1D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mZTF1LskU9Pt for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 16:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E6D7D81F35
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22d; helo=mail-lj1-x22d.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DVAqwB0L
Received: from mail-lj1-x22d.google.com (mail-lj1-x22d.google.com
 [IPv6:2a00:1450:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E6D7D81F35
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:24 +0000 (UTC)
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3b22635df33so26402841fa.1
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 08:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797699202; x=1798304002; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qUgz7FBfhtYC+RlBlj0TmM+oReFTZLNVzQ3Mvvfmsd8=;
 b=DVAqwB0LPmCaJnfeSVVnuGylR7dvB+qjk3SjOTNKtbxkx/f8Lvwjm62pag4BO3qmzm
 UCbVLd3hI/eiw2zUNpr93fd1P1iP370znANIzFcftDr/HZVi4nZMdT/QnD7LcB+y8JZR
 uq1YR4XkaBbJU0NyFv+NdOH/ZkJ2HLrsKLYydVnOCQh0ceBJI0o8HvHqUAm1JX+qkVWR
 tg5QNmx0nZkeop/dGb8StWHPEwrIrtiDzrW2STE7+RJVlIvVHvjxswNVlQw+SOG7xv5q
 yEqyRyxkjodcLfgCLBy21jozSvTwozEhVSpZhmKqXI8HFU5oTiEI5oZDOy3DamjRAvHO
 T1rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797699202; x=1798304002;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qUgz7FBfhtYC+RlBlj0TmM+oReFTZLNVzQ3Mvvfmsd8=;
 b=2J/CsMtp/URanaZGnAwKu6KhSdlcAOa+Uyu/uaAqfv5KWO1RgxQhaOvHsFDtnX5a0c
 1Rv9aX+bCb7XtiwP12mkl91vQkI2obvdaRtl2nfeqW1mExdgTArRE0Ot1vwsZ/tU6W/n
 UNFO31fuTpuGvOk21E7KM0Aph0KalU0Q4tjXCzCc1RNO+4D1p0JaTm+PCopKaoapz7Q2
 gBV5qSzcEbf5KKHytTkCHo82UuwBF7lL6rL1R06/x+0opduUk5+KxUmh4KtpDccrfi0W
 Vrvu40x2zUBqvPwh3AuUOtOlbEbuHnkPk0+X0Gvb1OFfq+MQ7f9WFvnS1aNbS6UAbkAH
 AhCg==
X-Gm-Message-State: AB4q+uEyYKJdVd5I4/v1hfEj4G3cDYuzCmOo35o24Rsqz5cbKnQO8oZJ
 0S3mvV0v+5tzpHrvhFIn5zfkr7n5JZiTImORmfyupNQwHjPRsrt9ezxc1sKZdg==
X-Gm-Gg: AZFdTZfYRxUTTR4kPLihr0Yh71kLglIDancWgGiJg+Ctfgilull2/mraOLGbSmXx6jA
 GFZbSagdg6BCeoG4qSfqFlvuZqbmySB9Dwv9JZ5c9XVDQQsz39Ki8NoWxywq/HsKITRtso78jtA
 qvYBDgYUYP7cAbhlWy9Vfe8Aq64EkTEtLpbELQMkRBTee9nSiQuLBaokT1z0b3XUhSA+GKoxEzZ
 WQEw4q9rE4VpewQUPo8OlUkFP+QqA9DPCFxvlIfa6wgJcy75pohICALCgnXpFPfVC24YPIZVlr6
 Tw8DfKfJf6/HO5Bd4fn2L+a6eIluoR043YJiJ+Xe+S+FA4nYFm0F0mmvdKPrYyEqJrCwUIXlRlY
 2esPQeOPZrjavFN3FZvTxVdEP8dGehZaJWmNN/HJmnFhRNH42HZcvCudoJK6CZZRdnmur0qKxEC
 yXl/T9daz4fMBJ5VSX/Czfq1byT9pqOIPikg6TtR3iM8yXsW0v3FhrGT9FRpa7osN6WYlq2sIs0
 NlbMnxj5ZnkBIlASU3UPEEuH553MyPG3Tz/P7BQBQWYL7pPIAdOBYrtIo+GJ4REcjAO0J1gvFH+
 IKe85sg8u3DdTyS6+cWzVzakI4pDhZn+qdTMLvKcPU1pkE4UwfgdZ5Zhj0wBhHT9gM1H7N5vZJr
 sga8=
X-Received: by 2002:a05:6512:3d8d:b0:5c5:4a99:5f39 with SMTP id
 2adb3069b0e04-5c580a0cb5amr441519e87.21.1797699202229; 
 Sat, 19 Dec 2026 08:53:22 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea09de1sm451364e87.61.2026.12.19.08.53.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 08:53:21 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 21:53:11 +0500
Message-ID: <20261219165312.2490905-3-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219165312.2490905-1-anykey196@gmail.com>
References: <20261219165312.2490905-1-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/3] board/orangepi/orangepi-zero2w: add Linux
 config fragment for Ethernet
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Vladimir Savelev <anykey196@gmail.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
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

Enable the STMMAC driver with the sun8i glue, the AC200 MFD, the
ACx00 Ethernet PHY driver and the sun8i PWM driver built-in, since a
minimal Buildroot image does not load kernel modules automatically.
The fragment is applied on top of the arm64 default configuration.

Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
---
 board/orangepi/orangepi-zero2w/linux.fragment | 10 ++++++++++
 configs/orangepi_zero2w_defconfig             |  1 +
 2 files changed, 11 insertions(+)
 create mode 100644 board/orangepi/orangepi-zero2w/linux.fragment

diff --git a/board/orangepi/orangepi-zero2w/linux.fragment b/board/orangepi/orangepi-zero2w/linux.fragment
new file mode 100644
index 0000000000..91c5981f69
--- /dev/null
+++ b/board/orangepi/orangepi-zero2w/linux.fragment
@@ -0,0 +1,10 @@
+# Ethernet on the 24-pin expansion board: X-Powers AC200/AC300 EPHY
+# connected to EMAC1 (RMII).
+CONFIG_ETHERNET=y
+CONFIG_NET_VENDOR_STMICRO=y
+CONFIG_STMMAC_ETH=y
+CONFIG_STMMAC_PLATFORM=y
+CONFIG_DWMAC_SUN8I=y
+CONFIG_MFD_AC200=y
+CONFIG_XPOWERS_ACX00_PHY=y
+CONFIG_PWM_SUN8I=y
diff --git a/configs/orangepi_zero2w_defconfig b/configs/orangepi_zero2w_defconfig
index f532eff8c9..4a28540a48 100644
--- a/configs/orangepi_zero2w_defconfig
+++ b/configs/orangepi_zero2w_defconfig
@@ -12,6 +12,7 @@ BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/orangepi/orangepi-zero2w/linux.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun50i-h618-orangepi-zero2w"
 BR2_LINUX_KERNEL_DTB_KEEP_DIRNAME=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
