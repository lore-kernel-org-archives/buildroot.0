Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86103606A325
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IW6B2liU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhwo1yW9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63E9560AB3;
	Fri, 11 Dec 2026 12:38:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ps0zw-siSXN; Fri, 11 Dec 2026 12:38:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4DACC60ADC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992696;
	b=ekwareyKqA7kEAur6ggq2kXViCGK0PwxR9XOa2zwCL1wd7pDUQ5jEBD3BqfNZo3Y3ICZ
	 2NoHU83o0FOaiT0Pf6L0CXL4/dZSWT6cA5L6E0YRcVcyGPow0pJCf4cAnM/7jvPCRZ6tx
	 zDAzb0EqJSVNKS7Bq8R/YXBe+jmZVj/QKDpTHIH4bwpIcJyLuD7dUKhg2BhKaYlGpXxB4
	 FKBKB3UACvVW0KDQC62l9K5eN4woMsbXXvKwoxG+JqTl70XfSmi7Zl4VnSKkCbHW3lIOZ
	 rTmx07IUQIukqYsNyaIDztoGnz1m5g6El3B4qijMMRbdjCIlDM05dBBjG2eTSPc1U9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992696;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6hk6malZ2UGhGX4PooYHLnpZ71zvU/1u76LRuOOs30E=;
	b=rtg6KzWa3hnmM8V3X9Lh0MgarfTZl+Gsz+qDomYLa/IPhRbZ0RcAaQt2c4I7QzbX9uv1
	 bLhvYDpkmVXSZv5/wp0F90S4NFJb0naUhBEEqPBQfjbclhwMWXsQg0vnLAoulJLWFD+QJ
	 wfuz7fgIaqMdlkE/MerpNg+hNKJgeTd7hulTavWS5YmYAtXAkVEhlsUlMnRfFR5wk7GP4
	 4nAKEoOEqXvDQFsjKryIQqSQu3ZuBiHMr85jyjUzy7KZ9g4E+VhAOyBc8cwT6ixULNsF0
	 E6o3wAn31wkA//yycAK2n/q5zJd+vxS8LXsU7h4hxN0wMI6KJNfdAwVslTGF5Ou11YQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796992696;
	bh=6hk6malZ2UGhGX4PooYHLnpZ71zvU/1u76LRuOOs30E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IW6B2liU7nfW9ItjEF7x4wEtQeDOPaRwMmt7gVzNz2/rCwyg25h4SAN3mSF83R+6A
	 +fzbM5hj7YtNiRpaW5ItfkHf7wRJwu9NNJGr8wc59wHXe3CDJsPk1Ax4Ekyt0nETY1
	 WW5zeTx00CZbxXvlRSabBvnd6gHN4C9qgs2OUt5x4zT0eWvGm2lAVlCXuj/T8xU15P
	 0+ODUYwpktP1cCF1cBvZcg1S4G6KtZgLIrPR78t0VEnP+npIV0toMbHSBupPGDx65+
	 DQxOd/xFHIcLQl8ytUZrELa/la95VhkLD5z0nS3aN01WENpESAYi0+CF8MvHAKrmJa
	 +AWhmz69xG9Hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DACC60ADC;
	Fri, 11 Dec 2026 12:38:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 18DE4762
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 04D5780C75
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9XkjTM7sQhdP for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7BAC780E0A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Mhwo1yW9
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7BAC780E0A
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 12:38:08 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc2275e4a0so7090835e9.2
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 04:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992686; x=1797597486; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dwkqQgwbghmENd5kVDVyovoC9SeGsmoVnd62KH6VuAg=;
 b=Mhwo1yW9yvNVq85Yc0C2NsrsEHM3A1cfWjj3ChFYm4SWl4YV1WOowIMVrX8N2JKxwG
 08Kw7/fW5yMlqSPCO/aKsg5sjagiAltPLQrA9WUoAc5PEY5FHKqiD3mpksac0fbLuWwT
 9RFRCZjSiD3NjdKsY413hh1b0shDuBYMXexttDOzE33/1ZsTHeN/325dwkg/yTdMfajw
 +rvDYYUMqVhODo6X8p0NypopdUgdWGW5kKELbNw9wWcjhy2wBm+EKB15GW50nu7UOFAB
 2HHurIwaus9qeywkAJ8sIV64ykQaW/vkP8wgcIXz+1o73uzAVHWrxDE9fQYcEFF9ak0U
 o8+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992686; x=1797597486;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dwkqQgwbghmENd5kVDVyovoC9SeGsmoVnd62KH6VuAg=;
 b=GqoFg3OpdeMhcu+gc6J3fwoLwg8sesGNuU03ZaHQA0hLcTGNfZegtEYpoMb8D8KSpI
 +mErmi5NlWUmcrOLyLSF0PMM5cTgNbBxVGQ6bIO5FCXVZmtpjY3h0hVcSW83QcAEhHzL
 meAT0OAD9Jol0LHf5+cy8jBDyvh01AdxJo6s0BSqasNRsVh8t05/ZmR4vqunsKWx3oGV
 IC87b4YZVTmKOF7F7esa2mYF/yl64huL4C6iTZNgFL8pIkCN/BN/1zBy53338WpoIdyB
 svieBDsFghktARUW5xm7EjomOvcSF9+Km3u1o3/JV/XdUYu1y6Uv1fbYd466onxXfeSq
 ttmg==
