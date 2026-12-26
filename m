Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E579606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oWtL5tDj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwcjci6m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF5E880C10;
	Sat, 26 Dec 2026 16:38:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9-yVu39aT-EP; Sat, 26 Dec 2026 16:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EBF2280BF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303129;
	b=EZPUVX/ygt9CtAN91q8+m1r8mxuqGpPdm33MRIMIWjWo3cNturJze4Owl3icxwsCMHFT
	 Tz2QEcwJblhBgSncYs4b/6DqNf4hVtP5TIlKsCzKyjWHtNaqdjxO8k8fKk+0wjhU2neEo
	 9bMuVfTKTEkKp0Jk7c2KSqCFmsWJtZhM8tHigBS5AjPs/6THEV8nbrI/4raR2EgPmg2+v
	 S4hNeNQ/UK9QFFJB7ZxYnyo5Z8Yod0j9NTn+lKxx9TGEsR1wep/VKulpdlULVYQi3NET+
	 ONn1NoB7+NhFPIsdrRY7PnPBhBYf4m7/q766ojpew5DFJs3c5EvSyj9bcGrReU7amxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=99oihaQOcFaui5mmYJEMARhIsKYUyEYcjXqGNFTtefA=;
	b=g5KQVg73cTCUCuwYdcZQM6hgfS4oZqXMmqbIHe/34O5MrzSKgbSZ7AOFfdFDSMAzelly
	 UeS2GYMqRTAnHECJJahKatozF11QQG2MAFMmO8bm9vSKZV0ak5rPtF23adT89V6+YBtN1
	 ZCJv6oDnJdsfRGJBvU5+khY+pbTc5CX+H6fTEmd2HBEE0NPRLAN5/Ex7n5XMdV1pdwbjc
	 zCICKEty2UndVTRQHsZbZ4N+Y2ZpNm+FR4zhRcpwJyKbP0uFMIX6eG5uIv7XHUFJ0PjCQ
	 D8a8/1uAQmft4I5JpbZ7oh0p1cGITLUrDHWAvjpSJZyfdoZbJIh4CUDh9S7DylhygEA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303129;
	bh=99oihaQOcFaui5mmYJEMARhIsKYUyEYcjXqGNFTtefA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=oWtL5tDjeQXDggWr2nRrs9r89l/RWvm0VDdIsSLb4j7J/YSNoH1XTp8lt6ozUm7aT
	 UaDhKGvC13UYZN7DhQwReGUMaUGkrQYSnZmxAqQkvx9Yz31XlTp8tDVhArC7NRlSNM
	 SV9w/Y2+ty7w90YAgKCvM8zof9+nqIIyOeWlVSMRJrvwz2mr9mRdEsYIPKMLKUfNWr
	 YNUtKi8qxCvUEgtAteGFlnvgDYnNiE8BVecnw2XOpw0IZ7P8eZIYaLKawlVsoOU3Ep
	 0ufJ1Z9ubrnXD09WNK4xcRL8j4TJK+G7Pz+AS3B2NS5M128EzA/QJk07aOf7arlNz1
	 1OML2nlJpW8Zg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EBF2280BF3;
	Sat, 26 Dec 2026 16:38:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6ABA522B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5CD314043A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ZpnZO__9UXe for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 31BA640354
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cwcjci6m
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 31BA640354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:45 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so37292075e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303123; x=1798907923; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T85k0sgu6Q+Hfi5piOXa8CL0B/2/31aWdF7g1Vqc+QE=;
 b=cwcjci6mI4NsVLY6+YmH/yn4tXzGP/QBDO4iEJTIr63hkaitbq/Ol3pSeVlAJYQPs0
 4Kio7jVaEhEFn5BnG1SqGcyoydxEnemov/PMvNVG4kRjfxo+rhe782As+XPY2z/2WM90
 q2vEXhNXTZxj/Nb6xi618Pi4leJOi9BAsY1Z+iD6Xm5V0TzPGii/E7EKqlPr3GobC5CM
 OfmvNsaVVq6iNEtHo4iE30ITzcOvXSZzftL1EOeldCoWFh/ca21Daq7LEXx9jdFeBpYL
 6QjFZREvtPR4xhNsannYnmZuZ1F5mbbpXKVEMU3HIXTjvXwcH8xtvcCkuZcu98A5nMPE
 n2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303123; x=1798907923;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=T85k0sgu6Q+Hfi5piOXa8CL0B/2/31aWdF7g1Vqc+QE=;
 b=dY1vNsrFZ3WZ7VoJpfDuKjKMxOOjDJXXogSaYSB9KYU01fjV315OYQ3Bnp33PTONYw
 8LL9aBFujKyRFXIEQvatLL8VefkrLb+U9r5otvUf9An/lyH6ACW57GlSUoh8HC81qc16
 tdgQqYO1DiXZHwWzfefIn54DKnR4GdKEuZFT1VyxipVcaEC0EOEXME4j49PXGLpGFGom
 KvPY1pmotp5jVeg+zaOg3y/EgXwe/UlBzqVkbwnivzUlvCjdmaBwaeSRrZ4CdRSUQCul
 Ea/Ytu9fePWgbN8hZiA8ReINBDISWL4gJe/37Qflpt+LO03mJAy+ZBkICxHFQowEMIHX
 KKRQ==
