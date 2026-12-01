Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0D4606A334
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fzEUx6by;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zsj3CILv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0643380D21;
	Tue,  1 Dec 2026 14:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kw6p1qNkoNSd; Tue,  1 Dec 2026 14:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34D6A810E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136673;
	b=Rm3oPkHrh08GSfRp8bleKh85oKDQWxMNPyY6ByYuYmW8RQaFbUUaiAT/FSj+HFK3qI1K
	 kcctqdy1uQBt15pq9vLfTxm4JqP091H/SCClUwq28IMcpE8/NG+er8m2Y1ry41RIS2QOP
	 aXuMPcBbt+fT/VE5GaTH81n3q0LwMqUVPqoLt0++F3HgsWU3/JH3F2zYZnN0lnBl1qASL
	 FbV0bjgsw0HvgV92Ug1OY36nilNklWB/occWd9KpgYIZReiWTVMhqFrq8ok1ApVKoABrF
	 Y5l7lHl0qyOh36zNDk69m+bZAauclyqSbivYQqxLj1LXt6W/BrPCbQoLZtWghzYZObw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8sso0XTgGuJ/hug1T55gMOZPe095QddHHkpLoalL4NY=;
	b=S/hTIx8Uynpn2QkLpdU2u47+hmWey+VD85g/g/uUD2ixL88yMLshBmlt59rbUkpFPfFd
	 PYJBHj/VqERhyzljL/hW2uLaHjVDaSVt5nTRaCxZKx0imQ5SqpVUEyHD70aohn2xvvjGs
	 UHiUWLIsSJudMe8LJL04vF2sLqqKJcJnSRkKRQ2LdXjAaW7k1w+DVUnlo+JWg8zyyjc+p
	 EfwjQegH2WMdkWI9ylOCLLon3Vj1J4JfxJKJrh5jMmRc5YOtBeuoat69rzzcTPb3pxk5h
	 sPNSj5q3OtYRRlH4whnCYYXvZs51airn2VxRXs2JFjxBf3LfLs1/akr5gwlwDhLkU/A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136673;
	bh=8sso0XTgGuJ/hug1T55gMOZPe095QddHHkpLoalL4NY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=fzEUx6byKuqAwyiNb/s+FQ9fv3CqORCCEth/ilBOLS1F97vbYo9NRbMSrHyY5GHDX
	 W2WDVapa7ZaDiTrg7q9BTZOlZe358DDR1stsGffqZvEOYGGRI+FQkPRImHeoMQYWGA
	 QMYkzL9ybY8VutpSIOCfd75mg2pd8hY1mnh7YtB+QUSaBf5NIjACUaWUwFz8A2/lWi
	 FDrpxbUXJrbu07aEM6+yJBtHs6OZ4PJkPjCf+Wiwyf8TkVtzF+wrxpcCfW2ced3z2w
	 vPj2NoWboVfG5H7oq5ms9U3czF22CfvAYnaWYcvLYjf2AZKC6TLs/YYFvxuOUwqByd
	 pffiJpIW2ICUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34D6A810E4;
	Tue,  1 Dec 2026 14:51:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F48A325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E96BF40611
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jJ2LCuNlCLGX for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 03ECC405BF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Zsj3CILv
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 03ECC405BF
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:08 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5c14f3dab0cso6939154e87.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136666; x=1796741466; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bQBK9Z6PXWq3+WGjJnsJwwVhAe85mROafgSjeYngfu8=;
 b=Zsj3CILvtU16U2qA/n7Xvdh6k6axIHRVn1woyiFNnb0186gUmJFOAbhIu/ACVNwlOX
 G7Il3XY8rAgmhkQrePJ1LSWtlWMfvBA/TxmSnCqYO3JVxRKzEE40DXHM/ptYFyhIEuNZ
 asI2GtBTfndtXg0fdqLSnwYLRzZYvDHrDfMKZTYsg7bVAzuW3cBFDcYuJIwxK7+Fsgd5
 pax6+2x/8oA1+RXjIdreks3lkYp6oPJbgrcZ7txM8WoveVkMEiIv1qMFhgcvrvECDGdr
 AjIkD5LfHdaQHgSxtawYgEoiMWd1xOmA7YwTnCdxdJgH1dtbaeG8cSWz4piUro2B0zu0
 rIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136666; x=1796741466;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bQBK9Z6PXWq3+WGjJnsJwwVhAe85mROafgSjeYngfu8=;
 b=eJoqkyPIC5nc7M3LJQ0uRr3+CH8hHOX3/sx/yIrDrrJyr60PhnM3+9ecTezk2sVBLu
 /csfo7iADfVdJFhj7gW77I53l8s3oze7sKLxlJaq+EweJ5nSvjJZaoCQKQppTj7vzWXZ
 i143OxpzxWAkznsBIqxy++B0vnFuj6fDptpZtvhTL5lbaOJw5VZOz6pCeeLtzXSy6pPL
 bcLiF7/BasJHNDkQJbLQrQ5taBjskre22VJB8m/A8624m3MuFKBgDZ5UTE1yDKU3+Lw0
 o3zY/y5xPw5sbxSunxakLzfFO9n9Zp155c5+jqfp6VlHYFDjwSBggi4/VA0tU6mu9WLJ
 rAdQ==