X-Gm-Message-State: APuU4Z9fYXfzzYfrdX/JZ9GJL4T+vabXm1G9IH3dGm5MNtAVK04rGRtJ
 GNtqVvy1NdVrbk+hD55cjON+MlzqA73ZXwO9OrXbswuRzaHTMufN0VaR8zALnw==
X-Gm-Gg: AZFdTZck36X1sBapkpqGW1i8+EoiCF2GehXNsSL+npnt57riA5eIYfEYHcLOqxt6qP5
 +4ieartvE8SqkyhegNQBo2+P/j9maipXU1yTfuFAjC/77I1OmFG0yX7KPjH4Tblrwv/TCN0q5Wl
 3LR46G0jF67Gik13SLVDvkkucGL6nYCKC22lFG/cD9FqW11lxf95JB5akKNcE+22KyYKrsYwq0L
 smg/AYwFSMC2c+yY8WvovfaBDQhl1IRHdDBKDWODRvg8yxaHBBPLZrDQD9a8/KpM/EF/aAKoZi6
 hQxfS2z4QtiRjNGVXeWpm1ZCr0tyemQPDHHFE1ktlxHnlxlqe48A80+I/Kqg9nXtI1NSoE41ewx
 l2gHjPtVytgbmJo2YpNAi0oEDZ2dBsRQyQKAlgwWqvkPxYKJsFYsjh0jxkK0TJFnMj3hKs2nNiq
 QoX0uFqJBT43pyhFT+FZltF+auGBbT1Zw9q+Qnv/IcSBNbqn8dfcT2fibQmkcc0l+51JKluFaCG
 enufHVwZb/onvZ+60MGzNDr5MYWe12B4SOC0puapPTGIeVh0HUd/eo3VHy+23XFUk5pQ3eOR57v
 kd5P/T6vBpSqPiPUyCOmCG+4akmca27/OnG4k59pNDSVfUxtiCJF3OZVXN8HdFhc4SLqYbyw9nt
 gj0brFYxk
X-Received: by 2002:a05:600c:4743:b0:4bc:2f11:a0b0 with SMTP id
 5b1f17b1804b1-4bc2f11ab12mr15695625e9.5.1796992686303; 
 Fri, 11 Dec 2026 04:38:06 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3450sm5708863f8f.12.2026.12.11.04.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:38:06 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 11 Dec 2026 13:37:59 +0100
Message-ID: <20261211123759.15815-7-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211123759.15815-1-francois.perrad.86@gmail.com>
References: <20261211123759.15815-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 6/6] package/lua: add Lua 5.5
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/civetweb/civetweb.mk                  |  2 +
 package/libinput/libinput.mk                  |  2 +-
 .../lua-conciseserialization.mk               |  2 +-
 package/lua-lgdbm/Config.in                   |  4 +-
 package/lua-messagepack/lua-messagepack.mk    |  2 +-
 package/lua-mqtt/Config.in                    |  3 +-
 package/lua/5.5.1/0001-root-path.patch        | 18 +++++
 .../lua/5.5.1/0002-shared-libs-for-lua.patch  | 79 +++++++++++++++++++
 package/lua/5.5.1/0003-linenoise.patch        | 24 ++++++
 package/lua/5.5.1/lua.hash                    |  5 ++
 package/lua/Config.in                         |  6 +-
 package/lua/lua.mk                            | 10 ++-
 package/luainterpreter/Config.in              |  4 +
 package/pkg-luarocks.mk                       |  3 +
 package/weston/Config.in                      |  4 +-
 package/wireplumber/Config.in                 |  4 +-
 package/wireshark/wireshark.mk                |  2 +-
 17 files changed, 159 insertions(+), 15 deletions(-)
 create mode 100644 package/lua/5.5.1/0001-root-path.patch
 create mode 100644 package/lua/5.5.1/0002-shared-libs-for-lua.patch
 create mode 100644 package/lua/5.5.1/0003-linenoise.patch
 create mode 100644 package/lua/5.5.1/lua.hash

