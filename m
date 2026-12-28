Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804F1606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 00:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LGpIQ+oC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5926D40586;
	Mon, 28 Dec 2026 00:09:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9T3wCTvUA3lX; Mon, 28 Dec 2026 00:09:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CE8B940592
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798416589;
	b=E2eHYc51gctPG+nVC0kgnlO1KqH3gEI6PLm0mzIgu74jY6kgkSNyJwKWwcV053qpMHu3
	 4FvVxX75SYT/x5tjZbXszeCngiV9YreKgDReUnaXfSp1Y7o+89U+3mKBYD7a3uNNeqlyj
	 QZohPQ9UZn7YuWsTgKJcHxNgGm8KNbvKBpQ61l0aXbkOA1FMTwofcJvNTyLPVkgDyLDVW
	 6A5PpLZ1tcWgW1apaG84A78xf0bZZNdcmzu3RAbnNl9e+y8mqzPlYbqfYEthoZZkePKtI
	 mPaE30gTalVK9NHcrqC/u5/C815lJFFhg19tbh3T5mg2qIL7/ZxpJ7D72SCsdZabuHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798416589;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nXQjmNuDOYj4hheBJw9BSp1okk1dRJSs/dzfckHI5Jc=;
	b=l4DAxDrhnpDu0j4SokJsvA7yP3gT1chLWUpB1lUgmZWqm0ZVv8gtX6T0jPXj2fpU5Mt5
	 65yL6nASNGWRJCt/9d/LIt3uAlb75vkUyRp8vLr1xf7DVo/KLU0x+m21+e2PeiVPkpnl8
	 SS73di1JckA+Qrb84uClKclW8AaTzjDmPAN9svQzXsTUqpZwIw6NzJWJmIqfj3Z2WF6Tr
	 qx8jNAe1x/glmaOF2fNPnHwls2t4KsHDTd5FjtHCC6/H4xz/p8ZID0qCflMFE/0FVTIfU
	 UrTsbR8PMMcdGIUVZhmbWQGI2dly0OSZXR3+Y7Q6BJU/8JRMPKreDUtgHhHUhMB8GkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798416589;
	bh=nXQjmNuDOYj4hheBJw9BSp1okk1dRJSs/dzfckHI5Jc=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=LGpIQ+oCboQq3votFqNiItlU7n3own3ih9pq89pwN1ibMR+/DJNgldzCMmcU66KNH
	 tC904S0PgZ5Z3WZBzl7IAox9UAXQbItU4PaD4EMGDbnXTz8kd/a4tBCawA0EOiNNCj
	 Pl8Ol1SM//O3Fmzp1DB1NqCbBZTfMpatWgYOiO4MsUF+S606NPy2AxbtBppTG3ZMqX
	 e4Evxbwela53ddkb54rFUB2TmAvND2XrwaPGytxeoXm63losG1tNB29sNKT6DDJLbN
	 nD/xO4QySGxTWoNb8J1vaFX17HQ4aKuqVrftEbbeN4LhA7h4j19KmHDGPGSGDmAr6T
	 92Z8aUkje+7DA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE8B940592;
	Mon, 28 Dec 2026 00:09:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DB3362A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:09:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D832D40095
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MCIOigPXLGGQ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 00:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2AFFD40060
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2AFFD40060
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:09:45 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6cf7fdc7806so5054666a12.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:09:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798416584; x=1799021384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xZXeSfiy5pZy5HgK7ghJWjFfZAVpLQtobMQIAsWhgTM=;
 b=AJebrNNrOnkzEnitD3d4AqKx2aBnniLWw2rilU6T4KaN5jgbepJHNPt9qYe9P5gpr+
 rxX+pS/kVV+pliMM+NYRGXneDWUpps5oSMnW8Ml5qRfArRctZm6LNCu8gduROiewAbnE
 8n9tBvPVfnKwvqiVgFoOqPYMumKC9qcv3zS0C1kNXXJUvXtF5yUsJ69owXAxkrrZ1h1G
 ouJvxBNXseddgKO70DFI7R4vmeCrcBvQtXa+b3XyeYJ/qAYE0BnRDCEF9k3TdAYLKTZZ
 2moMI2ejrXZDXdGZPdoi3+2NbEBy1TqDzBQOYFYK3XRC4nAZ+jf/Sl+NFWzVVWT7PTJY
 PEaQ==
