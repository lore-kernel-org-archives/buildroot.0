Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB614606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 11:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jgvupu9H
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE85B605E3;
	Tue,  8 Dec 2026 11:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NDSBVjEHPDQG; Tue,  8 Dec 2026 11:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93E1C605E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796727853;
	b=CjHV7MXlyD0E3bJFEIio0D7BvoP6KC+ZGWwg3p8s3eZUwJWpCQVFPXmNZBncCevf8BO1
	 YTWnAEuI8oTVBM99oHJgmtyQDFGWIqeyw0WK4BNWHKznjUHq3iWv+2ywi1j3dIghEZg+n
	 OHeySU1zJsTawtmJTr1eTVQjcnwy5D2FrhsB9NgLD+ybxlK2OAkPXoaNYU9Cbw0RrwH4p
	 zSC1DTZGnlXHDmTl1ZC5WVnJhIGx36BUR1RkqDPikQOsaOsPSqqkKaFzN/iQzDsNBwoHQ
	 mgGVeiEyEYRFcYkPVewwKiIa25TFg1FTbau3cKLTMzY2htgYNsdJbvvwrkIDBfnBwqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796727853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=R1E67nctkeBbqCPfF8xT3rkx3RFK7Grzbmw6Nrc/gQY=;
	b=sa/DmepwwyL3w3lXwzVEQHWFVPNV8BUTmoAvOPvHzH/00YR+B6xyGPcvrRKGyU6nnj4n
	 EFYgsqAQOmjW1iSY+BYD98vsvDW+NQQI+s3c6ylFQfJU8xBsPv8fW2aMXHoFxbOLymXo7
	 eRXHdPOGGcMRBl5ipa+njvaKuayZIyaAQ/2R21SwRqp6Oad0K8l7IqmCxzOl9hEFezGq3
	 L+nuPmJ2m74n+xJogYQAeVmQLTFgq0jUTi/kdkPEgWMCEkBgJZ/RuG9aHOCS7SsdJvHwS
	 YMhIo3M9Iug+ZutWPaAxe4YryFVioCfwR1C3K8TueNmRlECgC0UjVyT+Ud3tnAUYFfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796727853;
	bh=R1E67nctkeBbqCPfF8xT3rkx3RFK7Grzbmw6Nrc/gQY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=jgvupu9Hxe5AD3stdVlTfdgV18ErA7rbOUkdQrWcLCBEqsboZSSPUuG2PwlTi86nn
	 0Oom+ZV1jyYZmHAi+1O9x/UPY21vsepn5p6U+qC7KvtkMCcaipra7HRgxqrdu1eOwS
	 IgGsYkNcqWjvMIbOuuiA4ZuZcrIRVEgFGScQ047NY+QPz5NFGwbkMu6GQdvx0USah2
	 wjCkDojXVMddu7ckCNmN4NC0h9v/x7Z1gLL6w8tJL0x0LBTpcMdx4ajAn3mXwoPdAf
	 q9L01hFTjtroPGZHpxLztW32vnQFewtX4+TSe4X2hfoSpKX9chQFRAE9yBhtwyevEA
	 ZBNrU38bUGGig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93E1C605E7;
	Tue,  8 Dec 2026 11:04:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC6CF2BD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:04:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B52F380D73
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P2x_qCBl2Lvy for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 11:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7AA7E80D4F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7AA7E80D4F
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:04:10 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c5276c2a802so358724966b.3
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 03:04:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727848; x=1797332648;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ekC+RG0Lhz40VuHai5ObWSZctCMmDdCzsxRarB4EEXE=;
 b=iVnrV0VdSLG2pfU1ys19QGqQ8tM+miCOD93tkYZfGzeJAZfDEdfGklyQYJYO7bIREj
 PsGsdBgWmZznhE9UhnNSkCYLIxMXEmhqvPD8rio2NyXw9asAvNJOGAA2Zt7n9RX05gkw
 FAW/v4eMn6qfcFj2gysYF/gOpomHRWXbPATonXOJeFccPONfOnZgB0vjd6UzbE7B1uzo
 3iwNQ/l1vkjgCbyWUIKrTfHi6ivaltzq/3cz41e15PyM7HzwlZmlY/CZ7BKSWoPlpuz+
 nKEeLjvmri7lVs4HvpQu9ajW8Pr8YjbvDE0R6TgRwPljNB6j5PiAY8mTrOIaUPNzzdcr
 o5Aw==
X-Gm-Message-State: APuU4Z+rjBcjaGvoOrEMNw/bZcX/myOWwKgPW3Js8T6F2FnT5jS9kYVj
 oJXqjZ1TW1HxKnmEppVgvivIyDwLsKrnHlQ6RXP3XpZ+nbKwy8QDEsKqQmL/Ug==