diff --git a/package/civetweb/civetweb.mk b/package/civetweb/civetweb.mk
index 85919108a..cceefa6e1 100644
--- a/package/civetweb/civetweb.mk
+++ b/package/civetweb/civetweb.mk
@@ -40,6 +40,8 @@ ifeq ($(BR2_PACKAGE_LUA_5_1),y)
 CIVETWEB_CONF_OPTS += WITH_LUA_VERSION=501
 else ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 CIVETWEB_CONF_OPTS += WITH_LUA_VERSION=504
+else ifeq ($(BR2_PACKAGE_LUA_5_5),y)
+CIVETWEB_CONF_OPTS += WITH_LUA_VERSION=505
 endif
 endif
 
diff --git a/package/libinput/libinput.mk b/package/libinput/libinput.mk
index bf563a126..2a6d551c2 100644
--- a/package/libinput/libinput.mk
+++ b/package/libinput/libinput.mk
@@ -31,7 +31,7 @@ else
 LIBINPUT_CONF_OPTS += -Ddebug-gui=false
 endif
 
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)
 LIBINPUT_CONF_OPTS += -Dlua-plugins=enabled
 LIBINPUT_DEPENDENCIES += lua
 else
diff --git a/package/lua-conciseserialization/lua-conciseserialization.mk b/package/lua-conciseserialization/lua-conciseserialization.mk
index fb7037104..1400e04ab 100644
--- a/package/lua-conciseserialization/lua-conciseserialization.mk
+++ b/package/lua-conciseserialization/lua-conciseserialization.mk
@@ -6,7 +6,7 @@
 
 LUA_CONCISESERIALIZATION_VERSION_UPSTREAM = 0.2.4
 LUA_CONCISESERIALIZATION_VERSION = $(LUA_CONCISESERIALIZATION_VERSION_UPSTREAM)-1
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)
 LUA_CONCISESERIALIZATION_NAME_UPSTREAM = lua-ConciseSerialization-lua53
 else
 LUA_CONCISESERIALIZATION_NAME_UPSTREAM = lua-ConciseSerialization
diff --git a/package/lua-lgdbm/Config.in b/package/lua-lgdbm/Config.in
index bf43091ca..975e075c8 100644
--- a/package/lua-lgdbm/Config.in
+++ b/package/lua-lgdbm/Config.in
@@ -2,7 +2,7 @@ config BR2_PACKAGE_LUA_LGDBM
 	bool "lua-lgdbm"
 	depends on BR2_USE_MMU  # gdbm
 	depends on BR2_USE_WCHAR  #gdbm
-	depends on BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5
 	select BR2_PACKAGE_GDBM
 	help
 	  A database library for Lua using GDBM.
@@ -11,5 +11,5 @@ config BR2_PACKAGE_LUA_LGDBM
 
 comment "lua-lgdbm needs needs a toolchain with wchar, Lua >= 5.4"
 	depends on !BR2_USE_MMU
-	depends on !BR2_PACKAGE_LUA_5_4 \
+	depends on !(BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5) \
 		|| !BR2_USE_WCHAR
diff --git a/package/lua-messagepack/lua-messagepack.mk b/package/lua-messagepack/lua-messagepack.mk
index b1682d0d8..dd9198c9a 100644
--- a/package/lua-messagepack/lua-messagepack.mk
+++ b/package/lua-messagepack/lua-messagepack.mk
@@ -6,7 +6,7 @@
 
 LUA_MESSAGEPACK_VERSION_UPSTREAM = 0.5.4
 LUA_MESSAGEPACK_VERSION = $(LUA_MESSAGEPACK_VERSION_UPSTREAM)-1
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)
 LUA_MESSAGEPACK_NAME_UPSTREAM = lua-MessagePack-lua53
 else
 LUA_MESSAGEPACK_NAME_UPSTREAM = lua-MessagePack
diff --git a/package/lua-mqtt/Config.in b/package/lua-mqtt/Config.in
index b8f040958..b46269e5a 100644
--- a/package/lua-mqtt/Config.in
+++ b/package/lua-mqtt/Config.in
@@ -1,6 +1,6 @@
 config BR2_PACKAGE_LUA_MQTT
 	bool "lua-mqtt"
