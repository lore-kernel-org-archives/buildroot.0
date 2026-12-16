Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AFE606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZrTS/AxZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHuGyX/x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBDA96087E;
	Wed, 16 Dec 2026 13:28:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tm4vUXv2JJ22; Wed, 16 Dec 2026 13:28:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8AA6760A8F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427717;
	b=LrMI7G6KAQGctU9/DMbO3XhsyB+XmMNp2tpwNQJQFs6YtXzqQ8wHpWQhmHY/dEXKNKRq
	 XOCelFsihjiEAIMVvGp7BUbjhzY7w0cF4lNKfz8KrtNvVF+gdAYdmH9yfBj9dosINL8/e
	 mpavrPKUB+dlJDt2kFbtyur3t3HX9AQLPCfyEv2j15m3yyHara0HYw5I4pxWVrn8uiCnF
	 WQ+OvpC3i7i83hqYl41E97lmAnHkg8H6TtJ2icdGWvTgCRjNnkYl6K+bZ6dv72j29MJhe
	 DYLA91NSxWg1EJZ6Q5ednrEriR4BnulsUZdf2xASgRaEt6L2LE8xsAIg9hdYHLQujnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427717;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=K8jB08iWPr39a3oPzJiSfV4KPJOpMkRxyI/a/rcE8sA=;
	b=Doq9EtVLs2YGIUrD3AFu73CxscDJ+QvsJAOuoLHDL0AehBb6lRgzpQw+Tf6HPlicuh1w
	 70az9kqyi+VJxJ58c1+tZm4YQ1OgHI93r4O8h/B9RISeARMnM2JO6Odj9nLqkbZgoqgDF
	 6eDTLQzkntLiaIcAx80V3J7u1xGz0CMrVqNPszoklLI+Cf0rZ3SMNW7iA5ZhGFucXqnZD
	 ZbuRkQcLtgWWOJVHIsp9Nu2csN9QFkVbqOwhIvSQSUJlovp7CrpvzCzLK+SfHfJGQMgbE
	 jImO1NYmpCXoM5JAtyeJrHFehPdCTZOfyBGZ6iCsBzj8RXlyCXQurBAY6+7lLJNdC+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427717;
	bh=K8jB08iWPr39a3oPzJiSfV4KPJOpMkRxyI/a/rcE8sA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ZrTS/AxZY5Ifj9OGZVuaSmfGLFwyMBFpOAK9uNAfs6uQk238tSV4aJMnB4DPi5UaB
	 KnJxbbsoeEpZfSJSwf39wAEnP04Ahz5Gzu8dc5WBzpVxuK+ODfl//I555V6VI0Grxx
	 msRXijeEJnsAMysK4g2im9voc0myaSYm16Iapg/NoZzrPeQE4+ImC9M+/bKcyneTAP
	 WlRZEMDxza1KgjoQkRoOBnKP/XhgjHMTmVYXdUbnP218/JO0kReCKwspLqj2wgipjz
	 ASd9DrRzktXgXcENyx2R7KqvEB1Dk0thCZ2/AT+daSXWsa60bGSNWGGEjhqoXPwYuG
	 SOOOKtCXyv2Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8AA6760A8F;
	Wed, 16 Dec 2026 13:28:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 94B04372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7A6ED40B1B
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ABplZQeH3PJY for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6462240AC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iHuGyX/x
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6462240AC9
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:32 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so19172255e9.3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427710; x=1798032510; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aqeaB4/2oQqAkaDzvDj+M/pK7A2uEdv4z7g/5h9sYO0=;
 b=iHuGyX/xGWZfwz2uX6UMz5wWq4uk4mujpyfpgDvuzM+xcW5aJJBBliLmSD1EPI40dk
 KoXL7r5F9j6cZcOS1ckQGZM9+xvqY1pfjLNgw4fXhRchRqAkmsAZzdImuuJHnD2WtC2x
 NfaGc0s5Sg45qVckKTlRz1copOEa30EdtonfEX5aiG93E0dj9OlYsBQ30aR8dgkPBLW4
 A+idcrCkkvKeB/DH39n1jluHLTyKn+4H/xERhEjjEvvLiUOJXVspbUeKn/RLmSY48f6s
 /ZSvzOihgheXvUPLG2iZCW8rvWcjiLUgOaWTcZmM2Zs5O5gy8PHVGC6hO8roykTOFwcL
 KOOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427710; x=1798032510;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aqeaB4/2oQqAkaDzvDj+M/pK7A2uEdv4z7g/5h9sYO0=;
 b=xbSZwm1u7igLHZ97ic637FP+zFsAjNLOutTc9juVh8rA0kxVO1w56NF1uMo6JIZszV
 5TQyy7k/kXM+SxrBedPnpA3d1SRuI/2HCJf66HGBQIX2xbqYB3ywtO6jPhm4STWn7YgK
 M07wjmpBzkWn/XgpswjsW3fckpTWDqo2QrDKSyp9Dfr+1WYHUIE1jfCqFlKTgyJxbmCK
 3n5kcmEfwek9Ph6YhVNkSJmcdoGexgBw9o1xCtU+w0V30TINs/z4km+UJvkyDxc8FtMP
 RvQdaj9Ymv0vViaKe5Ok7llaDV53ggKJsCDr4NtsoP0IMOhxYb00ENoNNNtZ3/wCMcR6
 oEMg==
