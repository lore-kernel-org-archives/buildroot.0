Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BF8606A33E
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V/IzP1DK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/grxIgT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEF9580F74;
	Wed, 23 Dec 2026 12:20:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hIN8x3jdK87M; Wed, 23 Dec 2026 12:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2844480F51
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798028450;
	b=CTm9bOvOnbhchqqyFaLsD1PS/bgOuBmxTpAgvVpaMGHO0ttxSuVcGVWkOzUpkqoH24An
	 AUjlmMRa7bs7SQmhGp5g75ur+30eiqgBJadlf7HtK3uplOlD2C8esIhnBUT78xPH3VUQC
	 eCkmVh0+Asn2ICLhnSH+7NQN9dBJRaMxdz5r/Hk92I0GB/yhlY5uksp8HVltBMnTm/g1c
	 Tu142Y6y5eq2Vkmgq6RCg+/tYPgVE5Hz8JYwyKuTd0kcYwqRC9z0cgqL5B0MnJJrJBjrg
	 Eow9wWrh3tbCPmcAc80IGwRaSX3uym9raGrd2SnqBaQJcpSC5xMwgIEBDWlEueMIt3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798028450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=O4bQwYUsdbh9Kj2dwjNM1ejqMaDn4bBJgGyL+5c43ys=;
	b=J1ZghOJ+1hUgpAxX2cMtyCQ2foReZt6Hgn2fcNfyozivlBCLKQqHkaxRzf2G/hLj49IQ
	 uujLcizvdx0r7HvAhMA4hpyzXDHhVzxCyEu8QLNr9QD5QfQ3IIXe5JcwrSAn2+IGTeTOq
	 GV+IO+61Oo20YEjQUqCnbDMdxTaLhObee35dF0tQmckPuCW4z1OmI+dpj+d0FmyXiMFoi
	 URmlgQkbabQr6WDUbL6PvxTkJ3QwMhsaxU++sP4sRt2/wDaU3RHmJWxW3Tw8J0uIo9JTZ
	 3Dl0G80UTfZgRNhy2Z+TUN6vxzOcJrUGHXgnv2+IFXSPWVEtFcksiSmZxVBha9YDXrg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/grxIgT";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798028450;
	bh=O4bQwYUsdbh9Kj2dwjNM1ejqMaDn4bBJgGyL+5c43ys=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V/IzP1DKoQjpP6mki6/licvR/Y9mqtyInpO6gpXvqKQw/IEChDF3KVZ6NYNI7wgIO
	 Fr8ivVC42kqsFIanNcII82GNJhniWxnuiScIRiZU5J8iPIyoHdfW0wxL7LzSQ9yYoT
	 8xwOElv1iy3jn61XPyX2fupJs1cI6kw1U8tuLUOupEw5BiVkOlNpQwbA7iNbv1N/4d
	 JkWNI+fNaLWTFdOMG/bMPvcIOo5xGLQYB5UNSj2Mx4uSugci/zRInU93NJl0jjacyP
	 p6HXnW9JPn/lfE3Ug8RlPWfdmqUC3IAXJZMYF/AZYgsff9gHzqOwoPdiHBLN/UwuTY
	 Sk87jx8q0RBXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2844480F51;
	Wed, 23 Dec 2026 12:20:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D98ABD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:20:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BF12080F55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0nINHwA14TIX for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D049880F3C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=shirokovalexs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=u/grxIgT
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D049880F3C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:20:46 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c59da68672dso280875666b.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798028444; x=1798633244; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J+GCIWDOhpEgKxrMaSdKyP9fz0JexsrotQRzkMl6WbA=;
 b=u/grxIgTyyifZll/43vo7hgDaSLauZp24B/JE0WZ5l7W4GbvQjzX6qQSZTX/J3Z9hw
 AeSmy/3JztB4G0Cs6hp9V6PcMbVYGdCfYT7u2FtlVePWGNTpxgtGWkgGFwqTNAnkEq3Q
 haK3j0BzqijYtFqxUdODuJu8rj9TJVI5sMJsN61QwqBRugJZWkKwlXhsBI3EzKw3cNDQ
 vg3rBjP/JbMQy6DEN6O4FGLJAnQtXlYIzKkRfAd26ENMs53odWFvH6TYqh8VFn7kVIzq
 f6kHNjEQ44njXc4JjNEq9ntEx5F38ODRp0swGjCoqcCxk9U4FOtGHXVG02J1KycILE0h
 oVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798028444; x=1798633244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J+GCIWDOhpEgKxrMaSdKyP9fz0JexsrotQRzkMl6WbA=;
 b=KiPvfELnHX2KOLEs+lAUw8P7waj1va8sqODss5sS3rItopqDoVwwnCszgnetkoCTZ4
 5/VjNEtQ1FnshmIWOTwlEOxeNIMRDQerLTE5caCQua9iOOAbUsaJg5I7m1nX4hYrBmHe
 MJmY2U1zkXiE8KkF7nt1puuSFC8kq/JJF08BVxCKKwJtOplhEdS62puYzcPil0pV7w84
 ey5lOpZMZomzBXtx8Ke0PZu4bSQXKIdyqfqF7Tuq168EBZ+4opUg28aG8z6MehlDhhZs
 r0Mu8orfPVXFXqLhnm6+haNYgr0qtNk74nMPGjT/s7klykvcbbA+1iaZ0J/rnvn5Ip82
 zHHA==