-	depends on BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5
 	help
 	  client library for MQTT 3.1.1 & 5.
 
@@ -8,3 +8,4 @@ config BR2_PACKAGE_LUA_MQTT
 
 comment "lua-mqtt needs a Lua >= 5.4"
 	depends on !BR2_PACKAGE_LUA_5_4
+	depends on !BR2_PACKAGE_LUA_5_5
diff --git a/package/lua/5.5.1/0001-root-path.patch b/package/lua/5.5.1/0001-root-path.patch
new file mode 100644
index 000000000..1983ab08f
--- /dev/null
+++ b/package/lua/5.5.1/0001-root-path.patch
@@ -0,0 +1,18 @@
+Adjust installation location to /usr.
+
+Upstream: N/A specific for Buildroot build
+Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
+
+Index: b/src/luaconf.h
+===================================================================
+--- a/src/luaconf.h
++++ b/src/luaconf.h
+@@ -241,7 +241,7 @@
+ 
+ #else			/* }{ */
+ 
+-#define LUA_ROOT	"/usr/local/"
++#define LUA_ROOT	"/usr/"
+ #define LUA_LDIR	LUA_ROOT "share/lua/" LUA_VDIR "/"
+ #define LUA_CDIR	LUA_ROOT "lib/lua/" LUA_VDIR "/"
+ 
diff --git a/package/lua/5.5.1/0002-shared-libs-for-lua.patch b/package/lua/5.5.1/0002-shared-libs-for-lua.patch
new file mode 100644
index 000000000..611596095
--- /dev/null
+++ b/package/lua/5.5.1/0002-shared-libs-for-lua.patch
@@ -0,0 +1,79 @@
+Add the compilation of a shared library.
+Compile the lua binary with the shared library.
+And install the shared library.
+The variable BUILDMODE allows to switch between static and dynamic mode.
+
+Upstream: N/A specific for Buildroot build
+Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
+
+Index: b/Makefile
+===================================================================
+--- a/Makefile
++++ b/Makefile
+@@ -42,6 +42,7 @@
+ TO_BIN= lua luac
+ TO_INC= lua.h luaconf.h lualib.h lauxlib.h lua.hpp
+ TO_LIB= liblua.a
++TO_SOLIB = liblua.so.$(R)
+ TO_MAN= lua.1 luac.1
+ 
+ # Lua version and release.
+@@ -57,6 +58,8 @@
+ install: dummy
+ 	cd src && $(MKDIR) $(INSTALL_BIN) $(INSTALL_INC) $(INSTALL_LIB) $(INSTALL_MAN) $(INSTALL_LMOD) $(INSTALL_CMOD)
+ 	cd src && $(INSTALL_EXEC) $(TO_BIN) $(INSTALL_BIN)
++	test -f src/$(TO_SOLIB) && cd src && $(INSTALL_EXEC) $(TO_SOLIB) $(INSTALL_LIB) || :
++	test -f src/$(TO_SOLIB) && ln -sf $(TO_SOLIB) $(INSTALL_LIB)/liblua.so || :
+ 	cd src && $(INSTALL_DATA) $(TO_INC) $(INSTALL_INC)
+ 	cd src && $(INSTALL_DATA) $(TO_LIB) $(INSTALL_LIB)
+ 	cd doc && $(INSTALL_DATA) $(TO_MAN) $(INSTALL_MAN)
+Index: b/src/Makefile
+===================================================================
+--- a/src/Makefile
++++ b/src/Makefile
+@@ -33,6 +33,7 @@
+ PLATS= guess aix bsd c89 freebsd generic ios linux linux-readline macosx mingw posix solaris
+ 
+ LUA_A=	liblua.a
++LUA_SO=	liblua.so
+ CORE_O=	lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o
+ LIB_O=	lauxlib.o lbaselib.o lcorolib.o ldblib.o liolib.o lmathlib.o loadlib.o loslib.o lstrlib.o ltablib.o lutf8lib.o linit.o
+ BASE_O= $(CORE_O) $(LIB_O) $(MYOBJS)
+@@ -44,8 +45,13 @@
+ LUAC_O=	luac.o
+ 
+ ALL_O= $(BASE_O) $(LUA_O) $(LUAC_O)
++ifneq (dynamic,$(BUILDMODE))
+ ALL_T= $(LUA_A) $(LUA_T) $(LUAC_T)
++else
++ALL_T= $(LUA_A) $(LUA_SO) $(LUA_T) $(LUAC_T)
++endif
+ ALL_A= $(LUA_A)
++ALL_SO= $(LUA_SO)
+ 
+ # Targets start here.
+ default: $(PLAT)
+@@ -56,12 +62,23 @@
+ 
+ a:	$(ALL_A)
+ 
++so:	$(ALL_SO)
++
+ $(LUA_A): $(BASE_O)
+ 	$(AR) $@ $(BASE_O)
+ 	$(RANLIB) $@
+ 
++$(LUA_SO): $(CORE_O) $(LIB_O)
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	ln -fs $@.$(PKG_VERSION) $@
++
++ifneq (dynamic,$(BUILDMODE))
+ $(LUA_T): $(LUA_O) $(LUA_A)
+ 	$(CC) -o $@ $(LDFLAGS) $(LUA_O) $(LUA_A) $(LIBS)
++else
++$(LUA_T): $(LUA_O) $(LUA_SO)
++	$(CC) -o $@ -L. $(LDFLAGS) $(LUA_O) -llua $(LIBS)
++endif
+ 
+ $(LUAC_T): $(LUAC_O) $(LUA_A)
+ 	$(CC) -o $@ $(LDFLAGS) $(LUAC_O) $(LUA_A) $(LIBS)
diff --git a/package/lua/5.5.1/0003-linenoise.patch b/package/lua/5.5.1/0003-linenoise.patch
new file mode 100644
index 000000000..90bfaa257
--- /dev/null
+++ b/package/lua/5.5.1/0003-linenoise.patch
@@ -0,0 +1,24 @@
+Add support of linenoise (replace readline)
+
+Upstream: http://lua-users.org/lists/lua-l/2010-03/msg00879.html
+Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
+
+Index: b/src/lua.c
+===================================================================
+--- a/src/lua.c
++++ b/src/lua.c
+@@ -470,6 +470,14 @@ static int handle_luainit (lua_State *L) {
+ #define lua_saveline(line)	add_history(line)
+ #define lua_freeline(line)	free(line)
+ 
++#elif defined(LUA_USE_LINENOISE)
++
++#include <linenoise.h>
++#define lua_initreadline(L)	((void)L)
++#define lua_readline(buff,prompt)	((void)buff, linenoise(prompt))
++#define lua_saveline(line)	linenoiseHistoryAdd(line)
++#define lua_freeline(line)	free(line)
++
+ #else		/* }{ */
+ /* use dynamically loaded readline (or nothing) */
+ 
diff --git a/package/lua/5.5.1/lua.hash b/package/lua/5.5.1/lua.hash
new file mode 100644
index 000000000..36b945d06
--- /dev/null
+++ b/package/lua/5.5.1/lua.hash
@@ -0,0 +1,5 @@
+# Hashes from: https://www.lua.org/ftp/
+sha256  1c4b4068d67061f2a2231ad2b5422e77acea1487ea9890f6320af614f4373dce  lua-5.5.1.tar.gz
+
+# Locally computed
+sha256  f6cb9082089df5bc843e7cf6cf55fac1a100b4d8a46c5272b6cac8f69856cdd6  doc/readme.html
diff --git a/package/lua/Config.in b/package/lua/Config.in
index 512109044..051da6ffb 100644
--- a/package/lua/Config.in
+++ b/package/lua/Config.in
@@ -30,9 +30,13 @@ config BR2_PACKAGE_LUA_5_4
 	bool "Lua 5.4.x"
 	select BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_4
 
+config BR2_PACKAGE_LUA_5_5
+	bool "Lua 5.5.x"
+	select BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_5
+
 endchoice
 
-if BR2_PACKAGE_LUA_5_4
+if BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5
 config BR2_PACKAGE_LUA_32BITS
 	bool "Use 32 bit numbers"
 	default y if !BR2_ARCH_IS_64
diff --git a/package/lua/lua.mk b/package/lua/lua.mk
index 488c70268..89d371ae7 100644
--- a/package/lua/lua.mk
+++ b/package/lua/lua.mk
@@ -4,7 +4,9 @@
 #
 ################################################################################
 
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_5),y)
+LUA_VERSION = 5.5.1
+else ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_VERSION = 5.4.9
 else
 LUA_VERSION = 5.1.5
