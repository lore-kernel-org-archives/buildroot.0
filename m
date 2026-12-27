Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BD6606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IxFi2K8w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=t8leoWlo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 784186060E;
	Sun, 27 Dec 2026 22:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XpDtb6Kcokla; Sun, 27 Dec 2026 22:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 16B10605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798409965;
	b=LOkpGPh8NAZfAUeObB1J3JFBsnbnZvnY56vO6P3oC2AmjsMsIrpiQ/yFc+RQ9i25P9gP
	 jtog1xsSVTXY8eNVPNO9Z7RIw7Kxb94pm+9wrwhNysk3C68HkrOzeiGFz3L90+qq0pxCk
	 4d+LLMG0fDKYIWauj05I52hquash7sWaUE3wzCFsCnPSr/LtlbRTXaaXzKzIL5jsSpKPk
	 6hGUK1xYFRysHGy3ugomNoq1ejAo55kO/hhMTSKA76X/4NtTSxcGHEJ4OH0zX+Q9cDofz
	 3X2Z7oVCJaL80bGglvZkLb43NwVqD5iMwj6FiXDcKS1o5ZLmL283yJJTgzKIT5/flAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798409965;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xkL5mgI2qnkLK+oqsBB4i5dPVye0oSlZks+SpIzV8i8=;
	b=DnBnMKfKRHWIx6udxvDTfFouwrwNQWv0ss6GHILNdMeOrpTPtcZ2KTezp+sb/aqz/ulI
	 rm8J7dzymDpAV0jSNpKpEMuHQNavxUiVnb/5XPsLfIIU3n7iJ+24ew2JlbZkll7THS1O6
	 f0CTD3fZEy71B/edEPkQU6SENlZMDHA8eXe85LCCgtvB0eS1iXNF+fKl0I7KAJJ+qJofQ
	 NsbqRB/Az6g18OJYu+EpezvDcRe2oXlkqpgBpM1NhNri3OV5Kq0uNNmK/223sVl9jQ02w
	 dtzifut521dA5aGohUKXD9MTMDjqbAIz1sc/YeRu1RkfW/V5mwRt8hzInXCD4cGpRJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=t8leoWlo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798409965;
	bh=xkL5mgI2qnkLK+oqsBB4i5dPVye0oSlZks+SpIzV8i8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=IxFi2K8wLbWqku0cOspUMOActnn0WuREG0kLmKPrWagz3evAVh6yUEu7c/BNPcGEe
	 FLrH00Ib+NpR2XkK85hK0mylwB5IxOf1qko1UWHXfhZzKVAhH+OU3Q4WhNycdJHjuD
	 faIutKW9oKtb+LF+75gDklGPHTKxzmJvnI8lffoxSotREf3RAcgwTBXnKsSrFKF2Dc
	 Gcp4rN4qc78b0g/5mLPvGFrjSC5zV5CaIq/kJam4MWRFnGj9mwMCO9QVljOoKYawje
	 AF1NdB056KblIKFWdVBmGqGecCwle4cn7bCIjyttjLIXwg4BvEmqyzqCEzeAmSXn31
	 8a+SAJemk9sMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16B10605F9;
	Sun, 27 Dec 2026 22:19:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E1C51BEC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:19:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D3D48605E6
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:19:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zhpvwm8N4X13 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:19:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 40E0E605D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=t8leoWlo
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 40E0E605D0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:19:20 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c59a3761303so733403066b.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798409959; x=1799014759; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=01Q/GMrmWRb2kShdiqdZraLHrNERIRFDYsjxe7Z/b6Y=;
 b=t8leoWlogEa4q28b8dXQ8wLA/s3JfLcxQRyt6Ko/2aWEQnmMX8QO+crI4dPmIdZn9j
 rBC9/aUzFo+W7k77+G+97wv+THo5zZ0lbGkfolwJFV6QF1Fc0U4oF0F9Krvn3MYNPsLN
 bPM+1GSh9Cr5SCLX0zG8smkqKHdDB7BJ5VO/qQ+Sr0xcH8+gYM+IUtehVLmCDbf+1mTn
 SR+95BhH0Z8w94p7A56TCuE/zdI0W5AQiIfffqqOmkqsxcgJjJqRtWS7Nrgs2FrxDG/M
 LqVP6eonp7QOOP39p/8M8qVah/K47+K2xYbY/295COTZiRFqZWbun9EA6OO9kKDTKFzw
 b7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798409959; x=1799014759;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=01Q/GMrmWRb2kShdiqdZraLHrNERIRFDYsjxe7Z/b6Y=;
 b=uxxzy/i6swQ1DNfFivUys0FDvHcuhTYri1YYhsp9cyvqz87osL4tTjzjz7755ZdIDs
 lCs1EQdfJT6RYylkHcva7ApHbFVURPs+4fJFthuaVkB5SQusOqJRLbhY1iZaHExFlV4T
 A4F0xF6r+FAahB5HI1SNgM3n0VtJ6OLj/jkB8W55Db76oY6KCO1Ld+vmnelKpQ9mIeH9
 mzOS0Qu2qQqNxU5LP+uS+Vs5tzO4E1TIZkCThEO4lTHiD7peR25BOU/PI0oMBZPX8Frl
 xRVhUTHge0+PG2lkKpjLPf2ntxlnQFoQG5FEluwl0fn4afC3puFx64IlriiwIGcjRd4C
 60Eg==
