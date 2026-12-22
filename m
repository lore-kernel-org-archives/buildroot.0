Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAB5606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 13:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BWETdCtd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFvNUUfE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D84F60A3F;
	Tue, 22 Dec 2026 13:47:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qQz3ME3H0R4k; Tue, 22 Dec 2026 13:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 870F360A55
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947232;
	b=IjjSnC5xt2rFZEdbLPSD2+Xd2JEZ7sRLVz2uBxbPCZB5PQqQRzC6xcAjp1mRUEKLP7U8
	 7Ly8IfR8f3xhP11oPuvoN7M8JZ5hvBJAItMFfsRvS4vvO6sYVunv1ekcY5ttCSIDCNx/f
	 rs/JJaqHYRimlp4d+G5Q3genEOPd15Wjxhfu17n3sW3zbrDQQZTRD+6XuKUpNByD/RamF
	 bUXuV/IsNU1wpg0XVVzDZSUGG+QTU14xzPF0LJsehE014iVTG43WqrW5LYHh7FbJalAAs
	 UgbRukMmxyi8sWZ2LOSmp6x3/Fm4+1y0XuIFj9rI0EQTGmm7mpdFVMDSf71eJC/H1xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=S7u1r7VH6MalmbHS8bllr+0VG4xxku74udAzJnpl4yA=;
	b=Z+4pvTsFHedyki7g2nOgvukrmSS9oDcRY+UKe2OD1QE32t+HO1yLp0UcK1xj+cZ+m9Bu
	 YL3xZNHFpey9V4HJh3jpXeCBdQOlSOQ0RKaWVDnxsKTtGGbyWM1SZx6JvBdMN5tYPS3PN
	 U+Vx10myLUA1KYlq7dkYcmdSktYmnI2BRMGJTC6XR+RIGjWwoBEp67wgl/IanxmadKqI9
	 W0kiLleRLwnuZHQzEsb+AekNhvCKQMokHOGr6gFwvVn+tR+plrSc6aG01iMXQIFzhM4Sg
	 XaCtsoGCUSe7p5nTviqZ2mmVZ7fYePmZVAFR0tjZmBNmyg6NA9vj4OIcFAMk4OphWGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797947232;
	bh=S7u1r7VH6MalmbHS8bllr+0VG4xxku74udAzJnpl4yA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BWETdCtdEV/tgfFl0SMbXJlguRUW14qa92Ta1Htxe54h5u1QXpeloCibW59UJQT7q
	 KBTDWaL8v5xRC9gaBtLUo5PYr2b3ZzX/J9le+q8oAHlAM1+33eCfyGUgbgqEdHZqYS
	 yqMKxNw4R/EmeRwkqvnWZX8svRD3FJuvEakx8dCjTaHjn+1B48JhyJqJ6r6YwbfQNw
	 QnOxEeDOPwPEZ8LHq1j1GVkAgNgmIlCTTz//Re0ErBoPFb6HI1jORPUpy6eDUILgpm
	 564Fwd8pYuo2mn1BAx7fxzgLJeI9WTYFV0y6rRE57VyZKByTUFY0VaH9sGh073zW0B
	 TVyQT2u/Et6yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 870F360A55;
	Tue, 22 Dec 2026 13:47:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 94C413B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8665640648
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S5d2Xs5YCVjG for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 13:47:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 86BD140640
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tFvNUUfE
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 86BD140640
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:09 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38d03109f4cso642944eec.0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947228; x=1798552028; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cOf4qjcavYNAfjVEPaEgAxjjjOcP0JCti6gC9qmu8Io=;
 b=tFvNUUfE903hGTnI5Crk0+yDXLseNI8KwWHW6CTNgEGUVo/VphXGZL7v/Mod2X2ZH5
 tjXrcNgtdCo1E6WZysWpQaLanEvNa1F1GsPf/R1YHLLRP7jyVcsoaaM961qrvTGfXMD9
 O7/GCs1e3ZfDWPMlDDUObop+Fms7sIhvdmTTj1/0VwNW4DRDPAqbxXHC3EDfGmD/GtHA
 L1lk2qDu5/fUlwQMmnxr07d/xIeSP2Omcng+X5kNbKey//onoHFbTgf6YLLbm5+rhr/o
 jS2cfa6cbfzp7CJLNnQkLB9RT8nojy8xVvrwyDRaun18r0Yew/shRY6TuZhnrulCB9yV
 X9ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947228; x=1798552028;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cOf4qjcavYNAfjVEPaEgAxjjjOcP0JCti6gC9qmu8Io=;
 b=ZRLufHfUvPgj5ZsYw7AcXEX+FAAHD3QmmsybHAHiIqRKuRN+gzyMs1qNSmKJUZ8kG9
 giwCexoN7ybB8HqJfPGivM9pkqlP/rYyzcIwIoFo7XSCDGs20z59ha8L0+Sf7gjPD3xi
 x2zwfYoxugAfyyXNKlz8Aeu4mPjFZ9txcmnNCSaQ7MZ6VQ3YB4NMQtxNS2VPG0ON1Z7V
 imZTeBGDcOGYYncWwF73wiCjGQ8olgTDz/+BEpTqbkE/CKYNXVQYDGfakhymu/JVlDMe
 c5RN7w2g7AiHNxEOUVAy/BwYjdklpoTE0mLeOSeIsWQ10OuwlvwnQp6Ux18amO/3cJu+
 3MKA==
