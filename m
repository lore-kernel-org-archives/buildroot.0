Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52950606A32D
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 03:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VaIf5MOQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qv6c6sNL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 212E2870CB;
	Thu,  3 Dec 2026 03:51:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6_4fCCsOEDhM; Thu,  3 Dec 2026 03:51:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 446EF870CC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796269918;
	b=LZDsZAp9NT0MvRHjMlJCY/StC1VGtAsl3XbuX9fxBgh9WNCShI8MpTAUobRdFj3NLGeU
	 ToSSl7d2eeLHa9jtxDCk2KZh/3C1o7NgClvt2dfsKMQdY4RxlWOQNiwXEoo9JaVLCWRLI
	 JV7vAGsp+qXqadjh44qO/BaVuFd4NFSe3BRRs7kRIEZZqEqpP/nxR1Y2jO3U2nyV58ve3
	 JYB98Su52K06tmGhqD+31pV6spUh7FTfF8gMdPnORVut3xK8wUri9TylV93A6oWVOR+6g
	 ZEUHgYLjdkUfE/Cno7QQG6gX/9HmWn3DeAnmloj6Uh2iy0Z+btmzAz4XZ6D1oE4vUGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796269918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HFvnX2SeLB7YpKSK4/aIPckGcBrGmW2lVnqrGBGIW/M=;
	b=iwbw+y6VuH2rCRLCxIT3dex5LJ5kyPwBEzQbEa9m74z0CY7EWrjp0DRbifb68l1Nj8h4
	 ykA4I5pcJnUlZfTFFRMcMjXTzNx59BV532M242QC+19/YoqLS29+kDKkJzFTOfSOW9JPg
	 r69xDAmwiPl6NA3dBoctN0OOJdXJxSfTZFZU9bPq/h3GR3cTKmwELQxuoirJs/6xYoFgv
	 ZGi0zkg/Bj0ySbaUDpBnM4BSj1xNABMqP2wwJAD3JspVLxjn80+eLu7+S3Sg1+r04QV8o
	 SaBba+qYRFg2lLK2SxMeLooZLy/uLiOUx9fS4Z2PAYEAqskgBMZUx4UE7vByo7EoIsw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796269918;
	bh=HFvnX2SeLB7YpKSK4/aIPckGcBrGmW2lVnqrGBGIW/M=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VaIf5MOQW6EiobbCOZZI1QuTNeMqT73j531KNAVLvxjC21ME9HJKrf/BCgZNJHHAu
	 VU3s5mWc5G6BlmxmZgj5iNFwZOEk1xXyDV4XBAcsGvqA4OFQsfrUnMBcq5ml+Q5prP
	 l0B94uutVn0mZQldlD0+pd/Ycocom6MGa421JSkk4kSTT9S6Cjmq0ipt1nLIE09iGg
	 eXze6OGmufGVgsB6irzhhCA1hDaRA1ZqkLhHIPSMvHyKIUrr1JoEk2AOx/cFBMFXHF
	 /Dr5yWZLUzmj2iuq2n4S3m/+NITH+9v9YBbD9WHAixaDzxcTX4b2dvwab5yD+HLKy7
	 JtRPhzHHon4oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 446EF870CC;
	Thu,  3 Dec 2026 03:51:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C1DE109
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 03:51:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4D5E8400DB
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 03:51:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Di-RZHaBP6BY for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 03:51:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60CA34009D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=samuelrandolphwalker@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=qv6c6sNL
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60CA34009D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 03:51:56 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-7f421638271so1833736a34.3
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 19:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796269915; x=1796874715; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mdqMIKRcYWhVrFV73EoTgzlWyJSFVDfEQyy9qASC4go=;
 b=qv6c6sNLr8hrLhxPbH2dLn8WdDU6PKeOFzQsaOXRt9Vb5iFakHrvY6t9fWE0V/F96V
 Jz5N4QYsOmWWqzEThe/K6dz3XHe+2nhnUu+6Rsd9Mu0IN1ipP3UT8xM7zMYf4xCvEWB4
 XmQvMYsTSBQz/Gr/DcHzILf2TeNXTrJG1NiumGp8OIR/W5/Ee3VMlM/iaTEAtDRRGSud
 wNUHGbWh7UsaSl0Oq4b9PFnFjzKTEZzXTXA70CU2lokBFjjG+Fn1eHGI3bTAh1YEt9Ws
 MvDCITLNaqzg3eD4w6bQnIZXMg+sVu51Ij6BoLs/l+eW1sPfKIRu9qKHM7xITydZ9VMS
 EXBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796269915; x=1796874715;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mdqMIKRcYWhVrFV73EoTgzlWyJSFVDfEQyy9qASC4go=;
 b=r+Bo1qED5BpZlweoSItB/OiaUQ7BIrS80w/1JaNKfK1aOJBpJqV4elC88LlJeicYxL
 Y8O/kaCOIhAWvSD85+/qU+mH2LSge0jvIxdZeL/ctIs7PTD6sp7rEReKJUGWLlNZIm9L
 1RiFGTHrGSB/HOQ5cGMfD2G4uwZAMImVpNrRd6bNF205XCa/F6IcwQMAcGsvOqy8sgGs
 BDUR/SukiGg6ntTGg/cfdYyHJsYGnFNQMeluCiWn7b5jbVPBmRHSXUaZ1G3eqbR3MWR0
 QktTy0vC5aO51aBRcBr/GEOfkQ2MOMvZRZwxTq4KmgAnEe+ITtas3RmaK02QHfqqvLuY
 bwRA==