X-Gm-Message-State: AB4q+uHDX+4wyUYVKf/9PgOMrMaaKhOsU4N4KvgIQ0+5meT/S5vBHm+m
 USIgB3aBwel9RsPpm9VzxvTsxz5aGS745yxH5O4P1ZC8oEaE3u9tE9W8BTWqtQ==
X-Gm-Gg: AZFdTZdZwNIXDihbAVOH/BFeE3NRsnS6L4zhoodwcHEN8LOTZLThjHzbgBvqu4Xw0m7
 o01LyFcEMvOrRrQ8wN9Y1jXK7ml2blWL60XgMaPRw9fWAUyYAKKcmTUe5kpb6QZSmdg5xiBKpXW
 GV1x4twtymwiiHh99ZaN7/AAtEYGX8NBsaW34TlTk6q/975pGhpWv+anXpQgNsC1cO/aK/ckt4x
 r83NWt4twQuDwVg17IPHmb0DfwVGZlghQ8zK+V3n9CSPjKy4fDxtW3Ib28AztHhH1sECuUhB7R3
 WYD/FjcJu2AIdKtcfSA0YF5Y0JZuBFPCtVrH1OiBOhWNnRNWPikxQOsceZLM57ddAOG5YyLtZG3
 e9bfpwQVfvwi6/mxxQPhEKsHc61SozcZeVYtxsttcqRlqFzN6NxdAxOeVAmIYSBpVtUVTMBdtjh
 7NJgtLgL70xGZr3ydCm+63CvY0gvek2TFAe2mpzd8d+7MLmclU3Xr6DtYxl4Hz3wR+bzNXLllhc
 yJf1U1mK0/5i1Z4IO+joL2iIohDD+4bsfC9fV59RTOi6CdIRnzEDnnHVKOXLP8mNZBZdvEZBU2r
 olm7ie4VcGhmD+pG9VA3mibEay/7zwQy9ZHKMYBN9bN/94tiv59MGy8El5BHkY9OpzX9+nO1k3m
 Eep1xZ6wnJzXzvtiABMlGeJBrOQEfhw==
X-Received: by 2002:a17:906:9fc7:b0:c52:5860:b90a with SMTP id
 a640c23a62f3a-c59ea94ba16mr1127888166b.49.1798409958626; 
 Sun, 27 Dec 2026 14:19:18 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374basm718717066b.63.2026.12.27.14.19.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 14:19:17 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 23:19:16 +0100
Message-Id: <20261227221916.1913943-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fwupd: bump to version 2.1.10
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/fwupd/fwupd/releases/tag/2.1.10

- Plugins are now enabled automatically depending on the available
  dependencies and kernel headers, so drop the plugin options and the
  other removed options (cbor, consolekit, curl, launchd, libarchive,
  lzma, sqlite, systemd_syscall_filter, udev).
- libcurl, sqlite and xz are now mandatory, libjcat is no longer used.
- Add the new libmnl, openssl and readline options, and the tpm2-tss
  dependency for the automatically enabled tpm plugin.
- elogind is renamed to logind.
- fwupd is now built as C17, which needs gcc >= 8.
- Rebase the libintl patch.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...l-if-gettext-is-not-in-the-C-library.patch |  58 ++++-----
 package/fwupd/Config.in                       |  12 +-
 package/fwupd/fwupd.hash                      |   3 +-
 package/fwupd/fwupd.mk                        | 117 +++++-------------
 4 files changed, 63 insertions(+), 127 deletions(-)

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
index 1fc1a4340b..cd3be8cc55 100644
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
 
 ifeq ($(BR2_PACKAGE_LIBMBIM)$(BR2_PACKAGE_LIBQMI)$(BR2_PACKAGE_MODEM_MANAGER),yyyy)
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
