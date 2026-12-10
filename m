Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC00606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hANzJukd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=U8vQmSMx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2992E40CF9;
	Thu, 10 Dec 2026 21:22:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WEhLoZkZWcf8; Thu, 10 Dec 2026 21:22:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 11EA740CFB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796937740;
	b=cvH6axOHUMD+4QQJ2DKEkfzGMVUUBZQ6X4xUsO2e/LO7nPL7blzHeqsX7AhfxxFPiCSn
	 rLVGVCPm/c43CdR/NQ9CNxHlEgn58dUV6x0SVlFamuSBUdzCjKkb7iqr+bhuvYQcHBWmF
	 UJdd/ImBC6cqbK9sfXDPrhw5FDxFUHiDRYrEFDTICqnSoKQDknHlUqGjE0x8DIh9fPKU7
	 YUSEiyr+b/X2gotIbY0wKiy8EL8A9iW5K50e/aHV7G6to1UvdIneMUkufND7f2rRSxUCE
	 XJGIohYvLWPDez+8kOgFn0TOrFgUtN/3NjOoIHIl1+m8Gk8qp1jJ3QIIB3dBH++Bhrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796937740;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=p4NVcpMtdfVhWegjauiKsXCI63Dipz1906KPY19N4mw=;
	b=iXClyW8eTYJkxvfGyHMPZHnZ22DqRnf4K0cVKRXMTVvb8wEYQeixWuqcx3HbekQAqL8c
	 rZYzxd83cXZMR9yH32IE1drCux43764rAxRasbd+LBwohvJNGb79SiFVvzjAMX8K6ZhAU
	 VPmK3mCA0eGeUZetZjS3QYopUScIYVn+fp6A53UsiyhTwHv7yWAG0BuVxodfrv/mBsLy3
	 XY8a8HctmOFcGDABcuKpV9+rGElPCqWlSVhuKRCybZ8XA7VNjGSbmFd0uw9prDm2PPhEE
	 o8LjEOZHOjxfQQLFpPIBFDecLOafQ/8cOJyxqYMGl24bRj5rZ+MJHSm0ASMpU8Vlzhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796937740;
	bh=p4NVcpMtdfVhWegjauiKsXCI63Dipz1906KPY19N4mw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hANzJukdef1Qs2kHFKQ0uX0UNsRF8/Oz0L0TF2rIf4y+itgE4XivEqwTBRTC+s0+i
	 ZAvYw9SQ8LIvnkqXzyXrRtSJ9T3hLYUr8ihdSQkL+BP57aLjg1Rc3cvHFCq4qqdph7
	 hlQzJSK5OQBTvjmX4MA9DBlstmVopTRnkHeZBqLDIGMYSvlTNj3ZSWif363Ybj4ZzZ
	 y26eTCYgHoOnrzDluD3RwyvOIRhKksTq+c9TBHo/yZdb1yNZ2A5SJAmds+nXMVsnkX
	 wejJF7u4qX+f6EtBYpF5GeYo4OuYH4uCGHdzDLZSyCQAEWLkfgd5WauM4PqNasIs2o
	 gpgLA/Ynts/PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11EA740CFB;
	Thu, 10 Dec 2026 21:22:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B76D364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:22:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 318DF60661
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:22:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOxIh1xshm_o for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:22:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1DC7D60AE4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=U8vQmSMx
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1DC7D60AE4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796937732;
 bh=C/y8zSHxaTiqg7eFQbBO+Bjl9iwJNVTr5bCLfFgHFAE=;
 h=From:To:Subject:Date:From;
 b=U8vQmSMxd92YT3lTOkXgAYXkq25rMKztQaycFE5QKrDywrPdmcr05AcGssyQXVWj3
 xSb0Tcn+OMkzIhoTvvkFnd6mUCpR134gQw5zvL/EAQgBcLUZUgKl0gpilMliY4uGDO
 YsDU7KCgqO3njJ9DF0gD+DyJAH2QLge8aJhC2hfzO71jeqxlUtbGo0h8Wfaj+ql69p
 lqZYADnZNOfyquBY2a/JBlLySdU8hwRY51Kl635GLhrNFTCP3F/97ia07PhXK2jDc+
 waPn7NsRsvq78fDGOME4ZxULapLcUM402ZvPEj4hWl0WB2GfzrC0PuiAsX3VO/mtBc
 a2miRankWhHfw==
