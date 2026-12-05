Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97972606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KJ5FR3rY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73B6F40A46;
	Sat,  5 Dec 2026 14:03:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9UlEPpAEQzSw; Sat,  5 Dec 2026 14:03:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74E5340A4A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479413;
	b=Gz5Q0isDQhujJwTrj6SjFzHJci1Fq2/qUl6aA+Y1t8Q5ATTsIQtvZYepC/l8IPMxzJeD
	 iz9z4qkKKHu/xIY+sTdQK+WimY2U3bqu6yq6WncaMBnaPveWOW9/uJ8IVwxkr9IAEdRJK
	 sknYr0E0bOpBkKVlxeGC8JX8DLHFbixXc7/Fy6d10uidMSPnR+Lm7idtm6gVa/cVRIlMD
	 JzX1oEgcxHq1rKglWDJZ3DcRUpQgMUfNuU3z2zbf/9LVIhgtksk/uoRLyMSLvQwIssbN+
	 xjCTzhS0qa1NJD3r+UCcWJ/BbzI+V0eX6A4bMpeNUiFrrbKIJ6vM4EHJm5W9hmGkxXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=z9Hrkh9hPWm2F1Tv6wr3wZoIbofe9Lt1vRbGND+B9pw=;
	b=c0gkBTu2M0g/1mpx3eyEB/bpbkS304UpmDrZ9lxCfe/qj1x2Udgl9637ku826iYMuiNy
	 MurZ49wX2jXoXKLVY2/xokj56jmsFDYaFNzB18h1uwsVEtFlED4UDFPmbV+5NC+3BF5o0
	 e0O48xKS+SikgQClQTp3S6IMPKk4VjwOjQO+LF/wverXBcyXXOVvKp14NekV57IcGt+8K
	 6gQCXneAD/0xNagiTj8x0rduHFob48fdmkT2OtSI7374g+UXr+bKkmq0G/Ot+mmNp10XT
	 SYYLv+x3diALrsrUC8wcCfksmlwMYssabFHvRHqrCt0JyCd5lZrmzsbGhT9bFC9TMkw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=devoogdt.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479413;
	bh=z9Hrkh9hPWm2F1Tv6wr3wZoIbofe9Lt1vRbGND+B9pw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KJ5FR3rYgdvJjxJp82U/9CqMjba0ZyaYEF8XNqbb348IjRuokmNvAHsLu13sfz5Uz
	 PSCJ81IqaUXd9P5OwUBtkgWiV7bbmibMFYu4kD0ig1hb+ANSw9OFJU2MZPFOd1zpSg
	 h1ektFz6Gpt6631LPcMXY/3w6otEX5H5+gOsatbOlnZnxh9i3/pJs+J7KnjrpBldCw
	 IHQEQ5a8hVoYZ36nQSPdW+oOV3PFr4HRwz35P5UNTQect1yLIClAp45pp+dJB/oAUX
	 zh5DwZ6b/r2cKxQQk+W0DtxuyIEV+QepQC13TtKQqiBftlUiYZ7T5sKjClcjFj81/R
	 MXao+LntEnlPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74E5340A4A;
	Sat,  5 Dec 2026 14:03:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EEE62A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 30D1540A98
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z-U8eU37epcW for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 584CB40A42
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.221.49
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.49;
 helo=mail-wr1-f49.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 584CB40A42
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:28 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-491971ac844so1669587f8f.2
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479406; x=1797084206;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JiRmkzj+6+mLSw7RwPfs91X987KxprpfJLlzyj87KOQ=;
 b=ys0P3ldsBJy9unD2GtE8FVjwfUj9bu20LL37y8YC7iUEQH7T5uEqEBuK63iIyBbUjX
 deGJvmOXtIBF+YmZ5iLpN5f0Bb5igU3EvIAfbf4Ypp3W79/euz2nhM5nflNBLLygNFEl
 Ndabq2GsZvLKXhPKopi3nGPMv+cue1dSTBr3pflcQDwgJwU2xMZTjVNfOYOOW8haoY21
 g2T7Z4gR4Jm2gUf5abDaUW6Zk0epWKwFSHKE7g39l6I8Df9jkrSN06JJN8zMTJX2Uki9
 HUVpS0mV+pHH5809b+g178eqboxRsVfu7ce7NrB4wPp7qeMxsH33371eN52yYgb01iKu
 EW7g==
