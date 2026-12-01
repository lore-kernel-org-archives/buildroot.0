Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0996D606A334
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KGuM6kqP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJqqNPzd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D00BF6081C;
	Tue,  1 Dec 2026 07:40:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vy425kERPZ5P; Tue,  1 Dec 2026 07:40:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBAC0607FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796110824;
	b=THIMHTWQwUK7lH/odbMBS6J4H3M7IZOUB301M72gapEx0qr4UvpkbVYt8fOK52F9blIQ
	 sN7o+3MGjda6DLb0VnntR+7a3gu5syotGsKE6U2A9eKtf/nnFMqkIzwKOeZzvNHCNSc1F
	 aQtgkcUcYjGmX6Rq/niQJ5/LJYr9vpHMdEsJ0aR2CM8wmWSMXcfKfDj78dFPrG5nOGKLm
	 UQL9dTkUXdK6j+45OrwYNtNow9BlmTynz1rth30jmwTIsKBGo3UQqVo9MDTwp27uP63sP
	 loUwT/V0H07TgHw5wIa/Sl9+xftaoPpoADcRjl1yXjRTXjScPIhSLHjzn07t4oerEfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796110824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AabNJqFJzme6hosjrSCVbSxrrFZfoRoklePQQdhm3bE=;
	b=JLtw9F+0szGvX4V0dw4PhjxWc5iXbxpJ6lUSR5LPTClJinG5qsUX6lNdOv2+IPzEbiyU
	 fWfLGd8pHEIG4l6o/joYhMakk+M5/8cFMWUXtaLVArCwQn5ouI2Un6yBoFgX+DjgfdUye
	 q24f+twE3btagCYpI41g8MaN6Ll/BCSr5qoXsUfVSKD1sYPi1Jly9Nm0BPqA2u6gBQXVh
	 vcKr6S3hlovbmP/yTeZ52EI609xF3VbkX43IzrFF8ifLtWb4eZTOE1+J8ZGCzM8tzWDLP
	 mEz7vzyxokEuoBFyN2lXD7Fn5ofOpkg2H/DRH3RI8LAzbqXeSWWrIQ0lsP1VOvscfmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796110823;
	bh=AabNJqFJzme6hosjrSCVbSxrrFZfoRoklePQQdhm3bE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=KGuM6kqPeV9zvFtL1wGupsQ3t38PxHPCsEO3UjHOXqKBFlNcWXyEk9iPpVTw8e4Zz
	 7l8zL2+IodfZppJNPm7FkPmaJr8iwk6mCzo4x/x8qLvK/6ZaAkNB/bEnZ10+nVeu3d
	 hX0ePzxpUX0mX/4WkbOeu9sdcWzNN9CR3BZtf1kP/3k9vRm6lVdb4GSYYZzNGX8owy
	 x4kfRAZB+mc5uJlmu9FrX3VAbWdktjsIX3+ws/Q3iur+nm6+DX00YrdlUhwyAKBlBX
	 cAtXHr6LZNvJjgfaU9VP+LgWXhQTsLmAI6Lk35ltc0tMDQ8RJPDepzw0mu8mt+exTS
	 JmOqfyiKM6VjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBAC0607FA;
	Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 31973325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E4C980F82
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iBbkgYUmYE-h for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:40:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31A4080F81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YJqqNPzd
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 31A4080F81
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:20 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5c1c0c8d61aso7989167e87.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796110819; x=1796715619; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Uozn+xRlaJTVx+T42xNQQAmnxz1UyeK0YxUJ/pPnFOU=;
 b=YJqqNPzddxO3hbRSxc7A0EBcAb5p7n1sphFGTHTHwMJZiHJaw5PWYWZwWxZYK+U8Df
 44VKKMwL+OrgUlpuZWe5hdouZuR6iyJCyCxC8jkMn+HQUpi1BdRxmxP+cIcAORBM2MK5
 f9Dj2voCtJUs8kx0p80vy9B9jy87RBrHTbWUmipbnnEZ2eIAkFddwtyu+jymu9mGOrKr
 37RrmnrqHofm0Y6UDn1MakoZGHu+96v+/aTdq5rocqawTt8RsyMWmJAxcIUZnVMjT30c
 H9Xfah8oXzO7V5P2lm03CENjMQIkMK2COPw/91Plyy+++0RMIxrN03CjhhW5gmuXd+Gv
 r7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796110819; x=1796715619;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Uozn+xRlaJTVx+T42xNQQAmnxz1UyeK0YxUJ/pPnFOU=;
 b=zA4PKmr5uzy15J41ghq9mwP5AVDSMmfBOIxJK3xyZQpOj7bRoYFSPHDylPkVG2eIYg
 fEkBep4bqIGZYUz2MHtonukmOdQzzmXnOt7RI9ooNk0bResKcuB5bDP6RqMATo0i22tM
 HN1QaNM4pBZiKo5Wjx3Fi/khVIk6nBCk+otEb0m9DKJBY/K8toO5XM254b8OWhSUQlQ/
 wolDKb0LHEBfaZcyxZsHWuu26bK772FujIlcSyCUrlC6Dv9Zl9CpfPG9m4jc0umQjdgf
 quxxHolULC9sB5/P6yY04N2+/wN0PeyVEk9tPQN2Vm2AHeOeOJVzlaN49WtSyt9sSYRa
 JLcA==
