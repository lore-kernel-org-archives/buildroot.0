Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E21606A327
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NbLaF+Ks;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCPReVTU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1E9C60672;
	Wed, 16 Dec 2026 11:25:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Usf8MKiemgto; Wed, 16 Dec 2026 11:25:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E175C60874
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420309;
	b=QfWGt+DEoM5KpqusJ5Ry558vbboM+mSoJub+MVi7Yhu6clolM1zrHPOcin/vFd8DaqlD
	 HlvgAz/WR2594Ve1A8kpEm19+mf5j4a46W57iJacWQogbZe4JE6O41Ek9h5EVNbY8f8uW
	 I5oN3Hyfm10IvAm4wMJDHvMKDfqE+vMgcWXYX2IjZ1pNbZ3VDvwqgBX1z2kysFPqVGX5Y
	 qK47prCGGFPWZmH2Hx42DJl+94NSW/vZfI9Tz9mNS71kxqHibBfeePsG3kpyTc13q7tCU
	 qB0md2IxfBExx6w4NrO6z9JmcUcbZbeiW4q0V+S3accnDSp35I6BzWNt8Fvb76gZy2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ryHz9gMhvZJGS0Dvfj4iN4sJ40pP+8Mg8buUnr1+2rA=;
	b=Em++K9V4/CtiB8ECBmiz9nOx6YRiWmPcW2bUnNBVr2nf9QjEaT0oS9x/qY971W0lmUs0
	 NfI9K4NwlDndhxWfu6oub45ikTEmqLdhbggwxNYmUE8hCtaimmsaOodWi1o6zcedVGdKu
	 +TCAxdAGZkZiAB//CRIEqidNr2L+6F7azsNKIYd7TE29bZ+gKnmzxnDjkd1uxyt3JdYsd
	 /boZKf6d9ZYa4Z1sA+Uxt70GGK+CZusG907tefnyV3w+187xZwKcJRQ9cF3zJHjDwZywe
	 NhFvBD6U0XdQiDx10T1UAqkhHI4xURbwHG+eXGD623VffTyPOF8TGRibSOrPTUpdL6Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420309;
	bh=ryHz9gMhvZJGS0Dvfj4iN4sJ40pP+8Mg8buUnr1+2rA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NbLaF+Ks7o3Z9M6uP9mEI72vESN/lnVkSFPXgaRaSFUKryZBOETwM+CYSoxsC+vyF
	 gopL1TY1FN75O+eyeLOS0av2I9vuvKO4wMfYh7I+x4guIWEgpdH0q1KYpc/TiKEb4w
	 A4cYkX9vC4pIEphlz+EJBQLtJDajRjzjtPSilv0B8l4UROijA3J2LyxddTKP8GBcJH
	 AvJH890NMVVSTA088Yhqmi5LzEbzSXjrgdMsgNTURVQeTnziXqbSsT2GifIWH9XM2a
	 X8IbIRrJe6caSbA0jCstlS/vCS5EpA7jHj4rOZPvxiXmN/pe7VGBh1DjcziCquDO8P
	 /4T1CPsGXNkHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E175C60874;
	Wed, 16 Dec 2026 11:25:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4329B372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 34EFA40EF7
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BrhBbl_NuwrI for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:25:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C89940EF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tCPReVTU
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2C89940EF6
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:05 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4eb245bde3dso156505f8f.0
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420304; x=1798025104; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1wTQzkHugQ0Q1DrzE8ypWFZyL1k4MDHfrX+8vatVkUk=;
 b=tCPReVTU2Xqo/Bx+n1JHcoHkdiuCDNlESvJqg3lHSgrq4OFbInf01LOmkHsYe8ywy4
 G+g8gswjJFVukARvTwiTpnhbFy8vLFBvhZfQcprZb/HesCZJGYNdD+xE6ZT2SuiiMhTc
 KDplT/OeR1BVBs3vW+Y5kPpqvuF4LlyYOVs0epDraxo4etjVBC1rypUcBpN46ZyUEat8
 L/rdgnC8ngrAgL5xbviTc++33pcPRrCEww+guaHOEtVkn+um6RSDFzilpWnyCBEg9kld
 blo53tOfZCEaSAMbaBZgxctZ3k5MOspu0y+ZA1j/a051MfvzDF9DYatTYJWq/j5KKjMu
 Iefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420304; x=1798025104;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1wTQzkHugQ0Q1DrzE8ypWFZyL1k4MDHfrX+8vatVkUk=;
 b=gJIglrv0VESn56/sO3oiB54cIEtHN8K5MY42qkGik1bSIJl+dTyv0+2wgKmTsyJVxd
 dVuOTeJi32Cd4qLm2SM++VLcXMgs3reMlbOnZATUlebmUaMEMhqjw99G3a0e/FbmnJm+
 jOOpgIT7nhgG35nVt3MYftWS22LWPI6jCqaGf6RmJHuNdLKjQkcMdLtfVYcDcHCBd6M6
 3XFKNG/RalHoD51TRwPiF0bk38/+X0w6UERh6mNhTAY6lK5arctNVck56B+1nNnKZV4Y
 85MiDSpZvhhZda9ke8ZkX5Jhbkegn6fUEFKxt6/ITugoYJ/PApc+/sapHP3QYbnV+mJ9
 puTA==