X-KAS-Sym: v3:f51bdf72230551df:fdEC+H4Lsu1cQdaCAqLVnzxHL4qJelphsy/seghxYTA4G
 PpZn7Krd0BbbV+2d+WswdltMJ++HYbPvV+S1ugu9iw0L+WFX1JegdLuUp/OiiCI935Fcc+TX9D0
 YTqTCZvI7u5w45UXAX5MAGx/V+r/mWlTlpzl68NN+Y1pXWpKOPRggfOdhx0mpgLEnd2IajUQThy
 +lpZPXmsvlGrj38+4TELmN59wWkeBBklOviMpWX9GJm3rEmghbKtNrxaNV1uH2yD7FitwbZbZNI
 dD9EWH88EqApmH9TN13O/4Y+HRrGkwU6u2sQ5aDwrIBU5evcYIj77Fs5ZH6bvXuOvo5Vnsyw==:
 U79yeUWPVcQqLPNAzAjzi0zAfSF3TjnPp+aQGuhePCQGBqslCOEZ+58exoUWY5ChLBvESOTwbmE
 zxRwCvzQVkxYbPh/UD1Aki7CXnOKZNoIJaj3J4eRFnV4m0tpNOHbY7WT7UJVi2xFSEV41V8Io1Q
 fPAZfB5QFAURiANsmRXLKYcQybA7dfy2ChlKwz0qCHgxo0NTOLiWGJQmigrPf/KWdF/q5RCsf+N
 dcbvBTgPjEt729V5SvOQf+i4pW0/mzw1N6X+0G7kqzYDqnqecGGnjaalOjpZ4PuKL5lsBn9U3zK
 ZnWEUHwMtN0idyCVv1XC10gDX0rtB5riQmip2cPiDazeTvWZMHkXijLGmQNRxsSJp2ASgdvzowI
 eAwuyO2ZFL4vLS0kcmuIpvsbStdHhm+2oNy9TIpUVxhGpxkWLgdWWoSeu++ygbfvIuljS7o/e54
 L3vhObz3AhYGRfyHqr9eqICf2s8NECUa6tZtpExlsZ+RQ8u/DP6hHirWDa5oEXs2luKWpuduGG5
 r4jzW9BM/HTbZLHKoCIag4sde+7JLeX5p+OVbPtv10in2JrKhDGz79Bp2ChhUrolfVtXEstz1+i
 vOaUJgygVD83+ipQyrPmbmw4n9ifOQKNICUB+NnLxmXKLcQ+aQZ6OhiKZIQOfVTti/6RVzWpxqH
 QIxQn6ahTJTMIQQ==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 0C806A4C5AFF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:22:12 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:34474)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xblad-0000000023d-2ZQ5
 for buildroot@buildroot.org; Thu, 10 Dec 2026 22:22:11 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 22:22:11 +0100
Message-ID: <20261210212211.3703721-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/1] package/samba4: security bump version to
 4.25.3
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://www.samba.org/samba/history/samba-4.25.3.html

This is a security release in order to address the following defects:

CVE-2026-110538:
Samba AD authenticated LDAP access permits domain takeover

CVE-2026-120972:
SMB session reauthentication allows the user of a session to change

CVE-2026-126983:
AES-128-GMAC signing reuses nonces on SMB3 session binds (multichannel)
and in signed SESSION_SETUP error responses

CVE-2026-120378:
A domain controller can crash winbindd with an invalid domain index in a
name lookup

This release also fixes the following issues, which were already public:

CVE-2026-125627:
AD DC: by-value VLV search with a missing sort attribute crashes the
LDAP worker

CVE-2026-125628:
Pre-auth crash of the AD DC LDAP server via an ExtendedResponse type
confusion

CVE-2026-125635:
LDAP bitwise matching rules disclose protected attribute values

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/75dadc33b79037f4eb765b4ba30a5ef6ee5f6c3c

with the same exceptions as seen with the bump to 4.24.7:
https://patchwork.buildroot.org/project/buildroot/patch/20260910203818.2550925-1-bernd@kuhls.net/

 package/samba4/samba4.hash | 4 ++--
 package/samba4/samba4.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/samba4/samba4.hash b/package/samba4/samba4.hash
index cef1e90b57..5b75a89a16 100644
--- a/package/samba4/samba4.hash
+++ b/package/samba4/samba4.hash
@@ -1,4 +1,4 @@
 # Locally calculated after checking pgp signature
-# https://download.samba.org/pub/samba/stable/samba-4.25.2.tar.asc
-sha256  d9b01dace5cadbc39f103eec4def471edce9af6c84f5ade95ecf47ddf0509f26  samba-4.25.2.tar.gz
+# https://download.samba.org/pub/samba/stable/samba-4.25.3.tar.asc
+sha256  c16093f019b82c36b18e261d7719e6ccb3a9cbe4c86da3c94f2474f7629f0f34  samba-4.25.3.tar.gz
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
diff --git a/package/samba4/samba4.mk b/package/samba4/samba4.mk
index ce1912269d..16fb477766 100644
--- a/package/samba4/samba4.mk
+++ b/package/samba4/samba4.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SAMBA4_VERSION = 4.25.2
+SAMBA4_VERSION = 4.25.3
 SAMBA4_SITE = https://download.samba.org/pub/samba/stable
 SAMBA4_SOURCE = samba-$(SAMBA4_VERSION).tar.gz
 SAMBA4_INSTALL_STAGING = YES
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
