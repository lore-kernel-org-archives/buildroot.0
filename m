Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D60F606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 16:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U3Gry5Ud;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUMBZe3x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D45A581EF0;
	Sat, 19 Dec 2026 16:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U8JzEY9SfyNN; Sat, 19 Dec 2026 16:53:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EEB6D81F05
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797699202;
	b=FTNDZNAd+KNFytm+yny3/GiB2lA7pYmBL6JKTJ88klfAWbKK6BtGz/sXMt1gOvNRRuHP
	 bL5PpCdRDhGtQywytMj+pW+RmGT1IR6lMg1dCzdg/1OJ/yFzREhs5tBG1i5xMicnIVMjU
	 O1jjBoAs98/IlE/8Gg23G9FE4JDJFARTGOLSqiQWpNQV5KinCaaWBxRXiF/nEOLCjDcWx
	 eaQh9lAyxtAMrGfD7GjfPUwEOXQY3y1Pl5uYzxvsY84lRJ5AvO7VK9mOpJ4naadJdQh/y
	 SFL+EzGWN/PoDUx76E617aC8sJWiZPPMmLk6o8Y6MSFTvqcxV4AZWdKUFw4KK2JR0gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797699202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kzDD76nEU3cOC920NvX/aL3Csundg0Qa79RLXV46pgc=;
	b=BTsTSNvBxpLYu5kCmNI4/zmt+Xkl22uWsD44JgRARxsjgwteednFV0i4eBMO7j/mSpKx
	 bpaUmJ2wrxNOhyrHh1rMGbvkV/bY/BZDDFQeoARtlyoYAADbiJ3R7NI/sJG/aZ3EWJ0RC
	 hhWXbvqEWECNLxPlsbfFU2nnoGw7aZFDmXW06Mx4jxptrTGRByQU4qUAX/4hi19X8d6L9
	 AQzsquApvNu4tVGRZ+VQBNTi7uZgqO01KUJOns26lgF3tNwCfl3IiWdKIE/HZmnsRzJBU
	 OuUual2slDCOm3gyqLmlMoVCgFfql8HjY2OlyA0WJxJ8BtfbQYxJoOaZsW8k6UNsf4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797699202;
	bh=kzDD76nEU3cOC920NvX/aL3Csundg0Qa79RLXV46pgc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=U3Gry5Ud+DouHN3DP8NbmmlAYz9FWj9WwRgra6Ja3OXYqXtMofJVSinLi5OY1rfcE
	 XAaO6JXImFSHGUmD1nswy36oEfAKl9/F2bDQqeLqdS79ujsEmkGC31bO/6ceGrvz+P
	 VbX7ro3wg55cYGP84MDTpALHK53EBJXEV+HRNiJdBxi2lywDCczVMol52u4R+QAjiz
	 GUpnhrfczJ2kzPyzrARhf/VhteddzL9dpgOBLgR3voFasGSYNXG8G1xLPQEPTBvgqQ
	 HRM2geOtOXZRglmMkDXR58g56ARhfaYj55Xw7sxfEXgjvyXqkBmqzhJ+v9QKpeegsk
	 ZM6imXXWaDq9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEB6D81F05;
	Sat, 19 Dec 2026 16:53:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C62561A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B751060662
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p1CQckVxc_JF for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 16:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B877460660
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=FUMBZe3x
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B877460660
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:19 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3ace304021eso29016811fa.2
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797699197; x=1798303997; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9qg/H6Hi7Ocl5ZuoqhIYu8sv4TpxRJDPkdoffREgFUo=;
 b=FUMBZe3x5hFBkeINIbt2opv4Nclkx3Ah9C9hlMsorvcgOBkqiwvP4Qjvqb7HnHnJSf
 a0iJ6tJ2liR2wg1V2ZwHEUYmgrSu8k9zez0jfXkkweYIr87I3o3NFOADdkBSL5beNfet
 S+E63wD2UXjCPd2ZjfMSTNHd1lm7spzlwQRdiFviOV9c6Zwiur6eOAMxHdEYgSbvCzWG
 1n43dZ4fMX6kBXp9fw93mkzbyVG48ZzxNt3ogY2Z0eBLXEnxC/M53KJeugRpYBam82pZ
 K/B2Vv1yolfgxizWkSS9r99IruYe8b32jcXEeDBGzZ4goMuNkMxmjHDGCD004PkJk+mh
 s4Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797699197; x=1798303997;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9qg/H6Hi7Ocl5ZuoqhIYu8sv4TpxRJDPkdoffREgFUo=;
 b=O+qOr3qY8AvMf4EIob3llbCrUFHsYyEZB9iFy82LvYDKuC4t3lFw1kjUCS2IERAUna
 omTo0PCEo1S9+I8wpANfQq+wF9CuAKywrkHf+A8fDkoTurBHUbAR5bdM6D62pTsgkbPI
 Nz1HmwSZtM0ueIS5ilMBQyPh39/gCEX9Yn3MCdaD67ZQqCDx7hcY6G3miX/YDqDW7qQc
 yN827g7GBcS34NIDvN4J6wXS9ESSpvzoI9trUh1LJCjyvJsDP1fvo14zmotEz6vsP2jP
 3VZzgmFVgQ044+SnRWhpfpW+Y0klDoG+P1xVtv/Jum1KtUaPdmdW0Lx0UJACf21kMyxs
 j6hg==
