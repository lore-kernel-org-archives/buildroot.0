Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F106606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c0Ey3smN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJnpQZnl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BCEF6067E;
	Sat, 26 Dec 2026 18:24:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qd9N7BKST3qa; Sat, 26 Dec 2026 18:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8C8486060D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309448;
	b=ci+1G/85o8zz3LUTDQ+TZzN7xc1Mca00Zbt0ni2zF3yUb1XmNHdZhz1Q+LCihhcTnahi
	 Q76y8oYnaO6bRnpPyLrW63f7r6l36nU0NVEZZP0mro2OA528KCCVkyde6CF/Ug1f8KUWX
	 REX8FNt/ZWEWn8IK0u7hRMrP28od1KvcXDQJO9rMTb5sDsOEyf9zH84/YxGAun1G/xTos
	 mceldal4zYOG/3WedutwExL8VOI8MjnVny2v1p483bODiLuNu/i6aNRt3s2Ow3Nrn4YOl
	 8rww+5XP1Ge58ysfQcNCJirgib8bMp+/QC7Rz2+7knP7ucGD0KguvY+m4S+e0d53VsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PA+lzawohhvmr0BfVZjqb3VtmBri/YNdUhKAifS9uuc=;
	b=pxQ/YzBqKx0zgmzf2ByiOyuj6UUB6zGY1kH4Dwy0HMWe1ScLG1kF8KjNDIt6agVDWqPp
	 /RQAEKbsCJoC0PSopDXgFIZ7iz6fxPeNLQGakF9JnjnJKEJtocYV9p8PhZ8EVdqfiYSid
	 TkJC/1TwizDTMTsIdb+bsl1xOx7n5Ycv/aNNbZnDE/jB3AmarJqkCk5ELlaGZFFArTNti
	 9mCW0ceCOnXXBvtqf45l6fBYshybcNLQa1AI8m2VJuSr6alYk0FvmmBTcp9EdleLr/xDQ
	 GnFWdf4TLzQiGFzPJJWPWu0EnH6JUhBrsWCL/3FQadhI00YyIPltYk00CGFM8bf6EuA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309448;
	bh=PA+lzawohhvmr0BfVZjqb3VtmBri/YNdUhKAifS9uuc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=c0Ey3smNG9FuYpH8OlR9cU0BO+AQlGdOik8jap7oefZKzpSSrcfsrxjoRAsQ4Ntx2
	 Ymhzacyqu3vFxrLITgrsyKCtXRnXFen4uOmKg6BsDeA7aLGWK6Vn//hQmZ7cjVwp9K
	 ABAwZ5vW5IiQ+TUMI0EI1lshReRw9trNr7eajL1m5rmOhIoSEkQdb8HGsNRsyztLcq
	 ajC8tjafac2YlGDvtUpScKVAV74gTbuAHmPlTffUMy5d/xzX3QvtyIG6dEvywt3MIC
	 Prb0ByEvvzta6GGVytaZtKoBzJwtOEtw8NMFgRsRLvslcqt6aa48yQgY72z8UcIeIg
	 /ZDYNQKUMF5Bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C8486060D;
	Sat, 26 Dec 2026 18:24:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CC462F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 80B3280BFF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K8oONKcu9aky for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 249DA80BF3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WJnpQZnl
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 249DA80BF3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:03 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so38238275e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309442; x=1798914242; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eUMS44NkSVwdAoMhwPyPx1Ngk4fmX2Vt+mklgpbsV/0=;
 b=WJnpQZnlAIvzquN/pYTiRGLAYtDojiqRYD7L+9NbVSfE80/Y2gK29BXyiA47htQ/7n
 P58b0yFsfMgXuCv4EYeGHHdoclH9IqcGoR+8vMpjCyuruxvt/2tLi7KRWPHQx+EnThPk
 nd/nGHyi482xXK82RWJNInyTgv5TEFwBYHXW3raSz93hXBu9e4xzmZ6CnH5QnjUP6XtH
 551qzKnMtummAvQS0F++pGyXf3JNdQklKfTkH2FtbBBd95SyG2AyOgKGAHcmnz0sMnQ2
 3y9iPB6OHQqv91MEyoXkL7aJaj/CVmiXnplgZ2K3agNiRrsnmIHyrqn7QCCJcGSGnYJp
 YJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309442; x=1798914242;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eUMS44NkSVwdAoMhwPyPx1Ngk4fmX2Vt+mklgpbsV/0=;
 b=ipE2Q4XYgotNpTEvvbaWljIsVQHUk+6/Dd6Mn8PdpIkbKYgJjI7ihcG0Z61ruvo1OF
 2uU6eRGDtvUHyNYnV76Zk0joWhoJ9OdzEFCtEIHtYg6CjGCRrQsQYFp6OoWG8nJsBu1n
 74DbhztOX7vrg5ozWYzBqZAYX4Y90GL8WqnbwK1/aGq3Gk+Rs6JBQsJ2gNlDARdrvDW+
 ICqYlmqSv4yNS/v8x34zaN6uWYCGE3z0mqIDOsWJrUpuT0WJPPnvDOPs+jJ3bw4idomL
 EKChJy5Z508lw6v8MEhGw9W8/dNR0SFC36ezaxAU2gRdJle/zmreJeUf8e5wctSsZR3s
 lU6w==
