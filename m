Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DFC606A331
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WL64rtwz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lruTZiyB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F2B68200B;
	Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MfJzEIeSk0Vf; Thu, 10 Dec 2026 22:39:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 826E982002
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942342;
	b=LKreix1jsZuj+koaeqM0h+mpKLjj7Oncxt5OBamtNmQDiWM4vffngcGWrNkCWhEBqE2+
	 a7Qg5l4WmMQJA45wCwjKtuchCsinTQEvOHMgivscCZWLcJl8SBvQFWJQrU2HEgqMVOeU4
	 6S/11O2YtlmF3Tidr+9DDFzrUZa5x9Lr4OtNqksieO8KnBbequEdHSnYsbJGutQY9d3iI
	 msS6HGuupRn2Es6DSRHIpQxUE0DK3wdIOo9/CTYigBqUBJHvlt1haOzeHs/scMXK8ZN3U
	 QRfJACdpgy2C4O4sh189ZKqHgxVndGWg7CkByYwrT2XYvyO62WER/s7Hjis9NYGxbqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YZfnBjKyeyVVQxlyxqT/Zpkwa1zK9t21SEnkct4o7eU=;
	b=fN1E4/o/T8QaUdGK6xmGJyvzJlfQSo/WyJSUY86vjV+qXmKGeo999AH+CWybV26Z9+M+
	 W+WdYL5ROiuqs0x1l3QH9rN3hIsof37uwjC0XeArFu4b/FQ7cno26Ha2zzBXAWcAuFyAz
	 R4fkoWGFOIF5f9jIhp86zMS0ybyc7xzSNzWSEIogEF7gKgtkF5TYiRmZ3c4nPfT2LUinK
	 rKetb79Mxpu/13Vk2HWPZQP//DpNnt9xAsyNYDl58RMVreG71+T9RrbomiMTm1qxgntLM
	 IZZ+oTzSGGxFLFfN49m2l0QLoEUykACQD2XFCUp8i8/LEHAcSBnwYvbV3K8paKgLulA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lruTZiyB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942342;
	bh=YZfnBjKyeyVVQxlyxqT/Zpkwa1zK9t21SEnkct4o7eU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=WL64rtwzbETjAjwcAUhY+J9jEXesbVl2KiMh+dYo/vDoHVRzb/cXhOzropLqcaPRC
	 K5r+bOQoOycMeMfMgAp1KpiqsV2bia+b3wEFSuDQpkRCWOzYy9xmARFEcnfagPnzZM
	 /Z9iflxPgRCJ3AGLW2Zec6VnCdCadjryBZI49BYiFGiru79M6FyMnuyOv7+OqAY08B
	 QDkjQJ3D6Ts+HOLA6dggsFeZeHorAmIS1hK0YapXrDCNrqbzPIaXdcuKw3i0XvDTtY
	 WZ7916CPuNDzVfxrbpv3XJZjUEAIud3N6I2dcZ4loviRMQ0UGcTXjcvI9LQZbnbou6
	 n80ErUm6gGE7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 826E982002;
	Thu, 10 Dec 2026 22:39:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F3BF4778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA90F81FDC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KUcsiYRnoBq6 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0973281F9E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lruTZiyB
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0973281F9E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:56 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-843cf077f10so436045a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942336; x=1797547136; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/DilIP2fmAiDbitVvNU/NymLFh8pkL/vQACClM8DGYs=;
 b=lruTZiyBu1/y0/mDOpvmH78BcTEj7YZ/Re1OaXvzg2Mh2ccjsyFifUXoMcgoOHQOG0
 2j6AgF+yeOS2yZmYnK5fYhSlI/AY0LtE3nc4yFWIU3cIUfjW6X/ovhQ0XXd3X0b/3BBk
 k1eRnjMkO1KZhIMyCTHinpju+ekYluWSAbKQ4yAY4UYJNg9cjCNlweS1w+2XiSN2QCuG
 a9KkxXGfqN4mhJClQLrKuiLxLfQcFrrmpM3TMTJ5j+5FYnYWAj3+4E4a6taBiAzETrIz
 LfRKWXfc2yS/iEydl9L0lhznt0RbEYv12yHhmmrZvq+Yk8/DcqLD7LixE2U8SqAclCF5
 4XpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942336; x=1797547136;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/DilIP2fmAiDbitVvNU/NymLFh8pkL/vQACClM8DGYs=;
 b=qFdwADAQHt01YUebbgYKviBfHyUBaSHK1Q+DdqfT49HJYV/mvAAtDEITxfK7teK4Uy
 GSYIn7V7eyS79zWXuijofMdRJ1yKG3LhZn6tYM6Nc3R1nJ5I6JSzxg9FGMXxRR8Rjkvf
 GMGqKuyomkNbPvm0mGwtdB73AW2K2ObLVadPNao/x3bIYGyleGiZBXe6gSGE7wJYmraq
 bB742ABOBvOUqDNY8MbPDEwDR9806+bBP7AD1sdsgCVaKxIB13BRxlyrTgr/wyxYydCH
 4+uHniaXoI8YHduG6TrCaa/ghsr4+PHaoyr7fqwOfEcFDzF5XyavTYI7ll0fhNWA3Te4
 Tejw==
