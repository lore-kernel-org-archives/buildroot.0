Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1344C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dJK3I0ug;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5blTE89
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E53E560617;
	Sat, 26 Dec 2026 18:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H4YXhfadEztq; Sat, 26 Dec 2026 18:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E213E6064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309439;
	b=pihf0KnzIDDzjwqr/GtlGknJH590kG5WCBL5YSbw3maM4vgnS+yS2Ts6v2ggZxL5Ibu3
	 /WrlUOlIKWd1UPDGzVGwftRF/mAbA0vImjygHz8oQleuZZcMDigpY4Y3+rZDSXEF/PwJc
	 XWE6HQ2/D1hqBsXkSVNcbCuwlLArTpikqhQL4v6h7g0JSf0Vee6NeMaF9s0dGsLlcszoP
	 4ROnF6yMj1g26YwHXd1U7sRmw2mQ58vUhxX73pc7ghpVIHVwzG7ANy7zi+hkXSR8Nkpk/
	 wHI3aqpJ+0AWsMGPzTE8eX3rx9j3uIMPvZwMFAQdSFA5HK2RAZhKaKM27rbui0+Uu7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=If96c65S1+iSUiGF7sqmORtNG8ko99Vf3swiV01RDmQ=;
	b=DkYjYnA4c6nGaACKzfB8UOO5wWjyrOcV94cxKkJigjQIizdthX3oPnjJsSzsRVedeGuA
	 sK83BGufbC3l9CDCEeX/WRNwgwvc+o4uYoEfPhpFDQXCMzr0H+PyaHK++N+sAdduyj2d7
	 JJD73ZkBefdW0NpbcgpQhol19Q6OzcuJa+hDiS8jersCD7qt0YVKM+VUMZc+LsYHzxbQF
	 5TQaU5QxvZxoKNdp/Qmj0UaJxqGUhlGncYnRGlPQn/UCUMmlV5Hic56mb9cuhrzOZelh3
	 iwcU+hl7bQ3OxG34HynSqGh+Hao5MjxVbxhPe6bNjGewzWOlZJ4j4JT6nFPMpnVRC+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309439;
	bh=If96c65S1+iSUiGF7sqmORtNG8ko99Vf3swiV01RDmQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dJK3I0ugFzzDM2O624ynCmuxJngBjnecqU++4d/k0wZuFT7QtD1URfYj1av3sbweG
	 79BM7v0DceST6hDtrbrMn+S/VU4BgNLRq4uSYvvwLxYChOh3Ry/MjUHddPU62BD4uZ
	 HDg2rcbtP9YVG7CyVngq1LZ+zWlhQBJYNrrKn+AZw3wHKQI5sA8qEYKnGHQztkwvKe
	 JU9h31DWUgUw/AYa47QtaXm8WSief+t+FDpWApDg1vDaXMtYXv52JzoegNrkRaVDWr
	 RxRZtvOeQnkrKmrYN/wCTVYqK6EEcJnbooPw/RcSVsY5AC1qPqJWzyEuCclD7TIK+Z
	 mUTXP/SrJvJRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E213E6064E;
	Sat, 26 Dec 2026 18:23:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CA1222B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 728E24063E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CxczII8deS4w for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 51F8440631
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=t5blTE89
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 51F8440631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:54 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so3311343f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309433; x=1798914233; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DFAdGKCV6zdq5I4/NmL5jKmezWEeVQ5Vv0MisnXaRZk=;
 b=t5blTE89M+PR8mHSuT4oAF7ADytD3ahAkzVVOdJJXjHaxykEl6JRPTg68BPAiz92zq
 uM7tUk7N0qmH+jWCsFQu22VmKqpoi0QZ4AYhbgWuyV4uYyz7PNFjZECZqz6Y+4jXit1M
 lYt+SJ7qtjNjsEKrq9pglJETbdO23fy8mlOLmqWQ+hnQr3jmEyOEJSQ2DHESBKAGgS3L
 MR8x10Xbr8NCRx9/TUTElFjlhjTtC5QHxZ+rjcPhFuzhcfkDQgnOX1n4jQVjJDBsQ5ki
 zi1p+NKDWWbPnHoYX7QbVYU5y9hmnaKEdo55BhuWsIsrzTQ7+Euw+EOSbigzsQ76jzXB
 BNQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309433; x=1798914233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DFAdGKCV6zdq5I4/NmL5jKmezWEeVQ5Vv0MisnXaRZk=;
 b=qngR9HicYxKLhznHiFirNK5KtZcfm7J5nJssq6JOFH9RL0101MDVeXmS6apVdH5meI
 3BsWmTDHq4Ja/DJbiH9Oh6W0DNkBe9LK4sO2T2dauLFTR4zc7gjWE5SXHPWUucO7FAc+
 /5g9pDmKo1WVfF4hIWxhbIDhA7nXtzddVpmJCXA0iwOW/8QtNmVWqBdFrQVJfwRJ5sUx
 8iZZTOdwtxaF0B/b3M6+NyNrQmAmj+81EgQkkTpyWOCZUQJLcraJTYHjWQomOPYbAHoB
 bGSPBrrwuCauL86WgCVUc72bJF5uD3KGA8UsDGLNuDToDoxhCwOSyuXaY5vd7h1z419b
 kwRA==
