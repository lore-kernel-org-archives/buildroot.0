Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66D0606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 19:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LQ6Ip818;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=eH78WmDF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FE60405F2;
	Sun, 27 Dec 2026 19:03:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9IoP3itJhemD; Sun, 27 Dec 2026 19:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4A8B6405B4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798398237;
	b=UdjuD5/u5ZZ27Mk3N7EyXTw4Zjxr9IJpfMnegoHhyAprmifwkT3aZiVsrHlcverEKmlf
	 X1XYUH+C4X26ncUB3+6Q1E+JdddLzo/XMyWQ//Lu3Mw67CU+ieDtHXmlCEOAM3HzVuuAB
	 lBv/TTQsznajFOt5Yg1mYChKxcVI0mezosy8S7X6eFId4FC1YvUFktruHjBnGcWd6TKC4
	 QAXcqYzMzo1Vs0+Ibzlawej/kjiEIb0oEP3xU6VXyaIxpAm8RvPSqgU4qxxnKQyyTIJR/
	 rMIIuZDyvu8LWcqya6MZpwAwrRSaOZa2B93hZbjkEJr0MnckNZIVKkJG8+Pm6O7qKqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798398237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3ZPaJOCl7ODMzPcpKJ+Rx6bqI7JVzCpDtQ52QTs6db8=;
	b=P0hz6UTxIqbu2owlRFdXQ1O0TuXKrKWq+e+/T+Owyu3T84NUSFpMKzURymAyFJAU9Px7
	 jEJ2bLVYQu5kOO46k/Njwr2kOw/PbUxWRBVgVCbbrLrJ2vnfP2TLDpSO4WU2IJU2abP+u
	 SseW6CifVh+9RGGy4unrLvetHNQ66mOY7gBtJlpGl20/gblLdzLZZT0TrEUmv+xHsm+Io
	 iuTMKOsxDZDZxSlSDTzx73lzZfHrXY8H6S8wG61Cu/aIeJJS376lL3rYkgV/34J+p1PYi
	 nawEpmFl8ICFHuIHS6+KZcu36RJOM6FIXRlalugzSBTSk7m+W+YLRkeKK8FXAnju6eA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798398237;
	bh=3ZPaJOCl7ODMzPcpKJ+Rx6bqI7JVzCpDtQ52QTs6db8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=LQ6Ip818/1BWlqSxa+mNfg7Lj2JqaI/1b6ThaC4g+wSAt/hesipjNAwFl+YnT5rf5
	 Ix+/WnmZ2rEzG4AqZ25ERs5zBWCJ2Pr/bUxIz6wURB3IBHuXPR8sLCyBATo03SbIJC
	 lSe4RSvQb1JXKGpXUKlcqwEfZkfhBR0Z8MLmeld3mx1NyRzjL1gdKmOjSR5iYMFpEo
	 TJVv1udgj1IKissN6WJhD418L/heCnB4tqii01c/dZVlC7IpfxjhyIyfntyqG/riWS
	 TdPA2Vw1tPvSINzNR2SHYqW6w268vMZEmvSxl3CWxg2x5b3EbhESE99oJuNrR2kdWn
	 qaGiB5F3zgqrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A8B6405B4;
	Sun, 27 Dec 2026 19:03:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A5F1345
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4BCB88082C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HPydfQOg7dGx for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 19:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0E1EF80818
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eH78WmDF
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E1EF80818
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:03:54 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so738774066b.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 11:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798398233; x=1799003033; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XOnEoP1c6bbRE5On9aqhIZNbZrGeptZDbWABQZw1FVQ=;
 b=eH78WmDFqWu2BcpDk/plz2rUZ9dRJGkMecTFhBoTbAD0DYK1hv+pIPPb0fLUY1cYbt
 I3in/C6zDfqaK8YIGYd8W6x4DCpVd+0wRGIdyPsasMkNnvmrGzyz7Q4HaVVd+0paqiZ5
 xBIvqMGIDKJaoCAB6OXzBEwi7rVRJ/EDgE/nArMvanlNVD8iIQmnZ1su6c6lJcdtY4Pf
 SjJszV+7o+LkqeNuGxSKd44W58LelGaCoOFlQNKpApVm+ykd8Kbl856iuTWVRm5GRdwg
 TBqbeQiZ8AFyeWPvQOt1mNRzpl9yGvtUztJxg0MSmSVrCjgyzqcjRAGPTDkSB8nYOSJV
 c+IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398233; x=1799003033;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XOnEoP1c6bbRE5On9aqhIZNbZrGeptZDbWABQZw1FVQ=;
 b=Q+9QLOr0LXg6IDudo/lJGCJkHtvnMA1hrRGXWramQPlIhcXSubbQORFvyMbabBmo50
 bjrOqK3m9xYBPvUIdoEZgdZjLZEjGQ3cH2X5MJ2IoYjHmT+/tKLNQBTkwJhOSEQYEu9K
 6cQ/wBc/sRDPhWSDhQkHZNroy76Qj9RI+NipmHt+F/eUdbU05SMLNrIDCOxYT/e6MGdM
 ncq4ft1aAjbb3NYSezcRnzp+Y/P1cGZNgWD5hPAp/MsHlfYx4S6xSLavK90RCWSevnpJ
 HVyW8Obh/d3R8+E4hanBr95ZzToqdTEmCM1dOUMdE9FAe17Zurbch2uW86HA4McYS0SL
 /gng==
