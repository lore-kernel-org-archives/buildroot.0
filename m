Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32BF606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KBNrbEG3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDRSbfG4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF367410C1;
	Fri, 18 Dec 2026 11:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8J4Ws-3H9EIN; Fri, 18 Dec 2026 11:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99BA3410C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797592254;
	b=nfVAzYJBFYBcyEXjcrCIEL1Uard31Moq83E8iKIoRBgW0jHzhkmZ75/9sJtHOym8wV28
	 C6WbtX0lKmTjAhTxBT2FfPVh/02hqLi7We22rxn2CbvYu/abjXiPJOIT4ZqyGamcVy6EQ
	 K0YTwPFhVxDw7K6rXT1NZtkAHjDMUqkJ6V7k/dsp+pYI0N+hsWYaxroW7YeZgUjLr0r+r
	 8q50mdh/qhuH6oLiouaLMJ5jUpsdTUqGRc0AjBFYHXMJt2laAH/dDU+dUrMZJ5S+BX+CB
	 LXFW7OyuNcSn9kL3oo5fOlP7X2qCLbiefxFFjHxTLpVO+Ceohs1igbC+5kqIFQT5MEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797592254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=bs0AvyYb8wzVvtD6uUwU6cMTSNcuu5i8LYe+89G1eNY=;
	b=ZlpK1Xwd2stFnFGPVMU8GuRYU1nfQ2EfcTG3DaQQ8x/Jnof58IwjdxS4c6J7+V4BCYKe
	 zpVQWdGJxvXEPRLyavjbGNmmoBH9G4Cjlkm6xNMf0bvMgpf2ROE/SN+JLj/6riw50ASKF
	 Wpf4dQ4/Wuzy/cLTNY4V9mEAZimZO9Xz+mjdafb9nS4N19iiSvrHtmT10U8cSwBSFJ/C8
	 UuDyBYj8S/dNg1gz1BcDK1rO7tvXS1hzd1wHFvjzgDbHjLFReTPWVViqpsdsAJRQM5wIP
	 M7D8l58bzN+CxXwuwnK8+Zd8ekUUgTn07ePExEzPaEoDWERAW/YC2zIrMOYP0uiuISw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797592254;
	bh=bs0AvyYb8wzVvtD6uUwU6cMTSNcuu5i8LYe+89G1eNY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=KBNrbEG3l9vikDIFMDckzzeuDeqV4XhyKmcLIYODw13c8POmX+AD1NsKND3SPxpd9
	 P7lk4S21N7JYyqE5sgCmuXiZVhrnMmAAAlyDVBuIX8Klq4ARGz+wR0tQVXXujH0GLO
	 urYQriDTs/D0as4NYRbE/EzI0g8dAsRyjmef/1ASCl7m4susN2qX/ag709PUVXSVHo
	 g23eNtYZCKYEdOh5p6Iw0sJrKfTThTntyTAkMTdTLqHmVuz4wFhXoM2ClqnF1Sucmi
	 +d83pEs+6u26YAdehcT/K41SgtqEqFuzXEtUhYMwQ42HQNSyUbZTYybMZ0aHCBf3WW
	 bebtYZZJpGNdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99BA3410C6;
	Fri, 18 Dec 2026 11:10:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E08CBD7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D1E3440286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eDWTQuNP4NW9 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DA8F440128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VDRSbfG4
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DA8F440128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:51 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so13726455e9.1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797592249; x=1798197049; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nSXM5K67talnfjISTWA38Eqm2UUH47EDfTAV5lENof0=;
 b=VDRSbfG4CcOhKnxDPvNLLmrsggI2sRfekL/I2Yi1HpNlFEFhB7/m5QEpToNPCupYYs
 h8Vzjn2bzOUYYAbAY2bfrw7lC47/70skq892VXIQkE5i7fC4SE3fzaD4MiQ71m4K8GJB
 UZghQ4P4NaPxui+ZfOhRhom06X95K30j+H63HKa8tFDjX9eCLBENNNwbGYAEPdzncL/u
 y7JtWGbbzunOmvQ4K0RiqN1wDlRB9g5tnKMOEv9M9hryHJSJsU1Elq87QgHWOnhzsUpn
 t/tJmR9ubMi41nAKyQAtQ/7gGlqO1mE4PAVJrc3X0iHpxmTwkccoCx2/XYZvqIsEibMo
 GmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592249; x=1798197049;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nSXM5K67talnfjISTWA38Eqm2UUH47EDfTAV5lENof0=;
 b=IQd1jlcUK6urK7Wt08sAfsrCD8+jNnTGBAtaHiYJxRoBdH5FIv7vBtvbo8TzCnTLZM
 1XbYAtHUCk4TDW6sX8xp5sXTY25ryH6FgjNhnFHKA5MN5DOdcyPANHpiDKWVFZiEglne
 kGrXtZ9Xx5K4eRaUHTw5CVaIl79BzEzzu9hYEQk0Tp9rAUwL7sfm1IHkB7x8OKajGWDn
 BaOnrQZFe0KqPsNjoUrC4H0aEwUqQK04JH+tGXzq3AVTPZcihPJ9hfkrpcMCHTOWLTgn
 PMDzXRcs/9EdNcR7q/NT09CzDpMhDdTTIKCw65hAwAfub5gNPkBrSPNUzUvLKEa2oKW4
 2Nqw==
