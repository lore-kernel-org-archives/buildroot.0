Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5E3606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dGUOXpvu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=oGvMiKZa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0826060621;
	Sun, 20 Dec 2026 21:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mtVvlk6aOHbx; Sun, 20 Dec 2026 21:31:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 24BFA6060D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802265;
	b=odhcnWGRTtPOgi2a6IR+vVZv9fU1GCNXHaX4uRDwWb7YYFnL1w63gkl1mgCyIGOcG2fL
	 W2YcivUG83EL0/i/qk+eVMSTNqfGQ/JsTduKoX4rgehscbEA6/j3YPNur/xcKg9hq7Ouw
	 bqcXYBRl6dPhtMzKciKI7IQnVi8iwIaDbHHDHnjwnVJAhZJo20czd1qbn4RwgvMyNuejK
	 MYfjy6jCwQc7Y9+hD4bfwfPPHX1JhQF3Xdon+x8qzg3ODgWelKZNDwkPRC2lEwxehnfG6
	 f9vpWKmBAHx84T8wuNNJGGxzO2hGfHJ2T6a44ddLImdFmb8zg4hFAEQfOsN4kCF0lvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nTfhXRZ5LxaZrmK7TyNCTl2AK8YqblQNYObZM4MWPwY=;
	b=JmsWu+3JzzGLsWxpfKhopS9udjw56K3uy79+4UKJDPTsWUOQ3hkr/R0SZXyXCiOiEEWF
	 4kD8mf5RUCUxP9U7vw4vGIcuhyEiEHMV/l7dV773GNoHg96M4IwKgCdpckW2t1lxYIva3
	 MFJGncLRhsirp3SYxAo8hPP+rAVvaDoxaPWEgi7wM1C2YM7cB9w+EZgf5+wXpbeOq/wKR
	 RMuBNwrQsLsOhXsnxpKhnf3sU6BODZDBKqyFcgZK18c7/G99vydhNlSj5ESldhsw+vZsK
	 6nq6rit203x5nhqNPtDxJnR+qb8dN/XwK0vC9xPIbS8mgF/fMOYzqm1TIXWjGDccdNg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802265;
	bh=nTfhXRZ5LxaZrmK7TyNCTl2AK8YqblQNYObZM4MWPwY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dGUOXpvuAQlP8KKiL3bKrMCOKPUGXjpY6PpQdFcZYJcEhkfv+218z+8qCeGPE7QkN
	 XZERqJ0bDZQFoqqQgKWSzxIVOctN/NJeROS40UpHMc9jlfaHcM0iz/IcVe8Oi7QTb3
	 bE5F8pxPhageRSSR4h5IgNOXTU4dMLEk3mVy3T+bC8q15w+4XHyvdzOhzICul+hXSL
	 ww3vo7cSevP6jI6zek4jOeLSpsQ4wVXFJheoyZEr1ql2v2TVaRs5CfHhCzIUkSznQL
	 b1EfOkazcAXcFT0DIYm7N7MYFXn2sWqewRljM79UC0DbfaqerMMORV9z4OeubvD6r7
	 RNAlrZe1yylkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24BFA6060D;
	Sun, 20 Dec 2026 21:31:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 94F5A9DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:31:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7ABBA80D56
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tQd1TcAx2YE6 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:31:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8FC9580D4F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=oGvMiKZa
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8FC9580D4F
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802142;
 bh=mXFG6b10BekIrWlD9qB1rcwOYyLMvNaEnXHyPPgemXY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=oGvMiKZal8uj51yNYvPdUm/6iuwjfKY0uvC4/tQD8IP6zjPF74PF2zpSqWBKFEPD+
 0UdX1BAmX9Azxkqza9v9fbCB1mdMmnKGwSo1DBe34i9sXYvM5syp6k5l/tpOMbTwX2
 kETafoQz8bcRdNKpHahcTSLp/I/0y62a6MZoNU3KJndzvngRMm1x34D+1HU4PpIoJA
 KSjZry6z6fOLOMnmrHcXQkKI5l/3hJMM6IkNZKvb0I6+ztauUoNrhIuDljOhc4Y2vG
 HrPuEPqcvBWZShC6mOC3bK/89AeGxTkILBD8DVVXqR4W/nGCZssMhPdEio61PoWlpc
 6xGrfxyevJGYQ==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 WMMzh8FEooBvmVgYGl0WIx8hZE3qVzFAYtStxyUvIUhIJwpVNomYLahTMuPWLP2eCw9ayNEQ8bO
 SetupfUFoShC/4oBYHGgKEm+lGy24m945ZHpfIPsHIzCZhdcG/mEoDdP9qTmFy7jvsnOYUZ7MT2
 EoPwc7BTyj/SUgnLjI/0hZxI/ieaxtCXBo2hJetenHHoFgbhKl2/rvrmDE9vdp0ETnpCFSlDKVk
 B1y70Nq5xhvjzFIkGXFA4P7Cg3sJDJI4ikR+vEU5PJWdTwlhbmt+q6z7ZVUe3lYK5L9ym+gubZd
 rNTLAEbTvGBYuo7w72i1vb5vgtI7A4oCPE7zV9kMCwsOM2nNVltinkB8eWGnFzIqNVeE1nukx7I
 qMJoAu2HAXw4VNIvmqymyRms58EyMs0Y8yPy7bvYkneFRz6+w3wftLUPP05V5RUJrzgXrFVCYFS
 rkWEbBBhfhuexXX8/s/uyP7blA5A6CSnMj9xh7lr+eNxZHzTmx/ZPw6IOE2eBace2yYHQxRH/GC
 pB4FE/lyjLkz7hF+bA9Uo0rcSrV0ANxDLxLrIGaYOC5prT9u+h9G9A99zc9+Q0SSy1USznOmnXl
 l8KbzakJQemeb1oZ8t/LNmD4Mk0csQ6LvyKmqYm+jZ9fXLZP/AL7EBvSvgCLMUqepSwCb1/V4CA
 im0vpK/ZINgKS3yEOdjFMwbXu4KUZo6L6T0364TB7/kcFtRtY1o8e6VhhYVZnjA0=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id E6F6BA4C2EF0;
 Sun, 20 Dec 2026 22:29:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-2Bm5;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:50 +0100