X-Gm-Message-State: AB4q+uG9Cf/wTlvGBBuAvxij5qJy7vmlPodS8r3nHjzzi4eBWGFSyBWV
 OYQ5vEdZspAdof102vDkK08Q8/g9XIfICpGOqGoHihnv4srbItWKSa5A2yyutw==
X-Gm-Gg: AZFdTZc4kmsPxuf4xILFN9iwVyDkcvesDjJ5c0O+vAsxm6RjRu27S7tt6+Zk0AaSNRO
 /1/haOazyOCzqM8ujDluyM+iv2ctwS+Dk8Q2wqb91ikA+pRfOQuqM0cwoPQZlpR9ZfaxNxSSFlz
 E6Ohc0aBuofZfKmdIL4hE87HxeFQ0ppNd7Yq7i9AnbOXjoGNNCz+janTLzPdhdAEooiGOZMfen+
 qI3Qd4cU+LAz0abaGNwlIGkHSel9xoOeKjKm/dY4fWpuHdLky/8T5HPe2fUf9lY0aE/tcnY5Q03
 CkJV4x2pGqzOK1U2EbUIQDsTsBHpUBb7R/91oGMJn/SQQisTznDlPO7TJWiZmObmTUUBdr1Ak84
 eGzFLnFvSv06LLwKhWmU0hkEQ28uGx06tsGYDOXIQ1h4lcOcx/oat8dNwQkk6xDJtC5rM5UDHU8
 8FUherez0MARIyX+SUmmWWAJqI37PR10Q8Wr/x/VZ8B4Nb9cg3N404PIm+NrzSoOMF3bTLN5Qn8
 jchuSR2e8l6qhV+CEqvsccwAz6TGsa4SbMoK6D3irVK4+OeRShD3i1+tloephKsJzM+hAq+5ohu
 sRSfm6lFrRnPedN+phgEXCqASoJUAdJnHLM/wZr6lDLzq/z0EYu8uj5+j9qn8UKfAo7q/xEEN9i
 S0CwMPFG21x62BhK9/F/9pfD6/Oa6DQ==
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id
 a640c23a62f3a-c59ea4a0363mr1055116466b.0.1798398232403; 
 Sun, 27 Dec 2026 11:03:52 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c59d2ab1ae7sm570310366b.56.2026.12.27.11.03.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 11:03:51 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 20:03:51 +0100
Message-Id: <20261227190351.1477436-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fwupd: use the upstream libintl fix
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport the upstream commit that links fwupd with libintl when needed,
and drop the $(TARGET_NLS_LIBS) workaround added in commit 059adf68fd9e
("package/fwupd: fix build with NLS and a separate libintl").

Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...l-if-gettext-is-not-in-the-C-library.patch | 91 +++++++++++++++++++
 package/fwupd/fwupd.mk                        |  2 -
 2 files changed, 91 insertions(+), 2 deletions(-)
 create mode 100644 package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch

