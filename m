Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F6D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 20:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VqCcCBYh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 441EA8112F;
	Sat, 12 Dec 2026 20:30:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id deWu-Kbrc9Vj; Sat, 12 Dec 2026 20:30:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4B54281275
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797107436;
	b=dDmtvPf6YsX5XX85Ji0Ofk7Xi3weTj80Ve0Oki4dopUiZH4xCiSyJDSrfiHXLpTWWWeW
	 EL6HOi4lKnCfQNfcCyzcGZOSO5PbT8aBPEcfLPjby55ITjsWXEcqQRoss+dfAze1wDDpY
	 Rq8/4IZ2m6WwYGN/bpN3AKoi0gPWQQixCd34neXg6Fy3UFSa4fFdMCYbfdfOoikFhroHi
	 qBfhcYJ9zrb3/N7xlnlfeNinZ4m9P6J1wQT/2am6cHGouIjuzQkJnKd/Jze5EH1Jc1Ld7
	 lyZPpKuDzGQ46DriGpACYI3mObnHlA0mg4UdKUppP0qKZhOkbaje/odfk0aWU/cPCbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797107436;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/yQmfYEwj8XVbpQkOoq4GRBX7r4ZNLJM/sPlnUKe9C4=;
	b=s7TdS/T2Vqp6P2KaNUmE9TQjELUq1IOYdwsoGMZOkUU0vTAMWUkchD9I8AQbCrkJa4BB
	 iGdy9BJi8PALkiD30aCp+W8yf7WoJyoL0GQsyReKD9LhD6lmN1Rl+ZTOOiK3qutW7F3P/
	 zESrUNSIFTLehuz2Jg6z/jAxNMiNtA4/paeYONTYVWOugij+RpeUnCUA0K4x7jomJzsdM
	 jWQujfeEREehbMk2BiD8e9eSzGGd3QVL3Q/D/94+LqmbKT95DIBb8nW4xPsO39pelSFoc
	 KEmVQrNAraTP6LGglqAqOpDGAkBVHj64aSb/Ry9I9K0dDQCDeXJbCkhyOZEOTwoyUzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797107436;
	bh=/yQmfYEwj8XVbpQkOoq4GRBX7r4ZNLJM/sPlnUKe9C4=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=VqCcCBYhuCuFFJYMCfL+aKmWaebzfQSAPaVvvU+6wudc2EihQfcfz1M4YzEp2ZoKZ
	 WH4TtdXpnEhpDCsqqXJQAWMapPps57JaWQr3VZ+Qc9rlpwqYYLWBz9NuNP0BGcgPvr
	 Skftp677QImS6Gf0Ob+m49puVPIFGP3uTnCV5TO1ylFCzHPkIXT3MbNWJ5fh/kn0Uu
	 O4hUqkBjTUA/z8Tz0gVN6uVOdn9wKK5XVk5mP9dvhI+lcimsHiBoHDUdSZfSd1jShO
	 wGc327IZ9tCNpWuR2vVYBnp2tKc6Per+SHd9gU1nY4EBVMPCPQb+GXp4pq6FyGRd94
	 KnpxwodeD2mTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B54281275;
	Sat, 12 Dec 2026 20:30:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A6F42DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 102994004D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oJE3PnWdahV5 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 20:30:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E3BDE40049
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E3BDE40049
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:31 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c55ee895fc8so84745566b.0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 12:30:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797107429; x=1797712229;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=44Ffi29iSPZexvjO++OPvU0NspRl8tWhiunapMZBLVI=;
 b=w6qR4KZpQzDjqnBAP2xB/MEixummlSPoDkyLW/jBoT62uoHJpE4nTzAvebiExlAisz
 OXbtnx6ygejaav01nBLcvF1Wd/OP+FuYQsEjwMkGJ7f1YeQacMrWC1QNdIUN/HPJ2KPz
 UTT2dPKBUtVURWVW4Pw9EW/MCng7eDz2RM312bZgn2hYFAxYuxptyPxFWYT0tfRXvwWK
 J0Y5SJBs1y6zqp52liXZABnWOE2L6MMIyb8Jt2Bd/b1QCinBklS/y0WwbYE5anib6EmO
 hG7tIv4dKr/izvtyiWj16LC6dFcjvHIJyv0mToNnaY1pBsmJCKyYGV5LYrmUFOuNY+YG
 J4EA==
X-Gm-Message-State: APuU4Z/RG4UdqKMtA56mx/RhtgszFrqnAm+1HhMMPfVcAZnaJx9YNQbX
 8Idlq7yxmR0t1j9wR+wPsen7rzR4X/TaYM0dkfPv1JHLNn0cMFOtx8L94RVqqQ==