X-Gm-Message-State: APuU4Z+Ybto4D+UZtWp1lJX0/dzKIH/8Tr9BzefPoSxKzz0lqnTm7/MC
 HY+9oJ87/YsZPUrGEp9MpcyRyrzx56FtwfnXwffkIh40OzrIeqC2V7YPwUb+Aw==
X-Gm-Gg: AZFdTZdsVpDH9dbP3t0KZh9oTy+tOfkvuXGS8XSUP7HrlGraVioxuqRAYZ67cKFWWek
 Xdd0r0SCB6zPRA7Z3lCniMfWpeyUKf/k4ElsQ5/blaczQsFePbbvCvEsn16ywhAXbH94P202xoU
 4nt5eRIVIduixgzmwqQguFyP8oaL6qawKLK8GwRmQdZEGYp/osq/qlB3vExXZIQ0N5eNbNK8xRB
 3oAxmVwCqyKK5T56t4tvG6H+ruqE7rj1OUfDhvHyeCOHmojVd51MYpEdQeMsIO/b/iiw5ILijQq
 txMJsWwgdVKmpNLXiuOTWx/tiKwSUaNdlVIUAJeBxBa54vJ9u9cdBT5FZTXDQxJ+u2YLiPHWWee
 W8FVthxKtNo8UIGsGbcc4KD9h0wlPmBrrWkk3gwbYHDHvD8segjD7YAfLIDwXbVLOoiVvLHTVZP
 qIL4yOPOA4RtrkhduViKBIUGZC7/Vkr263jEPJ1m7xORhniDQEYUayfE4VAGBAc4NfklmwcWf2p
 Lz6FGpK7DObMS/wtsn/QpJc/NCYFwlEm+C40+Tx8xUK9nWMh9iu7l7PlezwKvls10uizWtk6lGA
 8cdpAC1sqAnElsq2e3eXN9A67XoQwwCtpJXpbXBB6B0ec7XQ9ttJ11nSN5NMRCsb2+Tn6mHrpd4
 lNSXkAbnkbRBnXprx91CNXJ11Z3n51n4Q7ORIzS1lNUKSaeWK/uLRj9BTHs+nbtlg1SQHMj6Rhe
 kammjhVw8J1f5iV3nY9Vw7dpokMCvMI3n1hWZePR+Y9zzDSzQ=
X-Received: by 2002:ac2:4bcb:0:b0:5c1:4e39:cc93 with SMTP id
 2adb3069b0e04-5c1bc717120mr11953268e87.6.1796136666361; 
 Tue, 01 Dec 2026 06:51:06 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:05 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:48 +0100
Message-ID: <20261201145058.610486-3-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201145058.610486-1-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 2/6] package/qt6/qt6multimedia: select
 qt6base-concurrent
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qt6multimedia links Qt::Concurrent unconditionally since at least 6.11.1,
but BR2_PACKAGE_QT6BASE_CONCURRENT was only selected by the FFMPEG
sub-option. A configuration with qt6multimedia enabled and qt6base built
without the concurrent module fails at configure time with:

  get_target_property() called with non-existent target "Qt6::Concurrent"

Move the select to the top-level qt6multimedia option.

Fixes: 553c55e9bd3cfa05cb84fa4cdfc5d25d51c3486b ("package/qt6/qt6multimedia: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
---
 package/qt6/qt6multimedia/Config.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/qt6/qt6multimedia/Config.in b/package/qt6/qt6multimedia/Config.in
index 8cdd95f3e8..721152580f 100644
--- a/package/qt6/qt6multimedia/Config.in
+++ b/package/qt6/qt6multimedia/Config.in
@@ -2,6 +2,8 @@ config BR2_PACKAGE_QT6MULTIMEDIA
 	bool "qt6multimedia"
 	select BR2_PACKAGE_QT6BASE_GUI
 	select BR2_PACKAGE_QT6BASE_NETWORK
+	# qt6-multimedia links Qt::Concurrent unconditionally
+	select BR2_PACKAGE_QT6BASE_CONCURRENT
 	select BR2_PACKAGE_QT6SHADERTOOLS
 	help
 	  This package provides Qt6 Multimedia:
@@ -41,10 +43,9 @@ config BR2_PACKAGE_QT6MULTIMEDIA_FFMPEG
 	# V4L2_PIX_FMT_BGRA32
 	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_2
 	# qt6-multimedia ffmpeg plugin needs
-	# qt6base-concurrent, PulseAudio and ffmpeg-swcale.
+	# PulseAudio and ffmpeg-swcale.
 	select BR2_PACKAGE_FFMPEG
 	select BR2_PACKAGE_FFMPEG_SWSCALE
-	select BR2_PACKAGE_QT6BASE_CONCURRENT
 	select BR2_PACKAGE_QT6MULTIMEDIA_PULSEAUDIO
 	# libxext/libxrandr are needed for ffmpeg plugin to build with
 	# X11 support:
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
