Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A09606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dFMwuM9z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXFoqR3B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8261660874;
	Wed, 16 Dec 2026 13:28:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQIvsNZsE4GC; Wed, 16 Dec 2026 13:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 994A46087E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427712;
	b=Yf7uhXam+QWwShzJjvInforwrnKKcHQYXJk8XE/WvHvRfU4XvaGa7w7Js3rrwM7vw89s
	 oldvNUIe+8HYKDZp9Hm/7ZwJjuHagw9cGZvu5BSoaDBN/jJXJWx0SetW8uCyzsfrAM0R4
	 Cic5wZpwEx/6T1v6QrtiF5Q1wlrUKL1MYm8S3q3CQ8sTZRKj2AuIUYiKeEuIXA8qqZLB5
	 mdL4Zd44vSamKJvbkVnCZ7XdWkwy2n6JT9X2ahX83fTOBF+7sFjVtwIDlhGA648fcD5+b
	 RAhJPKRi3p6wBP1mXOobxACWbnpCvVAREyEcDYFnTnl8R7OnIHc8ex7eiPmOY3EtAlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427712;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=WKzpBSN63K4XyM1pFH//iGgHJINe/w1QxuUTG1+NdW4=;
	b=J5UfDRszlZoH18JwYTPBx42iA6eM1ukIZt5OoJRBw0kWR4GuoTrzDZiaGGG7TNXLkNPx
	 IR7SPcwhFn4hnSieUOlspxOokc0KKirzd9pbwr5fGd3XjR7QNg/L8SJTMPTguob6bwUiW
	 GesRifG+uUr5a4sL3M7uEoXHAGR1RGGgsVjY5khSpFGmZoCAFi6aDGTMXsl5Pb4377k3+
	 hy7I258BnazST9qqa6e4Su/6V4zRd8XDLSiiBdKjmSuwECMaUyORzeKJjYUDH+UOApNbL
	 FVprTcA3nudBb/JI7/kTIfOcXApdQTdi5+jiyg+1by08G6l5yg7U9Oska0YMl4cQvxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427712;
	bh=WKzpBSN63K4XyM1pFH//iGgHJINe/w1QxuUTG1+NdW4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dFMwuM9z+HNa+fLWNhjrcF3uG80rHRfeb7v9MZh+LxSx/7hN37C3KocG/tOoa3Jx9
	 bI+ZBes3f4ZhqTPZRXSxtfV5uhNGAVGdivP5b3WXM7asr8SV8Oqs70UeDfQOYKwwVg
	 oGoL4dMLs8yXSGFzFVB9u9C5SwoQenu5vkqbgHIamLK2Usc5sN8fP9V3S39KoTQzmm
	 BBiaO6CwTV3mkf/GFs6Mo+Dcc57B2dZyN76M13kxjrsYz4dDzB+v0xR6gM3sMQ+rmO
	 F3kf5SDKIicHCwH4t9IZczejNcNZGSSol+uXRrD4dO5Q+nMP5/TBJp84i6xqFDHUFq
	 /QrrD+bb8DCWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 994A46087E;
	Wed, 16 Dec 2026 13:28:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 33228372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 24C4E8219F
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id USrj8iKWuKAZ for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:28:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 120EB8219E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cXFoqR3B
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 120EB8219E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:28 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so14665365e9.2
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427707; x=1798032507; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZG8mXs3/vhayy5iJS+vVFvojlWPpKBg5s799rIhx7jE=;
 b=cXFoqR3BYtT4hRx+hCMbh+di3SfgP/cNL4FyR0uYxrpF75MuBxDYRCA03uXfSaPhQ1
 qjEI4/sZ7DD8xExvPbNknmtQXUSB1JTaJYe5ySi4NsUG8mdrFFc6UEfOeZ+l4YZ4YJG9
 kum7drBHLAcw2uVGgI6iu11eY9B6ZQQiKheu1k6nS2isruat9x7xhwiPOIQaPE/sg+VD
 Q9+6R9YE9o6PUyjT5TpA0bZY/9fPShdomCaXt5IogMFujgC0EM2TrHRLrarE46+9PFF8
 6sC8ZBqSz5cGZc2Oy84vTmAhqNiAQHHg03dSXBeneI2nxDUou2w6ssaCg8B1KeJYKgiP
 HNLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427707; x=1798032507;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZG8mXs3/vhayy5iJS+vVFvojlWPpKBg5s799rIhx7jE=;
 b=EGTSBypNyYVa8yGLtvVBavI/ukiMuhYmR93KuOOprgJuyFNf8LnhXg4vrr2RcY8zVW
 Xu78vD3sVN0HGw0AsUZHWXOV6t4UIV/2pngcJLFvzS/iAyKbIhXd2MfIwF6oehp5/y2d
 X0xVPy9e1SgOMsiWzvCOQxagRv6/tMdwEiizxgbtg2iqy3hlMUKwiTrcZGPz7qZm6HiD
 8iNpQanbkpaLTIIJ1FFh2nsCKcqp62d9gQ37igaXyLjheB7lPgZPOv6Mxciw6vL3de5s
 qhQmoJF4Lph5tqaMgU132kauPEcqfRPYLR7xKUbeiEzUr7Mc1ZUE2Duw5som4a6SZy46
 sFKw==
X-Gm-Message-State: AB4q+uHrBvZCWjFMwySkQk16WO3RR4mvwZ/hE5reBx8pX6HbXF5wmqpM
 qxfxAnThpfX/49DjazKJF52wHsjeqLV2uhAZXoPkgt+xrB/1LO5yWJeKNExv88ld
X-Gm-Gg: AZFdTZfNLI8wflX5yjXuqwtG/rJjBowWowj9jlyW7frHnSL/fIIvGVuCs/djybUMlv1
 tEEnEU0rFgSvHvzN3J2qXl1D6FudioDXjBnt2LquJmbpbVexVx18pjLgDOYMzcyBneFrl73zucD
 CRHYVjGOV/CADrGPshGarKURI6HFAXRecuN6VTjS6FiRTPOuq9M+PmMsnSQCOj8ItkWvKpB+mHE
 KxYw1EzNe2g7lfEVxjiwqXC8EnydrThhe1xgogoCC4hfS7X4SiyNDOEjGb6ijNIOCteeiPDDs/T
 KSbDdPEaHFZG8F7qkhS3JhHAG1IeXaoAlHDgg+t0XK9jyJbWW1NwjEkw9wI3I47YzXMLeryjzzM
 1cQNi0a/Eyonsp+8ZD1eTVfpJn0VBQC2EkT74GTUtb9DYGzOULK1lyLI+3uz8sKg2Gn/8hCmZKs
 Au6xeYrpEzXBUb2vMM6IfEiRAmtGaQeFrbdjCZxLOP4lkfVz4/Z8W0DhF5hBKn7dp933IfnTszX
 2svFiRadmWgivVXPrANuosBCeMndXS9qAHEXpPCp1G/pE3V0AzlsVKILxnX4GL7cOhao0bC9ReY
 p/KNaklZhnbpcCvQbdeBUBpFFgpK4vKXRDfsqAPjdmAVv3xoZ9RZVZJRqKgiv3JOBrV2zhm4
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id
 5b1f17b1804b1-4bd936a9e18mr44517915e9.15.1797427706678; 
 Wed, 16 Dec 2026 05:28:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm161711425e9.7.2026.12.16.05.28.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:28:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 14:28:19 +0100
Message-ID: <20261216132823.2581281-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/6] boot/optee-os: add a TA signing key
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
