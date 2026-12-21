Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F385606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 16:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hG5NIJ/R
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 488FD80C6A;
	Mon, 21 Dec 2026 16:44:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WhPPHW8dW_-4; Mon, 21 Dec 2026 16:44:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46BB580C6C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797871497;
	b=rOetR7JvxB4CkA2cAgEJ6MHO1cDUWVBU8TvZjhr3i1nQaU/Plxv7wR5a/biC01BFy1MG
	 5jqam1bAI0rXiEulthWZZuDqM19IDG6qKTmBXZGUH3zV8JZeErroS3zyvdxBii3LSDdNl
	 PGgrRur1qSuSatzlsqVYTJCa71UGpAIvJzpmOveZUXqYehspEuoCgIiwveXiXTYvYQaZ+
	 Jhaskbc0ICqvrKRCbN/HD/agMHNBTwIJwDzUzHZEaIIyxfVa9sN5S8ZnkMFDzmm+EE32X
	 12TXc0/Z7zKWgg6HhYnZt/uvvUzOEkElXXiXex/Tu6PjH20X3asbJXoO58C1XdXgrCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jhd9CUExxiBtsRpH3jbnn4qB+6K0MoEo/mLpp29DypY=;
	b=dX8iTQLQJXUhIDRD/4Cz7Sy77ABJ2BZ7KS55zSXfmPoUzqrDgKnrrfSxJ1gnVUI5MDOi
	 +jPshSYoxo7tLIrGGDjm5zh1GeCAdCrCU+dIpJa3drrbgvZKU9a49Rfo5SxECE6YeCKsX
	 a/stUO10QR/9PvKNwpUVlxRdTN3E9XPHtsp8kiF0AFxcXiGDcQUndQVr6+J2O3QlByUjk
	 n5uoLOMWmP3X+LlBj1q6dB/KBeSsVzt4HEaOYy5Lppj6H2nf7MXUVDWWZz377Ne5ctGqr
	 p1llzA4cPzilyo+kg7o6XjADxVPjp1Y+5LF5wGONZzKrCOD9ZJNjh3huimuOo3Q/+yQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797871497;
	bh=Jhd9CUExxiBtsRpH3jbnn4qB+6K0MoEo/mLpp29DypY=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=hG5NIJ/RJ0Dn403D2dRA+YN/ZIKk/9z/ZWu2KAV+Ij6gc57/LxdhCzIRBhkORbRwk
	 L7yp8oyBoD547RUMhtIoOaw96uh/Ar3yF2IvsIWLmfowZL78pVKKK/dfv0su97vak+
	 Vpsy8LzTWcbEYdozc3iLoJsMWkMuVe1GKPXXDUYjKLUaynquKIHLMKtk8IdT1AIvRl
	 KT6ExRHGzTBQiincjHBdc4DSXzfLMZCBSleCWLeIGr1RGGZ6+RcFmCnEE/uC+RYZHI
	 tvazo1xV07MR/EDh5Cv09mQdJiAiVQqc0k1MNOsbmY4XHtyxdvaad0qcPU2C7q8LcM
	 Sflr1tVCUadVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46BB580C6C;
	Mon, 21 Dec 2026 16:44:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 44E31330
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 16:44:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2A5F580C6C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 16:44:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7yQUOsg8vLa for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 16:44:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E940F80C6A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E940F80C6A
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 16:44:51 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso11109075e9.1
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 08:44:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871490; x=1798476290;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vuRy5j/7EvRdJIGkXMm92BN9lwe+L5XXCn/6Fo4Imrw=;
 b=ASefVyDQhAmTGStWNrv2UpUkIA/iIZxRNXK/MSFEzoi8Pj+szG590ns2/BFofXAmjy
 vJqyJE5a1VfHY7zMnXTbOUOxI2lVGL1n9E+8Yp1PXIxanfQQEDIB5qgdetl4ZQaNg0op
 54sc+xNoW4tx/IQnKhmDNJPPJWGH3IFr15tbBlb1FQbkhKYrDNUpexl74l4t+lIuF25Z
 WTKUMv8edJLZom2dTaLdqLx0hcneOlj4mU/5e94LKjoakPRsKjI9vojV5Xo6xxhrczP1
 BdkAKi6oKPuhKpSCQgfvno8z5XMbJ2jzrQXHL8wprenft4FFUv2H0xJ4ClrVu/vVjfAk
 ebTQ==
X-Gm-Message-State: AB4q+uHx6Q/g/IzzO95zW9Gf3AuXtvC8+PugWpajgW3MIdcVVuAtFxLo
 eV2fa6UyYbAu2Xcj9VWDK582zYA+p6ukIG7cLiYaB7eltLrLovUg9EHrs+ZPZC/I6SaHBa1k0Af
 WUAYK
