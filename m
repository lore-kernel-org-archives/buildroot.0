Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC21606A331
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 01:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FrhhDKAy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB72281261;
	Sat, 12 Dec 2026 01:49:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ad8S3o9AcyxN; Sat, 12 Dec 2026 01:49:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 01C7781283
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797040163;
	b=JIOuIPmEqjQJgnQ2LVus+hCMRws+GW8whnt3hpVI5ounts5IEZ3tfXxUXgNtnkhcIv8J
	 T3pO6BziGBzSbjJaqiXR5KQGlUDC7ZPvIAj/N41pC0iJKCxxtorW4pDtpYYTPRmptm8QF
	 thGDjg/0pUz4j8hLMv0HMLUdkDPGYIE47/DmSiSDgsZgPfu6HemtnIFm0sIVnbdacm7aG
	 0womtzmuyz8JwmaIEtVlzaW09pzuGbKvM1NOHZ2RtMp6mSzAnT5Sk3XxNRWOVlQfp2+Lg
	 kPYRxKypGTzidj8aHdcZwljupsl6MgUZkIQBpa7p+IT79l9ZsvVWlb6JUO6LLOqeYBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797040163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yoOb7DpWdN9Txopkh73GyEk9tePLx1DI9IH4PxODvZU=;
	b=fyb990/nom6bTtB2OsKB9SINAbgSgSZtJs18zPQdeEI0h+VO3Zc/71UpVNtnzFRF8Nvg
	 UrzUsmicmS5H0xQxLuTU4OBqAO62B9qSfH/pJV2K6jUfrRPaSfqA4BEEIgJ3PN+Tuqk+Z
	 lxyv9P99Cg6aSH7Y0KVPoIYlS0QfW0bziCxKxTPVARzQV4UzMZtNKbyPJNzApuMgF5InS
	 MpcVcIkrBHKuo52h/RVA3xBEqWHrLez9DUVOozuIWOL6fmtyqjvTqDTN1MUkKrU2pjYc2
	 +sh2SVbbVDCKCqpNR7HvGQ/q8tbkQXDIB5uyooMiPX1GJgmh1iZwtOPCIWQVXHiiEQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797040163;
	bh=yoOb7DpWdN9Txopkh73GyEk9tePLx1DI9IH4PxODvZU=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=FrhhDKAyNRTx7fPxRVdscTy/cXaTBY4mhIyFojicuC23rGsS/jSFoEKyR/jBcSVSp
	 PnwbF5dCVnKxcIIbwnJADDfMro9p+mkx5j6hi5WZ7QifIjlMO3+oYhMtKz6oB1dy1x
	 UDtYWo1kOIeCqu1xRQwwHPMum8Mv/TTZCDVNUwKTeQ8P6ye2p7lZfehhqmDcKHrlhe
	 8mH2X/6aZSPIXOPcEliYk+sHJD9kfIg/C/hvvj+UuUwYyqjV5+SRZu0ndZ8yt6aRUK
	 kprtsFJ0p/pAowrGlGVRwJ/lzwAMfdrhbFdxzDhGyhywSsMLsdGHLjbwsJronkqOBq
	 oI7r/TipLdOOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 01C7781283;
	Sat, 12 Dec 2026 01:49:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B3C55750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 01:49:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B130E400A0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 01:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SGWum4fhywDs for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 01:49:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C441D4007C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C441D4007C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 01:49:20 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 4C5372C85045
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 02:49:18 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 02:49:03 +0100
Message-ID: <20261212014904.2141294-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/x11r7/xserver_xorg-server: only enable
 systemd-logind support if logind is enabled
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/159
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 .../x11r7/xserver_xorg-server/xserver_xorg-server.mk   | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk b/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk
index d1596a8a3f..6cce9c8dd0 100644
--- a/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk
+++ b/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk
@@ -57,10 +57,16 @@ XSERVER_XORG_SERVER_CONF_OPTS = \
 
 ifeq ($(BR2_PACKAGE_SYSTEMD),y)
 XSERVER_XORG_SERVER_CONF_OPTS += \
-	--with-systemd-daemon \
-	--enable-systemd-logind
+	--with-systemd-daemon
 XSERVER_XORG_SERVER_DEPENDENCIES += \
 	systemd
+ifeq ($(BR2_PACKAGE_SYSTEMD_LOGIND),y)
+XSERVER_XORG_SERVER_CONF_OPTS += \
+	--enable-systemd-logind
+else
+XSERVER_XORG_SERVER_CONF_OPTS += \
+	--disable-systemd-logind
+endif
 else
 XSERVER_XORG_SERVER_CONF_OPTS += \
 	--without-systemd-daemon \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