@@ -12,7 +14,7 @@ endif
 LUA_SITE = https://www.lua.org/ftp
 LUA_INSTALL_STAGING = YES
 LUA_LICENSE = MIT
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)
 LUA_LICENSE_FILES = doc/readme.html
 else
 LUA_LICENSE_FILES = COPYRIGHT
@@ -29,7 +31,9 @@ LUA_PROVIDES = luainterpreter
 
 LUA_CFLAGS = -Wall -fPIC -DLUA_USE_POSIX
 
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_5),y)
+LUA_CFLAGS += -DLUA_COMPAT_MATHLIB
+else ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_CFLAGS += -DLUA_COMPAT_5_3
 endif
 
diff --git a/package/luainterpreter/Config.in b/package/luainterpreter/Config.in
index 87fc9cf5a..d8afca30a 100644
--- a/package/luainterpreter/Config.in
+++ b/package/luainterpreter/Config.in
@@ -9,6 +9,7 @@ config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION
 	string
 	default "5.1" if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_1
 	default "5.4" if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_4
+	default "5.5" if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_5
 
 config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_1
 	bool
@@ -16,6 +17,9 @@ config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_1
 config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_4
 	bool
 
+config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_5
+	bool
+
 config BR2_PACKAGE_PROVIDES_HOST_LUAINTERPRETER
 	string
 	default "host-lua"