X-Gm-Message-State: AB4q+uFSPJAZG+8nKhYE0pDCBzmPEpar0FNz8qkokTc4CP+E7GfjOOJq
 m9lPfjlYvLI0mSGqLDZjXJdjN1NzTnNcm3IzMl7yrYZXkyCR98yM6Y7cVNCwO+delY9TFQ==
X-Gm-Gg: AZFdTZcBnRhj5M3k7W3wDmDtdZlrZTztXW3EoKG/UbrvFLZzgfmiS9m8rjMLw1ZOd52
 Y915xiFw9bCMjwqgNaToD8FZ3hmOQZNXsyEj2WFnQrX5ikilCSc4M++86aH+D8+Ooq7OsZlp92E
 fpB+fOowI3wSeaaZfkXENwF3OcaqjqVaK9QDFtyn4LtbUNcS4xWkETc7LdRVjPAtOpsTX782Pvo
 44c1Y+b+O8Imw/KeUMgyRwrCFyM6FHL24KwhhpguoHoqKclLS+pSPSp1qM7lWppCOlaaSZA8nub
 r39FT4YO/CRy8fnEMk9AT8n8NWLlS4VJV0UALDsXkl51R3JmsOqxcnE/3ovPrZ/1sAmzQ9jU8J/
 viVbbovMemOlTWrkYJ5Iuqb4Gbly+Iky2b/TAUkkcQYrgMEI4XMZ04Ktcg3gLcl1FyFCF1qzNzx
 4oUs04UFXFebHIWKQsRKZMOq3hvsY1nFFM2TSvu4UzvOUUScQ8Wf3eUmhRV1vhSsokieXJQGGDm
 b7Hip3vNpSyYJRwE+OJP+N90ueGKMVipBaLQrkjs15HneoUJ1k5jVPpGiy4sSnx55CrkGHvg11a
 cskkENEgs7nQdKVAaL+o8SpuJ78iRFPsMjrEiDl1xzPWv42502nixVa7pJ0efUhv9enbPJokxll
 2UtsYU56oN96BcZPOAvrh88lbG/BgRuSCvNNHK94AkiF3Q7X17kr0kcyDAklgFAOh
X-Received: by 2002:a5d:40c1:0:b0:4a5:bb9f:9c3c with SMTP id
 ffacd0b85a97d-4d1ec91bafamr8042077f8f.53.1796479406170; 
 Sat, 05 Dec 2026 06:03:26 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:25 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:05 +0100
Message-ID: <20261205140310.2400263-7-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 07/11] package/seatd: bump to version 0.9.3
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release tag:
https://git.sr.ht/~kennylevinsen/seatd/refs/0.9.3

The new libseat backend calls fork(), so the package now needs an MMU.

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/seatd/Config.in   | 4 ++++
 package/seatd/seatd.hash  | 2 +-
 package/seatd/seatd.mk    | 2 +-
 package/weston/Config.in  | 5 +++--
 package/wlroots/Config.in | 5 +++--
 5 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/package/seatd/Config.in b/package/seatd/Config.in
index 5473b237cef..c7ea750f377 100644
--- a/package/seatd/Config.in
+++ b/package/seatd/Config.in
@@ -1,5 +1,6 @@
 menuconfig BR2_PACKAGE_SEATD
 	bool "seatd"