X-Gm-Message-State: AB4q+uFLA/sx86eLmanIVUeM/cpPRzZWCI+hFAYSpRy3SUU16fWZKiwu
 7sN7Hx9cMBTEoK+rxidQp44VqjjHFWL3bxD25PpWKNrK5F8CsoRmqHPq5lrqRdeo
X-Gm-Gg: AZFdTZcjlPONW3ASleu0KI5bxfYKzLv7VxhEmvJiNtUbpyF4o4u5vLuuPl9RpmcWXgo
 EEgJ73pTOH02A0gGOSQ2SQscFhN/puHYhqYUDooasKfIj9C2vaRv5JZ9+8WnNWomnNpIYBBPQcG
 rFPN/KxwfC91uj06huIUcEhmSJYAPvxWXg/v9AdZc9SxlrrNqs/R/rwEeVxFx8smIfkEXNRdexE
 R4uRdExfHzxQ7ihl/3dpg3VnWUPsnxeFTsQY2MPlyXFnEQM2Awrbzx0PxUzXqKUuTAf1hRXvrz8
 pl9gc/IVRRBSKKYtSsrpiEsIEqgU6xpP7g0LZeypwxH5nfBp91WTjNt+6xaMoS+rDemy2vNlZIa
 dYdOBhKXcUpuWZafZAgmXfJX3pOeAOmooYdA6DuK3VnW+j3H1XwKv06MvW5SAPIPcQ5tgh9Np/Z
 ab38JyC31SlDwNK1nsU7cDbMABlAsh+5MQOcaVnP6QeAIDgWcqu4MXj0b3wSfKTuKrTbXbijsz9
 w9Qtq1LH0Mjz8KYZJXPOA+SVfYOcn+g7G9VS+LpdawTPGztbcYPLux7fyfDmdjJNOXS3VoHVTRY
 4PH4pRb9le8hkxWjyOibKqgPbLpA73OxmimWoyiqEkYkon6mcD2DcBbn6ZhWI8CM0aEyRhr+SA=
 =
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id
 5b1f17b1804b1-4bd9e0cc965mr69759625e9.23.1797592249350; 
 Fri, 18 Dec 2026 03:10:49 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm313846565e9.7.2026.12.18.03.10.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:48 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 12:10:41 +0100
Message-ID: <20261218111044.2029305-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
References: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 2/5] boot/optee-os: add a TA signing key
 option
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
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

OP-TEE OS signs its Trusted Applications with TA_SIGN_KEY, and only
loads TAs signed with it. Buildroot always used the default key,
keys/default_ta.pem, which is public: anyone can sign a TA that OP-TEE
loads. Recent OP-TEE refuses to build with it unless CFG_INSECURE=y.

Add BR2_TARGET_OPTEE_OS_TA_SIGN_KEY, passed as TA_SIGN_KEY to OP-TEE OS.
The optee-examples and optee-test packages build their TAs with the
exported TA dev kit, which still defaults to keys/default_ta.pem: pass
the key to them too. It goes in the environment, so a TA Makefile that
sets its own key (the optee-test subkey TAs) keeps it.

With a key other than the default one, xtest 1039 fails: optee-test
ships subkeys signed with keys/default_ta.pem.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- none

Changes v1 -> v2:
- none

 boot/optee-os/Config.in                  | 12 ++++++++++++
 boot/optee-os/optee-os.mk                |  7 +++++++
 package/optee-examples/optee-examples.mk |  1 +
 package/optee-test/optee-test.mk         |  1 +
 4 files changed, 21 insertions(+)

