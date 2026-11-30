Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF08606A335
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 13:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q2vJcn1N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCFFD60768;
	Mon, 30 Nov 2026 13:39:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RTJAncIz0hw2; Mon, 30 Nov 2026 13:39:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DB42C60745
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796045994;
	b=Gv8fRPmFHhww+NaEFNie5J8WSBtRrMg6U3S0EjGZnKGMxJng9Lxa67vnEHdxkIz2vY2f
	 HpyCCpXGZQwmRu8lq1CAR6QB2/Fho1PW6WgVmBTChrEGQ/2R8yKOzc4V/BlKCZrg0QyQp
	 dORI0x6iLcacZK5x3bI8kgkaFVglUDmwpjIKTgjNu37yXzNJDFOFrWIsVObyWDf4wuejG
	 ZCBa1FHs/R9PY+AVgbNufNiZBBaTU+t3J3nknWCOjFTPtlz+IyEqTONYPNICDhCA8TtfO
	 /EmxfvMRyN2t9LjsDB6sORAv+ytTy5NvmTT1ethP3WoRH9nj57qUJFuRPz19CPzqFMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796045994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7cErXfFO9hUvSxxzVbzr1Q2n2v8x97Y4n3QP5JJCA7E=;
	b=pUh3l5uj8oacar4qUhGw+iLsmpxoG2vLwS8OeHacqJv0jzsU3CQ8Mnu6Ze5Yi85ZGBND
	 FCJeyqyg8wJyCB2DyRC3962M9ammLI8VgMmyeWkhtsABw1nBM38py8/LfvJ+93nHD79nO
	 ykVxXmTqJwiyUi4OD/lQ7e702DxhjSH4mKLOHaDhJw4zyid1s9RiMTwMF/LNil0xGqgBC
	 9MNW/4VhzUhRg/+9FVBqc7ZClj5HWqUres0ueptSL1M0UdVSVAnzxUbxXF/i28CPmzTJU
	 K0kkP/OmkYjUew9jwJOBoL8YyA2/ENgtZcADrZfKZtXay62bTeK/vAOEvqgc2IUAolg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796045993;
	bh=7cErXfFO9hUvSxxzVbzr1Q2n2v8x97Y4n3QP5JJCA7E=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=q2vJcn1Nxirur18cQr1orBcBiCEgYIDxcqEWFABlpUWq4vktW5UXGifjTTnq2HVtH
	 JXyYkIPBtBxQSaK+G3XO/7EglB8E94h9ZPMj9v4R9og3lnouhHA5x21dAJ5iNrryX2
	 GQ7rcIZIlEhAMJq4Ex/x7V7b6WXdAXc1Ft91WJKicH8kuiMEfh85LvwkcpvbdjzV35
	 zObG+mHtw+grNu+Ob4gtFwFHMooKiWNsETKZ6mQHDsItYoGxW6cgak22x5zR13FiCQ
	 WCEbHvKRhZOcCRnRsMHb/7WWsRco184DCWy3rJTXMCWZYejYndk1yX5e/vdlJiONh9
	 ouSz+UlyrLqLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB42C60745;
	Mon, 30 Nov 2026 13:39:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 19B77325
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:39:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F26A3401E0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7INNC1KIOCfM for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 13:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D548440180
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D548440180
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:39:49 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c51a14bd405so694182866b.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 05:39:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045988; x=1796650788;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rD3LqwgC0z5kCWvrQ6Xrs3IZ5MC90b5FIzwe2BY8nGU=;
 b=PYPAPk7s0UwNmpjvlhC+4wWohL1Z49Ga4Wkl/q0+1QYt9F4xt5mwHyTXGGaW7nctJ7
 ahBIm0YTb+WU5vZrs3DnJ8j9FU8XTtgQUdQazZ0XjeW9HcF4RnI+/zGyL2CNU7jSB53e
 jDbtGQry+WnNNuP3IGW/qj9QKHXv6YL+ExiKf/TcjY6xyJPkang32/RUzCxm8EOS73Nw
 in1vmnDu+cHPsEMfNSaz01lKnlw2oA2lVKP7vT8OfJEP/+3lqJpP8MqvKRc5HZW00iAc
 9PNW5hDwiR0FB5M2YHbgeighrQScFW6LZyoOH0MairmVFxbKw2cwAgS0z95XHue8G52W
 v0eg==
