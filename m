Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA78F606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 03:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OH4msmBJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pH2sZnfh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 896CE60611;
	Mon, 28 Dec 2026 03:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xOZJRIKM5yiR; Mon, 28 Dec 2026 03:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7920D605E4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798427575;
	b=I6WnSZDa70rLNHpevRG/LzN3N5XEktpSfdd7gACOYx/OzYOXbemzTPyLqgmbMMmfRQL3
	 gqYs/vTa1VKtW82bMioD1lmgJ5lMIjRA13rQ+Synz1DArdcpjKZSh6Gol6hmGZ40BFZSN
	 t3RilFYIMZ/uL+JpD08rjy4++Sc3oIb6/y9h3blCTpsGtg6Lzr4TGJ7O0QYtfApJVCigx
	 WFBLhdpTKVc7dkVK10KcqUm+ODOiZmbammHbinf3OW91yedUehP138tB9aT1bGKtY41kZ
	 Jn3fEhbNHwuRZ8FcD8ySw4Ku4josHS6K2hEHxNuim4lHXrghgbsBJIpt3/va26w9fVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798427575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7ZuhsicqiI9iQGKxC33vLIT+7Xt4N4Np4nqgoUfSxuw=;
	b=LGUD6Q+CYSiwACe3FtI4GgWc3e9S+jqz+iVnQ8YOEjjY//fKJUtwpD33GTCYOdEZVND8
	 1EkD1sts4Y/Rg44IRyZREmrfvvF7/k8A5cGl4woougx8GbTerJUnYRQ5oESBFxmLC1dZ4
	 qW40k4nlW2dYhu4vkv4/grnWu5j3TCe5CXdfpv6Wqkz5E6opL168audIma9M/hgscVmEW
	 N+qef2EdvziWsyzlnosmGIYYOS2PAxD8PRJCQ4xaUJvz/EyHXCTflMctgGzNMbt83N4VP
	 PtSQFVBlDw3o6rAFsF/aRbWmmcHcU/T0EPkqKsnvRwY1v/1oGnYkdpMNU2ViBgOONvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798427575;
	bh=7ZuhsicqiI9iQGKxC33vLIT+7Xt4N4Np4nqgoUfSxuw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OH4msmBJjdegAfBmYkV0Glp3UEe9p8rWVJCGsWObtf5ow+QRZEwR0dkvy/uaCTU2y
	 FZxlBrJeV/I+7B6GJ+0XnL4p5X72S6iyq4z3hz+9cY9XhgMdhKiwMiF/2hIoQo0TPp
	 WUTQW8hpjIQqvhU8Yi6Nd5zlm14smkbmWaZI+roFYySBqZjpFS4csWIrpGagUm+eew
	 hnVBgrB9KJlnKL7SzLRlB5GpKhxbXW2fg3NIVnoB8rTlpRbnrJrArNXWhfxzlqKJ3c
	 SGmXXvdZb9b0PnOLgdlwyhq3IH5PpM5rFQszitObW0He/Jz30Z8Nmo+ZuwoSdcohRl
	 Dq0TQF65UnQmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7920D605E4;
	Mon, 28 Dec 2026 03:12:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A675A7AA
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 03:12:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 87AAC4054F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 03:12:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mJko0vgqKxMJ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 03:12:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9D561404EF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pH2sZnfh
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D561404EF
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 03:12:53 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so4976814b3a.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798427572; x=1799032372; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=D3SPUbeSYO9s2cj6p3bUZizx9Kqxzi1mFfqyqINz0Ws=;
 b=pH2sZnfhjAFRX4kXU8JzmXU/9zsaAs6d/qeTxhYjdO/p1PUbuVFCLIUrn6NTvPd6Rs
 2NdMlpLz96DrXO8l1PRpx8crEBme+BKdhVSsMVmwzJFsp32gxfwBdVjD18abBOsAjAHg
 JC3PUXd588BegjrcttD40cJh7jyWrQ2ldtP8465WSDLdXSP3pVjNpzUtMlFNtidiPOF7
 fLalWMB/hOsp7MmpyNYC6Wu4xCmyf8JjAIz4avCYiZQEyrILB2czAyqrUXxxJ0aTkgI5
 Cxh3TX/wurWJP2+U/Sk8H00HVuI3GGAXeE83R+lKcM4kr7I8jbAEJ9FZPl7KJwk8cHH6
 /YWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798427572; x=1799032372;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D3SPUbeSYO9s2cj6p3bUZizx9Kqxzi1mFfqyqINz0Ws=;
 b=lvjuDoqSE+4I8tstkcV3W9WDkjyPgCZ3mJD5R6ZlGGyj1KOZDed0tyrCqW4rFA4+LU
 LfeyumqbDE7s8VJE8IkBqo6npK53IvZuxyROaM8qUbEXwEeKynWDw2V2o6SKdnpOr3Y9
 4xey0sYIZhgrd8OniL4jBRMtP/bZk4xtRRyh5yLzJDIPBPTDraADnkB9lddhFOCYEPUe
 2ZZdD6u/zuWHuc255VJfAzajRNF6xTKagbVk8p5wFqlQJtrMUi/cwI/Z1uoBQ+RIRZ4J
 hLfb4PWzaLDHDPJpmoZ+EOKt2CRcpD4ZQK5Ffxyls4lemPT526LsCUaT3XmQ9jGh/sDm
 mIAw==