diff --git a/boot/optee-os/Config.in b/boot/optee-os/Config.in
index af08375b9a..e504a7deec 100644
--- a/boot/optee-os/Config.in
+++ b/boot/optee-os/Config.in
@@ -167,6 +167,18 @@ config BR2_TARGET_OPTEE_OS_CUSTOM_DTS_PATH
 	  CFG_EMBED_DTB_SOURCE_FILE option and no platform flavor
 	  needs to be specified.
 
+config BR2_TARGET_OPTEE_OS_TA_SIGN_KEY
+	string "TA signing key"
+	help
+	  Absolute path to the private key, in PEM format, that signs
+	  the Trusted Applications. OP-TEE OS only loads TAs signed with
+	  this key. The TAs of the optee-examples and optee-test
+	  packages are signed with it too.
+
+	  Leave empty to use the OP-TEE development key,
+	  keys/default_ta.pem: it is public, so anyone can sign TAs
+	  with it.
+
 config BR2_TARGET_OPTEE_OS_ADDITIONAL_VARIABLES
 	string "Additional build variables"
 	help
diff --git a/boot/optee-os/optee-os.mk b/boot/optee-os/optee-os.mk
index 38faf8bff7..c8367cf858 100644
--- a/boot/optee-os/optee-os.mk
+++ b/boot/optee-os/optee-os.mk
@@ -83,6 +83,13 @@ OPTEE_OS_MAKE_OPTS += PLATFORM=$(call qstrip,$(BR2_TARGET_OPTEE_OS_PLATFORM))
 ifneq ($(call qstrip,$(BR2_TARGET_OPTEE_OS_PLATFORM_FLAVOR)),)
 OPTEE_OS_MAKE_OPTS += PLATFORM_FLAVOR=$(call qstrip,$(BR2_TARGET_OPTEE_OS_PLATFORM_FLAVOR))
 endif
+
+# The TA signing key, also used by the packages that build TAs
+OPTEE_OS_TA_SIGN_KEY = $(call qstrip,$(BR2_TARGET_OPTEE_OS_TA_SIGN_KEY))
+ifneq ($(OPTEE_OS_TA_SIGN_KEY),)
+OPTEE_OS_MAKE_OPTS += TA_SIGN_KEY=$(OPTEE_OS_TA_SIGN_KEY)
+endif
+
 OPTEE_OS_MAKE_OPTS += $(call qstrip,$(BR2_TARGET_OPTEE_OS_ADDITIONAL_VARIABLES))
 
 # Requests OP-TEE OS to build from subdirectory out/ of its sourcetree
diff --git a/package/optee-examples/optee-examples.mk b/package/optee-examples/optee-examples.mk
index fc90cfcff6..2f249bbbbf 100644
--- a/package/optee-examples/optee-examples.mk
+++ b/package/optee-examples/optee-examples.mk
@@ -27,6 +27,7 @@ OPTEE_EXAMPLES_DEPENDENCIES = optee-client optee-os
 define OPTEE_EXAMPLES_BUILD_TAS
 	$(foreach f,$(wildcard $(@D)/*/ta/Makefile), \
 		$(TARGET_CONFIGURE_OPTS) \
+		$(if $(OPTEE_OS_TA_SIGN_KEY),TA_SIGN_KEY=$(OPTEE_OS_TA_SIGN_KEY)) \
 		$(MAKE) CROSS_COMPILE=$(TARGET_CROSS) \
 			TA_DEV_KIT_DIR=$(OPTEE_OS_SDK) \
 			O=out -C $(dir $f) all
diff --git a/package/optee-test/optee-test.mk b/package/optee-test/optee-test.mk
index 23874b51b9..6493b2fa5d 100644
--- a/package/optee-test/optee-test.mk
+++ b/package/optee-test/optee-test.mk
@@ -33,6 +33,7 @@ OPTEE_TEST_CONF_OPTS = -DOPTEE_TEST_SDK=$(OPTEE_OS_SDK)
 define OPTEE_TEST_BUILD_TAS
 	$(foreach f,$(wildcard $(@D)/ta/*_lib/Makefile) $(wildcard $(@D)/ta/*/Makefile), \
 		$(TARGET_CONFIGURE_OPTS) \
+		$(if $(OPTEE_OS_TA_SIGN_KEY),TA_SIGN_KEY=$(OPTEE_OS_TA_SIGN_KEY)) \
 		$(MAKE) CROSS_COMPILE=$(TARGET_CROSS) \
 			TA_DEV_KIT_DIR=$(OPTEE_OS_SDK) \
 			-C $(dir $f) all
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