X-Gm-Message-State: AB4q+uGS1Xk/ijiwMLG8ONlcmLoVwxm8utu3IbCR05ESZ0pOqoawmO03
 PQdnM3eYZEim0UTRCrz+yaiY6iu5lqEQiEMaGTbQsGq+pJegSYWi1jquSFMlH+3G
X-Gm-Gg: AZFdTZfOsIHwi0yu4/b9nJpqoGlP02J+SH0YwGUYuHgzL4ik7QmLXI0Mu7xh7m/ptcc
 I+Hj9TFp9YHe03aLUTAOw6r0W5J5g2ihrDf0D//uvte7KErgmlayjLYZWHH17fTYvnOKplw3NN2
 z1ECAxDwLX+W5LvhLt06sRrMqg9sj22fem74QCCcqP9XktVvjWDcbxCB6F1Fnp6ZHhZMqTRyXd7
 4Ntne2DLg7V4jSWxI8yMpH/QZB/2bH1kXvzjPa8V+wNcaBQqZd+j0gKfBEMBnsoO5C3iGJYN39b
 4NyHT/qPndD4O0fUVuT/PljyAivwjdsnUHftaUN7iyXvaoIO8FFaWqtXRuA5U+54ePJL91S/dLE
 yB797HSx8IR/PfWIq0KhrAb8udXaJw5WvhJSY2ufbaE6bIOp1rrF+xw0cSfj4mntwhH9BXRueKO
 ONOKGy8e5ZpP7m7qbDJ4E3X1JO7028X22k5g/STUWZB36vcKixKTcpcWMawaUAHuyMbaRtz4eCd
 8iYd9nxaOamL++gGu1uMwB1yrm7SItU0FNNR6h09vMwkp7IXUbi3vnfM5R86rgN75GapDbNg1iu
 DP3mNGe+QpeNxISy1DOZe4uE6dfdnGMYarw/mmBhHhQ9u4gqH4klV/+/TA==
X-Received: by 2002:a05:6512:3503:b0:5c3:96f8:f9c2 with SMTP id
 2adb3069b0e04-5c580a1b1dbmr423945e87.20.1797699196861; 
 Sat, 19 Dec 2026 08:53:16 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea09de1sm451364e87.61.2026.12.19.08.53.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 08:53:15 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 21:53:09 +0500
Message-ID: <20261219165312.2490905-1-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/3] Enable Ethernet on the OrangePi Zero 2W
 expansion board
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables the 100 Mbit Ethernet port available on the optional
24-pin expansion board of the OrangePi Zero 2W in the upstream
orangepi_zero2w_defconfig.

The board wires an X-Powers AC200/AC300 EPHY to the H616 EMAC1 in RMII
mode. Driver support for the H616 EMAC1, the AC200 MFD, the ACx00 EPHY
and the H616 PWM controller has been merged for Linux v7.4, except for
the H616 PWM driver and the DT enablement which are still under review.
The defconfig uses Linux 6.12, so backport the required pieces as board
patches and enable them with a small config fragment. Finally enable
DHCP on eth0, like the orangepi_zero3 defconfig does.

The patches are independent from any other OrangePi Zero 2W change.
They were tested on hardware with Linux 6.12.122 and also compile with
the Linux 6.12.3 used by this defconfig.

Vladimir Savelev (3):
  board/orangepi/orangepi-zero2w: add Linux patches for Ethernet support
  board/orangepi/orangepi-zero2w: add Linux config fragment for Ethernet
  configs/orangepi_zero2w: enable DHCP on Ethernet

 board/orangepi/orangepi-zero2w/linux.fragment |   10 +
 ...mfd-ac200-Add-X-Powers-AC200-support.patch |  255 +++
 ...add-X-Powers-AC200-AC300-EPHY-driver.patch | 1648 +++++++++++++++++
 ...add-support-for-Allwinner-H616-EMAC1.patch |  208 +++
 ...llwinner-H616-PWM-controller-support.patch | 1430 ++++++++++++++
 ...llwinner-h616-add-ACx00-EPHY-support.patch |  213 +++
 ...ro2w-enable-Ethernet-expansion-board.patch |   48 +
 configs/orangepi_zero2w_defconfig             |    2 +
 8 files changed, 3814 insertions(+)
 create mode 100644 board/orangepi/orangepi-zero2w/linux.fragment
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0001-mfd-ac200-Add-X-Powers-AC200-support.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0002-net-phy-add-X-Powers-AC200-AC300-EPHY-driver.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0003-net-stmmac-sun8i-add-support-for-Allwinner-H616-EMAC1.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0004-pwm-sun8i-add-Allwinner-H616-PWM-controller-support.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0005-arm64-dts-allwinner-h616-add-ACx00-EPHY-support.patch
 create mode 100644 board/orangepi/orangepi-zero2w/patches/linux/0006-arm64-dts-allwinner-orangepi-zero2w-enable-Ethernet-expansion-board.patch

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