X-Gm-Message-State: AB4q+uFhS1JMu5Q43DjBkNsRMMFPnaibkbCJYjtVB5DOSNGZb5xRK+8M
 BBzd7EwlYm3fUzolv1U2/GscbuvQ+hgPWPMyyAJVelkaJq9SbKEOw/jMuUcOQkrI
X-Gm-Gg: AZFdTZfoDdtZCoBSEoRCkXfvOfL2/dMC3K+4r2pb/NA/Osdww9noRLGrmmXsrIcEz04
 u+rgqE9lWmzGkDyG1KnzfI1h3JByuvrCQ0SbCesMh6RX26Z9ogiIbum8/4eAkeG8w4SBGM4xdDC
 chfzFksmZe5GVrpcmyuQgA57Z4tbx4eMYMzpeFoeUn3oM7WeVz24RnybJR+b5hV0mQNti9+kNk7
 1DG9DHYQcNlXeJkfkYRGlO/IemdP63E4SM8tXd1ZhiaJF4OqmidiSM70wR9TVr/pdIVkMbWpG1b
 CAZTDRXdGmCUY1ecxB/4OS6v1mHsW4yWzFC3ZyjT8przHxNXyc/l4ElPiNRH7ZEhlbEB+9Ej/zi
 /ux8MCK+/LF/AaFHpj3vQLRElU+3rbb2UnVBh4jCL1TSlGHwAvJudciWZNRnCN2VQs2HYnaoqqm
 5RL96NDmopiP56Qo1Vgwc2dWpvkPYbl7P6c7hSIhBmSCkRP/+YcXeUGvqL6gSHrRiAKvgdIl6M+
 ECTny6iHcSioSuMz3mFyLCAVCoNoBkLkaDuSu4d/jtw2PtJLPQMLeXvnJs8cBaMtxkUJ0/fDfFb
 iMSca0LFKbzLT03TdERpi4xcvkM9FvcuqY0YwXJW3kvNE9S8jT4GHxbWMCC5Z4+mpPTSahx0
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id
 5b1f17b1804b1-4bdcf8be546mr254573625e9.28.1798303123476; 
 Sat, 26 Dec 2026 08:38:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:43 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:21 +0100
Message-ID: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 00/19] One Wi-Fi setup for all defconfigs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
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

Thomas asked to have one way to handle Wi-Fi in our defconfigs, used
everywhere and documented in the manual [1].

The boards have the same /etc/network/interfaces for Wi-Fi in their
overlay, or do not start Wi-Fi at all. This series generates that file
with an option, like BR2_SYSTEM_DHCP does for Ethernet:

- BR2_SYSTEM_DHCP_WIFI="wlan0" starts wpa_supplicant and DHCP at boot;
- the board uses the default wpa_supplicant.conf of the package;
- the user adds the network on the board with wpa_cli.

Patch 1 lets wpa_cli save the network, patch 2 adds the option, patch 3
documents the setup, the others convert the boards. Three boards are
different:

- sipeed_licheepi_4a does not build and has no Wi-Fi driver: fix the
  build, bump Linux and enable the driver;
- sipeed_licheepi_zero has no Wi-Fi: remove the packages;
- linksprite_pcduino has Wi-Fi only on one flavor: do not start it at
  boot, and explain in the readme how to do it.

The dependencies between the patches are listed in each patch.

The setup was tested on the Lichee RV Dock, with the interfaces file
still in the overlay. The other boards were not tested, so a test from
their maintainers is welcome.

[1] https://patchwork.buildroot.org/project/buildroot/patch/20261226113637.2904687-3-angelo.compagnucci@gmail.com/

