Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BCF606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 17:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f+5leiHa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXmU3mQv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59E2440CC8;
	Sat, 19 Dec 2026 17:25:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KT_8H_-Zdn5H; Sat, 19 Dec 2026 17:25:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D42E40C42
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797701122;
	b=XkBAKtKzds+voDUeOlzGdKLQjdi0d4JFmpW6/RhYfFnDiAPgtcXiX6sETHmo4krwHePG
	 5PAIcmdJ8CEEbkCgsFtussolwjhK8X7o2P/p+QfElELSIqsp94eOkGpf16GgbFsdx2uVS
	 W7fE5XSQSEND4HpFnVWBNDa6dtdiZUAOJXzz87Iphdr+eywRxCg1hpRIqdbz6ffjtt7bu
	 Pg9gpp6fbYeluoobgOvbub5uapR43sWPqA5wuoj1Vh4xhUtXLyhqdKinkKvUwoNc2dUG1
	 IaItovxfgepEMGjVmvqJw/hKFYA3pkGWOsXCP/nbCI35PKYBtac65cwURW9WpyM7O/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797701122;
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
	b=GvUGu8mwKJNkx0Go+iOB6WCMPc7fV4tpyjPzykdHlkp7YkKjCd53iZetkDbn9O0RkPmg
	 90+W5CTEMB4G3fQZVZR1UmUfT9GS5fNXTgHso1WY8JPgVsS9ZiXCiX83JnFLDQxFIlfv0
	 Q6aIR7mDG66NijVD+jefnG0TK+vyrpYmoM6hwhL1n7aQFcsOvn0PfNieMgfVzH4sEFJZ6
	 8nv2iAphMBC87gkfvyo1zTg5F6B7IkIKuROcPrlYP4KhxQyPVmcz/0m0cnBfH605qNOK/
	 Lcw/TZAxisEMQNnhEar8bu2xWyDDRQjBFSJ5ss0XhX9vgdIrstpB/XaUzlCt+4AZIcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797701122;
	bh=kiMN/DsqelM4CEfV1aqTYQ1I3nkECqAbBdxpBLJbqIc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=f+5leiHaTR52FTAn225J3izxOnI5pthS2RgepTifHyGqnfW0mlYsmYB4au/1GzBzO
	 qZYnBi4LycNQkoTxtOdYURUPd3j0GDxfCgvlrFXwBTL0z8KdC1+bSEIQ+MUBPmfJ45
	 elvO7zbChde4sOxJk2ZY98KiRY+g4hAKu7QwMn6+7zbVJxpJ2VoWTeDlKwQeLz+Wn0
	 TdcFoBEKTnvKcEn4oWFGfAT9eNRrgNkco7Sahbk0XvfHTleiioCXy00K/KBmnb62Gb
	 yMGbShOXVslbbvMKD5p0JyHIHRuWXtd+acV4zSy7AmR5HVIhKtaRKqAdwWPkaGfKZS
	 XE3HJLpeG5Luw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D42E40C42;
	Sat, 19 Dec 2026 17:25:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F74E1A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 35D0760663
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zu12U6BbqNyb for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 17:25:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 441D860662
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yXmU3mQv
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 441D860662
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:19 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3ae5ab4fcdcso28825071fa.3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 09:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797701118; x=1798305918; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qUgz7FBfhtYC+RlBlj0TmM+oReFTZLNVzQ3Mvvfmsd8=;
 b=yXmU3mQvhYK8Rb9gUfpV054phv7HiufwdNVf8hh/0n7QH0Mb8FgnX2sq9D9LNkbLfH
 jpo99pwkJX+OKA+WKXgF1k/ybfY33HrUHLxeuvF6wiE3EOVCBY7fSd17c5YfgY4YsoRh
 kN1IHfK0t3L1puKpK5DBVESA7D+Cpky0mHgkrndXTM4zxxDrc07QPeHmDFMtAwB8bsAK
 c13gxPmGMwA69CVKriFU6vU0Q0rLZbsvWjdNMT/SMQ0JalSJ3SfQ6V9PMNdKcFPiucfh
 aHiAu4H3vVINnnyt6fssl+tSYinjM3MiXADSV+psqjUwZV0Y1OYPeCqbfJyW9EjmUp3C
 7XnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797701118; x=1798305918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qUgz7FBfhtYC+RlBlj0TmM+oReFTZLNVzQ3Mvvfmsd8=;
 b=x9xKWH5y+E/0tbueRRu/AqLXdWBklPYK1vmjmgN7g5nmnKsW3X+e2rtVUX3wc9/xtR
 DOrU1rvxQdt4TBo/esFC0+lhKczyUxnuphJCKYlQ+kdv7ITbqfliWVbn0P2FPeI2Sirz
 pDoWmy+RmbsKON72R6O+oQBDqdOLHtcuRUPIc6v5tYqHmZ6CXrAzieGRgnjjOAc9ux1h
 s0t7hkeHvon7fkXPN1WzPdLq5soVNIOhvt7Gm2UbuovFdW1m2i3rB9YJWX2vCR6o4dSX
 8uMy5eGltnpJ0YjIKlgrtIdl7b7qIhOjURB3lQ3w5afk72vP0pYdT0z3UfJb7vh1lMCR
 AnUg==