X-Gm-Message-State: AB4q+uEGlaImFnHm7RFQ3BRy+ZP6f1Gb1GC9rc3dh8ULaIHpZbt0XRVh
 v5RBL2tPUg8Jz/B1ojKAIsin5qRiYz/gvcH+KZGfVP2K9+zMavPkacUVQBVjrZCCeAQ=
X-Gm-Gg: AZFdTZc50Dg4331bTk3ZBDPToqaLxsSGweSdlfYayB1ooFO60BYrOmsiR5H1XiGhp+O
 96Tfzj/9yocGBU8lFl6i5eEM9sO/We5MIco5PLceArzRH9Q9WsAI9eHW2Rv90AM0NxEK27h+Ak9
 EUFvOG2C26lnBm5hecktPRN2CQN74BIPyaqC7VDWka0eaYUbR2G/4vnVkHvkOXBlYefaOoAcX1V
 XWUu65/iG5NclnrdxrAIwybGsnctJh8846pfLjQoC4IJ88xdgamI6jxpiClptJ4eEq+20hmY44W
 DhBl0lGNmmvVcYipCIFgNIKD3sEIl+r+NTnQ3Cnmu8YNEpoGPSbEb1FWFfkQwYnVXHvi0Vei16e
 9b4PGeBt8ksenf46T0I3ohqP1SBPlbEovGqzPC1A+gosFqJDNhPAJj6iRhOuYFXElJDDKZHE1J3
 V2jlb58SZw+g0aU9Cgrw7O5PKAYVzvwtoDjU2VOD+Lbnzd5HhZFsk2mMSKxVdVEWmLDp260A+Cj
 xFd4zyqZwCAqxd0+dM1mxVt3IX9O0mHn2wU4U3iO8ec2XM9GuOJSCutKMOH3CyM3px09xQYPi5N
 d2mgsm0m0ybfJsodCyQYTdZuzppJRaUpFASmQv455VWIs7oDcOdIBA/RTmB0DBwDFFXcbbFwyXh
 gnazPzmM=
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id
 5a478bee46e88-38b1829e054mr2873564eec.14.1797947228141; 
 Tue, 22 Dec 2026 05:47:08 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:38:a44b:6f6f:ecd6:df8b:aa08])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300b51sm33761835eec.8.2026.12.22.05.47.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:47:07 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Tue, 22 Dec 2026 19:16:49 +0530
Message-ID: <20261222134652.702500-3-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/ulogd: bump to version 2.0.9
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

For change log, see:
https://www.netfilter.org/projects/ulogd/files/changes-ulogd-2.0.9.txt

Switched the tarball from .tar.bz2 to .tar.xz.

ulogd 2.0.9 needs libnetfilter_conntrack >= 1.1.0, which I bumped in
the previous patch. Checked the other minimum versions in configure.ac
and Buildroot already has them: libnfnetlink >= 1.0.2,
libnetfilter_log >= 1.0.2, libmnl >= 1.0.5, libnetfilter_acct >= 1.0.3.

Tested using:
 utils/test-pkg -p ulogd
 (Result: 6 builds, 2 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Fixed the version and subject from 4.0.9 to
    "package/ulogd: bump to version 2.0.9".
  - Added changelog link, mentioned the .tar.bz2 -> .tar.xz switch,
    checked the other minimum versions in configure.ac, and added the
    utils/test-pkg result.
---
 package/ulogd/ulogd.hash | 4 ++--
 package/ulogd/ulogd.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/ulogd/ulogd.hash b/package/ulogd/ulogd.hash
index 8d729aeb8a..7a0a1f3f6a 100644
--- a/package/ulogd/ulogd.hash
+++ b/package/ulogd/ulogd.hash
@@ -1,5 +1,5 @@
-# From https://www.netfilter.org/projects/ulogd/files/ulogd-2.0.8.tar.bz2.sha256sum
-sha256  4ead6c3970c3f57fa1e89fe2d7cc483ba6fe2bd1b08701521e0b3afd667df291  ulogd-2.0.8.tar.bz2
+# From https://www.netfilter.org/projects/ulogd/files/ulogd-2.0.9.tar.xz.sha256sum
+sha256  523a651fe0a9f25b0cd87d5d35fc37d9382e7eecfcf61e48d5505ff3cf80eda5  ulogd-2.0.9.tar.xz
 
 # Locally calculated
 sha256  b8a2f73f743dc1a51aff23f1aacbca4b868564db52496fa3c0caba755bfd1eaf  COPYING
diff --git a/package/ulogd/ulogd.mk b/package/ulogd/ulogd.mk
index 8ef8ec5701..be460a6947 100644
--- a/package/ulogd/ulogd.mk
+++ b/package/ulogd/ulogd.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-ULOGD_VERSION = 2.0.8
-ULOGD_SOURCE = ulogd-$(ULOGD_VERSION).tar.bz2
+ULOGD_VERSION = 2.0.9
+ULOGD_SOURCE = ulogd-$(ULOGD_VERSION).tar.xz
 ULOGD_SITE = https://www.netfilter.org/projects/ulogd/files
 ULOGD_DEPENDENCIES = host-pkgconf \
 	libmnl libnetfilter_acct libnetfilter_conntrack libnetfilter_log \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
