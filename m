Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5731A606A332
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HwYx8dia;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RG8xS92n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 674C441120;
	Fri, 18 Dec 2026 11:11:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DZ56DOlmKo-m; Fri, 18 Dec 2026 11:11:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 544AC41117
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797592260;
	b=R0ZpJjx2TTZoVl52iQokBiFTJO9y2q9uyW9C4MUY++GmMwy5zVpO+Oa8HxkUF9BqGPs5
	 x9WTVxeXWV3114S75TiaelGhB9QdjLVo59DNSgdtXfmrJB6yPpgEHz/UkR8OkpvkpEjlf
	 /MirLdeIfQyJDNOdCLQzHvSCZr50pxEibCXmw1zbVY+3cCdj6nazK7QzXkpOH4Zopy33y
	 TCghWZqb4+6yVDwT13PyW7SCIpTqBu9ptwEWbFpkkN8F2Z25en5Sbt+tVNTho98g6gpDp
	 z6hBZCWpOZNVQxzx/Jv45bgjU/XDghwAULzU4kLrHE3izF8al7IbPmb4IYrQ0eWz5TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797592260;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aCSiDUlJyHNGJfZhpuE9qzK4EDGX/Oy0qv6cFGpxzGQ=;
	b=VdhbSNObXkyXZcQ+EssFRila9IC5bAloBMMnLGbDOjnef9Lp2s9mMJeX6U8jjQ3N1w6J
	 2ajrdsPWdGVjcf4GrHqTLOwyml1WcRFj1jQGM0ffTqBGvHbj0Wz3hVIaxNha3AtQf4WMa
	 Hwck3Kfy7azZ6SLGkN9sEchPgT0Nmhmq486cerQHc33NlhYAgtu70Eb1KzuBYDu7ZRI5x
	 ZoBOelfDTMdBYHUiNGbv5OwFrbRh/ZHAgUaYf/IYNb5oVojcYZ+hlEyNDyuni8foxNcdh
	 z2g5abbynBw8Z+zJ4bIW4T5Hk9CwbNfSVVPyiB3XdcFRGg1tRWorsr9sGfzGt4NZ46A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RG8xS92n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797592260;
	bh=aCSiDUlJyHNGJfZhpuE9qzK4EDGX/Oy0qv6cFGpxzGQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HwYx8diaqkYFh9COgjB1x+GvH+lFQEhOqoIfZP2DqjzLaPnOWlJNz1eY12mBNDf5K
	 IpRyytWjkH2cApCKqg2yDsaGwwFUnC7UT5k2SKXClfJ860gDPShquwjk6a0BPQxSDx
	 3JXhw+k/1/m/afYHU+CedcofNqEnCPpzdX43Bq0ciQhSpsADgrnwg4lALzIwfpuByb
	 TIYHnirgEgOMkLVQLdKkatQHpdjUy92N0vY1UTaaIAQbtRViNtgXS5Qb4GLOjINpAl
	 VytehoQBh09UOWJx7fpk68fuBIKIqMscIKbWnlkjdg40Q+t5rFK6poLHx6hNnGiXAe
	 ENO9cxMESt2FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 544AC41117;
	Fri, 18 Dec 2026 11:11:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E8B5D7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 893994110B
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TliWQ7C6fhcs for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:10:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 342C4410FE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RG8xS92n
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 342C4410FE
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:57 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso11904945e9.2
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797592256; x=1798197056; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9qfTyW0vYGuNj25JG4WkGMHZEPgs4ReMiNTnTY5Udso=;
 b=RG8xS92n2pJSD15fNdeUSsi+p7SzSpNS02rLyJwg0sr1+FtfXXCOpK8e1Lrq9kxkPy
 OwIM2BVD2KeKsiM/q04+PY6q5WPBzwV2V0adQkYjqeqJji71Td4giAVKT2nC/hilgiGy
 YDgrSEPXyj0rxA5X7Cjewoe8DGeUm8fUsak2TEK4Ws8Cz/ozt1nSa92hoGaI662c8alF
 8+pylECU5gLu0N53sbHZcoln7nC39UAgKOkSZW4sHyIhoWBI717C08Dd3QBgIqmorljz
 fzOyIksM03JqgzsDEL/KUdHDH1P0I93qJtOUDH7rgNFzOZ3s3prV3KRZxPkkVzPAJcG1
 c1Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592256; x=1798197056;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9qfTyW0vYGuNj25JG4WkGMHZEPgs4ReMiNTnTY5Udso=;
 b=iXYcXbzyPWQC7EHwIVNTunIEGUpLwCjE69ixYbCqCqEhx6fqcLbSf8JBb4wUk2ZHCW
 /wEKB8fN/cuBvUWqJnqWD8/e1y5cPQ6D6Ey8+LhyfPapsgAdQwYw+6b0u3HQIXv4CzWn
 wJr1p1zNOJ6FiyUol4wNLXBboD6eHNKpIL+6cGUH1LERMudyFER4QADMon57r3gLgJCE
 kJz8cKmy99uNpCzH0oZM9jjLbCxohZ4RmoJY+bc97IfCFzG4xAd8Wc+y3M4+x/kB+tsP
 cGpTcy3Qis63RcnBaJnUC4dXlsWi+zte2zaFFeFygldiT1zUgEpkcq2vwPdgQ72D38wI
 gJnQ==
X-Gm-Message-State: AB4q+uHIy4t4iJoxVMfIbIi9W3TsDUBfttA/1cYga4a5LPQVkyvqPsPb
 zzIsF8qIT4nGtuAewPttCyaIUXEZ/oleghKdAOleubtsX8YwUdqSczKrpz4dNp9C