X-Gm-Message-State: AB4q+uGg+aeWXxrOTL7jVqmucIgz+0cLXGRrVl1bcIkRa4l4h9gWWh5L
 kw16w4BLooIzDfsE+BwuJ7By7H5uO+bPLWSlolToxpTPBB5Ge/Br70sT4D041Tw=
X-Gm-Gg: AZFdTZd2Teg4LS7pGnu4yP4D6BDwux2DLVXGOQxTYT1Qt/RagDXrwMmnOgIRaaJ74jl
 6li1e/8ruKx6/VxTYnwNRRIYdJQSDLZUgUaAgpovHwYd71CfbJCee8U+RKmXPEBlgbs5Ymdnrkf
 dEerOY7tfc6xMiDrIhD/Q4wFGEC/e1wXXaEpQPuMoOLYGy80ub0FnwGb85rXVjvg/0RDj2NnQkW
 kyyFj7gunlGfrNmvOFakrbIPa2nvGDAXkMdRM723fMiRKE0H//dWL6qEVXMjG2BUZJcXCJQs8Ye
 QgUC64OXfeWU9sU3pWEl6d+p7obDRKiKBYYg6UhQPmKomqVGKyWW7/+V7sGvX87OpvTn07/EMmj
 PtrfC9/o23jaMtY0UmEpP/n9J5PWeBLo5CXxdzz18Q7mCkqaIjD2Orb3I77A88VoGFGA3tZXopf
 jVFh32MlO9mCegQA90tnAq5PhYNSrAa7cwilJvUb52BGhGtIgGjxbRCGxxjnSg/y5Csv1WgdzDN
 SvBVgJWT0ePRslFCWnsO4LX1VjtAw8olrrPjQL2+KK0ytg2uFTIo8rbNc6PyIldabtohaYhgrNT
 +5CIjuFl5ceZV4jnicNTGdHiZbnNwGipFdmzRlc8U23BG0tPQtsGVVmexqUbbVkO0IxI70In
X-Received: by 2002:a17:907:96a7:b0:c56:b7ff:10a8 with SMTP id
 a640c23a62f3a-c59ea931b01mr380543266b.41.1798028444007; 
 Wed, 23 Dec 2026 04:20:44 -0800 (PST)
Received: from devhost1 (77-236-0-65.static.play.pl. [77.236.0.65])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a438e2fsm329846666b.5.2026.12.23.04.20.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:20:43 -0800 (PST)
From: Alexander Shirokov <shirokovalexs@gmail.com>
To: giulio.benetti@benettiengineering.com
Cc: buildroot@buildroot.org, shirokovalexs@gmail.com,
 thomas.petazzoni@bootlin.com