X-Gm-Message-State: AB4q+uEPB46OdB7HV403QfeE7j19t+jD5Dsj2YQ5+qb+kst9Lha8cxks
 nsbKGcLliGSskh5krv7IqdP7zWFyUJap44Du906Gj5/6P8ZqAl8iFS74GIgY7QKBJHkHtQ==
X-Gm-Gg: AZFdTZdaRf9omLfcNgzqSfctRNm6pMsfFiiymjjCNo6hs1Ah2XsgOpjYl2BIcSkSlSy
 rkc+KaZ+L9XnISB/wu3B2fvYd9ymyKYrkCRllf0Xs19VgHTXEaVetnAt6V7af4bEXXCRkJtOsRa
 lF2oxyAo2t9BvhqwJJLHMjLq85fmpHUx5JyowWp5w4xu7ePRsYROFsjmG2e89qKClktdvD6hqfX
 Ij5r5O3Bv+npo7iJQVatdIc8LIURdSvFfCvjg7Qg5m7b2ivEclaIn4NjnUJ8+EQoZszL3LjUyRB
 qndqPANBsjmmh0889g6SFMTDL+JEKBNzwrFiwTqNYoKbT/zlQFvcJ+jvIO9LobfTlA80ld2979O
 O49e/MQwD1u/EYFGJWQj8NRHn98z6F8zMBbNh/+SyR5AsLzsVDPVNh52xsYRqdizewW/ULh7I0L
 se+EAVSY0+H3igryBTe5QjkZJ4XaEJlVFQOuqDDrSKNgVwQae/Zw4pDmeeH60uSC6q0KUV6w4v+
 CkN5MnP7pFrwdhGMjikkbkTpX4lgBKJhjx0PAQqWJTsHgOkMJL4NwMVtw8d9sf725pnT8czHoQl
 xuGyA9krpWNTCly3bzu/LVc3CHP+lWveaf43OVwpqGQw3XGtx6VrjBHl+Lw9Lu3F2zxrJ+lbm75
 S7nL1mZYcSBzWTWF0+ZQnN4l9LwA2WszhJH6lUKPwXG+D62VTJtehmRv/7RrJnEsldS0qXwfH4o
 vm
X-Received: by 2002:a05:6a00:c50f:b0:8e0:467b:9b2b with SMTP id
 d2e1a72fcca58-8f274dd61e2mr9997703b3a.31.1798427572189; 
 Sun, 27 Dec 2026 19:12:52 -0800 (PST)