X-Gm-Message-State: APuU4Z+P6404n4b/+Tv0mK531ar92lOuWBi91YWTbd+tvM3CVsDRhjvL
 1P173Iq//SgvLqiWD8q4FxhqqX6X0NdspSpF7vhHXaT1xFdj2HbyguGaM0yHGQ==
X-Gm-Gg: AZFdTZdXYQC6efL7jl4QE0Dr+VXb2FuSo5d3FN0/wPnf5I0TgbXQy9ga3YjzTQqT2l7
 rgVKl49lDcZFehJfPUK77tnZ2m8zukaizqdk4CHlZ7pDgSKtZbh7aZ3TCxNpJ1PbKZzZdaq6Vuo
 WKSR0zlITZ/YqATHh3miXWBxRqELbDS/9zELjcjGTPGNyzU1C4dIdNsEO9/BtN3uvTwFpQ6rIab
 icIAGtRcM00UCNuJeq3wkkoxjrgNX2m955KwTfuk5aBUjaBfkPzgVrCWmRstAozQnA5iFHZeFpj
 QjMMHszBYdCpXeIAZifq2TeD9ihBjvHeSdUbmGsn/XdmJemul5S1P3pm5r5DETLG3W38ZOUiQZ0
 NqmoIJcijn9cjk6p1nX4N/Z17qVNXKe2d5fX7Y0Y4wrik7otLAiJi0OO0D0eDap5OhZyVh5wryn
 poDSsCazj9n7iI+LE/zMPxCicLD2iOjZVIiQ0KKNTxVGdYT7zBzynfUQVe1GwyWvF1nLtP42kXw
 d0ed9toRLnnLat6ZNnQ+5V7rERH7X0IjkG3LGOEGQxxF/7uwdqsAa35NOUYgDDenA+0XDUvcPZV
 +gc3pklEhKNa51AR/qeFQAd9GsujVqOgpqoI7QGcmm97pEzw6/yVdeu4qsMVi21K7vGf4EhoCrm
 GzKtekprQc0U4UzLRrQQjOmZtBe7TJA==
X-Received: by 2002:a17:907:94cd:b0:c51:ef:f0cf with SMTP id
 a640c23a62f3a-c513a88a6ccmr2505989666b.16.1796045987752; 
 Mon, 30 Nov 2026 05:39:47 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea6e29sm1138276166b.43.2026.11.30.05.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:39:47 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 14:39:46 +0100
Message-Id: <20261130133946.4074437-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fwupd: fix build with NLS and a
 separate libintl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fwupd uses gettext() but doesn't link with libintl, so with C libraries
that need a separate libintl, e.g. musl with GNU gettext, the build
fails:

  ld: libfwupdplugin/libfwupdplugin.so.p/fu-bios-settings.c.o: in function `fu_bios_settings_setup':
  fu-bios-settings.c:(.text+0x1c38): undefined reference to `libintl_gettext'

Add $(TARGET_NLS_DEPENDENCIES) and link with $(TARGET_NLS_LIBS), as done
for other packages using gettext through glib, e.g. libjcat. A fix for
fwupd's build system has been submitted upstream [1].

This issue has been present since the package was added in commit
3ec6223b14f7 ("package/fwupd: new package"). It therefore affects
2024.08 and later, and all maintained branches.

[1] https://github.com/fwupd/fwupd/pull/11519

Fixes:
https://autobuild.buildroot.org/results/73a3f8e1c1bd68fd628ed08d2cdb76380a920dc5

Fixes: 3ec6223b14f70beca551c5551d22f118db54c2aa ("package/fwupd: new package")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/fwupd/fwupd.mk | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/package/fwupd/fwupd.mk b/package/fwupd/fwupd.mk
index d143740c43..6b805ec13f 100644
--- a/package/fwupd/fwupd.mk
+++ b/package/fwupd/fwupd.mk
@@ -17,7 +17,10 @@ FWUPD_DEPENDENCIES = \
 	libjcat \
 	libusb \
 	libxmlb \
-	zlib
+	zlib \
+	$(TARGET_NLS_DEPENDENCIES)
+
+FWUPD_LDFLAGS = $(TARGET_LDFLAGS) $(TARGET_NLS_LIBS)
 
 FWUPD_CONF_OPTS = \
 	-Dstatic_analysis=false \
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
