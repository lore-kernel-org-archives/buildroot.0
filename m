Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9924606A324
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J5+mxYip;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtoYvP/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A64D40F56;
	Wed, 16 Dec 2026 11:25:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hp7lQLyEvQDu; Wed, 16 Dec 2026 11:25:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6AA340F38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420314;
	b=o67HpMtvRkras0imdFRvQK+rE7vcJquwAdA0ngX3LQf5Jrn+szRh8gkaWoCXKk8QfUcC
	 FGzGGK7XfTGRvAExHhVyk4xD0ML4CXPsXjaAy0vlsgY7xhVEVMe3uHllL9db+ySdvqB4k
	 R7nY8Z5tOoGaw7T/s/9NVhpbK76LcUUOyE7L6GUN9Nie8WXUYp0aylfRhJdLQWF7sTjGA
	 C6vOV83+A8ymR6qrkTt68Qeb4SQc1Wf/nJVAID6fxB0jzuGBjEerfgvNfoIAdsl3UJpfy
	 Mh4MrVgCRaduoM8d8rmSi6wv5aBYg2TaHY+ljChms9izO6KCm1N4rKJjNzJlPARHzkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420314;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lmsApE9jBeUsXmWsxKqtEXqByRm1VErwu9dGnPmcxWo=;
	b=auA1o4FT4e3ECNHkRpNUgiNIm3OvsBn6niYHjZvIqU10MBX7u4cxqpgBA8WEqW4M1vT2
	 BVdBevjUu58hX/1y4w75IwpWUDVfTxaFJXkn35IS8xn68NTK4H4tNyX9rCr31L3lHR+Tf
	 7RAmizaJ/ksjOb1vwjzgniJQTKHwgLHWwDnHSZq5doXhyp++60d9XKchrLa7N8A5eWe01
	 J5iQlA6fBm6aIYbqWlMTYymFaN8mMKhvTT7s1vX/WMmf+5xn8PIM15uonV91dkvwuQ+mO
	 a8ZkdA0yykcIvWdxECPG2nFSROd9dIKLrE5rn4QM3E27I+04V8+JgaRNKxFXtxmcbmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CGtoYvP/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420314;
	bh=lmsApE9jBeUsXmWsxKqtEXqByRm1VErwu9dGnPmcxWo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J5+mxYipgdDPLORivE9MmVnxzRKAniZa3avcb46zLkGOV4glj3K7nHsP4/WGScNv1
	 2W6beh1gQ+DXT4PaQ/FbvjErFpVnnCFghLYkIEkNa6qKgKTQw3/oV0yv2cyNFC6naN
	 KUszpntkvAOMf+8J61JQcK23FaXHRN4hBRegS1/XVKw7Ff2PubFL1+POyWPyhkG+dQ
	 L+AxnlLHvPs5a9HV0J7QS022DxzkI3Glvw5Echt7XNkQXXCTQf2HH6DKs95JA0EcCn
	 cfbZxdDpFG0TnPbtjkBU9L6G112J+oCI966zDv7SQd8+DPywNZ4JJC+q3PeiDg88Z4
	 BfkP/3uXNA3uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6AA340F38;
	Wed, 16 Dec 2026 11:25:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 23A9A2FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1539540F4E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8VvHd2H1XTwX for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:25:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27CB240F41
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CGtoYvP/
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 27CB240F41
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so203912f8f.0
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420309; x=1798025109; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A72oZcU4ZiI2m6GkRxeppqYOz2Y2DjDD4p+sgRi041g=;
 b=CGtoYvP/LQBMFE2+02TippyVjvL1HrdacCferHNRwrm3VXLX33bPmEd21+NmV+LScJ
 kVV13bn7dyfRSGtyy5xW+F5TY434sSOWP+ATuKthZwUIP8y6uifmeS45jb7eINTkMWvT
 q0GQt0KcyG9nB9114o9vYXgBW7nLamqSkg+1mAym7tF/e87OH5UNUXBueAmWlUlzP1VE
 O7psSAQEZ86F0s4RGk88fw/UZX2Oa2CdMe2ccV1s9wpcSCqQDM+Pj47nzlkyfYE49G+J
 1bfxjN1Bgm6UCmxOSDqUGk5SjxGX7He0kb+lQ/3Fndx4DQcSNuNPPb/u4XQq3/fRdV/u
 OevA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420309; x=1798025109;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A72oZcU4ZiI2m6GkRxeppqYOz2Y2DjDD4p+sgRi041g=;
 b=r2UhcLFDoyobVFY4AL86dI/WVayLk7xZ9MsrqUdsybJc3jLaNzLxcKo7HkM3punjNW
 ksWY0ko6uqXmpEONEkQZim5OhY099U26/jigZ+uo7DfsSbpO4/kDRldKQIa854gtd3am
 W0wfHroV/8hrKSp81SanFv8pBGlwfqTEFUvQpjXiI/+dm4gFjTbYoIN5SRSlvNnzDmm8
 TEigMCc7EOgQf3gyPQGwu0lXJ20ucm2OFsUzQRTC10EY/iO0TnSWsrfEVmQpBxPt/URO
 3xyi6OCDIK2hcUR04dPuD5ylyQDeDkgFLp8mKzTkSdYTehpH7xGjzJPwAFKzQ5CU97nW
 iOBw==