diff --git a/package/pkg-luarocks.mk b/package/pkg-luarocks.mk
index 47100084b..9092a635a 100644
--- a/package/pkg-luarocks.mk
+++ b/package/pkg-luarocks.mk
@@ -23,6 +23,9 @@ HOST_LUAROCKS_CFLAGS = $(HOST_CFLAGS) -fPIC
 ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUAROCKS_CFLAGS += -DLUA_COMPAT_5_3
 HOST_LUAROCKS_CFLAGS += -DLUA_COMPAT_5_3
+else ifeq ($(BR2_PACKAGE_LUA_5_5),y)
+LUAROCKS_CFLAGS += -DLUA_COMPAT_MATHLIB
+HOST_LUAROCKS_CFLAGS += -DLUA_COMPAT_MATHLIB
 endif
 
 ################################################################################
diff --git a/package/weston/Config.in b/package/weston/Config.in
index dcb5c7544..1bb9e3167 100644
--- a/package/weston/Config.in
+++ b/package/weston/Config.in
@@ -177,11 +177,11 @@ config BR2_PACKAGE_WESTON_SHELL_KIOSK
 config BR2_PACKAGE_WESTON_SHELL_LUA
 	bool "lua shell"
 	default y
-	depends on BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5
 	select BR2_PACKAGE_WESTON_HAS_SHELL
 
 comment "lua shell needs a Lua >= 5.4"
-	depends on !BR2_PACKAGE_LUA_5_4
+	depends on !(BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5)
 
 config BR2_PACKAGE_WESTON_SIMPLE_CLIENTS
 	bool "simple clients"
diff --git a/package/wireplumber/Config.in b/package/wireplumber/Config.in
index 833bd9ccd..ed3aae487 100644
--- a/package/wireplumber/Config.in
+++ b/package/wireplumber/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_WIREPLUMBER
 	bool "wireplumber"
 	depends on BR2_PACKAGE_PIPEWIRE
-	depends on BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4 || BR2_PACKAGE_LUA_5_5
 	depends on BR2_USE_WCHAR # libglib2
 	depends on BR2_TOOLCHAIN_HAS_THREADS # libglib2
 	depends on !BR2_TOOLCHAIN_USES_UCLIBC # gettid
@@ -21,4 +21,4 @@ comment "wireplumber needs a glibc or musl toolchain w/ wchar, threads and Lua >
 	depends on BR2_USE_MMU
 	depends on !BR2_USE_WCHAR || !BR2_TOOLCHAIN_HAS_THREADS || \
 		BR2_TOOLCHAIN_USES_UCLIBC || \
-		!BR2_PACKAGE_LUA_5_4
+		(!BR2_PACKAGE_LUA_5_4 && !BR2_PACKAGE_LUA_5_5)
diff --git a/package/wireshark/wireshark.mk b/package/wireshark/wireshark.mk
index fb99d0cad..41688d377 100644
--- a/package/wireshark/wireshark.mk
+++ b/package/wireshark/wireshark.mk
@@ -103,7 +103,7 @@ else
 WIRESHARK_CONF_OPTS += -DENABLE_LIBSSH=OFF
 endif
 
-ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)
 WIRESHARK_CONF_OPTS += -DENABLE_LUA=ON
 WIRESHARK_DEPENDENCIES += lua
 else
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