X-Gm-Gg: AZFdTZeUt6PYf36tx2vxjWn6zWu8y00S9Q8UbEOiRxpHt67N4lCgBLpbQu/B3OBFfy3
 rCDsiHi9XZ9ctIatVmnqKGTUaMF6XGDPEIrnieo+PdfKq3gqNI+Ns5/ipmPdWtcC5XKdCVrwGE+
 n9JZ89oh/er3fKbUFoX5r6gU8nFnSkX3qMybkSkTrzCYe2IQP7T/uN5rzNtcl75SxVlbVEnLac7
 Slu2s/RXRpHG0t+1G8pJB99QdFSR1QJiCYpjrheXZJdCz8Hrl0KjXv6TC1S3aiomk784tjEScqH
 yDknyn0omvs4TGqPHR5BFduYAT4/iPJq7Z8zEMuBaaMrUbDlYlIa7NFzgwPmrwZ5PuBNWryXKAY
 mQ/DFDq+Dm7MAs1XlQiUG7ouGcN8A2/skM2UHsYM5g3TF8pv9mQ+qOO53dzpxdHitpotjesaBHh
 PJtVrIX7LjK20qUas9CsY9DH6j5TMfKF3SZC/tMCGPifUJD/myH/9vTOpRVFMhQ6wPJlSWoxtc/
 CZIJ4VKgozjLENdeV5Q40eSU++vCowvZtNA1LFahv0v9gLpEvKukiC+6iyyB3I4sn4PFCsFHE+m
 kkq9Czp7CVeSIwppEj19+1RAQzraPXeUo0F3V6HL0Drtoxjdy4RmON1SaQTcO7h5PKudeRkdrvO
 jyFpk3N7dnhXHvs1m8g==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr86407925e9.25.1797592255540; 
 Fri, 18 Dec 2026 03:10:55 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm313846565e9.7.2026.12.18.03.10.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:54 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 12:10:44 +0100
Message-ID: <20261218111044.2029305-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
References: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 5/5] package/cryptsetup: drop the kernel
 crypto backend
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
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

When no crypto library is enabled, cryptsetup uses its kernel crypto
backend. This backend runs all hashes and ciphers through the kernel
crypto API from user space (AF_ALG), and has no fallback. On a kernel
without AF_ALG, cryptsetup fails with:

  Cannot initialize crypto backend.

The kernel crypto maintainers consider AF_ALG insecure and deprecated.
Since Linux 7.3 it offers only a limited set of algorithms by default,
and the kernel documentation says to disable it where no program uses
it [1]. Since 2.8.7, cryptsetup works without AF_ALG when it uses a user
space crypto library [2].

So select OpenSSL when no other supported crypto library is enabled,
and drop the kernel crypto backend.

[1] https://docs.kernel.org/crypto/userspace-if.html
[2] https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/docs/v2.8.7-ReleaseNotes

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- drop "package/cryptsetup: enable dm-crypt in the kernel": lvm2
  already enables device-mapper, and dm-crypt is only one of the
  device-mapper targets cryptsetup handles [Fiona Klute]

Changes v1 -> v2:
- new patch, replaces "package/cryptsetup: enable the kernel options
  it needs": do not enable AF_ALG, which is deprecated, drop the
  kernel crypto backend instead [Baruch Siach]

 package/cryptsetup/Config.in     | 4 ++++
 package/cryptsetup/cryptsetup.mk | 4 +---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/package/cryptsetup/Config.in b/package/cryptsetup/Config.in
index 50fa2540ad..9f067fd7fe 100644
--- a/package/cryptsetup/Config.in
+++ b/package/cryptsetup/Config.in
@@ -11,6 +11,10 @@ config BR2_PACKAGE_CRYPTSETUP
 	select BR2_PACKAGE_UTIL_LINUX_LIBBLKID
 	select BR2_PACKAGE_JSON_C
 	select BR2_PACKAGE_LIBARGON2
+	# The kernel crypto backend needs AF_ALG, which is deprecated
+	select BR2_PACKAGE_OPENSSL if !BR2_PACKAGE_LIBGCRYPT && \
+		!BR2_PACKAGE_NETTLE && !BR2_PACKAGE_LIBNSS && \
+		!BR2_PACKAGE_MBEDTLS
 	help
 	  This tool helps manipulate dm-crypt and luks partitions for
 	  on-disk encryption.
diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
index 11657bf557..23395aac40 100644
--- a/package/cryptsetup/cryptsetup.mk
+++ b/package/cryptsetup/cryptsetup.mk
@@ -26,7 +26,7 @@ CRYPTSETUP_CONF_ENV += LDFLAGS="$(TARGET_LDFLAGS) $(TARGET_NLS_LIBS)"
 CRYPTSETUP_CONF_OPTS += --enable-blkid --enable-libargon2 --disable-asciidoc
 
 # cryptsetup uses OpenSSL by default, but can be configured to use libgcrypt,
-# nettle, libnss or kernel crypto modules instead
+# nettle, libnss or mbedtls instead
 ifeq ($(BR2_PACKAGE_OPENSSL),y)
 CRYPTSETUP_DEPENDENCIES += openssl
 CRYPTSETUP_CONF_OPTS += --with-crypto_backend=openssl
@@ -43,8 +43,6 @@ CRYPTSETUP_CONF_OPTS += --with-crypto_backend=nss
 else ifeq ($(BR2_PACKAGE_MBEDTLS),y)
 CRYPTSETUP_DEPENDENCIES += mbedtls
 CRYPTSETUP_CONF_OPTS += --with-crypto_backend=mbedtls
-else
-CRYPTSETUP_CONF_OPTS += --with-crypto_backend=kernel
 endif
 
 ifeq ($(BR2_PACKAGE_LIBSSH),y)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