X-Gm-Gg: AZFdTZcU2DxRt3oeOQRGXJrzug9AMte/5JSyeJYieY+YK7aunO+6FcCO5o3TeIZyFwp
 2NY5ZrL3NUxVstub69d2T0lLkP0N9gh10CVaFASegIK5o2sous8zm4j5c8Gqq2nlgxiMRcM5Zmk
 jxf6IuLSav5T1zPSJ9rWi2DL+mbe3kWRb7i0hI4k5rNyhpZTMlnfUh4ZBhFHZA1MHMhEqDzabjy
 d9kxwgKBUtUm/2AccmxnQLwO20MOUKwU93In4yQimiehXCLSKJ4q/hqz4GLT9tDohenR+To45E1
 /9kQal15Tb2yvllfOeSkcRxc9JpyqLKWPEaBn4Z1Wf7+2+/PhfwqMmX0baxbd4KDBRxSxzJw6iU
 Ols0ewFVC/K8dbohit+EtqsnvlGCDOhl3j1eWLSjF/3dQSbgMlpFOzQx0mtX1QRNg4LuWivynGK
 CAIDOGo+GKUYlg0dYpeTe8Jq2TPM+wkuCtCYUaxEp6W8ZWtvUo/WTcutclf37yRYodqQ9NxAo0u
 9tdqG8VemHrWYOcmkw/j2wGm6hgkb2VsNiA/AcsNuAtVVColUZpq8oh93qdPjijOg5yrAb2izBi
 edgZ/qv1v285UJNMJpBFIWixwhTC5bwblHRZ/lZhtDwubD58JeUTf+/elbd+aIC5uIiI7ZEDb4O
 IAuS5eVSt/qjmt1atToh3wZE5PjrmwA==
X-Received: by 2002:a17:907:944c:b0:c55:46d2:ad04 with SMTP id
 a640c23a62f3a-c55f3982ec0mr101263266b.38.1797107429249; 
 Sat, 12 Dec 2026 12:30:29 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55fe5a2a63sm6688366b.13.2026.12.12.12.30.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 12:30:28 -0800 (PST)
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 21:30:27 +0100
Message-Id: <20261212203027.2398330-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212203027.2398330-1-yegorslists@googlemail.com>
References: <20261212203027.2398330-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/ustream-ssl: bump version to git
 b732508081
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This bump brings, among others:
- Mbed TLS 4.x support (commit 9dc8f4e "ustream-mbedtls: add Mbed TLS
  4.x support");
- verification of IP address peers against IP subjectAltNames with
  OpenSSL;
- fixes for crashes on allocation failures, a use-after-free under
  high load with OpenSSL, and support for freeing the stream from
  within the notify callbacks;
- correct write retry semantics for blocked SSL writes.

The latter (commit 2949918 "ustream-ssl: fix write retry semantics
for blocked SSL writes") enabled partial writes with OpenSSL, which
made uhttpd stall on responses larger than 16 KiB. This is fixed by
commit b732508 "ustream-openssl: write until all data is consumed",
the new version.

ustream-ssl now uses the ustream free guard API, which is provided by
the libubox version from the previous commit.

The hash of ustream-ssl.h changed because a comment and a struct
member were added; the license text is unchanged.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/ustream-ssl/ustream-ssl.hash | 4 ++--
 package/ustream-ssl/ustream-ssl.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/ustream-ssl/ustream-ssl.hash b/package/ustream-ssl/ustream-ssl.hash
index 35cc0a7c00..9d4f9b032f 100644
--- a/package/ustream-ssl/ustream-ssl.hash
+++ b/package/ustream-ssl/ustream-ssl.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  52298e75dfb9f01900c5e9ad211bb5d3fa7ba763d9c15fc5d334754b04a7c0de  ustream-ssl-5a81c108d20e24724ed847cc4be033f2a74e6635-git4.tar.gz
-sha256  445eaf528740f162725b19287aa80594aebfe33beae9007b3ede49e55e5b50d2  ustream-ssl.h
+sha256  73d43c8d3ae8ac385487a5509205777750e59c4c42686abbf9a844d86a1ad78d  ustream-ssl-b73250808101955484ac77f542909503a31043cc-git4.tar.gz
+sha256  b25d18fd57ca2218b8d486546f737f5ec8df8b4c60475904fc79ac443b48791b  ustream-ssl.h
diff --git a/package/ustream-ssl/ustream-ssl.mk b/package/ustream-ssl/ustream-ssl.mk
index cbda36f5cd..6c2408bfc5 100644
--- a/package/ustream-ssl/ustream-ssl.mk
+++ b/package/ustream-ssl/ustream-ssl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-USTREAM_SSL_VERSION = 5a81c108d20e24724ed847cc4be033f2a74e6635
+USTREAM_SSL_VERSION = b73250808101955484ac77f542909503a31043cc
 USTREAM_SSL_SITE = https://git.openwrt.org/project/ustream-ssl.git
 USTREAM_SSL_SITE_METHOD = git
 USTREAM_SSL_LICENSE = ISC
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