X-Gm-Message-State: AB4q+uF6Jl/NCBHKkFzLCa1sh8kb+aWo5txSzoLo+lUMSxZgEGYJYUh6
 2rtc84FFThdOon0miMYN1rKRHwQiPFBW1wByCfceNDnQxowIIgPUIuIbg+qnrGtZ
X-Gm-Gg: AZFdTZdWEts4UxH8kwPyCbgE3pkqePApwkPT9aUginFrZJTaI5urLlFpqGUVQpjMJHe
 h7dG6aqeZF/vALt2NTmkFTmU0yD3VMGma7w12QrRdU2ZrJUkTStrIqBgyH2rr+RERrcqyuHQNjw
 HWimMuCDHV/iRQoC9Z33naPD0KzKEzONzmgEJ2PPr6DekOcWJWCZdXMLSXkD07/0Jy9fhTeV58s
 WG3ntkcJa+cvjWdwLGNNsDOeD4uhz2vLVwlH4/cvy1oZTJ8xxdJFHC06+TYhYUcq+FO70AnRdxd
 mC/HaWC5dWm2ZgT6y4TTCOWCG2JmZERFLVlL8nf2Nw6i2/KtbPV9v6gDstn/PTtYzCPA9QDcbtl
 XLtog6ROoXKJjIqcNN5kwAX01Whj5BGYM6jdWScXjec1nMtMjQguJHyT2RkaQNsmPSInVfZ6zFf
 VgV2zmGfCRPmnPVfoHFVuxxA8T8rTbDi3skdR+JLlgErMXA3iVKCugXWROfDn3aWSIRC7eL8jLQ
 KFFIBGroalwHd6LSN1ptuFVmZNMUom0z63fC0f8mG9rLNRA2XH9h+FwJFp1To5/t5Lq7WCUhRP9
 mSk30CYdTRm4BrsGBpeS6RxwyZ3Dy64rkaKSAuoEWnVIVGDlq1ccLD/L3x/joiFQyzfxBslO
X-Received: by 2002:a05:6000:22c9:b0:4f1:5c5e:4868 with SMTP id
 ffacd0b85a97d-4f15c5e4a89mr5863070f8f.42.1798309432806; 
 Sat, 26 Dec 2026 10:23:52 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:20 +0100
Message-ID: <20261226182332.679010-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 07/19] configs/friendlyarm_nanopi_neo_air:
 common Wi-Fi setup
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Use mdev, so that the Wi-Fi driver is loaded at boot. wpa_passphrase is
not needed anymore.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-8-angelo.compagnucci@gmail.com/

 board/friendlyarm/nanopi-neo-air/readme.txt  | 8 ++++----
 configs/friendlyarm_nanopi_neo_air_defconfig | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/board/friendlyarm/nanopi-neo-air/readme.txt b/board/friendlyarm/nanopi-neo-air/readme.txt
index d398859940..db42108647 100644
--- a/board/friendlyarm/nanopi-neo-air/readme.txt
+++ b/board/friendlyarm/nanopi-neo-air/readme.txt
@@ -87,9 +87,9 @@ board).
 Wi-Fi
 =====
 
-    # modprobe brcmfmac
-    # wpa_passphrase <SSID> <passphrase> > /etc/wpa_supplicant.conf
-    # wpa_supplicant -B -i wlan0 -c /etc/wpa_supplicant.conf
-    # udhcpc -i wlan0
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+    https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Enjoy!
diff --git a/configs/friendlyarm_nanopi_neo_air_defconfig b/configs/friendlyarm_nanopi_neo_air_defconfig
index 9d9446eb1d..0acb99f049 100644
--- a/configs/friendlyarm_nanopi_neo_air_defconfig
+++ b/configs/friendlyarm_nanopi_neo_air_defconfig
@@ -8,6 +8,8 @@ BR2_GLOBAL_PATCH_DIR="board/friendlyarm/nanopi-neo-air/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="nanopi-neo-air"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the NanoPi NEO Air"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/friendlyarm/nanopi-neo-air/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/friendlyarm/nanopi-neo-air/genimage.cfg"
@@ -22,7 +24,7 @@ BR2_LINUX_KERNEL_INSTALL_TARGET=y
 BR2_PACKAGE_LINUX_FIRMWARE=y
 BR2_PACKAGE_LINUX_FIRMWARE_BRCM_BCM43XXX=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
-BR2_PACKAGE_WPA_SUPPLICANT_PASSPHRASE=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
