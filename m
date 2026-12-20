Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C5D606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KbHBeui8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=E2uk0C+K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E03340629;
	Sun, 20 Dec 2026 21:29:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m78Cx4_zkKkV; Sun, 20 Dec 2026 21:29:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C6F940623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802155;
	b=MBYwBvRw2yVTQMHTYniNVeqPcrkZ71lpAOsaLSRd1AI2cvoEpbf8Frt3/5nXE5EGxckq
	 /IDPfiUbBRH+G/aEHBk7cq0cIF+bu/4ttAYK1i44whTZ+JXulK8AVF5+TQmSe5EI3hnT/
	 L+l02EXI8TLGvtIyDDjTmP28B5XHngd+BiaufRgkT7aPTctGaWL2BklpL3ky0TeNlt/es
	 BeTocUWTyOijVWsatvrUq/KX8cOtYTBKYrlMHzVYM3YPd77gGcO0gfXu2CusqIzYaL+BY
	 VroyTXDq56HXN52FfSnnV8oFrQ7SImb4HRFBZIijGktSbIzyF+m67hifmhYjqwM1Kqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bApQBQqG34Y0uBwHUg79LOvc2ZHmDqdE1TdanNGdYgI=;
	b=dTDibneJvNFjD+fC3lTcNjhLGpnyBwS98PmlMSpSiEEQzJiCNEJAdEdlHanwMlv5HxI3
	 oyKh40a75l1UkmDihl3GNdvS3ELin2EVbcDT5zq3MHNeP5uRAHR9SCMI1afkeMuJdu7yy
	 V2jJMtD+T717GR6f9tKxgrf1vxswDZLlnASJPmJpza4dRa6Xeo/+WX2XHupNlLeshTdB+
	 60bmpnX7aeWGtArYk4tWABwKIlXW65nVn3NSedZu36Y+F434qHY/euHZASeu1D313UJva
	 A4xk+4YUGydw7Pfrd187VP71mzqBPtsFHm8mce20zyXKeoeHrDUb+kXdVmJNgqauJtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802155;
	bh=bApQBQqG34Y0uBwHUg79LOvc2ZHmDqdE1TdanNGdYgI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=KbHBeui8cS1V32nTI9EaapKsN765QR7Oi4acOBcoopwQrlKPeBXYt+axrwZjgrE3Y
	 EoPTqmTK4lVY+NLUzVA6fyhyS8O+RX1thyBfIslJwh8rQjT5MJ7KLA/OTDnLTdv0wX
	 pesOVSY3q3Wh9qpYleuqw+HD3EAOp936xfMvCO6DOJLwbsPOUvIdIUTP7O4+ZpxbC7
	 hQ+ajjyVTSB/iMeeMnqqDP08yIf43GN9KbeOIGb4DyCo7nEwK2CzfmPP92DOORAh77
	 OKSob9ZJKCMSWK5ePXhcWRcrqMc0DBBmqyw+2mIsItecy8ruYEkLurHkB9TwM9h323
	 Dsh1LmjHuMqEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C6F940623;
	Sun, 20 Dec 2026 21:29:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D853C2A8
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BDCA440076
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r-8zAjjqiBm9 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:29:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 059404006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=E2uk0C+K
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 059404006F
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802136;
 bh=6v+FJcS7OEImPVy+1YdA5J/0VwhhEUQJvVHXFGyyJRQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=E2uk0C+KQdkcN4G10vJpo//EWmC0ytxmxQnpfIIkc2pwuShVBtIwpDkWHrechUHDu
 wTJqKYdeXn4n9npq9XhBg+xXSe902yGPC/2IPionlDz/MHitKffqrCZh5TgiMZPKQY
 Z3m2R8KXZU+UmuxkKUBCzUxe3fZmDk82nZ5xY3VGvAXdl8U6x4lIPCvwiMOpJtvEIh
 eC5WJdBm/FNYohidqnhC9vx9/O1XzHxHCUuuXNRrdOqvcYhW9r3V8jowkMNYvZ47nX
 PMolBY+fXLf27VUHwI78zYxnoSBbgb75eOT7FvtkPQftY60MGpsF79apAHb0+pHcHc
 bI+Ce8+jmzacg==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 b2MqT/xUwdXG8Rp0eEFboSLKyUkaaSyb5z5mBKRz3VRgvOxdpzKDE/8nWhqZWZclTz1QiwABmCj
 JAC1qnrVrNpF5JPdmmYYCe3vVEpi55kuR7JE45rTRY5ofIJHv05n/5SCfRGy+KwOLWDtX7mr2QU
 n5kNFtPWH4opAFYtSGB2bDXHHCao5SsadyypNr3GHxba3ICGoEAxYA5I/mKxid4n95aJfpegP+q
 SDA4wZ8OTbwQr7A6NsEbEKZdv3zCqb2K69y2wz+u2NVNeKbwZrRfJOf7ZcyeIAHOpMrS3waXvj+
 NcbHlRWRq11UsAkjj6ru0cYpSHjsM1AHVkA4zTHtlHtcCmJLaGD3EqZvNRiRG+BktwLAdLSa1g+
 Xb6PkuChzWmQ5opOEbJ8rPd/nb+3Bpa70YAM/TFenPIZdQjKRhxAxTbQxxEfjbQj8PwKo15OlyB
 B/CjcNAmYXcv44BRRdChHN9VbCqNUO/KcSt0CYQuym+zP0TWgg7y6sc2x+ER8KH1E7p7LrDe4tf
 C2Sbm+ar0HPqGBWVGN4q6YuG+li/SnugnW/6z08plxmvgp1I3ozJI3zPcBIOhxNkaBm3bGieep3
 TGU/RClv5Hl2XniVjRZStaDCWSAYO8eQMlD1zWZLB+JSkr8cArdmKxD6yDaXDMG3tD35e8+YVhx
 uXLLkxpgwwJOBRjJfh0ALwOsCw5nsngtTvtvNoJtBkIxeRjI=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id B1ABAA4C2EC0;
 Sun, 20 Dec 2026 22:28:56 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSe-000000006Fb-2pLW;
 Sun, 20 Dec 2026 22:28:56 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:45 +0100