X-Gm-Message-State: APuU4Z+wM/0qUKU/xxNbV6vVAbgnsJr5NJ/E7XGkT35q3IE9x5yModUM
 zKN2NMiY50q0i2T+gVqOcrEDjPdNocPFuZCmR9MXMrB9mfiRwmrKSUvBqeqgvA==
X-Gm-Gg: AZFdTZckpfEo//iBqNF/0AXVy6W5XLKWClkqX1MzAyhcThrjNSFzmn338txv8K27mBY
 gVBqxvBglYAgV2TnAZYMTRAqkjnA6W8MrRnzzgY8NiNP5ndV6vXabfIVeT8qfFd9EL/PoLKZz3g
 olXbOEzwoEWbMYFCdfbIGbuo508xsJ9HyW6wj9PJzKzKJdaNqqiisSVuUnEk9e26nzIdo/3PGxG
 DldRnBVwzqfL2Phivf7DVoJjB6vAj4WuW4RbQ/bgJvRrpuQJMfepZ+ahl3zlHASW+bQ1Ip/+t/6
 WJNpVHfI+2bJOaLy+IA6ThA6sfTaoSpve82m7p0CYK4FiNYsrurmQpBJEkARpxp3mbaOcdKiPYw
 LKYKaaeAbY0+20Zlh1SSSsKlBaowV35eLMAFboPGD6b2ZszTPz2vijt81wSn3b8czkdB+GUVs9r
 R7bZxv86U74mUDoLIgoYJt657byxN5CsIfBC5O5xB5qdTjAQ6sBAFhBbWWhs0inwu/+ye5TQvoY
 AxOH+d/sihQPAL27I0UUc5XNDZEiTxJL3LTeSqQnhTLyC6prBNr5ALH28h/Sy/+0rpU1MMT5rS5
 kCCkDN0LUBjUNpC1oQG4WlaMlcE967Z790YXvHvkOWKB5qhUHci96eroj8jT6NB6n2eKwJaZ+5X
 agoDnz1l8iGqEU/42v2ma+z5OC5Mf1k4jpl5836GRWbVu4GWYRmVGEwagBqZ6CoVATyDTJduR4f
 NfhkLwGa5gLrl4iU40Bhe/p+p3kLEGbO/Ht0TgmG0lhRga5dwpUMe/iaqcUzuoy7fwdRQ+
X-Received: by 2002:a05:6512:3a81:b0:5bf:b27e:3fac with SMTP id
 2adb3069b0e04-5c1bc822487mr12598440e87.57.1796110818364; 
 Mon, 30 Nov 2026 23:40:18 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff993csm8936834e87.23.2026.11.30.23.40.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:40:17 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:39:48 +0100
Message-ID: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/6] package/qt6/qt6multimedia: select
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qt6multimedia links Qt::Concurrent unconditionally since at least
6.11.1, but BR2_PACKAGE_QT6BASE_CONCURRENT was only selected by the
FFMPEG sub-option. A configuration with qt6multimedia enabled and
qt6base built without the concurrent module fails at configure time
with:

  get_target_property() called with non-existent target "Qt6::Concurrent"

Reproducible with the following configuration snippet:

  BR2_PACKAGE_QT6=y
  BR2_PACKAGE_QT6BASE=y
  # BR2_PACKAGE_QT6BASE_CONCURRENT is not set
  BR2_PACKAGE_QT6MULTIMEDIA=y

and:

  ./utils/test-pkg -p qt6multimedia -c <snippet> -T bootlin-aarch64-glibc

Move the select to the top-level qt6multimedia option.

This issue exists since the package was added (553c55e9bd).
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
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