X-Gm-Message-State: AB4q+uGuY9G51/XwzJCvmrRMD6WutVrOCnlMdfDkE/uoKpYDRGD9umkr
 sylu9bqOV4txNfEL3r5jf2FXo2+4s6SFRgC9R4Djk7rve1xRr/3DsrT6KEf8mjWq
X-Gm-Gg: AZFdTZeFYVoFU11zW9XbK2BvvJTNho7m81n4wNeUlE5EPV/znje3ZcrxVx3WbO1vMxw
 jeLzwe/j0bPjogjZyLDOd7tNatd547suX4wzWQE0Rwx8ojC8r+C+1EFrkbSMBZUAm019QLe07kj
 CXtzHOXiiaUsVlsz+ra95KWtzk2rWaAZUTSptjqBaE6c0bDYDUU9Fq8qtXFBHbeL58zepIXnK1h
 Hnd8l/yyhbmwG1sGk0Mx77xfB0biYlWiQBpKjmzxeR9ADGqoAvoiki6Gx9GjljMheDcWUGH6FJ1
 /o0du4gdsSO15gUn342iG79vd20qkZoOKDqOEvCaFt1MAMANjvrY7FDgIuIgXIPwihfZ29LjcKc
 tXDmLra4wgtKchgqQ011oeUXAKBuUvMH9EZFWazrciiLR8WHQ3qjORDSCT/+hfMCtdQ6phbLoli
 8ggRGFf0nWJTuiSBM7/inrDND1YnSEN/0wbux3SWtaJ8nhUG80jn7msH28uXGz9sEn/BFs/jgJi
 +1LcY1g1dXT1uBJTS0xKHKMxfHY2YPzkuy9CDZtLYSfoVhTGLGSdSXLT5qBS6WP1ZIdPR+sCN1P
 F/KBrXT+dUcS9pIIPAKKf/HqEPx8Hw4zXd3i11gqVOZMVpqbm+yk5YnpMoeSvryAEEtWwj/1hag
 awYskx4svLyADM1XPLO3tMPy4iY7qfZjbZw==
X-Received: by 2002:a05:6000:3c9:b0:48e:6264:c373 with SMTP id
 ffacd0b85a97d-4ea7f47f0bfmr3775264f8f.14.1797420308839; 
 Wed, 16 Dec 2026 03:25:08 -0800 (PST)
Received: from angelo-Precision-7550 (mob-37-181-195-86.net.vodafone.it.
 [37.181.195.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4532049f8f.43.2026.12.16.03.25.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:25:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 16 Dec 2026 12:24:56 +0100
Message-ID: <20261216112456.1333587-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/5] package/cryptsetup: enable the kernel
 options it needs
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cryptsetup needs dm-crypt. With the kernel crypto backend, used when no
crypto library is enabled, it also needs the kernel crypto API from user
space (AF_ALG): it runs all hashes and ciphers there.

A Buildroot kernel can miss them. cryptsetup then fails with:

  Cannot initialize crypto backend.

Enable them, like lvm2 does for device-mapper.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/cryptsetup/cryptsetup.mk | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
index 11657bf557..2afbe52564 100644
--- a/package/cryptsetup/cryptsetup.mk
+++ b/package/cryptsetup/cryptsetup.mk
@@ -45,6 +45,12 @@ CRYPTSETUP_DEPENDENCIES += mbedtls
 CRYPTSETUP_CONF_OPTS += --with-crypto_backend=mbedtls
 else
 CRYPTSETUP_CONF_OPTS += --with-crypto_backend=kernel
+# The kernel crypto backend runs hashes and ciphers through the kernel
+# crypto API from user space.
+define CRYPTSETUP_KERNEL_CRYPTO_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CRYPTO_USER_API_HASH)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CRYPTO_USER_API_SKCIPHER)
+endef
 endif
 
 ifeq ($(BR2_PACKAGE_LIBSSH),y)
@@ -64,6 +70,13 @@ ifeq ($(BR2_STATIC_LIBS),y)
 CRYPTSETUP_CONF_OPTS += --disable-external-tokens
 endif
 
+define CRYPTSETUP_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_MD)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_BLK_DEV_DM)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DM_CRYPT)
+	$(CRYPTSETUP_KERNEL_CRYPTO_LINUX_CONFIG_FIXUPS)
+endef
+
 HOST_CRYPTSETUP_DEPENDENCIES = \
 	host-pkgconf \
 	host-lvm2 \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
