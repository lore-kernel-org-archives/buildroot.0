Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41EB606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kga42Xd8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aVynUGLz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9E2480AA6;
	Thu, 24 Dec 2026 06:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8mGEeJGomVEr; Thu, 24 Dec 2026 06:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5A2E080440
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095399;
	b=HZugLbjREBOY7H10/gGNukBI4BvDabH0JdAt9hYf6Rkn5hwjSp8Z57kXMvNBCEOqOqXE
	 L2bra28XmHUke8HFHT0EnUXakpmhk6Pz9njgN/OVj06z5CYD4uaxB65VT8WrbIi5hYKq3
	 WlJMg1pyUo5AstA76sMaSn1AH5/PX8WcQz96fGQiN1ak8dYRK42vpytqTIjLH7IYhqOVE
	 oZWFBqx07i9fvWrhbnkHHKl4rAaitzdK3vpVPorQ+pJBak+6uOaSB09lUEFrZiCX8Q74A
	 16KaF6XO7Uody1Q+gh/cw2xYCgfxuYHAc52qZW7Y5MWOiYn2JmV0+otJvPbxqYVLhYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NO0T8szayO3kipZwJBNLwlAG0GwsbW6snMHvvFS1kiw=;
	b=qwIDqfsRG1x7XYD2+SBpVodhMujNHbNnEi7I/MULUHBz5XqWni6SXnFnQa0RVaHdWr7C
	 zchi5ui2wWZgwDr5FXCjl0dR3UUmPqVOqgBHTszxb5wiw5A2CeIQuSSVvVo6Hu3HLBQxU
	 LO9wReEZb4pLXeoU62eJ/1eBZSri+bUIZ7ZZs0r+jY0Yhv4sgpJz8tZhumccwXkDdA7cY
	 3XsruuKr9s5sCEr0lnCNGs6i4KplSekfbvonbdLiEmhdC8bUB099FIqIC97s+8aV5vGdy
	 oKqA8sXHbSPTZi9zQ4lZ70T9J6y73D+D1Hm/t1brdjuZC2fOck68EVTsHhI5lBChvGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095399;
	bh=NO0T8szayO3kipZwJBNLwlAG0GwsbW6snMHvvFS1kiw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kga42Xd8Kd0WaudCJXZRT51wWAnadVEPydHfg4U/p+r4dabbEyDEZWwhfFw8ebSLY
	 d6cIZO5P/9Cwu7SDEZvV0xa4LltyMacNpFGN9TFhkPgiESmbcAAk1pZSi6ythHKSSg
	 ga8ITTB55EkR3IaWXa5QtXbXUgJ6Og0E0Tm/W6YumwSPcDNthjFGxuH43Z4bM37K/U
	 98Sd2A1sQaEew2ssoG6D6GGnyH9HRaocfTWODopkCu4thIKxdg+Z6aFR11/99d7jBA
	 wts8qlLPtVtL0BJ6RAEp4kfPunyLjbLR6+ZYlfTJmiANP3hdk3sl/k3b1dpMlb1hgL
	 fkLfyjEt6iQ+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A2E080440;
	Thu, 24 Dec 2026 06:56:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C974F2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C718140CC9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q-Zg5Dc5tWrw for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AD17D40CC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=aVynUGLz
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AD17D40CC2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckVxINK7iOfWgckVx6LOl; Thu, 24 Dec 2026 07:56:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095387; bh=swXkVkm/RtIpuHGFahr70miRdpHzdv8MsmEJ5poUgKg=;
 h=From:To:Subject:Date:MIME-Version;
 b=aVynUGLz6h6O2LSSmfUUyN+Zo9knPZe9d+f7nK6Gm/74A8mYZImW6F5XVOnSDbquw
 KHhUa7db69MRcIcBVPk2fgZoevHcjxIWKnHoQbTg7R9qYXHwoVjiTlI9QwoJF4+6Eg
 EUMksKiXpPIZqi7VJPQOlWjPum7AKDfrxGHKxzPOlP8p28vkDYFY15YehdjC4yk3za
 hTZ84dWfb55CWR9p6I2S+1ua743MNxM+QY5m+p+PWAkG9b2Y59p20KvMs/shal5F+W
 5nRWDTcbefJXmu0oVTN66xjkpp7b5rT6nrLpsySFQcNR/RFI0fANEzmaGUPig/kZTh
 OxfDw4pzbrpiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:56:19 +0100