Date: Wed, 23 Dec 2026 13:20:39 +0100
Message-ID: <20261223122039.630178-1-shirokovalexs@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179802256965.537030.6908398119581504600@benettiengineering.com>
References: <179802256965.537030.6908398119581504600@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/nnn: bump to version 5.3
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog: https://github.com/jarun/nnn/blob/v5.3/CHANGELOG

Since version 5.2, nnn uses __atomic_fetch_or(). Add a dependency on
BR2_TOOLCHAIN_HAS_ATOMIC and link against libatomic when available.

LICENSE hash changed due to a copyright year bump (2025 -> 2026).

Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>

---
Changes since v2:
  - add missing changelog, no code changes

Changes since v1:
  - split out BR2_TOOLCHAIN_HAS_THREADS dependency, added in 1b8cd6665b
  - link with libatomic only when BR2_TOOLCHAIN_HAS_LIBATOMIC is set
---
 package/nnn/Config.in |  2 ++
 package/nnn/nnn.hash  |  4 ++--
 package/nnn/nnn.mk    | 12 +++++++++---
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/package/nnn/Config.in b/package/nnn/Config.in
index 555ab864d9..9742b24a61 100644
--- a/package/nnn/Config.in
+++ b/package/nnn/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_NNN
 	bool "nnn"
 	depends on BR2_USE_MMU # fork
+	depends on BR2_TOOLCHAIN_HAS_ATOMIC # __atomic_fetch_or()
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	# Building nnn without widechar/UTF support is theoretically
 	# possible, but in practice it leads to unstable builds.
@@ -18,4 +19,5 @@ config BR2_PACKAGE_NNN
 
 comment "nnn needs a toolchain with wchar, threads"
 	depends on BR2_USE_MMU # fork
+	depends on BR2_TOOLCHAIN_HAS_ATOMIC # __atomic_fetch_or()
 	depends on !BR2_USE_WCHAR || !BR2_TOOLCHAIN_HAS_THREADS
diff --git a/package/nnn/nnn.hash b/package/nnn/nnn.hash
index 670a591afb..11041e8b9d 100644
--- a/package/nnn/nnn.hash
+++ b/package/nnn/nnn.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  9faaff1e3f5a2fd3ed570a83f6fb3baf0bfc6ebd6a9abac16203d057ac3fffe3  nnn-5.1.tar.gz
-sha256  829f485dc4f2f51c2471b36a99e22f15ff214966e16b72cd79768b2338b4132b  LICENSE
+sha256  79ee69f3ced7c0778d207df76b4d4d680636975ccda002eeb19d0917fcba3d36  nnn-5.3.tar.gz
+sha256  209238e9eff3997a4e43176dadf7e41e71f07784d1a6c8d89380777976f5e2dc  LICENSE
diff --git a/package/nnn/nnn.mk b/package/nnn/nnn.mk
index acbd0ce314..933433240f 100644
--- a/package/nnn/nnn.mk
+++ b/package/nnn/nnn.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-NNN_VERSION = 5.1
+NNN_VERSION = 5.3
 NNN_LICENSE = BSD-2-Clause
 NNN_LICENSE_FILES = LICENSE
 NNN_SITE = $(call github,jarun,nnn,v$(NNN_VERSION))
@@ -15,12 +15,18 @@ NNN_MAKE_FLAGS = \
 	CFLAGS_OPTIMIZATION= \
 	PREFIX=/usr
 
+ifeq ($(BR2_TOOLCHAIN_HAS_LIBATOMIC),y)
+NNN_LDLIBS = -latomic
+endif
+
 ifeq ($(BR2_TOOLCHAIN_USES_GLIBC),)
 NNN_DEPENDENCIES += musl-fts
-# Must be passed in env so it can be appended to by the Makefile
-NNN_MAKE_ENV += LDLIBS="-lfts"
+NNN_LDLIBS += -lfts
 endif
 
+# Must be passed in env so it can be appended to by the Makefile
+NNN_MAKE_ENV += LDLIBS="$(NNN_LDLIBS)"
+
 ifeq ($(BR2_PACKAGE_READLINE),y)
 NNN_DEPENDENCIES += readline
 NNN_MAKE_FLAGS += O_NORL=0
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
