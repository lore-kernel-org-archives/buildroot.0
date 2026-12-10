Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E083B606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NT+7y5ni
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B28CC810E9;
	Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fN-nsRIugMYz; Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B508D810ED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938982;
	b=rQ/iX3KZwQUX5BW9kbEyehz9ApDZYXycUaf7OFufWU1zDkEHdDkllZHkmw+8wDUlM3kw
	 T7dpi0HtN2ZZpMQ68Qr8WOa0yFaO9Bc0B2iBJpCXwJZnmkOK5lUn/DnDAbw3vhjt43tpT
	 avOVCMhIL5Ljl5wMrqGC7GZxS5qrMFfGoNAdyouVEXtK6DHHfOzHZbbWag4Q24p4sjlKX
	 FMo6cz80szSFNaL7scfP7DZwHHlTfMlj3SyCbQC0Lx8I9n7JMKHYnNfUISfWZNR9mRVA6
	 U2qDZt4FpZbpFx0RAqVw8epR5pKBk+F4DPBG39RqjfwEF0rbsCUqhlrees2CLnNbHGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=1xOPSEn6NMwaDZEuHQfG48KhKnoV32XTqcnIPXimv2w=;
	b=fcM1PG3VipPsAN6dgEPorDj3cdRr1Y+cxvdqoRcNAkVYwggfE7esVoeIa+331HTG3rtK
	 ByV42rwO015OOjNeHHyY8Rum+Bfjt5yyqpM1WGbYFH1YbRgLkA99xZaqbZR5PQQOr+LpQ
	 D+a1jWqHzpmhzNAA6WPm5abEU1kLlSRSDIEET3RStzMwCQWooV/8FPEJWO4IlqEx42MjR
	 7MMCFt2xpLj0YoWpY/IBuYLuLZj6oT9YPY3S39y2+wAx4PVLClde9KCaJN67cAmLLQXga
	 oHLE0O5BuuvySB9+WEI1dGxmOddpMZK/7QhVEG8vT6pdpIHY2kdV5pIPdOoBXJ4BReg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938982;
	bh=1xOPSEn6NMwaDZEuHQfG48KhKnoV32XTqcnIPXimv2w=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NT+7y5ni2u6k0KC1pAhK3obLqrbnZku+XICSbz8Wp3mH2WeRH5cLVUzzWP+B1WCpa
	 l/yaY3qm/4tgE4cOxQ7xQZEk3GPPeN9x3N+PEKKD8lujjhW5V4RnFTvwauYQaxaV66
	 gv9P8D3BCBeVrrinIzNvqJnmqh8lNZw5SGyw27uLXhGmjKEMj3T8H+cCQ54g0i9osf
	 UYWMuNLsIuMB5eRBA3vFlUAltf0JvQx4p+G+MeaCWFxGaXiCzlMeBFtqrr1vhHYHGG
	 pQhvcUphQ/rT3dPiDKGUStNg857QhKPGsLveGxM6lNMeqn6G1SLd5TuD3gV0NUI37y
	 FAga9Ht9QsAcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B508D810ED;
	Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B0B4F426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 96EF56064E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VhFTjDw59h6z for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:43:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F0B6E605E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F0B6E605E6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:42:58 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796938977; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:jHnqDDweWJ8naDtpS9hjWDzqIlRT
 zRLTnNx3SUZmPkxkEU8y3Rls61w+XH7iZ94MjZXtqZkpVwRreFNmsd1VJuPccBDrVLLY5mE5XX6
 j5hS5fNxkxhBJoicnfou3qz12Tw/LcHlzNpvoeGjUuzvHFfXAcskaHurdGYFukvhKQzhYdcunSD
 xbWyYOZ9Ty1+HmCNmzjSY88Aenzm4MrqdM/vkzn0pqZw1UiGUmUUmxuiDYPIYJ4iyTCvvmq0VqP
 kYXzuch1kkwEpRCOQG7+BMmknXQ/17xVwWQD5+MsuJYj6bmTf9sumAwDDrCl0cj2FiJrgA5zMGT
 zbEiYdWXHgJ3vA==;