Message-ID: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMUO5Y6JMDjR/IU6C8dfm+D0EtZ7FsZGyxVLnQH4tmuph2a4svj3Gz+cM3mH+6LVt+RXPu5IyZltNWoU96G+Vt5cn4lsrweXKqM3fPLkHFx+DiHBfVFT
 Vq5Po12dnDlZgOJAdJFvPmbhh/9nlYKn6LMZUaeDt8ucFLJoOjngMITrj8NbjsjP+cIwP2m4hkpIuDJddD/a0MpVxxLTGaHJjbMSoAW5akWiv3DW0/up4YI9
 R698mdkNt1K2n8WHVnIJCRfjmEYKPostP0RdQZP6avM=
Subject: [Buildroot] [PATCH 00/21] Mali GPU drivers and libraries for
 Rockchip and Allwinner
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Arm Mali kernel drivers and the proprietary
userspace libraries needed to use the Mali GPUs of the Rockchip and
Allwinner SoCs with a mainline kernel, for all the Mali families:

  Family    Kernel driver         Rockchip libraries    Allwinner libraries
  Utgard    mali-utgard-driver    Mali-400, Mali-450    Mali-400
  Midgard   mali-midgard-driver   Mali-T760, Mali-T860  -
  Bifrost   mali-bifrost-driver   Mali-G31, Mali-G52    Mali-G31
  Valhall   mali-valhall-driver   Mali-G310, Mali-G610  -
  Valhall   mali-bifrost-driver   -                     Mali-G57

Each proprietary library only works with a kernel driver that provides
its own user/kernel interface, and package/mali-driver (r8p0) only suits
the oldest Mali-G31 one. The new driver packages come from the Rockchip
kernel, modified to build as external modules against mainline Linux.
rockchip-mali and sunxi-mali select the driver that matches the chosen
library.

- patches 1-3: prepare mesa3d-headers, libgbm and weston for the binary
  GBM/EGL/GLES providers
- patches 4-8: bump mali-driver and add the four new driver packages
- patches 9-11: bump rockchip-mali, with a choice of GPU and library
  version, the DMA-BUF heap it needs, and a runtime test
- patches 12-13: new sunxi-mali package for the Allwinner libraries, and
  a runtime test
- patches 14-15: fix the existing sunxi-mali-utgard package on arm64
  with Wayland, and add a runtime test
- patches 16-18: Asus Tinker Board: bump and enable the Mali-T760
- patches 19-21: RockPro64: bump and enable the Mali-T860. TF-A v2.16.0
  needs its git submodules, hence patch 19, which also updates the
  hashes of the other boards that use TF-A >= v2.14.

Patch 4 replaces the v4 of the mali-driver bump, now superseded, with
the same change and an updated commit message:
https://patchwork.buildroot.org/project/buildroot/list/?series=2663

Patches 3, 14 and 16 fix problems that already exist on master and can
be applied on their own, except patch 3 that needs patch 2:
- patch 3: weston fails to configure with the gbm implementations older
  than 21.1.1 since weston 13.0.0, and with sunxi-mali-utgard, which has
  no gbm.pc, since its Wayland support was added
- patch 14: the arm64 Wayland library of sunxi-mali-utgard can't be
  loaded, since it was added
- patch 16: the Tinker Board kernel needs host-openssl since its bump
  from Linux 4.12 to 5.0, hidden by U-Boot needing it too
Patch 19 has no Fixes tag, as no board on master uses TF-A v2.16.0 yet.

Tested on hardware
==================

Bifrost:

  Rockchip PX30 EVB, Mali-G31, Linux 7.3.9
    mali-bifrost-driver, rockchip-mali g24p0:
      glmark2-es2-drm score 129, 129, 129
    mali-driver, rockchip-mali rxp0:
      glmark2-es2-drm score 134, 134, 134
    (3 runs, off-screen 1280x720, GPU clock fixed at 480 MHz)

  Rockchip RK3562 EVB2, Mali-G52, Linux 7.4-rc5
    mali-bifrost-driver, rockchip-mali g24p0:
      glmark2-es2-drm works

  Rongpin PRO T507 (Allwinner T507), Mali-G31, Linux 7.4-rc7
    mali-bifrost-driver, sunxi-mali r20p0 fbdev:
      off-screen OpenGL ES 3.2 test passes, 668.8 fps at 1280x720

Midgard:

  Asus Tinker Board (RK3288), Mali-T760, Linux 7.3.8
    mali-midgard-driver, rockchip-mali r18p0 and r14p0:
      glmark2-es2-drm works with both
    An Avalonia (.NET) test application also works on top of r18p0
    when started with --drm: it renders with OpenGL ES on the Mali-T760
    through GBM and EGL.
    The .NET and Avalonia packages are in this pending series:
    https://patchwork.buildroot.org/project/buildroot/list/?series=2604

  Pine64 RockPro64 (RK3399), Mali-T860, Linux 7.3.8
    mali-midgard-driver, rockchip-mali r18p0:
      glmark2-es2-drm works