X-Gm-Gg: AZFdTZfIBJujYL1D/WFsoHhAjc7DrEplyTvFPVW0IedceM++3C7sR0JH8unCd6EC9pr
 ZYLW5ULUBRtQwl1pgzVSNTFYuXMFX4KkxVZB2bcS+pjrL/YIh72tMqPSKa29FkOygOxgi7K5WpT
 xgejChfUQ2ndE9ikbFXDumcD2isJS21ezwnDufb7U2FCQTyUvS7xC2KKMDyqb2PcMvmoIwypDN9
 YPYHcK2bjetQntAZ1a1uD4cIqM/baLhk32P6ssz1/7UHmZYcCogYx4xZZ4jZSyD5NG9AxY0ZaZV
 7rRxUYrtmYdeYyZ3ALgooNt1fhkr9U8n5ftDnjVNhHDcYpuP1FdA1Fb/Oqn6AwCiqACff3fBePD
 sABC4T8ZlJSbKY9AsbmNBXaMoU5ZR7UjyEcral4Mr2vb+hcrLHMfgO85oxe82OmeQlAe5zTv0kP
 LTGqWGWJe0x5q5vNIsx9f/9PBup9dwDUBBkRzcvR83isKLe0KuBnGu4zud0O4pnN0KlEZBB1ijd
 NayPl9B9RCPQSZGtFEbLW8Vj94ZmUvD0KFc7vrScM2F2d6lo6Ke04amSGm5VNMAfCjEqa5exCP8
 EvHo1sjBcBTTfKLsPDh/1+WX8kWx4ivayBfOhT40OfTyW5o2VmzqXvcuviuSnFk=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id
 5b1f17b1804b1-4bdb2552adamr135945045e9.13.1797871489870; 
 Mon, 21 Dec 2026 08:44:49 -0800 (PST)
Received: from dragon.home ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm154520925e9.8.2026.12.21.08.44.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:44:49 -0800 (PST)
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, thomas.perale@mind.be,
 raphael.melotte@mind.be, Titouan Christophe <titouan.christophe@mind.be>
Date: Mon, 21 Dec 2026 17:44:33 +0100
Message-ID: <20261221164433.282865-1-titouan.christophe@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH for 2025.02.x] package/samba4: bump to v4.24.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes the following vulnerabilities:

CVE-2026-151236: talloc array functions truncate large element counts to
                 32 bits
CVE-2026-135115: Local privilege escalation via ncalrpc_as_system
CVE-2026-125632: Unauthenticated heap disclosure in the svcctl RPC service
CVE-2026-125636: Samba AD DC checks userAccountControl as a decimal value
                 but stores it as octal or hexadecimal, allowing a domain
                 takeover
CVE-2026-135112: Samba AD DC checks only the first of several
                 primaryGroupID values in a modify request, allowing a
                 domain takeover
CVE-2026-142144: Samba AD DC numeric attribute OIDs allow duplicate
                 objectClass elements in an LDAP add request, allowing a
                 domain takeover
CVE-2026-142146: Samba AD DC paged LDAP searches with numeric attribute
                 OIDs use freed memory
CVE-2026-142145: Samba AD DC frees a running search while it replaces
                 extended DNs in a modify request
CVE-2026-142149: Anonymous LDAP search request causes a double free in the
                 AD DC LDAP server
CVE-2026-120375: Unauthenticated clients can make AD DC services allocate
                 up to 256 MB per connection
CVE-2026-135113: Pre-authentication heap overflow in the AD DC LDAP server
CVE-2026-142147: Heap overflow in the Heimdal KDC while decoding the
                 transited field of a ticket
CVE-2026-154253: Heap overflow in the Heimdal Unicode string preparation,
                 reachable through PKINIT
CVE-2026-154254: Heimdal interprets Kerberos addresses from the network as
                 internal structures with pointers
CVE-2026-154252: Legacy PKINIT requests of the Heimdal KDC can be
                 redirected to another service

See the release notes: https://www.samba.org/samba/history/samba-4.24.11.html

(atlernative to commit 870235c83c52a337060ec5f65c6cff389a5e6d23)
Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>
---
 package/samba4/samba4.hash | 4 ++--
 package/samba4/samba4.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/samba4/samba4.hash b/package/samba4/samba4.hash
index 823e968cdf..1bf3378088 100644
--- a/package/samba4/samba4.hash
+++ b/package/samba4/samba4.hash
@@ -1,4 +1,4 @@
 # Locally calculated after checking pgp signature
-# https://download.samba.org/pub/samba/stable/samba-4.24.10.tar.asc
-sha256  73e4347dc8cda4614a883b62a8988b53acde4d208f3d7a008f31d847f7fe0071  samba-4.24.10.tar.gz
+# https://download.samba.org/pub/samba/stable/samba-4.24.11.tar.asc
+sha256  0b8b35538014ba122fb016c4f7e1833a0aedd81108ea2234a2866fd1d8ec3968  samba-4.24.11.tar.gz
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
diff --git a/package/samba4/samba4.mk b/package/samba4/samba4.mk
index 0d2ca34bab..b1d1564800 100644
--- a/package/samba4/samba4.mk
+++ b/package/samba4/samba4.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SAMBA4_VERSION = 4.24.10
+SAMBA4_VERSION = 4.24.11
 SAMBA4_SITE = https://download.samba.org/pub/samba/stable
 SAMBA4_SOURCE = samba-$(SAMBA4_VERSION).tar.gz
 SAMBA4_INSTALL_STAGING = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