X-Gm-Message-State: AB4q+uH7+5+XgmpHAqn9hMh/XEXWaKBB4hQhtkQ6TgP/uHtvZuNTegLS
 HfGDEn4jGJIIQaCcCqBQX02/Ke6fm3TRuSeeiaUA2ro9jNxpU231OfeXrJ1dsu8a
X-Gm-Gg: AZFdTZfbI5DRuQkf5fAqsDwki4NrFtSM8gn54iGdc5pBaKofPeSxOWaJvBICV+f1XI2
 VTHKJgjyGxjleHF3GsP/h+9TpTgAV5Vl5rFddIoU59FgpsgaeC4fHfIyaHjI/M6rKV0a8Qcwxp5
 8UVz7+uM/tYMe++PdAnFTIkHWebCbyd3Og0mGQXkopNWx5nquHWcfKCDMYPgEwtjTfudLfxYnJg
 3lBWE4PDBiEJmQQCLrs4uOoOGdOWXfHtWGAipW05jBSFbF96zbZHApP/bqqkZVto1sri1eeVxb+
 iXvLXYMjsswTOFBSh1FlIBrdYBErDmunLu46lKCPJ8NKMIPTUk02wKqAeuG1VpPknjiP1go22R6
 bsrphT0l5WKzvwdoJMpAff2GKoSF5astbAL6BMzl+Yx2/g73aiRir8GlzfLbvxkiCuvOqNXbfYG
 aX6FhPREsy9k90amlym5idc2yd7ZNnwdgXX/AKuKa9NmoR3Gq6XOJg7tDAXVehc+TGBKvm6wLoi
 AyiwZUv2oVgSAbEez6u9qsRs4IzZzQFMNGCkr7mcW0GBjIt5oS4yg1kMeLPzl1dpXxT8JIrEtsv
 gAMevAQc9tlA4n9k3oZawhCQICiKYLCSiU/6L8Jr/vAbfavjiY1wQf01nLGSawDbILOll0P2uA=
 =
X-Received: by 2002:a05:600c:3b29:b0:4bd:980a:6aae with SMTP id
 5b1f17b1804b1-4bd980a6c7fmr9433035e9.28.1797427710275; 
 Wed, 16 Dec 2026 05:28:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm161711425e9.7.2026.12.16.05.28.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:28:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 14:28:22 +0100
Message-ID: <20261216132823.2581281-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 5/6] package/cryptsetup: drop the kernel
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
