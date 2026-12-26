Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F573606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=acaz+CRT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65FFB6061D;
	Sat, 26 Dec 2026 23:24:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n2ey7VDGOWCT; Sat, 26 Dec 2026 23:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 92E4B60690
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798327461;
	b=a4+xvnhcacYrYXAV6jlsoyhFg24IS0FkiW4iNaljTzPxXWiSINBsgI2SSzmh4pJQkKcJ
	 UpxnonWbzpVs4ugbjHGnIIBj7M+jlUHBV7qBOt+ZIaiiozSInEd7vJvHEQz+wY5308Igo
	 81kJO5bt7W406v0ztdmxsb4Ue8GyCXAYP2CSYQkgqqT5GN8X6oEjgWV5ljZT2r0AspFii
	 u+Fx6PM8pLbmXFSv3X9sG8cuv/Suy1LW2e/+kly4ScqHFfHtkZs3GYDgMFa1x/lSW33mp
	 nxU8Ke77U5vq6gotERRwz6UYgAkAgCqEbkJyL9D89yGgiLu4jZokOR3HsasTy6HuI5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798327461;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TbyFv+Cru5aNesCue2JZ31hL9gS6eYXZCmFYCKUHMWQ=;
	b=gu7EtYmbN0uzz9SZh0u0aP+a2qlVJUZP4xF543xmFTkFKhq1j/ZfoJmSsvMDkoXdBIF2
	 N6JIhSBnOHFllkByQtXyFNhc2lxT9KxchwJVnelBouz/8bdiZYE/Z1WXvRO/3l5c5DbhI
	 D8ci1ekhnwx2YFL0h6P9hzPekZzO7bBZWCFT8xAxQiwtWZ6ZX5aJJa0vmLEguEQqZju9W
	 2/vJRdrBC0bZq3F+yhwTYMEzrGitZsJhyfijT865A664zhw5kZZ60P4MNaAO4d+bAwrBS
	 VxP8iYlRig+ERiPGelbN9wO/7UyMQ2sAOS7NzUpfMH8b5iLWBOprK+u4QLvzD8m7AYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798327461;
	bh=TbyFv+Cru5aNesCue2JZ31hL9gS6eYXZCmFYCKUHMWQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=acaz+CRTcpzpFAHjrTVFWcRmcbHFWhHMPYMHK1snO9UqW9C1pjhOlimW7mFHC11pd
	 E2ZscO7H5NpqCQEyO0tTHjfV++m23a0AQ+XJoLwZh4SP+oivqe4EgcG46mXeQ31IUR
	 B+9o247bxZZejd0TdqJABtiRlF3+awhAymUNoi/2QV7wKjpNoH74QMh+gF05k9HrYr
	 SIcrheLpvAKVl/jh04Kfi4o9pO0/VruIow9eq9VM0H32E5jpNHXcGdSl3H+jXsNhNG
	 j7z6AqO1elis71sSmEWrEdiQjG+Jef+dGJjkjt7986cyyZMQNSJgCDhpkMSji4dk5F
	 Twy7zM3NxZU6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92E4B60690;
	Sat, 26 Dec 2026 23:24:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C6CBE49D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B806A40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCNrRLqiYX1h for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:24:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 810DE40068
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=77.87.242.242
Received-SPF: Softfail (mailfrom) identity=mailfrom; client-ip=77.87.242.242;
 helo=harvie.cz; envelope-from=tomas.mudrunka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Received: from harvie.cz (harvie.cz [77.87.242.242])
 by smtp2.osuosl.org (Postfix) with ESMTP id 810DE40068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:18 +0000 (UTC)
Received: from anemophobia (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by harvie.cz (Postfix) with ESMTPSA id 5C01F180150;
 Sun, 27 Dec 2026 00:20:56 +0100 (CET)
From: Tomas Mudrunka <tomas.mudrunka@gmail.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Tomas Mudrunka <tomas.mudrunka@gmail.com>
Date: Sun, 27 Dec 2026 00:20:44 +0100
Message-ID: <20261226232049.348467-2-tomas.mudrunka@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
References: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/5] package/libmanette: select libgudev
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libmanette selects hidapi, which selects libgudev, so libmanette has
always been built with gudev support (-Dgudev=enabled), which it uses
to discover game controllers through udev.

hidapi does not actually need libgudev, and the following patch drops
that dependency. Make libmanette select libgudev explicitly, and
enable gudev unconditionally, so that its behavior does not depend on
what hidapi selects.

All of libgudev's dependencies (BR2_PACKAGE_HAS_UDEV, BR2_USE_MMU,
BR2_USE_WCHAR, threads) are already libmanette dependencies.

Signed-off-by: Tomas Mudrunka <tomas.mudrunka@gmail.com>
---
 package/libmanette/Config.in     | 1 +
 package/libmanette/libmanette.mk | 9 ++-------
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/package/libmanette/Config.in b/package/libmanette/Config.in
index d4f45e25ad..0f3a5a7bb0 100644
--- a/package/libmanette/Config.in
+++ b/package/libmanette/Config.in
@@ -9,6 +9,7 @@ config BR2_PACKAGE_LIBMANETTE
 	select BR2_PACKAGE_HIDAPI
 	select BR2_PACKAGE_LIBEVDEV
 	select BR2_PACKAGE_LIBGLIB2
+	select BR2_PACKAGE_LIBGUDEV
 	help
 	  GObject library which provides access to game controllers.
 
diff --git a/package/libmanette/libmanette.mk b/package/libmanette/libmanette.mk
index c320b84840..43b44efbe3 100644
--- a/package/libmanette/libmanette.mk
+++ b/package/libmanette/libmanette.mk
@@ -14,6 +14,7 @@ LIBMANETTE_INSTALL_STAGING = YES
 LIBMANETTE_DEPENDENCIES = \
 	libevdev \
 	libglib2 \
+	libgudev \
 	hidapi \
 	$(TARGET_NLS_DEPENDENCIES)
 
@@ -24,6 +25,7 @@ LIBMANETTE_CONF_OPTS = \
 	-Dbuild-tests=false \
 	-Dinstall-tests=false \
 	-Ddoc=false \
+	-Dgudev=enabled \
 	-Dvapi=false
 
 ifeq ($(BR2_PACKAGE_GOBJECT_INTROSPECTION),y)
@@ -33,11 +35,4 @@ else
 LIBMANETTE_CONF_OPTS += -Dintrospection=false
 endif
 
-ifeq ($(BR2_PACKAGE_LIBGUDEV),y)
-LIBMANETTE_CONF_OPTS += -Dgudev=enabled
-LIBMANETTE_DEPENDENCIES += libgudev
-else
-LIBMANETTE_CONF_OPTS += -Dgudev=disabled
-endif
-
 $(eval $(meson-package))
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