X-Gm-Message-State: APuU4Z+hEfuVVGgkHrWAr6jfJo/saZEQU0rvZ9U0/2/Yxkh+Em8Ec6SE
 +00fWk1rvzy5nlxUF3uY6ogeRVbbjIeBoIEThbLarErgp0yr9E4qp9OBHzA41A==
X-Gm-Gg: AZFdTZd7va7HbKp5SQdaPSJHg8LzXL74q+aQ53vELc0j0dWDfvxV5eFRiehOWXio7UT
 KWV+Z/I/YIwNVsdbyVDeAqpxiR8EYGx9eEqVZwfdYgKvgNjqAzqBHuVEAmF/oT/w/vlaRk3PwH7
 ZolA8SPRJGxAPoy/bIyVcCiHITIBvzzMdRC/k+jDbqdDq72/IZUZBsh3mC6F3xVlMjyspyLgPeB
 S6aSjBrWC0grzl8M1mfd5djjs9TADrVRcWNmqrI58HbYO/qQoxLN5SfKwxOQh3mnArqa3gsEURO
 zYn1pLYzfV9jaqEhfnRJQOaFOUSHaEVr5+k1S9vjyTz06W6l9etK5wBPyGeOa9Z1MVtFWg0/Rvi
 WcHoORbhqwypYEKH5hhihHj+jxR9O+fKcGGQoBS6VGvWrUKV+Ccqk+65lyy+oKmBmIOetUP973o
 ze1BG8F7sFdDXaAsEW+kticmVUE4bu8owCbKEOf+AnDzMquLmO/mWDtQoWnsUHuXGgKfIoKVAID
 7kMLU/z+wd8eQdep9+Wrx+Q3Vfr4cgT9at+3FbSpyAB74DvjOaCbH8pZomssI6n2LsAO5s01oAs
 MSYaA8rysAPmk8MCEzH9HHBrWUngZv23hYDPRyp8cpbHoHgTlsOzn5EyPGc4e2UNJZ7eNfGw66F
 rJT4lFIw1
X-Received: by 2002:a05:6808:f12:b0:4e9:73ce:e2a5 with SMTP id
 5614622812f47-57f0d562708mr425113b6e.6.1796269915155; 
 Wed, 02 Dec 2026 19:51:55 -0800 (PST)
Received: from SamLaptop.localdomain (174-16-14-236.hlrn.qwest.net.
 [174.16.14.236]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm35605545fac.6.2026.12.02.19.51.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 19:51:54 -0800 (PST)
From: Sam Walker <samuelrandolphwalker@gmail.com>
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Martin Bark <martin@barkynet.com>
Date: Wed,  2 Dec 2026 20:51:53 -0700
Message-ID: <20261203035154.469-1-samuelrandolphwalker@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH RESEND] configs/raspberrypi5: install the DTB
 overlays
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Raspberry Pi 5 boards with the BCM2712 D0 stepping (2 GB boards, and
4 GB and 8 GB boards of hardware revision 1.1) do not boot an image
built from raspberrypi5_defconfig: the kernel never mounts the root
filesystem.

The firmware applies overlays/bcm2712d0.dtbo on these boards, and the
defconfig disables BR2_PACKAGE_RPI_FIRMWARE_INSTALL_DTB_OVERLAYS, so
the boot partition has no overlays directory.

Drop that line, so the option takes its default (y) and the overlays
are installed, as raspberrypicm5io_defconfig already does. Mention it
in the readme note about overlays.

Tested on a Raspberry Pi 5 Model B Rev 1.1 (revision c04171, 4 GB,
D0) with 2026.02.3. With the stock image the board does not boot. It
boots when overlays/overlay_map.dtb and overlays/bcm2712d0.dtbo are
added to the boot partition and nothing else is changed, and it does
not boot with overlay_map.dtb alone. A full build of this defconfig
with the change also boots it. Not tested on a board with the
earlier C1 stepping.

Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/59
Signed-off-by: Sam Walker <samuelrandolphwalker@gmail.com>
---
Resend: the first copy (2026-12-02) was rejected by the list because I
was not subscribed yet. The patch is unchanged.

 board/raspberrypi/readme.txt   | 2 ++
 configs/raspberrypi5_defconfig | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/board/raspberrypi/readme.txt b/board/raspberrypi/readme.txt
index 8e1009f254..d6a7efe3e5 100644
--- a/board/raspberrypi/readme.txt
+++ b/board/raspberrypi/readme.txt
@@ -165,6 +165,8 @@ After building, you should obtain this tree:
     and 4s) use the miniuart-bt overlay to enable UART0 for the serial console;
     the Bluetooth uses the mini-UART instead. Alternative would be to disable
     the serial console in cmdline.txt and /etc/inittab.
+    The Raspberry Pi 5 installs them because boards with the BCM2712 D0
+    stepping need the bcm2712d0 overlay to boot.
 
 How to write the SD card
 ========================
diff --git a/configs/raspberrypi5_defconfig b/configs/raspberrypi5_defconfig
index 6043db67da..564d08fe8a 100644
--- a/configs/raspberrypi5_defconfig
+++ b/configs/raspberrypi5_defconfig
@@ -20,7 +20,6 @@ BR2_PACKAGE_XZ=y
 BR2_PACKAGE_RPI_FIRMWARE=y
 BR2_PACKAGE_RPI_FIRMWARE_CONFIG_FILE="board/raspberrypi5/config_5.txt"
 BR2_PACKAGE_RPI_FIRMWARE_CMDLINE_FILE="board/raspberrypi5/cmdline_5.txt"
-# BR2_PACKAGE_RPI_FIRMWARE_INSTALL_DTB_OVERLAYS is not set
 BR2_PACKAGE_KMOD=y
 BR2_PACKAGE_KMOD_TOOLS=y
 BR2_TARGET_ROOTFS_EXT2=y
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