X-Gm-Message-State: APuU4Z/L8LEy5+JLw9vhWdJZPyMgSL9cmO5QMqXnG3foGXkKyjfv6Wzd
 L9L/czv67VMiX9aJQR+xoxScrMHlooVafQC9xQtgzUo2/to55sCBo7/ujh5PVowRT1I=
X-Gm-Gg: AZFdTZepEUjUCGBR4mMmMTc+x8FHmk/8EvvnoWyrIIcPehtcjRUMmU/VP4ISS7qH8pj
 tQh+NMRfXIFWc9Pln12Tq+cRTM4qNxpj2xpzr9Al1FWgj2u8clTbY7BYODE3xAK3LUduEjjieSE
 zWvgjBwHOYffEkSNxKsGdr5yYft7py09F0E/ulLQ6KYal0dpZPCUbT8JNysopad8C14EgmsDwzJ
 mlDwnm7XS1Oe8HOXyfYDdTttLHFNFHvO5bPVqKIJwv9+1+RpTFKwE9a4HGiuD9kuIshb/70tZVf
 AvlENXfwsqVBQw86tIC8RxgNeCAGRSEh9cPnuZNrOjczLDLVPGE3O3C1aITAHck/P70TeBKa+sX
 tutBWBYe13CjBWxwexXNULTGC09XrlpafWuxFXL3FvmSrJlwHSfiu+hedTOP8a0G1AKcwYVnon9
 bOP8uIilMQ6m3kMTZBUksF5mmaFefqRrfb8FyXTZuFnCBIwv/3Rzs3d6T2gVnaE49tqpkLXjQ5u
 ZlOozK3fK2m6kli5mbWfAL9Xa7MivT2X7IxdlsfAljm3OgW/dHUxupbzy+TkJo+FC/ZUHGv45cm
 SJa+3b6UqepFszZYRkVIEgGaRefsVu698Iv0vDPmFxDHKpAFJq57m+FNFjaPJ+cg181h1eo0To7
 /Fn43DaNhUKbFCDfUHj7sQ7lXTZO/fo4WDYU3LlDRCojvEJv/29vf6tDyz3pn3lDtURzv/rh+WG
 EW6wRBE2N8Ga0ncja9QdTZ4NRk3zwHjC2/aV7QrQQVfVErH7vLmOkW064aL1UBNQnTh8Iu0IDTp
 nTFdsNDrkfp4/gX5k1gejZmDfgvp+n4s+IkobKSC64I6w==
X-Received: by 2002:a05:6830:3497:b0:862:cae6:db3d with SMTP id
 46e09a7af769-8645bf4d21emr1230142a34.11.1796942335808; 
 Thu, 10 Dec 2026 14:38:55 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:24 -0700
Message-ID: <20261210223840.3536640-10-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-filelock: bump to version 4.4.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-filelock/python-filelock.hash | 4 ++--
 package/python-filelock/python-filelock.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-filelock/python-filelock.hash b/package/python-filelock/python-filelock.hash
index 99ca56643f..98fe3fe9db 100644
--- a/package/python-filelock/python-filelock.hash
+++ b/package/python-filelock/python-filelock.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/filelock/json
-md5  7df60f9078636320705a2ad9b05e02bb  filelock-4.3.2.tar.gz
-sha256  4f0a21c70447782453c06bb20a9863ee385ead1abaef22049af79289496851b3  filelock-4.3.2.tar.gz
+md5  98336f1fce9fc012cab7017d169f779a  filelock-4.4.2.tar.gz
+sha256  e7b6e583ddc6ed5c6989122d4d01ce7b3f7a7fbcf1399397cb6a35b0bec849ce  filelock-4.4.2.tar.gz
 # Locally computed sha256 checksums
 sha256  608c89d5060ae9921adccf3236695bc654a9946e12323ef6c021dfa04e294d48  LICENSE
diff --git a/package/python-filelock/python-filelock.mk b/package/python-filelock/python-filelock.mk
index 3d0ff54a82..bc4b8ab890 100644
--- a/package/python-filelock/python-filelock.mk
+++ b/package/python-filelock/python-filelock.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_FILELOCK_VERSION = 4.3.2
+PYTHON_FILELOCK_VERSION = 4.4.2
 PYTHON_FILELOCK_SOURCE = filelock-$(PYTHON_FILELOCK_VERSION).tar.gz
-PYTHON_FILELOCK_SITE = https://files.pythonhosted.org/packages/b2/de/99f4266dc2b97503fe35af46d4bf54ea4d434bc322992103145c9de7da95
+PYTHON_FILELOCK_SITE = https://files.pythonhosted.org/packages/7c/39/51b235d04c19e43a3ab4c5ea5176449aecdb42d67ecbc0ea6cd212b4941b
 PYTHON_FILELOCK_SETUP_TYPE = hatch
 PYTHON_FILELOCK_LICENSE = MIT
 PYTHON_FILELOCK_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