Received: from arch.localdomain
 (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm19342410b3a.42.2026.12.27.19.12.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 19:12:51 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 28 Dec 2026 11:12:40 +0800
Message-ID: <20261228031244.1325583-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/alsa-ucm-conf: new package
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the ALSA Use Case Manager configuration files for alsa-lib. The
upstream ucm and ucm2 trees are installed to /usr/share/alsa.

These configuration files are parsed by alsa-lib's UCM implementation
and provide the use-case descriptions used by alsaucm (from
alsa-utils), PulseAudio, PipeWire and WirePlumber to configure mixer
controls, audio routing and PCM devices.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 DEVELOPERS                               |  1 +
 package/Config.in                        |  1 +
 package/alsa-ucm-conf/Config.in          |  9 +++++++++
 package/alsa-ucm-conf/alsa-ucm-conf.hash |  3 +++
 package/alsa-ucm-conf/alsa-ucm-conf.mk   | 18 ++++++++++++++++++
 5 files changed, 32 insertions(+)
 create mode 100644 package/alsa-ucm-conf/Config.in
 create mode 100644 package/alsa-ucm-conf/alsa-ucm-conf.hash
 create mode 100644 package/alsa-ucm-conf/alsa-ucm-conf.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 790a428b04..71e9c47bba 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2180,6 +2180,7 @@ F:	package/dieharder/
 F:	package/easy-rsa/
 
 N:	Jun Yan <jerrysteve1101@gmail.com>
+F:	package/alsa-ucm-conf/
 F:	package/fastfetch/
 
 N:	Justin Maggard <jmaggard@netgear.com>
diff --git a/package/Config.in b/package/Config.in
index 483233fed9..ba80002708 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1584,6 +1584,7 @@ menu "Libraries"
 menu "Audio/Sound"
 	source "package/alsa-lib/Config.in"
 	source "package/alsa-plugins/Config.in"
+	source "package/alsa-ucm-conf/Config.in"
 	source "package/aubio/Config.in"
 	source "package/bcg729/Config.in"
 	source "package/caps/Config.in"
diff --git a/package/alsa-ucm-conf/Config.in b/package/alsa-ucm-conf/Config.in
new file mode 100644
index 0000000000..82b0aa7e05
--- /dev/null
+++ b/package/alsa-ucm-conf/Config.in
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_ALSA_UCM_CONF
+	bool "alsa-ucm-conf"
+	depends on BR2_USE_MMU # alsa-lib UCM
+	depends on BR2_PACKAGE_ALSA_LIB
+	select BR2_PACKAGE_ALSA_LIB_UCM
+	help
+	  ALSA Use Case Manager configuration files.
+
+	  https://github.com/alsa-project/alsa-ucm-conf
diff --git a/package/alsa-ucm-conf/alsa-ucm-conf.hash b/package/alsa-ucm-conf/alsa-ucm-conf.hash
new file mode 100644
index 0000000000..4513ea582a
--- /dev/null
+++ b/package/alsa-ucm-conf/alsa-ucm-conf.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  cf3d1c07e089a83c4ece2c20f05dd6a8aab7fcd108768c38811386880575492b  alsa-ucm-conf-1.2.16.1.tar.bz2
+sha256  ebffd84f252e01bbd9887645b7dace140fd28f7d87f5e6e73fd6f539c7dd4733  LICENSE
diff --git a/package/alsa-ucm-conf/alsa-ucm-conf.mk b/package/alsa-ucm-conf/alsa-ucm-conf.mk
new file mode 100644
index 0000000000..1f0c694069
--- /dev/null
+++ b/package/alsa-ucm-conf/alsa-ucm-conf.mk
@@ -0,0 +1,18 @@
+################################################################################
+#
+# alsa-ucm-conf
+#
+################################################################################
+
+ALSA_UCM_CONF_VERSION = 1.2.16.1
+ALSA_UCM_CONF_SOURCE = alsa-ucm-conf-$(ALSA_UCM_CONF_VERSION).tar.bz2
+ALSA_UCM_CONF_SITE = https://www.alsa-project.org/files/pub/lib
+ALSA_UCM_CONF_LICENSE = BSD-3-Clause
+ALSA_UCM_CONF_LICENSE_FILES = LICENSE
+
+define ALSA_UCM_CONF_INSTALL_TARGET_CMDS
+	$(INSTALL) -d -m 0755 $(TARGET_DIR)/usr/share/alsa
+	cp -dpfr $(@D)/ucm $(@D)/ucm2 $(TARGET_DIR)/usr/share/alsa/
+endef
+
+$(eval $(generic-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