+	depends on BR2_USE_MMU # fork()
 	select BR2_PACKAGE_SEATD_BUILTIN \
 		if !BR2_PACKAGE_SYSTEMD_LOGIND && !BR2_PACKAGE_SEATD_DAEMON
 	help
@@ -21,3 +22,6 @@ config BR2_PACKAGE_SEATD_DAEMON
 	  Build the seatd daemon and support for it inside libseat.
 
 endif
+
+comment "seatd needs a toolchain w/ MMU"
+	depends on !BR2_USE_MMU
diff --git a/package/seatd/seatd.hash b/package/seatd/seatd.hash
index ce70480d502..0df25d347fd 100644
--- a/package/seatd/seatd.hash
+++ b/package/seatd/seatd.hash
@@ -1,5 +1,5 @@
 # Calculated locally
-sha256  819979c922a0be258aed133d93920bce6a3d3565a60588d6d372ce9db2712cd3  0.9.1.tar.gz
+sha256  302564d54d8e28191fadfd734f2675ecb0c9e0615a58011b89ef15dfa4dbaa96  0.9.3.tar.gz
 
 # License files
 sha256  282a494803d666616bd726e0279636b5f6a31387ae19a707459074050f2600d3  LICENSE
diff --git a/package/seatd/seatd.mk b/package/seatd/seatd.mk
index c317d500169..09bdeff4535 100644
--- a/package/seatd/seatd.mk
+++ b/package/seatd/seatd.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SEATD_VERSION = 0.9.1
+SEATD_VERSION = 0.9.3
 SEATD_SOURCE = $(SEATD_VERSION).tar.gz
 SEATD_SITE = https://git.sr.ht/~kennylevinsen/seatd/archive
 SEATD_LICENSE = MIT
diff --git a/package/weston/Config.in b/package/weston/Config.in
index 0cf20670e5b..78890ae4105 100644
--- a/package/weston/Config.in
+++ b/package/weston/Config.in
@@ -1,10 +1,11 @@
-comment "weston needs udev and a toolchain w/ C++, locale, threads, dynamic library, headers >= 5.0"
+comment "weston needs udev and a toolchain w/ C++, locale, threads, dynamic library, MMU, headers >= 5.0"
 	depends on !BR2_PACKAGE_HAS_UDEV || !BR2_TOOLCHAIN_HAS_THREADS || \
 		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_0 || BR2_STATIC_LIBS || \
-		!BR2_ENABLE_LOCALE || !BR2_INSTALL_LIBSTDCPP
+		!BR2_ENABLE_LOCALE || !BR2_INSTALL_LIBSTDCPP || !BR2_USE_MMU
 
 config BR2_PACKAGE_WESTON
 	bool "weston"
+	depends on BR2_USE_MMU # seatd
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_PACKAGE_HAS_UDEV
 	depends on !BR2_STATIC_LIBS # wayland
diff --git a/package/wlroots/Config.in b/package/wlroots/Config.in
index 6d2992cf2c6..302b2e2f650 100644
--- a/package/wlroots/Config.in
+++ b/package/wlroots/Config.in
@@ -4,12 +4,13 @@ comment "wlroots needs udev, EGL, OpenGL ES and GBM support"
 		!BR2_PACKAGE_HAS_LIBGLES || \
 		!BR2_PACKAGE_HAS_UDEV
 
-comment "wlroots needs a toolchain w/ threads, dynamic library"
+comment "wlroots needs a toolchain w/ MMU, threads, dynamic library"
 	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
-		BR2_STATIC_LIBS
+		BR2_STATIC_LIBS || !BR2_USE_MMU
 
 config BR2_PACKAGE_WLROOTS
 	bool "wlroots"
+	depends on BR2_USE_MMU # seatd
 	depends on !BR2_STATIC_LIBS # wayland
 	depends on BR2_TOOLCHAIN_HAS_THREADS # libdrm, wayland
 	depends on BR2_PACKAGE_HAS_UDEV # libinput
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