The PX30 and RK3562 results predate the last mali-bifrost-driver
changes, made for the T507 and Linux 7.4.

Support for the PX30 EVB, RK3562 EVB2 and PRO T507 boards is still work
in progress, so their defconfigs are not part of this series and will be
sent separately.

Utgard and Valhall (mali-utgard-driver, mali-valhall-driver and their
libraries, and the Mali-G57 ones) are not tested on hardware yet. I will
test them soon and send fixes if needed.

The runtime tests only check in QEMU that the libraries load with all
their dependencies and symbols and, where a kernel is built, that the
module of the kernel driver loads, as there is no Mali GPU there. Only
the library versions listed above have been tested on hardware.

If checking that the kernel modules load is fine for you, I will send
patches that do the same for all the drivers I maintain in Buildroot.

Why not only the open source drivers
====================================

With a recent enough kernel and mesa3d the open source drivers are the
better choice. On the PX30 EVB, with the same Linux 7.3.9, glmark2
settings and GPU clock as above, panfrost with mesa3d 26.3.2 scores 158,
against 134 for mali-driver and 129 for mali-bifrost-driver (with a
local panfrost patch, needed to keep the clock fixed at 480 MHz). I have
no such comparison for lima and panthor yet.

They became competitive with the proprietary libraries, as for OpenGL ES
support and conformance, starting from:

  Utgard                   lima      Linux 5.2   mesa3d 21.2
  Midgard (Mali-T760+)     panfrost  Linux 5.2   mesa3d 21.2
  Bifrost                  panfrost  Linux 5.10  mesa3d 21.2
  Valhall (Mali-G57)       panfrost  Linux 6.0   mesa3d 22.2
  Valhall (G310, G610)     panthor   Linux 6.10  mesa3d 24.1

This is about features, not speed, and it is based on:
- lima: the mesa3d documentation reports a 97% pass rate of the OpenGL
  ES 2.0 conformance tests, on par with the Arm driver. 21.2 is the
  first release where I found this statement, so it may be true for
  earlier ones too.
- panfrost, Midgard and Bifrost: OpenGL ES 3.1 support. The Mali-G52 is
  officially conformant, the Midgard GPUs are not. The proprietary
  Bifrost libraries also support OpenGL ES 3.2.
- panfrost, Mali-G57: officially conformant to OpenGL ES 3.1.
- panthor, Mali-G610: officially conformant to OpenGL ES 3.1, with
  mesa3d 24.1.1 and Linux 6.10-rc1.

Products that must stay on something older still need the proprietary
libraries and their kernel drivers: mali-bifrost-driver and
mali-valhall-driver support Linux >= 4.9 and mali-driver Linux >= 5.4,
while mali-midgard-driver needs Linux >= 6.13 for now.

These are only the versions supported today: if someone needs it, the
drivers can be backported to older kernels, even before 4.9.