X-Gm-Message-State: AB4q+uFdl/N7BsQXIrXtF1tMg9cFoezUiWp2Djk2al5RZNoJSxssEkLz
 IjbMMkndn5W0AAaS4ykbFD7XUar3g3l+6aqWKOw4PxyTb5YqxCMw9mcQMInBLg==
X-Gm-Gg: AZFdTZdLWaWNQJVq5V+des4jyNMXIlFHJXNFpLFsl+sUr7V0tS1GcXkJhAIN83gskB3
 39yABryhSh9ztivatHHYJJVWGwzhlIOJxszEfbRoyIA4DOezR/tRWY97l0lRXSBjsFFTQ7FG4Bj
 YLN14ahSOUvQrkLvw0IHlhtJTLa8L7yfiO5nxGwgQq+Qg5X4iRftN5f7R9jB0eVhvPmsAnQdbKo
 2YhEv9M5+5yeE+q7ujfeX0pU7Qi/jP0egQgufEiSgsTp+lQayBsqmIZEaSrF7a7G1kPzLqe/+C0
 FH2mjhwEBqY2mX7mFScMEuvOV3Bm81Dwk8YNv/yTKw+mfu15AI7Bzi6+Bh1jAwq9YLOaLyJ+aDB
 hS9UCWqkPRPF+gI12P8tugFMh6A0UY28Dt6HMHj76ziADJlIWus9XxMU3fgUJmwrcGLl9Wmv+1P
 eoUSxSWlvofR2RP9fuOpNVV6wT4zn0iXsLNyi75PqQPPIvHyyNzAjuJeTizyx/P3aOydNb3MnNL
 r/54trY0/mR88w8Mz4v6X10IjhdM+IVBhWjZq4EeAQjmC6CZSZ79BbrnJdDPxNNSIdX/kOJGkW0
 zqi5FYoBPKrmHCqpEvhYzILDpcqdTYirjsvn7iwKcHl8jKapC9T7dVHEXm1aQn34nN7XZjmFXx6
 SOCJ8JYxH0+gx+gSTV5HVzsbxJXJoVg==
X-Received: by 2002:a05:6402:42c2:b0:6d4:6572:508 with SMTP id
 4fb4d7f45d1cf-6d999d37dd2mr3441149a12.20.1798416583609; 
 Sun, 27 Dec 2026 16:09:43 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d2c935e686sm5369725a12.9.2026.12.27.16.09.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 16:09:43 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 01:09:41 +0100
Message-Id: <20261228000941.2726506-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228000941.2726506-1-yegorslists@googlemail.com>
References: <20261228000941.2726506-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/fwupd: bump to version 2.1.10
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/fwupd/fwupd/releases/tag/2.1.10

- Plugins are now enabled automatically depending on the available
  dependencies and kernel headers. Only the plugin_modem_manager and
  plugin_uefi_capsule_splash options remain, so drop the other plugin
  options and the other removed options (cbor, consolekit, curl,
  launchd, libarchive, lzma, sqlite, systemd_syscall_filter, udev).
- libcurl, sqlite and xz are now mandatory, libjcat is no longer used.
- Add the new libmnl, openssl and readline options, and the tpm2-tss
  dependency for the automatically enabled tpm plugin.
