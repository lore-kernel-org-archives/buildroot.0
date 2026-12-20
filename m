Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DB9606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=brOlki0H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=bO1izgn+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76C5E4062C;
	Sun, 20 Dec 2026 21:30:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qaDHuJWCWlIC; Sun, 20 Dec 2026 21:30:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B9D640626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802242;
	b=bPWbhCukKrTLbFQit7pz3FFr+nvU6MhMqECjZskEEpzpCLNeTUAkeC98Xk0OMszhfo91
	 aBbgj+Pyj45W3MzSICfWzQyP3bT71j0dsslzD89vL3eFSFNghP1CHYMHoMLT4Lsv6zSyj
	 h4EDdAHRvJQhRInHVA/6N/M3A2+iC+hq14TFw3rIt4fcBA8ARhGg83lN//nx9/b1xRkLA
	 waxs0lcD97SexF4kJR31XA9tuoMFHY4Uen1yk3WyBKR0y8dhVOn1/fsTj+c1txc74tcXs
	 YH6bpWFfPhjaFK6v1xtkeodFtEHLR/ZWencONY1j6KMFW3+TtBzWjpLf3XcQpv19Jzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802242;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fEiCvn/tqVNffGfXL4kv5+fTOSzv1f4gscRq5EQSLm0=;
	b=UYbGAe6V/6nCne0cYHafpPEz8HU6Gt5Pz+kbIJrYxPmcTe/gJuvVRrx/sjVla1GYIr2S
	 ehVa8TSlWA0l5lvhmtuAMCmYK6rTrEfno4eRYmOp+6fzMVtRHdLJzGH05vEEMp92O2KHS
	 MTH8lNQFC8GMsLQp47zspwsJKAXIfej2mCwPVrNr+N5YqU8r/af0tEWlnhe/BYfN5ooDd
	 g/6jVRuBOez9deBJI6GJJAJxQ7xS2U1K1BtwFfEQVXS655D9q1r6BlZkGxi5sep4Eqd/y
	 YqU2DtdeZKGdnJqfNDtVg/FpCGIsiGpjLcIjuAy7aCOga9E9dUB25KOr8NGVO8r7XDw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802242;
	bh=fEiCvn/tqVNffGfXL4kv5+fTOSzv1f4gscRq5EQSLm0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=brOlki0H8oIdNCQvGMDSvTLwkSgvGXw8vGbcaEBkmfaASrJYOxFgZo3V/FJIWKF9I
	 UFxMDrSBT7hOc8+6JPAp8MCA3V+q9vxn1w5tWy7Xbjjl6clz9kHtUvtAa8USjVPHsx
	 oxIRL4KTHIxO0ej0yulQKv3cSj9F5pIU9GN60pLedC7AulHF8G9tF5IzgZo9aytbk6
	 X1kL8Hfk7ESCDtXxwJS5pEd9nOcsgdcRj89li7LJv1xmVaUzuhwwr6DQ4ou1WAUXNM
	 hqC/s2xyoMLjtdiRyTcXFMC1TeBqdTv1uoTI9F11KP9ZyuwFz9mqcnw9pk1qHsIcr3
	 yky63nC4w5QTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B9D640626;
	Sun, 20 Dec 2026 21:30:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7350F2A8
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 64C8040076
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dbXsh7UKVHVD for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:30:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 804F34006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=bO1izgn+
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 804F34006F
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802142;
 bh=YiFKQ9/gbQaPeil8SEC0K/QVakzcQQSt9FqSqxjsRs0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=bO1izgn+r2yCIyJ8mr1qYJNL6Tz8na+cEKvwzmwmyNzkuvvoiRcdrmxM/zw1hIa1f
 6hfG8HwCnDFU1oziXu5JEDhy/mdCLuQSuD6GPkRP+bypSBiXO3qNSmuIiMt0bEcWx+
 gVj1UgXjHv2vXSDzRM/ogJ86LpjpYcx41xK6J89nNXCkXEd+Vz70inszqf4j457Hds
 Qr5PK4LitbrHAbcDIaQ2zLknOZvmaFgSaZJYTWf6NC1psM2ASLlT7QLtDHirP4KPwU
 DrZ42c1flKMNMAaalDxWRkGe1huwvbEOTruLWXw4ViztJPsDx4h/a/emcXtFOMmJW5
 +MkFbj+TXz3pg==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 02h6oh+cvL42zhd1qfa5XZkKlJmlFWwE5lDntfbkhV8POumOcxxSIn0U6pch+pyQwb/Z1HeS0gG
 OlY18zbTGyOswQO5utfKNScKA9r7MEHzUUUgviu5FX5nIv9YpY3aCDTVBijT11pyiyG8GGQHRMk
 PB2m4ZMOZNI7v6hsV8o1fTyVGwnTKnti4tvOXQWA55K1I0WOb6FPCc8osrRuKRqHGvsjVt9ibTb
 AfJAHWHR6MWC9ZPJgtD6/JlGZG2zdMeApocywB9GtWKPGbaEG9Kv3jfENAVKPvyE4EiY5i1fGGK
 Y6/XQEifqNlYnu5uzIjud8LJ8Y2WuDCal+gl+xGmDNO6Da9ctBHOT+vSE41fo39NdV/omKVd9ho
 +YCGnHZZfFChv8RXzHol47SLrOsfJeHoYcb/5PCmSNps5oH2cRDDwbSENrQZWPEVZwdghcK2wz2
 Wlfz3fWq2RFBQiRydybHOyLlfeZeZEX87/fV+FLzAUdzUxpEHhSQklAsq2ZCFL5RInnhkxdu+Wp
 IBuLfVZpLoaCUpO3OGGvoTO3PHhKTyd6D2qSypBy13cOz9dJVCI83m9GbEZKV/MbxfseS1knKVJ
 9hLAfIooGDU9KG80zM8uTqpT4VQ5f9e4lkCsI3BPQNx3JYL9xIwRExwE908pSlOD8ipti8F4K1x
 JZ20x73jud6kj3gfoq6VURIKB5Ad3bFfyGZPjPOuIY8fhX9TXL84xVYPz2GHZEO8=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 79025A4C2EE4;
 Sun, 20 Dec 2026 22:29:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-2noJ;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:52 +0100
