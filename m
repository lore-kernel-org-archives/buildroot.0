Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6FF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Yhg2P84G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R16EJL20
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8FA060858;
	Thu, 10 Dec 2026 09:35:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HS0ZGlsRHKId; Thu, 10 Dec 2026 09:35:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4620C60821
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895309;
	b=TrttjoAh35qAx95W73cOG0ZBTJ3q4QKrUpevIDSdN926yEOxoDSJgV0pKFMycCBd0Pty
	 JGLtj3P8E7hTzUNhAsWoIqOhWKo0D1rYV3Zwnh8mc7RY7miPp8CTLe9yUJckpSu5O7alz
	 kjfWoH1KwUQutzqxvIJSdy1hkfHVIcXlR/z07MU8UEEGAXvXbIzv/W74F8ueDcI6ANInV
	 rtTPAnwJFdQ9OFYFt1xau0H6F+C9eOb9TUIWbHFQnIYz+PiELYgzGcBpH3CPioUqRN6Ke
	 z3uCVImmBA1qBhBfMYRLqk/TjbkXCcbQkzXNO3MEcMk8QDRA4bCQISIu23ktRVDbevw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895309;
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
	b=RziuYow/FxSjrT35FM13PQHzv3lGlKjNciPYzc08wHIKNfKs0P8WWEUhG36x4EPLmzc+
	 MJARkv5qs7Cf8nRiqJ71xQEeh3OemNZVozW1eny6W+rG52diTHAgEXQ9uWkeLyuQLPuOL
	 WwnPo9/9VCeeLK2TBNFS/l9yuSRu1RIllOlvcbQapxq07OjGbCr37uT203qK1n79l314F
	 usJqdqMaKUm4rHK+u7t4DBW7477F/C6m5uAdW5YFUZcdkWNYelW4KvJXsjMlwI5nHvFzJ
	 AjbDkHwFikSBQ+LsK334RE5NCChbCMjviOTdzqS+ioLAU8a0CJGr7LP/xEt6IS10xQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895309;
	bh=6hk6malZ2UGhGX4PooYHLnpZ71zvU/1u76LRuOOs30E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yhg2P84GJd+cXrbcSTp25QG5EltuxhmnG95mWNq1AAXQklgtqzZJzOcOIcrgg+28k
	 F4NDEU6xWiu/fmjUjrylSRr2qEQVTW79pKzasTgwsCnW/W8k3rW+i/klpObJBj1Qak
	 fnbTzdtcLteX5V60cFDJ/cMPjDk1DwMYjuLBa+pzUxSuqrI0AnMoWMaoe+MqF+x/s5
	 Rnfp3BTjY28J0b4EbyieV33A1lBMKV+sbLdMr5WZp0trVBqXgn2PoHqCaUjkzEp/vw
	 1+ffQ4ehnkKI77zI8Z/vGCIryA3uXgdHzJvPt+gBmQ6/kf644eGK+HZ7pJ0DPEomEI
	 YbNetnwr1SgNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4620C60821;
	Thu, 10 Dec 2026 09:35:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CF7F9762
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C102E81F64
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnmwDoeLHDBq for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C66881F5B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=R16EJL20
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2C66881F5B
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:57 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso331189f8f.1
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895296; x=1797500096; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dwkqQgwbghmENd5kVDVyovoC9SeGsmoVnd62KH6VuAg=;
 b=R16EJL20V9dUo1T9Ijj4yWgn/XDn42DS8Ks+2OjuBSEGin3yloOqJkloBctNmbOi1n
 gYcfedBa5qpUjwgrf03bQKb0Ega0tJxG8GeruLXbPaiQv9fqtNaHPK/m5KX/j7AHjHH4
 SGCPn/UUiiMnLlaSKH3uraPxJn+pxrxWT74pUATmMRGWKz4j/TaeoQf+PpVAzChVD3Qt
 cgsEll5AMbkYeYPy4kS0tSyyR1F4ESeZbYzYGCaMxwYiUhIbWHpRgPxciDxZeX8vV9EB
 G3Il7OSyxEsU1Zstjxe7cHMxHmBbxm9SonQ+DsBN3ffpxN58t9Nwzbk8DpUsKy/seVXR
 A+rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895296; x=1797500096;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dwkqQgwbghmENd5kVDVyovoC9SeGsmoVnd62KH6VuAg=;
 b=AAiYuX5pHpFp42/8yj/NVTje/pvWUTXRR3aqHKyje6Ee8DGLdzihcj413HV8/El1aE
 GmSnXDKFUyVtQzaIBCeFhop7SXNaPruc22FEC2cCGDyRi/PGFCPcS7HVMK/+FznHpn4I
 6LYcb0E9Wzj5z3acI2metirLMuhW5Up82BTKRyOx3SHWVpoqJrqUvGT6eFMo9Kb8LO5a
 AyQxIzO7W264oN2rv25Va4MZL9alIjtbTlvbZ9/zAQuH4OBOOBv4z8gT4CHREIauTDpp
 93N0iD7qs+I/XAZ2kyLb2TM/NDK5fYS6CvR+xqXg7/HtMA0CIuahkeS8cE2a6mX6jopR
 T9CA==
X-Gm-Message-State: APuU4Z9flSQMm6tpoe1p3GU4JnCyzKsJYZDFuOWeIiztJ5FmydQQgosg
 V6AHLCPTCIUIT9nBIc3t9E08tJPcPzYAwqijlXH128nJcXGjgFSH80xzlkTssQ==
X-Gm-Gg: AZFdTZdHkXbDUoyXZigIudjk2BK9hrT55wn1ThtLzO7+IIkCUc/M0umtfl9jWwwTuZI
 4OODksDMDm+gjSpvQQjAhglUkQfuvWc8QPGpl/9rLy3+MU7tFZ5P2XyAiO/HP6Vh6j4CO2DRn+6
 exiThvVXf4OE0Ew0umEQ6G4HhnrDo+UM39maxx1nSsWktkh79KqUkvgTbRUqOrgZmMkAHAkY3bu
 5QlIXce9+X8CgjrHQbQNzovoCO9prQQLMq3sOYyheLTwVIy0owcpJ9OQFmSCI3n1ZGhryJUDoee
 uahh6QpVe7ZA2x+DtZxqQ4esxnz2FZGgbpbP5cVbprFt5jFjUPuGGgMwr8cNk0/W6jBQqJhTgeg
 dhKXkHP8bWTun5tsa4ULeRMNCNgLIK0HAJCyk7KYFmKU8lkkKpfLj+KNc/5Gm71vvXoh2VmvvQA
 uPCwsKxQ+7GZpS2SJUBrZhLTaSIfbCrbLil/7zulb+OnwMKarBdgxKhPOYSzNfRPFIrLAua/3z7
 JGRWL1EnLV1oTN76oIfE1DcOJYACcnMMYEaZN1c2cGuLu/GxGMfhnLAcnx302dFVXNIPayaKzfV
 sWp4XdiZsOZkdF9hb8Y2Sg5eDm8r7eWx8Br4Qc/tQ20UR6lyHnwVycv2gbUq9Z72MSUkXNCVpWF
 bLaeKxLsD
X-Received: by 2002:a05:600c:4709:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bc0ed44cdfmr100920775e9.31.1796895295635; 
 Thu, 10 Dec 2026 01:34:55 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:55 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:41 +0100
Message-ID: <20261210093442.2993-7-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093442.2993-1-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 6/6] package/lua: add Lua 5.5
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
