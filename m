Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BE0606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ogqKLEpJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNNxQXG7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 986C680F28;
	Sat, 19 Dec 2026 17:25:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qhT2pH-aNpJl; Sat, 19 Dec 2026 17:25:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA0F781F2A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797701117;
	b=szZo8hFLXPAoKRpM7O89YPDsROlBGdKfcfB2fGRyqN6iGVQ55JzRdDZVb3YpD8L8+IaW
	 aJPxAEumGw2hfzElnnCg2oL1xoL2Du278YHgtTITt0brvQpztyQstIDFcVeEujql+qBu7
	 y3Tn5s9v0xNqThd25WX5dtG+O2DH9VQbK6STKoqirLeVO/NWaTrHHSe39ZhkPbNx9aZia
	 kEimYHav+pZvqRKpzGc0YKvgegLQ3mZfLsQ69WqE3qrAuf4ilzO00s7KCNOfiDvWBtAcN
	 SWg4iyaYhrzZUAdM0UEcazUEI1qdVpCWFA8S61hRTCfF3LT0KIUlyNPtJIXUneDFOvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797701117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lu9Cpd6cAGVteGL2D/tNXMdh7dMg5NvWjj1GHh9aMAI=;
	b=irJaydzfd6slxdNozMRDahNvSMZjTVH9D0uQBqZiajyOtsFuxZDSME95x5iCwiZrlKfv
	 wIj+PVbEEr6CoTGIn6e8b1cAIvVYnNhkI5QQobQQ48iqQV5UUn8XWygCGbjmUQmPNFYsP
	 81S7rdT4pH0N6s0LfdiK2f+mYR1Nr+fXG+ftqZVnznjwIHbZ3esnePx0c+To7MuOyZCI3
	 7vsCZ5p4cby3JW6w/y7IzPBb+MzR7dKTi73rg7FSxraVsj+szsqbaSoRgA5VFj/XSmcyu
	 CMzOD2ALY2psnZNkFoGElzik+NuVTEXxgIey+Lc7l8g/K3y72+UI3PDVeDzjEcJX7YA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797701117;
	bh=lu9Cpd6cAGVteGL2D/tNXMdh7dMg5NvWjj1GHh9aMAI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ogqKLEpJnUonk52KI+o2NWShm2zz7ZnK+nDrdnoFAjU+p6BAZ82Tzoc+JY/cOBa7Z
	 wxav/7mic/kHWtcjU3Mo1lvptvCFYSr5tSv0PQYuUJb7f2DqgNh4aYbu8hSINUYaai
	 QWjc6HdzUdRk1dAYEcsSw+LjG7uFK2r+/tdbmasFij/OvGtT8cbdloQ6+Y/8vMRL2S
	 JTtM4kPZz89qek7wPfzsPVXgoE2Fs1qs0+17iPFkFgfMMqiftPaJbmLWYffTMuzvoI
	 Poigirdczrj6VOhfTihnw9IBHcVUmxIuVqMUV4JMQ7HKlalLKAnAnvvLNFXJx+8lXq
	 gH1igwjZcpiKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA0F781F2A;
	Sat, 19 Dec 2026 17:25:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C70F86C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ACA7D400AD
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1LVrw6bkBkoW for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 17:25:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AEB3640063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22c; helo=mail-lj1-x22c.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=MNNxQXG7
Received: from mail-lj1-x22c.google.com (mail-lj1-x22c.google.com
 [IPv6:2a00:1450:4864:20::22c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AEB3640063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 17:25:15 +0000 (UTC)
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-3b0310a1be0so30589021fa.0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 09:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797701113; x=1798305913; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3wZKIKEF8QXjc9LNZpjrN0bdJcs2hkRO2GGnxYF4tGs=;
 b=MNNxQXG7YWBgZRRu57HSVcfa0DcthV5Hm+2DeMighIQsNgfCEevNOSTQriXSqrQji2
 Cyvfu7S+DcJSv2VZP8uOT6QUP590KW5w/Kd3Evr27+cbPAr8wuoIO2yi3mouKZFDC0LS
 hxtgyWhGiVNub/agGhjJCY7Lq3MtsLfP5+4EpvOKbEA53ZfH+Gma6kvRkG6eOULw9CCn
 gQAXZhsV8cKo5kMEBvH/BKyIW8eRdVTC7Db1bwipnqDdPkZ2mnZFJNPTvAwtwEcx6OKu
 ilk/5vahc42a1iYZHMN8ELqrVjuj8WYmO6lr3+fYhmFBwf8wzwTb8qs+ESB5QEgFjSi5
 PZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797701113; x=1798305913;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3wZKIKEF8QXjc9LNZpjrN0bdJcs2hkRO2GGnxYF4tGs=;
 b=cp4zDOcMehvtCkdoEK0N7dIsi4SgNEQQfNW+GmTq/px7xfPXoCBzR2Xj9JXK1Zev75
 dDs/DpPFtcyrWnNblVXq9MspCYg9AVN37E5dTwriEI/ZNxG0Oz3Mis0Atv0mwM+3c92U
 49tgkhWpclkAFewVyRN22zhgEaENOfS/GvRHmfSUfg3itQJq03uIP0afehHeNB57N698
 06VkJTSUREveU+doMUa63QOOtpfQM8to7VeYLbTmvuofuTVGKnuPA6Ugik1CjU8wwMIm
 1oNrHF6vumxGkfXIG1xBYhF5KZKjGMqhXmY3jOtUbXEwItbQKetdyQ9BoDa3Jt+0jKRt
 No6g==
X-Gm-Message-State: AB4q+uEKKPYPI1/MELtVlPy3Sj8MiH6Dd15NvhP9Wgw3OKBXgCLgFhES
 v1Es7XDikxNjNe5YdFgFfiYJ/S8yGN7CWw8Q9hUaMCO8eL1FaFw4Goq6yTRZ2lJu
X-Gm-Gg: AZFdTZcLlF6QKJo3k29iZCJ6NqRtKkx0n3ihTmmyzJXtBFzIptw6MZprImN3nxRbVv+
 bptMTpEjTIukgzFVjb30rvHkAfaKpQdOo0lFyQFWhvoer6Mj6cBtJT1W0VWNOvQ16n1vwqdAgnX
 Q1zbXmIGKz3+Vg7g/M2NzjegZ0yd4BHAoCS/iyRZqo+N8oCOE2XuyWagdtUmwJ/5ojVOi16TNC4
 ++sU48yKnWA1I2fiOMOmvOFEgb4H1jxXsaM8E2obShNlGjX2ZBZ9/X59MhtQbmbnia+eJp0LQKZ
 g/lRT2sO9yz/FALH0uZ/D+HPAkdkmedZ1IS4PsLuxNxC4KApoGBTNOld8OuCM9UiH9yAp/AaMh0
 BgCmsz+1IlMLjWb920vvjM7K3qPXXWJYTeY67drBtgeNgiZwIMOd9vv4hTCilF3Zb5YqdhAe1uI
 O2uqYjBUC6vlvN8mn4avVZnI1OTCIcvKzvrDdW8LWIcVVBI0gwQo10QAIrqWio9/g+QQJJz6d10
 Zuw9b9MOc+HZHav2guSuh3Mq7uqT7g9sV3dozvmAMviIehoNXF5DF+yUoK+g728DkBYGDtYA8c+
 TE6m/kJkQCmcu12N1OduapMUMGdNTFTTfo9JIKXvgqucexJN/snfPm6J7Q==
X-Received: by 2002:a05:651c:a0c2:20b0:3b4:7f1a:d0a3 with SMTP id
 38308e7fff4ca-3be737cd7d6mr2800181fa.21.1797701112705; 
 Sat, 19 Dec 2026 09:25:12 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be48b2ccb9sm6134461fa.1.2026.12.19.09.25.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:25:11 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 22:25:05 +0500
Message-ID: <20261219172508.2533307-1-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 0/3] Enable Ethernet on the OrangePi Zero 2W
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
Cc: Sergey Matyukevich <geomatsi@t-online.de>,
 Vladimir Savelev <anykey196@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables the 100 Mbit Ethernet port available on the optional
24-pin expansion board of the OrangePi Zero 2W in the upstream
orangepi_zero2w_defconfig.

The board wires an X-Powers AC200/AC300 EPHY to the H616 EMAC1 in RMII
mode. Driver support for the H616 EMAC1, the AC200 MFD, the Acx00 EPHY
and the H616 PWM controller has been merged for Linux v7.4, except for
the H616 PWM driver and the DT enablement which are still under review.
The defconfig uses Linux 6.12, so backport the required pieces as board
patches and enable them with a small config fragment. Finally enable
DHCP on eth0, like the orangepi_zero3 defconfig does.

The expansion board is optional. If it is not fitted, the AC200 MFD
probe is skipped according to the SID variant selection, so the I2C
timeout seen in v1 does not occur, and the PHY driver verifies the link
PHY ID after powering the control block so probing fails cleanly instead
of creating a phantom interface.

The patches are independent from any other OrangePi Zero 2W change.
They were tested on hardware with Linux 6.12.122 and also compile with
the Linux 6.12.3 used by this defconfig.

Changes in v2:
- pass the SID configuration cell to the AC200 MFD node and skip its
  probe on AC300 systems, avoiding a two second I2C timeout;
- verify the link PHY ID after powering the ACx00 control block so a
  missing expansion board does not create a phantom interface;
- document that DHCP on eth0 fails quickly when the board is absent.

Vladimir Savelev (3):
  board/orangepi/orangepi-zero2w: add Linux patches for Ethernet support
  board/orangepi/orangepi-zero2w: add Linux config fragment for Ethernet
  configs/orangepi_zero2w: enable DHCP on Ethernet

 board/orangepi/orangepi-zero2w/linux.fragment |   10 +
 ...mfd-ac200-Add-X-Powers-AC200-support.patch |  310 +++
 ...add-X-Powers-AC200-AC300-EPHY-driver.patch | 1672 +++++++++++++++++
 ...add-support-for-Allwinner-H616-EMAC1.patch |  208 ++
 ...llwinner-H616-PWM-controller-support.patch | 1430 ++++++++++++++
 ...llwinner-h616-add-ACx00-EPHY-support.patch |  218 +++
 ...ro2w-enable-Ethernet-expansion-board.patch |   48 +
 configs/orangepi_zero2w_defconfig             |    2 +
 8 files changed, 3898 insertions(+)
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