X-Gm-Message-State: AB4q+uE2aVckfyJTY/XYh4iGm0H+XIGqX6lsHs8iYyoeNBpJKqNxNGlY
 I82ax8SqHY9RH2tPtVAPUwgEChgOfLSXTVQlK0JkMM2oYivDNlRWcSKSgmrMzJ9T
X-Gm-Gg: AZFdTZdZwN5PgBaRSTh79wtCXeyHQO20dBdEY6d9q5w21s8a496cGtFZK3xnR58Payp
 hYBqzio6BGC3tf0d+RyogOHg3eWNCez2QBvIOTF/x0OhC8TnX6pEFpx0O4vJR4jNgCcXZXeQCgH
 MPhm+KZdAuBKj1dYqS+qfW+uGMvOJ05hXyjF0vX8mcQ6vbp7pq44gb+Re0qF1zobBYIL8X7mSBI
 VL1pvxJqGgSfxa3g2sOBsFIkPixDxD+0t8U3m2KaXdY+JB8riC23fb8j/WyuGdOFqFvQO3wqc1u
 iVdxEAUPunI0RvFu34XWPfCizYtrmzCmA3em/JSnTHtcEute3/TsR9XCJWgOW7OqqPZQsPv2ZFx
 uAG760/YIRvvY4QpT5QJ35pC9gZ+ShFR9SMkuSUZzwUnDqKlQZQsVoArOLsNlvNyqhEXY3JGPDd
 sX+yd3nAEM1A+kpU8orlE0VcEiKwB7SPSXA6y2Y58sxz0aWJKR4cHbYOfcARyeaG9sKs/d7QcLx
 1Lrg3OrB01YMi0/Fu8jamW/Pk6Jp9/YAlyQyBMtNGgJ79HhNzcjw4WetlcQxXObx8HMXpKVmX6g
 YnJp6lo35ytaKhmqbZsJDZjDjOgfjhTCslvwzeMOMi+72o9zGITT/M8xEA==
X-Received: by 2002:a05:6512:1384:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c580acd7cbmr412090e87.62.1797701117686; 
 Sat, 19 Dec 2026 09:25:17 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be48b2ccb9sm6134461fa.1.2026.12.19.09.25.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:25:16 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 22:25:07 +0500
Message-ID: <20261219172508.2533307-3-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219172508.2533307-1-anykey196@gmail.com>
References: <20261219172508.2533307-1-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/3] board/orangepi/orangepi-zero2w: add
 Linux config fragment for Ethernet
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