X-Gm-Gg: AZFdTZcyFm1rklFjGA5OPoPejtnEte1qQWuOxXklpqk8pmJ3JP27GQadnDV8inQ3lpa
 l3uBSSmuMk9kVW+y88arfvCVLPudJd7iQHzDolp1bDEUIgS/9c8eKlHiSUJw5phXmEtKpibI2wt
 vd4okn4XpJs+3EyOisSe6mcLNRkSMYQTEItyiVtlUR9kkWoLVxFVGa4ekE541dsSRlEutNcPwW6
 ZGUnSEnlqTwHn5qqjFhyAPACltCf7DRz+kBtgDRuQKd242GpgWwf1R9499UsRZI3s72pyfq4tW9
 QFymFozQG19qoNw9r43xBRIpMclwV9axNlFHBN+YcHspzZodxHXltileG0M9MHjlIedEmPHJJiB
 UrjUNwXJ4lUUomfjxMrRtf3/+VXGlo4tk+E2k47QkFRvhytVDWVbhOEPzB6+77rlMrUGK4pfSEA
 eWVHRhcEY5nqwpWVPbhchfsvMGnRAPgaJmSEoVUEVNzJQPklxKKarTV+C4vaiuuatzmhZyW8Tfl
 JdNmvbvWAcUYbJ2KcEMWH3GOHvpU0Xe5GFO8/Vu8Y0SpQdZydxF2/CBqcLU9lEaREAWCoV9BHDg
 FGATbNqvr//WtBqp1qrBAOogvEKA0A7WBNkq+KB85SX0rY/Dt5gjxnjPPEtRzrlw/6uEEHq2gIP
 ms5dBEO2w
X-Received: by 2002:a17:907:60c9:b0:c52:7db:cabb with SMTP id
 a640c23a62f3a-c5261a396aamr796678566b.1.1796727847980; 
 Tue, 08 Dec 2026 03:04:07 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b2b91a1sm513772966b.8.2026.12.08.03.04.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:04:05 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 12:04:04 +0100
Message-Id: <20261208110405.2367818-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/usb_modeswitch: bump to version
 2.6.3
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This release fixes the link of the static dispatcher when jimtcl is
built with its zlib extension or ssl support:

  [...]/sysroot/usr/lib/../lib64/libjim.a(jim-zlib.o): in function `Jim_Compress':
  jim-zlib.c:(.text+0x3d8): undefined reference to `deflateInit2_'
  [...]
  make[1]: *** [Makefile:41: dispatcher-statlink] Error 1

The Makefile now adds the libraries listed by jimtcl's pkg-config file
for static linking, so add the missing host-pkgconf dependency.

Since commit 283821fc31c4 ("package/jimtcl: bump to version 0.83"),
jimtcl enables its zlib extension and ssl support when zlib and openssl
are found, so this failed whenever they happened to be built before
jimtcl. Since commit a416a8ef0972 ("package/jimtcl: fix optional
openssl and zlib dependencies"), which made them proper dependencies of
jimtcl, it fails every time zlib or openssl is enabled. The issue
therefore affects 2025.11 and later (randomly), and fails consistently
since 2026.11 and on 2026.08.x since 2026.08.2.

Fixes:
https://autobuild.buildroot.org/results/40e1490b9b64f96b5574bd8cd1ceaa4e6d50b7ca

Fixes: a416a8ef097250ad6acb9b073880ed2a44f7df62 ("package/jimtcl: fix optional openssl and zlib dependencies")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Upstream applied the patch from "package/usb_modeswitch: fix static
build with jimtcl's zlib or openssl support" in 2.6.3, so this bump is
meant for master, while that patch remains the fix for the maintenance
branches:
https://patchwork.buildroot.org/project/buildroot/patch/20261029081312.523050-1-yegorslists@googlemail.com/

 package/usb_modeswitch/usb_modeswitch.hash | 4 ++--
 package/usb_modeswitch/usb_modeswitch.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/usb_modeswitch/usb_modeswitch.hash b/package/usb_modeswitch/usb_modeswitch.hash
index 0bd9ee9889..276862a751 100644
--- a/package/usb_modeswitch/usb_modeswitch.hash
+++ b/package/usb_modeswitch/usb_modeswitch.hash
@@ -1,5 +1,5 @@
 # From https://www.draisberghof.de/usb_modeswitch/usb-modeswitch-versions.xml
-md5  cf3b9f052fe49b02b385848eedc7264f  usb-modeswitch-2.6.2.tar.bz2
+md5  c13ccd5b61060f7196f536292d49e90f  usb-modeswitch-2.6.3.tar.bz2
 # Locally calculated
-sha256  f7abd337784a9d1bd39cb8a587518aff6f2a43d916145eafd80b1b8b7146db66  usb-modeswitch-2.6.2.tar.bz2
+sha256  cddb987af80eca5bc9c364dc0ccd0e2b788de4d28626d017277a48c06b0453b6  usb-modeswitch-2.6.3.tar.bz2
 sha256  6195429209313925c0eba6c0da4ee7a6cb4277b99e35c886913f80f91ec20b94  COPYING
diff --git a/package/usb_modeswitch/usb_modeswitch.mk b/package/usb_modeswitch/usb_modeswitch.mk
index aa5646adee..e04de02a57 100644
--- a/package/usb_modeswitch/usb_modeswitch.mk
+++ b/package/usb_modeswitch/usb_modeswitch.mk
@@ -4,10 +4,10 @@
 #
 ################################################################################
 
-USB_MODESWITCH_VERSION = 2.6.2
+USB_MODESWITCH_VERSION = 2.6.3
 USB_MODESWITCH_SOURCE = usb-modeswitch-$(USB_MODESWITCH_VERSION).tar.bz2
 USB_MODESWITCH_SITE = http://www.draisberghof.de/usb_modeswitch
-USB_MODESWITCH_DEPENDENCIES = libusb
+USB_MODESWITCH_DEPENDENCIES = host-pkgconf libusb
 USB_MODESWITCH_LICENSE = GPL-2.0+, BSD-2-Clause
 USB_MODESWITCH_LICENSE_FILES = COPYING
 
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