Message-ID: <20261220212856.356252-7-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -----
Subject: [Buildroot] [PATCH 07/12] package/php-pam: bump version to 3.0.1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/amishmm/php-pam/releases

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/php-pam/php-pam.hash | 2 +-
 package/php-pam/php-pam.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php-pam/php-pam.hash b/package/php-pam/php-pam.hash
index be15237f7d..a794c8b42e 100644
--- a/package/php-pam/php-pam.hash
+++ b/package/php-pam/php-pam.hash
@@ -1,3 +1,3 @@
 # Locally calculated:
-sha256  d5c818c73c9cde4d2118bb08322dec0b532f3be48c3ef7d3f23a05af5080eb24  pam-2.2.4.tgz
+sha256  f7d540f3b5e21e404d42aa1dd56f6c3999591f7371d9d65b42886110798149fc  pam-3.0.1.tgz
 sha256  0967ad6cf4b7fe81d38709d7aaef3fecb3bd685be7eebb37b864aa34c991baa7  LICENSE
diff --git a/package/php-pam/php-pam.mk b/package/php-pam/php-pam.mk
index a348fb9d44..421cd4c584 100644
--- a/package/php-pam/php-pam.mk
+++ b/package/php-pam/php-pam.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_PAM_VERSION = 2.2.4
+PHP_PAM_VERSION = 3.0.1
 PHP_PAM_SITE = http://pecl.php.net/get
 PHP_PAM_SOURCE = pam-$(PHP_PAM_VERSION).tgz
 PHP_PAM_LICENSE = PHP-3.01
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