Angelo Compagnucci (19):
  package/wpa_supplicant: let wpa_cli save the config
  system: add an option to set up Wi-Fi at boot
  docs/manual: document Wi-Fi support in defconfigs
  configs/sipeed_lichee_rv_dock: use common Wi-Fi setup
  configs/mangopi_mq1rdw2: use common Wi-Fi setup
  configs/phyxbe_tess: use common Wi-Fi setup
  configs/friendlyarm_nanopi_neo_air: common Wi-Fi setup
  configs/imx{6ul, 7d}pico: use common Wi-Fi setup
  configs/warp7: use common Wi-Fi setup
  configs/orangepi_lite: use common Wi-Fi setup
  configs/orangepi_pc_plus: use common Wi-Fi setup
  configs/orangepi_zero: use common Wi-Fi setup
  configs/orangepi_zero_plus2: use common Wi-Fi setup
  configs/olpc_xo{1, 175}: use common Wi-Fi setup
  configs/sipeed_licheepi_4a: fix OpenSBI with gcc 15
  configs/sipeed_licheepi_4a: bump Linux to 7.3.11
  configs/sipeed_licheepi_4a: use common Wi-Fi setup
  configs/sipeed_licheepi_zero: remove the Wi-Fi packages
  configs/linksprite_pcduino: document Wi-Fi setup

 board/friendlyarm/nanopi-neo-air/readme.txt   |  8 ++--
 board/linksprite/pcduino/readme.txt           | 13 ++++++
 board/mangopi/mq1rdw2/readme.txt              |  7 ++--
 .../boot/extlinux/extlinux.conf               |  2 +-
 .../rootfs_overlay/etc/network/interfaces     |  6 ---
 .../rootfs_overlay/etc/wpa_supplicant.conf    |  8 ----
 board/olpc/readme.txt                         |  8 ++++
 board/orangepi/orangepi-lite/readme.txt       |  8 ++++
 board/orangepi/orangepi-pc-plus/readme.txt    |  8 ++++
 board/orangepi/orangepi-zero-plus2/readme.txt |  8 ++++
 board/orangepi/orangepi-zero/readme.txt       |  8 ++++
 board/phyxbe/tess/readme.txt                  |  7 ++--
 .../rootfs_overlay/etc/network/interfaces     |  7 ----
 .../rootfs_overlay/etc/wpa_supplicant.conf    |  8 ----
 .../overlay/etc/network/interfaces            |  6 ---
 .../overlay/etc/wpa_supplicant.conf           |  8 ----
 board/sipeed/lichee_rv_dock/readme.txt        |  7 ++--
 board/sipeed/licheepi_4a/linux.fragment       |  4 ++
 .../licheepi_4a/patches/linux/linux.hash      |  4 +-
 ...-define-C-language-standard-to-gnu11.patch | 36 ++++++++++++++++
 board/sipeed/licheepi_4a/readme.txt           |  9 ++++
 board/technexion/imx6ulpico/readme.txt        | 11 ++---
 board/technexion/imx7dpico/readme.txt         | 11 ++---
 board/warp7/readme.txt                        |  9 ++--
 configs/friendlyarm_nanopi_neo_air_defconfig  |  4 +-
 configs/imx6ulpico_defconfig                  |  3 +-
 configs/imx7dpico_defconfig                   |  3 +-
 configs/mangopi_mq1rdw2_defconfig             |  2 +-
 configs/olpc_xo175_defconfig                  |  3 ++
 configs/olpc_xo1_defconfig                    |  3 ++
 configs/orangepi_lite_defconfig               |  2 +
 configs/orangepi_pc_plus_defconfig            |  1 +
 configs/orangepi_zero_defconfig               |  1 +
 configs/orangepi_zero_plus2_defconfig         |  1 +
 configs/phyxbe_tess_defconfig                 |  1 +
 configs/sipeed_lichee_rv_dock_defconfig       |  4 +-
 configs/sipeed_licheepi_4a_defconfig          |  8 +++-
 configs/sipeed_licheepi_zero_defconfig        |  4 --
 configs/warp7_defconfig                       |  3 +-
 docs/manual/adding-board-support.adoc         | 41 +++++++++++++++++++
 package/ifupdown-scripts/ifupdown-scripts.mk  | 15 +++++++
 package/wpa_supplicant/wpa_supplicant.conf    |  1 +
 system/Config.in                              | 19 +++++++++
 43 files changed, 237 insertions(+), 93 deletions(-)
 delete mode 100644 board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
 delete mode 100644 board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf
 delete mode 100644 board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
 delete mode 100644 board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf
 delete mode 100644 board/sipeed/lichee_rv_dock/overlay/etc/network/interfaces
 delete mode 100644 board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf
 create mode 100644 board/sipeed/licheepi_4a/linux.fragment
 create mode 100644 board/sipeed/licheepi_4a/patches/opensbi/0001-Makefile-define-C-language-standard-to-gnu11.patch

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