X-Gm-Message-State: AB4q+uHngnZL0KuAEZO2+swb+9QYvSNNiMRyu/8ZNgiYVqwZ9hSO/AYH
 lUmh0owkaiBjZazlPy60KjT1ZcA3Elj5btwWS7p4jAn+Zv23tPEURFDeLJ4s4fr+
X-Gm-Gg: AZFdTZchhilUtNHEUoyBjNBjpmjgERtR9bSBHVb0zbY5NgLmnMetccAR29gB5KQ8bSd
 KWQqO3+3NybYii2kwOKBOdmxjgGFgCEkVjLfEMIr6c6oGQ1J32hc3/+B1EMU2f9Ft4yikpYvDY4
 VpdltTo/yrbGsNBSUcBf+cY4zfsOS+DrEiGlK6+ECa+xrR0IxeMzM42nf9GzPJCUanwC41u5++8
 faarOpfzafop05hgMR34H8Q6EhPY25Dj/wNoBY1tApIq177WraZA3/41lJ18x3KP5fFeXk1G41/
 N4EG5TUsBMaGLdCM7nbbfgzdLc2tUjDbW6Sjyd8mEfGcI6tlXEpz2hpwoSnDJPzx8B/KwtGEXE4
 jy2dypN72J0H68oi3bDLkWtnfTzF0bsgpuwvaNb/GJb/h5LamOB6gpP6OFPhhvxwClEcbdz3b0X
 sB0r/ucqypTVRwQ/mOorhR7u6T14qKzxV1E2GUPMD2Nit38WW2bUCBxwuTyv8Nm2Flg6asQeflv
 biB5icudwwqP5u0fUJMW6/F5Nn0bfItUGkeE8BQdCedYld19c1ppeGuFOOcubO6NVMCBS+16tlc
 asBgTTilBxi0ink1n1tbdbU9yo5K5HGqhhwmo8ThokLqPpi180JCIUBVikuBeQf4fZmqczrw
X-Received: by 2002:a05:600c:484f:b0:4bc:3a46:f6e7 with SMTP id
 5b1f17b1804b1-4bdcce55d91mr205159765e9.3.1798309441768; 
 Sat, 26 Dec 2026 10:24:01 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:00 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:23 +0100
Message-ID: <20261226182332.679010-10-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 10/19] configs/orangepi_lite: use common
 Wi-Fi setup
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Use mdev, so that the Wi-Fi driver is loaded at boot.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-11-angelo.compagnucci@gmail.com/

 board/orangepi/orangepi-lite/readme.txt | 8 ++++++++
 configs/orangepi_lite_defconfig         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/board/orangepi/orangepi-lite/readme.txt b/board/orangepi/orangepi-lite/readme.txt
index 5f402bf207..430d352d9d 100644
--- a/board/orangepi/orangepi-lite/readme.txt
+++ b/board/orangepi/orangepi-lite/readme.txt
@@ -27,3 +27,11 @@ in the output/images/ directory.
 Copy the bootable "sdcard.img" onto an SD card with "dd":
 
   $ sudo dd if=output/images/sdcard.img of=/dev/sdX
+
+Wi-Fi
+=====
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
diff --git a/configs/orangepi_lite_defconfig b/configs/orangepi_lite_defconfig
index f1c63f9b1d..10795d43c0 100644
--- a/configs/orangepi_lite_defconfig
+++ b/configs/orangepi_lite_defconfig
@@ -6,6 +6,8 @@ BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-lite/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="OrangePi_Lite"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the Orange Pi Lite"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/orangepi/common/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