Giulio Benetti (21):
  package/mesa3d-headers: add optional GLES3 headers and gbm.h
  package/opengl/libgbm: add the FD_FOR_PLANE feature
  package/weston: only use the GL renderer with gbm >= 21.1.1
  package/mali-driver: bump to version 2026-12-17
  package/mali-utgard-driver: new package
  package/mali-midgard-driver: new package
  package/mali-bifrost-driver: new package
  package/mali-valhall-driver: new package
  package/rockchip-mali: bump to version 34f626298b and add GPU
    selection
  package/rockchip-mali: provide the DMA-BUF heap the libraries need
  support/testing: add rockchip-mali runtime test
  package/sunxi-mali: new package
  support/testing: add sunxi-mali runtime test
  package/sunxi-mali-utgard: fix the arm64 wayland library dependencies
  support/testing: add sunxi-mali-utgard runtime test
  configs/asus_tinker_rk3288: linux needs host-openssl
  configs/asus_tinker_rk3288: bump Linux to 7.3.8 and U-Boot to 2026.10
  configs/asus_tinker_rk3288: enable the Mali-T760 GPU
  boot/arm-trusted-firmware: fetch git submodules
  configs/rockpro64: bump to Linux 7.3.8, U-Boot 2026.10 and TF-A
    v2.16.0
  configs/rockpro64: enable the Mali-T860 GPU

 Config.in.legacy                              |  11 +-
 DEVELOPERS                                    |   8 +
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 board/asus/tinker/patches/linux/linux.hash    |   4 +-
 board/asus/tinker/patches/uboot/uboot.hash    |   4 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../pine64/rockpro64/patches/linux/linux.hash |   4 +-
 .../pine64/rockpro64/patches/uboot/uboot.hash |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.hash                 |   2 +-
 .../arm-trusted-firmware.mk                   |   2 +
 configs/asus_tinker_rk3288_defconfig          |  13 +-
 configs/rockpro64_defconfig                   |  12 +-
 package/Config.in                             |   5 +
 package/freescale-imx/imx-gpu-viv/Config.in   |   1 +
 package/freescale-imx/mali-imx/Config.in      |   1 +
 package/gcnano-binaries/Config.in             |   1 +
 package/mali-bifrost-driver/Config.in         |  25 +
 .../mali-bifrost-driver.hash                  |   3 +
 .../mali-bifrost-driver.mk                    |  23 +
 package/mali-driver/mali-driver.hash          |   2 +-
 package/mali-driver/mali-driver.mk            |   2 +-
 package/mali-midgard-driver/Config.in         |  26 +
 .../mali-midgard-driver.hash                  |   3 +
 .../mali-midgard-driver.mk                    |  21 +
 package/mali-utgard-driver/Config.in          |  22 +
 .../mali-utgard-driver.hash                   |   3 +
 .../mali-utgard-driver/mali-utgard-driver.mk  |  22 +
 package/mali-valhall-driver/Config.in         |  29 +
 .../mali-valhall-driver.hash                  |   3 +
 .../mali-valhall-driver.mk                    |  27 +
 package/mesa3d-headers/Config.in              |   4 +
 package/mesa3d-headers/mesa3d-headers.mk      |  11 +
 package/mesa3d/Config.in                      |   1 +
 package/opengl/libgbm/Config.in               |  10 +
 .../rockchip-mali.hash                        |  33 ++
 .../rockchip-mali.hash                        |  42 ++
 package/rockchip-mali/50-rockchip-mali.rules  |   4 +
 .../rockchip-mali.hash                        |  25 +
 .../rockchip-mali.hash                        |  24 +
 package/rockchip-mali/Config.in               | 403 ++++++++++++-
 package/rockchip-mali/rockchip-mali.hash      |   2 -
 package/rockchip-mali/rockchip-mali.mk        | 275 +++++++--
 package/rockchip-mali/rockchip-mali.pc.in     |  10 +
 package/sunxi-mali-utgard/Config.in           |   1 +
 .../sunxi-mali-utgard/sunxi-mali-utgard.mk    |  12 +
 .../sunxi-mali.hash                           |   3 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   3 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   3 +
 .../sunxi-mali.hash                           |   3 +
 package/sunxi-mali/Config.in                  | 155 +++++
 package/sunxi-mali/sunxi-mali.mk              | 186 ++++++
 package/sunxi-mali/sunxi-mali.pc.in           |  10 +
 package/weston/weston.mk                      |   3 +-
 .../tests/package/test_rockchip_mali.py       | 538 ++++++++++++++++++
 .../testing/tests/package/test_sunxi_mali.py  | 198 +++++++
 .../tests/package/test_sunxi_mali_utgard.py   | 146 +++++
 67 files changed, 2308 insertions(+), 104 deletions(-)
 create mode 100644 package/mali-bifrost-driver/Config.in
 create mode 100644 package/mali-bifrost-driver/mali-bifrost-driver.hash
 create mode 100644 package/mali-bifrost-driver/mali-bifrost-driver.mk
 create mode 100644 package/mali-midgard-driver/Config.in
 create mode 100644 package/mali-midgard-driver/mali-midgard-driver.hash
 create mode 100644 package/mali-midgard-driver/mali-midgard-driver.mk
 create mode 100644 package/mali-utgard-driver/Config.in
 create mode 100644 package/mali-utgard-driver/mali-utgard-driver.hash
 create mode 100644 package/mali-utgard-driver/mali-utgard-driver.mk
 create mode 100644 package/mali-valhall-driver/Config.in
 create mode 100644 package/mali-valhall-driver/mali-valhall-driver.hash
 create mode 100644 package/mali-valhall-driver/mali-valhall-driver.mk
 create mode 100644 package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-aarch64/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-arm/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/50-rockchip-mali.rules
 create mode 100644 package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-aarch64/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-arm/rockchip-mali.hash
 delete mode 100644 package/rockchip-mali/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/rockchip-mali.pc.in
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-fbdev/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-wayland/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-fbdev/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-gbm/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-wayland/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-x11/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400-hf/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/Config.in
 create mode 100644 package/sunxi-mali/sunxi-mali.mk
 create mode 100644 package/sunxi-mali/sunxi-mali.pc.in
 create mode 100644 support/testing/tests/package/test_rockchip_mali.py
 create mode 100644 support/testing/tests/package/test_sunxi_mali.py
 create mode 100644 support/testing/tests/package/test_sunxi_mali_utgard.py

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