Message-ID: <20261220212856.356252-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 02/12] package/php-apcu: bump version to 5.2.0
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

https://github.com/krakjoe/apcu/releases/tag/v5.2.0
https://github.com/krakjoe/apcu/releases/tag/v5.1.28

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/php-apcu/php-apcu.hash | 2 +-
 package/php-apcu/php-apcu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php-apcu/php-apcu.hash b/package/php-apcu/php-apcu.hash
index 073d1ae6e9..de54b2527e 100644
--- a/package/php-apcu/php-apcu.hash
+++ b/package/php-apcu/php-apcu.hash
@@ -1,3 +1,3 @@
 # Locally computed:
-sha256  1a2c37fcad2ae2a1aea779cd6ca9353d8b38d4e27dde2327c52ff3892dfadb3f  apcu-5.1.27.tgz
+sha256  3ee4330c8405c30f2befa8af0824d634cd8a08abf0393f999a56d2e44069281b  apcu-5.2.0.tgz
 sha256  ecc8b74820c32fb82ddee80446205408585d75d1632ac959fb3cdf8eaf3877b5  LICENSE
diff --git a/package/php-apcu/php-apcu.mk b/package/php-apcu/php-apcu.mk
index ce640c9c03..e00c2f0d72 100644
--- a/package/php-apcu/php-apcu.mk
+++ b/package/php-apcu/php-apcu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_APCU_VERSION = 5.1.27
+PHP_APCU_VERSION = 5.2.0
 PHP_APCU_SITE = http://pecl.php.net/get
 PHP_APCU_SOURCE = apcu-$(PHP_APCU_VERSION).tgz
 PHP_APCU_LICENSE = PHP-3.01
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