- elogind is renamed to logind.
- fwupd is now built as C17, which needs gcc >= 8.
- Rebase the libintl patch, and drop the modem-manager patch, which is
  part of this release.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - mention that plugin_modem_manager and plugin_uefi_capsule_splash
    remain (Thomas)
  - drop the modem-manager patch added by the previous patch

 ...l-if-gettext-is-not-in-the-C-library.patch |  58 ++++-----
 ...x-api-change-for-function-fu_chunk_a.patch |  35 ------
 package/fwupd/Config.in                       |  12 +-
 package/fwupd/fwupd.hash                      |   3 +-
 package/fwupd/fwupd.mk                        | 117 +++++-------------
 5 files changed, 63 insertions(+), 162 deletions(-)
 delete mode 100644 package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch

diff --git a/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch b/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch
index a5590375fb..ee293792ea 100644
--- a/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch
+++ b/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch
@@ -1,4 +1,4 @@
-From 6afa2a4a88a122e5fc9560a7179dc23f67bbc0b8 Mon Sep 17 00:00:00 2001
+From e9a65c65bf4d3f56b624dc0b7849ea916dc86c2e Mon Sep 17 00:00:00 2001
 From: Yegor Yefremov <yegorslists@googlemail.com>
 Date: Mon, 30 Nov 2026 13:28:54 +0100
 Subject: [PATCH] Link with libintl if gettext() is not in the C library
@@ -16,76 +16,68 @@ gettext. With glibc, it is provided by the C library, so nothing changes
 there.
 
 Upstream: https://github.com/fwupd/fwupd/commit/5d8802a8ce00e49204fbb59771145fffbf1eab8f
-[Yegor: backport to 2.0.4, also add intl to engine_dep]
 Assisted-by: Claude:claude-opus-5-5
 Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
 ---
  libfwupdplugin/meson.build | 1 +
  meson.build                | 5 +++++
  plugins/meson.build        | 1 +
- src/meson.build            | 2 ++
- 4 files changed, 9 insertions(+)
+ src/meson.build            | 2 +-
+ 4 files changed, 8 insertions(+), 1 deletion(-)
 
 diff --git a/libfwupdplugin/meson.build b/libfwupdplugin/meson.build
-index 89cbe4091..a8e9288e4 100644
+index 9edc01201..11b5d5dc0 100644
 --- a/libfwupdplugin/meson.build
 +++ b/libfwupdplugin/meson.build
