Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B12606A31F
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 03:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YJ6lWnEd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256 header.s=mail header.b=KU/KGgQI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33E5E40ED4;
	Wed, 16 Dec 2026 03:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVWzSRW51-rm; Wed, 16 Dec 2026 03:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C4C3B40E4F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797393440;
	b=l1yVcHBCsKk+DMntQYvf/WQMzebB+enqitRJHngEn7rXM59o5nLV6VtGAbr8DbwikIvU
	 YficKFeoMllMPKGjDU/LFi//+NaV32LdZWgtcsq6ePhu+AW1dUcKb1NHJKSJdQqmOWXz8
	 e3nA7UJixl7h6U3Qac7O3pKa8AivyMSQQ6FGP1iFYJh1/KEiNyBQIrfd3EFcl5f5v38pM
	 MA6HOcXz0ZiWTaB2zUIGhl/NYXzEiZMWPz70ZKaPQjXfwFXHaM60Yy9HljjkqGbYzfBXx
	 LqQx+1cn9Qdp+pWC5PNMEMv6ppPnkHjr64Qg+xaKUvlwXztsKQutVfjofL4HkcA0FAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797393440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Virus-Scanned:X-Virus-Status:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=m4vdRo8asngwb3fKss2cmhIcNvGcqz+AxcGcJePaLyA=;
	b=RyfbPnxmJxVBxvb41vIGMRW8gdF0dO5CtPDyK2nwV1gd6fHdRWBYRTzo8LDLmrIDXemz
	 zm+biSkCAvH6jtcI37k81urO+mxlWVhEFCqpYsVn3kG/foW+8ik+7MnEx2PAUt7BikuI1
	 Hoq6aQlXA7ID4dGoIUQW34Ms/135Owm8YRZaxMz2ABgX6BJEFw9IPYhMKLGXoP9idcqtO
	 Jw5a/y3qverqPifPiBHWXgMTJiAmHfsIGFRcdu8wFeu4hUgnHFKv/P7TrhCiuGMmBmvUU
	 wE17rFms84wHHYOzBW74qf8ANygAbfWiCVNYPAfKOoPvobe0rQFsPqk/VWIKZYi7q7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=umbiko.net;
	dkim=pass header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256 header.s=mail header.b="KU/KGgQI";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797393440;
	bh=m4vdRo8asngwb3fKss2cmhIcNvGcqz+AxcGcJePaLyA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YJ6lWnEdjd4sEQS7X7qULvHQ/+wjwg0ESAYupIziyRKJNTM8QciMX6CAG2HsDD21z
	 yZCQ0Af4P2RjcAvCdNFE5QzqsxgiwAmk43cPIWHVAbAS6sqjiNf0nDul6nbr2LW9c2
	 NdLvYJahdZcU+ZL6ASjJ7QZ08wOEqpoYcQpyZe2Hyz1UCkoZ3clTh49a2ud6PcTJ67
	 OeoSz/HvFmNFMdEShxjln6WWTIo7eUPF9j4JGCF9q36Q0kT7XVxfqAKUfldNkhOe6h
	 8LwX53dmu94RqeGLMNr8QxFkVPOzmRbqFZSTAhsTs7F6oWWcH5shdWwSTcSMEBgAZI
	 r9P+YnQAURkrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4C3B40E4F;
	Wed, 16 Dec 2026 03:57:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F2F414AB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:57:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D92A540E4F
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kw13Rp0UvKWg for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 03:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4825540E4D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=176.9.89.163
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=176.9.89.163;
 helo=serv15.avernis.de; envelope-from=br025@umbiko.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=umbiko.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256
 header.s=mail header.b=KU/KGgQI
Received: from serv15.avernis.de (serv15.avernis.de [176.9.89.163])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4825540E4D
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=umbiko.net; s=mail;
 t=1797393428; bh=lj/CjsyMNhFAZLV3aJeX77+OsC/oe3gGABnRurUg6Vc=;
 h=From:To:Cc:Subject:Date;
 b=KU/KGgQICDXArkn12l2AYwY1Pw9kVyP6+4s3dnlCerMyeiy/+Jn9Cmw6MzH+vTE/G
 ITvKfzA8udE3xEECwsikflw+p5UlDVEXsqTqngS+S1pZ4sI1bi3nzBeNZGlAhMWF28
 qU7PVkEOt3hmurxkWPWTUTwlZYvFkDW0YGmIw74Q=
Received: by serv15.avernis.de (Postfix) with ESMTPSA id 2FD89BDE133F;
 Wed, 16 Dec 2026 04:57:08 +0100 (CET)
From: Andreas Ziegler <br025@umbiko.net>
To: buildroot@buildroot.org
Cc: Andreas Ziegler <br025@umbiko.net>
Date: Wed, 16 Dec 2026 04:56:51 +0100
Message-ID: <20261216035653.1619-1-br025@umbiko.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Virus-Scanned: clamav-milter 1.4.6 at serv15.avernis.de
X-Virus-Status: Clean
Subject: [Buildroot] [PATCH 1/1] package/mpd: update to version 0.25.2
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Contains a major version change plus two bugfix releases. With the major
version update, a few API changes were introduced:

  switch to C++23 standard -> required compiler version unchanged
  require Meson 1.2 -> available from 07/2023,
	commit d06e610 ("package/meson: bump to version 1.2.0")

  changes in protocol -> this is backwards compatible
  mms[ht] streaming support (libmms) removed
  DSD1024 support added
  changes in configuration (max_command_list_size)
  changes in database -> requires rescan