X-Gm-Message-State: AB4q+uHKl60FcBzP7b9Ri48me7ehSkruAX9uov8Nh9RDglcr3KqfbkiY
 qAPunnvz6CE+QXP/1bZINiXFVmLOwfKClba+3noLQJ1Wv+Hd1fHbTKa1LYi/A+j8
X-Gm-Gg: AZFdTZfyL54HT05BXrwDNfp4mX1b+GGVxippY6ZJUrBHH3UhJhRdqqe+kKMw0+AnX5S
 WDIAsl0zXu6vbbHKsFd2jv2JjQl3VNn+iSFX23Pwex+zKH4S/W+pE5YFkHb9NNJCcdO21eKvbaz
 1pvXD/N498OWZSuiogmDQsrOSfJIFDDPj5ySGrfkLJ4OY67YQkSpRCo2dKCaeaH+o57UMwdTECK
 wgsUy91chXYZmD0p2ZPy1FVLBe2Unm88X5pPr9SOf+xSZvd3pB40h63Z+wRyeQoaqhe73va/lsG
 2Bv6r+kYRrejwHbbCLqg29L0uNkglWQgTqRp/2QmY8fprOFRCcYsfer8SaM6OZcdDzP+hnAh+Ji
 U3Vh5x6MmZfCZa3giutWe1jKn1tqzGOe7aHVzoEz4BGJus6bjb9hAsGMcEQTWbAQSulmJmZBOk9
 8E8xvFsSoo27RRwUyfoKKpdv8yY6ScN2sR8PfDgz6VCF9Dgxk7G+f1i0r1byOKjf3pHl4XuSDPE
 /XkZ++fSVn9JwZ8x7jImXPU1U8ZC0SgOYVozg/acuJk2EYG29zBo//a5VoK/YmY+BMpTnhskRK2
 X7L28++joT7l3B9od/e91l204Esqf1zHtz7Gkh56LG96qv6UtB4Ewlxp6xxBBWHA6RQ4vfA6C0B
 RIp8BVsBE2FWCvFGXig2veJU+uxvMryMbGac=
X-Received: by 2002:a5d:594a:0:b0:48e:6f76:de9d with SMTP id
 ffacd0b85a97d-4ea5cad29c2mr3159001f8f.46.1797420303653; 
 Wed, 16 Dec 2026 03:25:03 -0800 (PST)
Received: from angelo-Precision-7550 (mob-37-181-195-86.net.vodafone.it.
 [37.181.195.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4532049f8f.43.2026.12.16.03.25.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:25:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 16 Dec 2026 12:24:53 +0100
Message-ID: <20261216112456.1333587-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/5] boot/optee-os: add a TA signing key option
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