diff --git a/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch b/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch
new file mode 100644
index 0000000000..a5590375fb
--- /dev/null
+++ b/package/fwupd/0001-Link-with-libintl-if-gettext-is-not-in-the-C-library.patch
@@ -0,0 +1,91 @@
+From 6afa2a4a88a122e5fc9560a7179dc23f67bbc0b8 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 30 Nov 2026 13:28:54 +0100
+Subject: [PATCH] Link with libintl if gettext() is not in the C library
+
+With C libraries such as musl or uClibc-ng, gettext() may be provided
+by a separate libintl, e.g. GNU gettext, whose <libintl.h> redirects
+gettext() to libintl_gettext(). As fwupd does not link with it, the
+build fails:
+
+  ld: libfwupdplugin/libfwupdplugin.so.p/fu-bios-settings.c.o: in function `fu_bios_settings_setup':
+  fu-bios-settings.c:(.text+0x1c38): undefined reference to `libintl_gettext'
+
+Use meson's intl dependency for the libraries and programs that use
+gettext. With glibc, it is provided by the C library, so nothing changes
+there.
+
+Upstream: https://github.com/fwupd/fwupd/commit/5d8802a8ce00e49204fbb59771145fffbf1eab8f
+[Yegor: backport to 2.0.4, also add intl to engine_dep]
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ libfwupdplugin/meson.build | 1 +
+ meson.build                | 5 +++++
+ plugins/meson.build        | 1 +
+ src/meson.build            | 2 ++
+ 4 files changed, 9 insertions(+)
+
+diff --git a/libfwupdplugin/meson.build b/libfwupdplugin/meson.build
+index 89cbe4091..a8e9288e4 100644
+--- a/libfwupdplugin/meson.build
++++ b/libfwupdplugin/meson.build
+@@ -342,6 +342,7 @@ pkgg_requires = [ 'gio-2.0',
+ 
+ library_deps = [
+   introspection_deps,
++  intl,
+   gmodule,
+   libjsonglib,
+   zlib,
+diff --git a/meson.build b/meson.build
+index f5ab5b127..5f251f116 100644
+--- a/meson.build
++++ b/meson.build
+@@ -262,6 +262,11 @@ if libarchive.found()
+ endif
+ endif
+ libjcat = dependency('jcat', version: '>= 0.2.0', fallback: ['libjcat', 'libjcat_dep'])
++# gettext() is in a separate libintl with e.g. musl or uClibc-ng
++intl = dependency(
++  'intl',
++  required: false,
++)
+ libjsonglib = dependency('json-glib-1.0', version: '>= 1.6.0', fallback: ['libjsonglib', 'libjsonglib_dep'])
+ libblkid = dependency('blkid', required: get_option('blkid'))
+ if libblkid.found()
+diff --git a/plugins/meson.build b/plugins/meson.build
+index 73a6c6640..ee7d88c35 100644
+--- a/plugins/meson.build
++++ b/plugins/meson.build
+@@ -2,6 +2,7 @@
+ plugin_deps = [
+   gio,
+   giounix,
++  intl,
+   gnutls,
+   gmodule,
+   libusb,
+diff --git a/src/meson.build b/src/meson.build
+index 1f86631fc..053f13334 100644
+--- a/src/meson.build
++++ b/src/meson.build
+@@ -5,6 +5,7 @@ endif
+ client_src = []
+ systemd_src = []
+ engine_dep = [
++  intl,
+   libarchive,
+   libjcat,
+   libxmlb,
+@@ -23,6 +24,7 @@ if get_option('passim').allowed()
+ endif
+ 
+ client_dep = [
++  intl,
+   libcurl,
+   libjcat,
+   libjsonglib,
+-- 
+2.34.1
+
diff --git a/package/fwupd/fwupd.mk b/package/fwupd/fwupd.mk
index 6b805ec13f..1fc1a4340b 100644
--- a/package/fwupd/fwupd.mk
+++ b/package/fwupd/fwupd.mk
@@ -20,8 +20,6 @@ FWUPD_DEPENDENCIES = \
 	zlib \
 	$(TARGET_NLS_DEPENDENCIES)
 
-FWUPD_LDFLAGS = $(TARGET_LDFLAGS) $(TARGET_NLS_LIBS)
-
 FWUPD_CONF_OPTS = \
 	-Dstatic_analysis=false \
 	-Dconsolekit=disabled \
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