Message-ID: <20261220212856.356252-9-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 09/12] package/php-ssh2: bump version to 1.6.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 =?UTF-8?q?Herv=C3=A9=20Codina?= <herve.codina@bootlin.com>,
 Nicolas Carrier <carrier.nicolas0@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/php/pecl-networking-ssh2/releases
http://pecl.php.net/package-changelog.php?package=ssh2

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/php-ssh2/php-ssh2.hash | 2 +-
 package/php-ssh2/php-ssh2.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php-ssh2/php-ssh2.hash b/package/php-ssh2/php-ssh2.hash
index 69e0b92071..88328f311f 100644
--- a/package/php-ssh2/php-ssh2.hash
+++ b/package/php-ssh2/php-ssh2.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  988b52e0315bb5ed725050cb02de89b541034b7be6b94623dcb2baa33f811d87  ssh2-1.4.tgz
+sha256  2212d8266df54654b282ca681ee9b82f312a776e801b667b288d80f3541741ed  ssh2-1.6.1.tgz
 sha256  ac7c56f1e416ce6e60abcf26269395128bc9e5a2e4f3293e5dcc124aac606508  LICENSE
diff --git a/package/php-ssh2/php-ssh2.mk b/package/php-ssh2/php-ssh2.mk
index e7955a2c07..99d52dd345 100644
--- a/package/php-ssh2/php-ssh2.mk
+++ b/package/php-ssh2/php-ssh2.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_SSH2_VERSION = 1.4
+PHP_SSH2_VERSION = 1.6.1
 PHP_SSH2_SOURCE = ssh2-$(PHP_SSH2_VERSION).tgz
 PHP_SSH2_SITE = https://pecl.php.net/get
 PHP_SSH2_CONF_OPTS = --with-php-config=$(STAGING_DIR)/usr/bin/php-config \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