-@@ -342,6 +342,7 @@ pkgg_requires = [ 'gio-2.0',
+@@ -421,6 +421,7 @@ introspection_deps = [libxmlb, giounix, glib, libusb]
  
  library_deps = [
    introspection_deps,
 +  intl,
    gmodule,
-   libjsonglib,
    zlib,
+   valgrind,
 diff --git a/meson.build b/meson.build
-index f5ab5b127..5f251f116 100644
+index 87540afb6..6d1dba64c 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -262,6 +262,11 @@ if libarchive.found()
- endif
- endif
- libjcat = dependency('jcat', version: '>= 0.2.0', fallback: ['libjcat', 'libjcat_dep'])
+@@ -270,6 +270,11 @@ glib = dependency(
+   version: '>= 2.68.0',
+   include_type: 'system',
+ ) # limited by RHEL-9, which has v2.68.4
 +# gettext() is in a separate libintl with e.g. musl or uClibc-ng
 +intl = dependency(
 +  'intl',
 +  required: false,
 +)
- libjsonglib = dependency('json-glib-1.0', version: '>= 1.6.0', fallback: ['libjsonglib', 'libjsonglib_dep'])
- libblkid = dependency('blkid', required: get_option('blkid'))
- if libblkid.found()
+ gio = dependency(
+   'gio-2.0',
+   version: '>= 2.68.0',
 diff --git a/plugins/meson.build b/plugins/meson.build
-index 73a6c6640..ee7d88c35 100644
+index e7fc9803d..ff926be63 100644
 --- a/plugins/meson.build
 +++ b/plugins/meson.build
-@@ -2,6 +2,7 @@
- plugin_deps = [
+@@ -3,6 +3,7 @@ plugin_deps = [
    gio,
    giounix,
+   glib,
 +  intl,
    gnutls,
    gmodule,
    libusb,
 diff --git a/src/meson.build b/src/meson.build
-index 1f86631fc..053f13334 100644
+index 10a5ab812..966b51b4b 100644
 --- a/src/meson.build
 +++ b/src/meson.build
-@@ -5,6 +5,7 @@ endif
- client_src = []
- systemd_src = []
- engine_dep = [
-+  intl,
-   libarchive,
-   libjcat,
-   libxmlb,
-@@ -23,6 +24,7 @@ if get_option('passim').allowed()
+@@ -17,7 +17,7 @@ if get_option('passim').allowed()
+   engine_dep += passim
  endif
  
- client_dep = [
-+  intl,
-   libcurl,
-   libjcat,
-   libjsonglib,
+-client_dep = [glib, libcurl, libxmlb, sqlite, readline, fwupdplugin_rs_dep]
++client_dep = [glib, intl, libcurl, libxmlb, sqlite, readline, fwupdplugin_rs_dep]
+ if libsystemd.found()
+   systemd_src += 'fu-systemd.c'
+ endif
 -- 
 2.34.1
 
diff --git a/package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch b/package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch
deleted file mode 100644
index 3ff191c1e9..0000000000
--- a/package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 4922fc17ba3a02d9ec3296c86d084373b0dd21cf Mon Sep 17 00:00:00 2001
-From: Florian Eckert <fe@dev.tdt.de>
-Date: Fri, 21 Feb 2025 13:18:25 +0100
-Subject: [PATCH] modem-manager: fix api change for function
- fu_chunk_array_new_from_bytes
-
-Update API to fix compilation error that was added with commit:
-88050eef680945af4cbed1379a035c7574ee2ce4
-
-Signed-off-by: Florian Eckert <fe@dev.tdt.de>
-Upstream: https://github.com/fwupd/fwupd/commit/9c20ba535f27bfbb6a7a29aebec67dd7a945fdc6
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- plugins/modem-manager/fu-dfota-updater.c | 5 ++++-
- 1 file changed, 4 insertions(+), 1 deletion(-)
-
-diff --git a/plugins/modem-manager/fu-dfota-updater.c b/plugins/modem-manager/fu-dfota-updater.c
-index 04125d540..166958daf 100644
---- a/plugins/modem-manager/fu-dfota-updater.c
-+++ b/plugins/modem-manager/fu-dfota-updater.c
-@@ -173,7 +173,10 @@ fu_dfota_updater_parse_upload_result(FuDfotaUpdater *self,
- gboolean
- fu_dfota_updater_upload_firmware(FuDfotaUpdater *self, GBytes *fw, GError **error)
- {
--	g_autoptr(FuChunkArray) chunks = fu_chunk_array_new_from_bytes(fw, 0x0, 0x800);
-+	g_autoptr(FuChunkArray) chunks = fu_chunk_array_new_from_bytes(fw,
-+								       FU_CHUNK_ADDR_OFFSET_NONE,
-+								       FU_CHUNK_PAGESZ_NONE,
-+								       0x800);
- 	guint chunk_count = fu_chunk_array_length(chunks);
- 	g_autofree gchar *checksum = fu_dfota_updater_compute_checksum(fw);
- 	g_autofree gchar *checksum_parsed = NULL;
--- 
-2.34.1
-
diff --git a/package/fwupd/Config.in b/package/fwupd/Config.in
index 778f59bbeb..e17594f2af 100644
--- a/package/fwupd/Config.in
+++ b/package/fwupd/Config.in
@@ -3,12 +3,14 @@ config BR2_PACKAGE_FWUPD
 	depends on !BR2_STATIC_LIBS # libxmlb
 	depends on BR2_USE_WCHAR # libglib2
 	depends on BR2_TOOLCHAIN_HAS_THREADS # libglib2, libusb
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # libusb
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # C17
 	depends on BR2_USE_MMU # libglib2
+	select BR2_PACKAGE_LIBCURL
 	select BR2_PACKAGE_LIBGLIB2
-	select BR2_PACKAGE_LIBJCAT
-	select BR2_PACKAGE_LIBXMLB
 	select BR2_PACKAGE_LIBUSB
+	select BR2_PACKAGE_LIBXMLB
+	select BR2_PACKAGE_SQLITE
+	select BR2_PACKAGE_XZ
 	select BR2_PACKAGE_ZLIB
 	help
 	  Fwupd is a simple daemon to allow session software
@@ -16,7 +18,7 @@ config BR2_PACKAGE_FWUPD
 
 	  https://fwupd.org/
 
-comment "fwupd needs a toolchain w/ wchar, threads, dynamic library, gcc >= 4.9"
+comment "fwupd needs a toolchain w/ wchar, threads, dynamic library, gcc >= 8"
 	depends on BR2_USE_MMU
 	depends on !BR2_USE_WCHAR || !BR2_TOOLCHAIN_HAS_THREADS || \
-		BR2_STATIC_LIBS || !BR2_TOOLCHAIN_GCC_AT_LEAST_4_9
+		BR2_STATIC_LIBS || !BR2_TOOLCHAIN_GCC_AT_LEAST_8
diff --git a/package/fwupd/fwupd.hash b/package/fwupd/fwupd.hash
index c3c21491d5..a2741d97f2 100644
--- a/package/fwupd/fwupd.hash
+++ b/package/fwupd/fwupd.hash
@@ -1,3 +1,4 @@
+# From https://github.com/fwupd/fwupd/releases/download/2.1.10/fwupd-2.1.10.tar.xz.sha256sum
+sha256  cb23ab505cabaf616dacfc199f710f883329e8782ca3aa67548bdb7181d62fab  fwupd-2.1.10.tar.xz
 # Locally calculated
-sha256  06a621a9276eca70d8613b114af0c861890ac369d064a28377878e09617e36ce  fwupd-2.0.4.tar.xz
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING
diff --git a/package/fwupd/fwupd.mk b/package/fwupd/fwupd.mk
index 9357298761..34a20b92c1 100644
--- a/package/fwupd/fwupd.mk
+++ b/package/fwupd/fwupd.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FWUPD_VERSION = 2.0.4
+FWUPD_VERSION = 2.1.10
 FWUPD_SITE = https://github.com/fwupd/fwupd/releases/download/$(FWUPD_VERSION)
 FWUPD_SOURCE = fwupd-$(FWUPD_VERSION).tar.xz
 FWUPD_LICENSE = LGPL-2.1+
@@ -13,58 +13,30 @@ FWUPD_CPE_ID_VENDOR = fwupd
 FWUPD_DEPENDENCIES = \
 	host-pkgconf \
 	host-python-jinja2 \
+	libcurl \
 	libglib2 \
-	libjcat \
 	libusb \
 	libxmlb \
+	sqlite \
+	xz \
 	zlib \
 	$(TARGET_NLS_DEPENDENCIES)
 
 FWUPD_CONF_OPTS = \
 	-Dstatic_analysis=false \
-	-Dconsolekit=disabled \
 	-Dfirmware-packager=true \
 	-Ddocs=disabled \
 	-Dlvfs=true \
 	-Dman=false \
 	-Dpassim=disabled \
 	-Dp2p_policy=none \
-	-Dcbor=disabled \
-	-Dplugin_acpi_phat=enabled \
-	-Dplugin_android_boot=enabled \
-	-Dplugin_bcm57xx=enabled \
-	-Dplugin_cfu=disabled \
-	-Dplugin_emmc=enabled \
-	-Dplugin_ep963x=enabled \
-	-Dplugin_fastboot=disabled \
-	-Dplugin_igsc=enabled \
-	-Dplugin_intel_me=enabled \
-	-Dplugin_kinetic_dp=enabled \
-	-Dplugin_logitech_bulkcontroller=disabled \
-	-Dplugin_logitech_scribe=disabled \
-	-Dplugin_logitech_tap=disabled \
-	-Dplugin_mediatek_scaler=enabled \
-	-Dplugin_mtd=enabled \
-	-Dplugin_nitrokey=enabled \
-	-Dplugin_parade_lspcon=enabled \
-	-Dplugin_pixart_rf=enabled \
-	-Dplugin_powerd=enabled \
-	-Dplugin_realtek_mst=enabled \
-	-Dplugin_scsi=enabled \
-	-Dplugin_synaptics_mst=enabled \
-	-Dplugin_tpm=disabled \
-	-Dplugin_uefi_capsule=enabled \
 	-Dplugin_uefi_capsule_splash=false \
-	-Dplugin_uf2=enabled \
-	-Dplugin_upower=enabled \
 	-Dqubes=false \
 	-Dsupported_build=enabled \
-	-Dlaunchd=disabled \
 	-Dtests=false \
 	-Dumockdev_tests=disabled \
 	-Dmetainfo=true \
 	-Dfish_completion=false \
-	-Dudev=enabled \
 	-Dvendor_ids_dir=/usr/share/hwdata \
 	-Dvendor_metadata=false \
 	-Dpython="$(HOST_DIR)/bin/python3"
@@ -76,13 +48,6 @@ else
 FWUPD_CONF_OPTS += -Dintrospection=disabled
 endif
 
-ifeq ($(BR2_PACKAGE_LIBARCHIVE),y)
-FWUPD_DEPENDENCIES += libarchive
-FWUPD_CONF_OPTS += -Dlibarchive=enabled
-else
-FWUPD_CONF_OPTS += -Dlibarchive=disabled
-endif
-
 ifeq ($(BR2_PACKAGE_BLUEZ5_UTILS),y)
 FWUPD_DEPENDENCIES += bluez5_utils
 FWUPD_CONF_OPTS += -Dbluez=enabled
@@ -99,30 +64,16 @@ endif
 
 ifeq ($(BR2_PACKAGE_GNUTLS),y)
 FWUPD_DEPENDENCIES += gnutls
-FWUPD_CONF_OPTS += -Dgnutls=enabled -Dplugin_uefi_pk=enabled
-else
-FWUPD_CONF_OPTS += -Dgnutls=disabled -Dplugin_uefi_pk=disabled
-endif
-
-ifeq ($(BR2_PACKAGE_SQLITE),y)
-FWUPD_DEPENDENCIES += sqlite
-FWUPD_CONF_OPTS += -Dsqlite=enabled
+FWUPD_CONF_OPTS += -Dgnutls=enabled
 else
-FWUPD_CONF_OPTS += -Dsqlite=disabled
-endif
-
-ifeq ($(BR2_PACKAGE_XZ),y)
-FWUPD_DEPENDENCIES += xz
-FWUPD_CONF_OPTS += -Dlzma=enabled
-else
-FWUPD_CONF_OPTS += -Dlzma=disabled
+FWUPD_CONF_OPTS += -Dgnutls=disabled
 endif
 
 ifeq ($(BR2_PACKAGE_LIBDRM_AMDGPU),y)
 FWUPD_DEPENDENCIES += libdrm
-FWUPD_CONF_OPTS += -Dlibdrm=enabled -Dplugin_amdgpu=enabled
+FWUPD_CONF_OPTS += -Dlibdrm=enabled
 else
-FWUPD_CONF_OPTS += -Dlibdrm=disabled -Dplugin_amdgpu=disabled
+FWUPD_CONF_OPTS += -Dlibdrm=disabled
 endif
 
 ifeq ($(BR2_PACKAGE_UTIL_LINUX_LIBBLKID),y)
@@ -140,23 +91,9 @@ FWUPD_CONF_OPTS += -Dvalgrind=disabled
 endif
 
 ifeq ($(BR2_i386)$(BR2_x86_64),y)
-FWUPD_CONF_OPTS += -Dplugin_cpu=enabled -Dplugin_msr=enabled -Dhsi=enabled
+FWUPD_CONF_OPTS += -Dhsi=enabled
 else
-FWUPD_CONF_OPTS += -Dplugin_cpu=disabled -Dplugin_msr=disabled -Dhsi=disabled
-endif
-
-ifeq ($(BR2_PACKAGE_GNUTLS),y)
-FWUPD_DEPENDENCIES += gnutls
-FWUPD_CONF_OPTS += -Dplugin_synaptics_rmi=enabled
-else
-FWUPD_CONF_OPTS += -Dplugin_synaptics_rmi=disabled
-endif
-
-ifeq ($(BR2_PACKAGE_LIBCURL),y)
-FWUPD_DEPENDENCIES += libcurl
-FWUPD_CONF_OPTS += -Dplugin_redfish=enabled -Dcurl=enabled
-else
-FWUPD_CONF_OPTS += -Dplugin_redfish=disabled -Dcurl=disabled
+FWUPD_CONF_OPTS += -Dhsi=disabled
 endif
 
 ifeq ($(BR2_PACKAGE_LIBMBIM)$(BR2_PACKAGE_LIBQMI)$(BR2_PACKAGE_MODEM_MANAGER),yyy)
@@ -166,33 +103,37 @@ else
 FWUPD_CONF_OPTS += -Dplugin_modem_manager=disabled
 endif
 
-ifeq ($(BR2_PACKAGE_FLASHROM),y)
-FWUPD_DEPENDENCIES += flashrom
-FWUPD_CONF_OPTS += -Dplugin_flashrom=enabled
+ifeq ($(BR2_PACKAGE_LIBMNL),y)
+FWUPD_DEPENDENCIES += libmnl
+FWUPD_CONF_OPTS += -Dlibmnl=enabled
 else
-FWUPD_CONF_OPTS += -Dplugin_flashrom=disabled
+FWUPD_CONF_OPTS += -Dlibmnl=disabled
 endif
 
-# plugin_nvme needs <linux/nvme_ioctl.h> (introduced in Kernel v4.5)
-ifeq ($(BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_5),y)
-FWUPD_CONF_OPTS += -Dplugin_nvme=enabled
+ifeq ($(BR2_PACKAGE_OPENSSL),y)
+FWUPD_DEPENDENCIES += openssl
+FWUPD_CONF_OPTS += -Dopenssl=enabled
 else
-FWUPD_CONF_OPTS += -Dplugin_nvme=disabled
+FWUPD_CONF_OPTS += -Dopenssl=disabled
 endif
 
-# plugin_gpio needs <linux/gpio.h> and GPIOv2 interface (introduced in
-# Kernel v5.10)
-ifeq ($(BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_10),y)
-FWUPD_CONF_OPTS += -Dplugin_gpio=enabled
+ifeq ($(BR2_PACKAGE_READLINE),y)
+FWUPD_DEPENDENCIES += readline
+FWUPD_CONF_OPTS += -Dreadline=enabled
 else
-FWUPD_CONF_OPTS += -Dplugin_gpio=disabled
+FWUPD_CONF_OPTS += -Dreadline=disabled
+endif
+
+# The tpm plugin is built automatically if tss2-esys is found
+ifeq ($(BR2_PACKAGE_TPM2_TSS),y)
+FWUPD_DEPENDENCIES += tpm2-tss
 endif
 
 ifeq ($(BR2_PACKAGE_SYSTEMD),y)
 FWUPD_DEPENDENCIES += systemd
-FWUPD_CONF_OPTS += -Dsystemd=enabled -Dsystemd_syscall_filter=true -Delogind=enabled
+FWUPD_CONF_OPTS += -Dsystemd=enabled -Dlogind=enabled
 else
-FWUPD_CONF_OPTS += -Dsystemd=disabled -Dsystemd_syscall_filter=false -Delogind=disabled
+FWUPD_CONF_OPTS += -Dsystemd=disabled -Dlogind=disabled
 endif
 
 ifeq ($(BR2_PACKAGE_FWUPD_EFI),y)
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