Message-Instance: m=1; h=sha256: H13c2uXOP7dZgKjQu/rlMbI4Ko9/Bd2ctS4QJ1Fm9bc=:
 uHa0oe3NnEC00zF7O6d2J1i0CrXDmlnTODnbm29GTAQ=, sha512:
 MFBNiDcTLWhZug5b8iHGttcUksDkhxk1CAVo4eaV5aX1D+bsvr0A5Ljsiv4ynqLl5zC4S8Kw9novl98XqYQWiQ==:
 NQLAeLUSxRZ7iPq5rqSJ0OAnoQg+oW4+kPERArN9bs25ZzTVsRDmrVB1UFbyDZDEJxUPq54gudjEc3GM8M67Uw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MiJZE-1y7Ems0To6-00pbgf; Thu, 10
 Dec 2026 22:42:56 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>,
 Simon Dawson <spdawson@gmail.com>,
 "Yann E . MORIN" <yann.morin@orange.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Thu, 10 Dec 2026 22:42:44 +0100
Message-ID: <20261210214249.2200055-2-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210214249.2200055-1-ps.report@gmx.net>
References: <20261210214249.2200055-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:mp85iKVpEMUA8C9E+OOFd7zzMGWwLCrnDdpNuvqdeiZua7gEcYh
 TPPSg8GpC3dT6sArW0ld4mswam+IXrM09ovgH96977bpGxZtkgFzlFHjQfIcTz45AHzOJQf
 o7ahG1W/uSrDMRK2zwVRGYamkKEHm18OkrRX5KkozhCSMVR9USByO1fNkBz3o4iwY/c6ljW
 1AWiHz3PriQtX/R13yGfQ==
UI-OutboundReport: notjunk:1;M01:P0:rel4pI4qqPw=;fHLFgVxFW94IzRMZit+mi75z+wU
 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
 qDxRkzWlduAa702
Subject: [Buildroot] [PATCH v1 2/7] package/bluez-tools: drop dbus-glib
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- drop dbus-glib dependency (dropped upstream since commit [1] and only
  used by buildroot prior to [2])

[1] https://github.com/khvzak/bluez-tools/commit/c741acb5c0af3805322de46f78fa81e63486a120
[2] https://gitlab.com/buildroot.org/buildroot/-/commit/61a813339af43024ec05e749a05886fff1bf2a39

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/bluez-tools/Config.in      | 1 -
 package/bluez-tools/bluez-tools.mk | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/package/bluez-tools/Config.in b/package/bluez-tools/Config.in
index 6db874b23a..27bed815f1 100644
--- a/package/bluez-tools/Config.in
+++ b/package/bluez-tools/Config.in
@@ -5,7 +5,6 @@ config BR2_PACKAGE_BLUEZ_TOOLS
 	depends on BR2_USE_WCHAR # libglib2
 	depends on BR2_TOOLCHAIN_HAS_THREADS # dbus, libglib2
 	select BR2_PACKAGE_DBUS
-	select BR2_PACKAGE_DBUS_GLIB
 	select BR2_PACKAGE_LIBGLIB2
 	select BR2_PACKAGE_READLINE if BR2_PACKAGE_BLUEZ5_UTILS
 	help
diff --git a/package/bluez-tools/bluez-tools.mk b/package/bluez-tools/bluez-tools.mk
index 007235958b..7ee5e60bbb 100644
--- a/package/bluez-tools/bluez-tools.mk
+++ b/package/bluez-tools/bluez-tools.mk
@@ -9,7 +9,7 @@ BLUEZ_TOOLS_SITE = $(call github,khvzak,bluez-tools,$(BLUEZ_TOOLS_VERSION))
 
 # sources fetched from github, no configure script)
 BLUEZ_TOOLS_AUTORECONF = YES
-BLUEZ_TOOLS_DEPENDENCIES = host-pkgconf dbus dbus-glib bluez5_utils readline
+BLUEZ_TOOLS_DEPENDENCIES = host-pkgconf dbus bluez5_utils readline
 BLUEZ_TOOLS_LICENSE = GPL-2.0+
 BLUEZ_TOOLS_LICENSE_FILES = COPYING
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