Change log:
  https://raw.githubusercontent.com/MusicPlayerDaemon/MPD/v0.25.2/NEWS

Signed-off-by: Andreas Ziegler <br025@umbiko.net>
---
 Config.in.legacy                                      |  6 ++++++
 ...t-meson.build-add-atomic-dependency-for-spar.patch |  6 +++---
 package/mpd/Config.in                                 |  6 ------
 package/mpd/mpd.hash                                  |  2 +-
 package/mpd/mpd.mk                                    | 11 ++---------
 5 files changed, 12 insertions(+), 19 deletions(-)

diff --git a/Config.in.legacy b/Config.in.legacy
index c1c9ab2a61..d3182328b0 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,12 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_MPD_LIBMMS
+	bool "MPD libmms plugin was removed"
+	select BR2_LEGACY
+	help
+	  The MMS plugin was removed in MPD version 0.25.
+
 config BR2_PACKAGE_NE10
 	bool "ne10 has been removed"
 	select BR2_LEGACY
diff --git a/package/mpd/0001-src-event-meson.build-add-atomic-dependency-for-spar.patch b/package/mpd/0001-src-event-meson.build-add-atomic-dependency-for-spar.patch
index 9ebf7d09d9..670b21135d 100644
--- a/package/mpd/0001-src-event-meson.build-add-atomic-dependency-for-spar.patch
+++ b/package/mpd/0001-src-event-meson.build-add-atomic-dependency-for-spar.patch
@@ -15,9 +15,9 @@ Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
 [Andreas: adapt upstream formatting]
 Signed-off-by: Andreas Ziegler <br015@umbiko.net>
 ---
-Rebase for mpd-0.24
+Rebase for mpd-0.25
 
-Signed-off-by: Andreas Ziegler <br015@umbiko.net>
+Signed-off-by: Andreas Ziegler <br025@umbiko.net>
 ---
  src/event/meson.build | 4 ++++
  1 file changed, 4 insertions(+)
@@ -26,7 +26,7 @@ diff --git a/src/event/meson.build b/src/event/meson.build
 index bc13bbcd2..88370c03a 100644
 --- a/src/event/meson.build
 +++ b/src/event/meson.build
-@@ -46,9 +46,13 @@
+@@ -49,9 +49,13 @@
    ],
  )
  
diff --git a/package/mpd/Config.in b/package/mpd/Config.in
index 831cbe933d..584789ba2a 100644
--- a/package/mpd/Config.in
+++ b/package/mpd/Config.in
@@ -209,12 +209,6 @@ config BR2_PACKAGE_MPD_CURL
 	help
 	  Enable curl streaming (http) support.
 
-config BR2_PACKAGE_MPD_LIBMMS
-	bool "mms"
-	select BR2_PACKAGE_LIBMMS
-	help
-	  Enable MMS support.
-
 config BR2_PACKAGE_MPD_LIBNFS
 	bool "nfs"
 	# libnfs -> libtirpc
diff --git a/package/mpd/mpd.hash b/package/mpd/mpd.hash
index 1be7c575e1..c430190ea3 100644
--- a/package/mpd/mpd.hash
+++ b/package/mpd/mpd.hash
@@ -1,3 +1,3 @@
 # Locally calculated after checking pgp signature
-sha256  a1e12f22f1938bd9241aff6e2a925917357a494d143acc32f8dae5373e43c2b9  mpd-0.24.20.tar.xz
+sha256  6769b72126f1454ab50b99243bef257e2471f6f7a6193bb4ce0415a380a6cb25  mpd-0.25.2.tar.xz
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
diff --git a/package/mpd/mpd.mk b/package/mpd/mpd.mk
index c01771198f..9559da6cf8 100644
--- a/package/mpd/mpd.mk
+++ b/package/mpd/mpd.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-MPD_VERSION_MAJOR = 0.24
-MPD_VERSION = $(MPD_VERSION_MAJOR).20
+MPD_VERSION_MAJOR = 0.25
+MPD_VERSION = $(MPD_VERSION_MAJOR).2
 MPD_SOURCE = mpd-$(MPD_VERSION).tar.xz
 MPD_SITE = https://www.musicpd.org/download/mpd/$(MPD_VERSION_MAJOR)
 MPD_DEPENDENCIES = host-pkgconf fmt
@@ -179,13 +179,6 @@ else
 MPD_CONF_OPTS += -Dlibmpdclient=disabled
 endif
 
-ifeq ($(BR2_PACKAGE_MPD_LIBMMS),y)
-MPD_DEPENDENCIES += libmms
-MPD_CONF_OPTS += -Dmms=enabled
-else
-MPD_CONF_OPTS += -Dmms=disabled
-endif
-
 ifeq ($(BR2_PACKAGE_MPD_LIBNFS),y)
 MPD_DEPENDENCIES += libnfs
 MPD_CONF_OPTS += -Dnfs=enabled
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
