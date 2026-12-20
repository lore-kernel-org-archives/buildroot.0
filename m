Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DCC606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jFYoafB7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=etNTtfEt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC6D140624;
	Sun, 20 Dec 2026 21:29:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q6C-BcSPbYID; Sun, 20 Dec 2026 21:29:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 31865405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802142;
	b=KbNpAHq3AzgrtCwTwSd8XRemh765lsU9xYyk0e1P4LpykQTYYje2tRAKqX07lGIHkoiT
	 SHa0+skWcomk7RMSTn+LZ4iCpUd7PP4L/U0EuQUA1oFlfD+L+cbTmext2U6ypLdLmw9vu
	 9FFjV6hpPwoPHfa2mMLPvwGeE+lzQYBAxWA+o0gFLl49esF1b/OfEDGysL/qpNHwneqSP
	 iZiPQZcYcuuz1w1JKxakfh7sKHx1BN78m319qeFeSw0xVhEQhez204UeJzMqBRK0VYQIk
	 K2xYgQTvk23yCgJOiR6G+5AsZZjpidtWVunjTroSAsyJismn15DgRhLJ3KO6qJ0NCBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802142;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8xcwRPiQbqkQAYUSroThk8IUNufzNZoV7Db6GWQ8+ds=;
	b=rx3LxO8ycgk7OGaeKB5jQVd/6jDffUpKQlIPvnFEm4ejcRffsWFxkCTK8zh2zbbBOHV3
	 O0tdlBucX4couKu0kBASEfSqVRQHrgbGyaOIhn2PZMA5Gie8kEb8ShTk9s0yxpZzW5wH2
	 K1/EJpm30xu/nLma8sEAtyaTUd7+GZNsWTrzxIfEnxtoxfJWp30GUggyy+THZeNm8GZUO
	 pFdt18m9U45BGDURmHcRsCHy2GPlcQ3wf0Ii4Wyw+5FK1yvvJgW3fKyPY9P6oNu8HLWwO
	 An6XB4N9xCPjhkYKjuzdsAAGBUJ7CQoYQoLanS4O0gjhcoEXBSp3gjwVxaUJKE3TQrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802142;
	bh=8xcwRPiQbqkQAYUSroThk8IUNufzNZoV7Db6GWQ8+ds=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=jFYoafB7dymMsot/ec6IWXOPeYS6az5rIf8eQnE8CBRkfmvoIrMsRHmPnRCkTsscS
	 6nRY31YpMBCd/WxnER0Fo5TjbfhqVQLEBCShbCN6MBWMtmwa/8bPAqKk+s20qH+O8z
	 AH0S4D9keSIMiklRwCfDLKVLqvQyensQWKkKq0E3rf2YvBBIDykmNEd5wKm3+WHnoc
	 tXBPdRw4pVhoW8ciwMX8Y1nqEiYrlG+KfVApkBAzCzC2yf2RMYZAu7fPMYbiGHJutc
	 d09AAMbXsdQWw5Ul/tDAPOlNe04ubYTK9Vj4+uW4IoUSBbrtz32QOIvmoFyXESVOpT
	 7HZ7ojOb89TOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31865405FB;
	Sun, 20 Dec 2026 21:29:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53E7E9DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4263280D56
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_O32L_u718p for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2CEB80D4F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=etNTtfEt
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E2CEB80D4F
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802136;
 bh=h9NrkAzT3+vIa0vUJVVxSNzsqofjjnt4FvOUntyeqEg=;
 h=From:To:Cc:Subject:Date:From;
 b=etNTtfEttCA71bZyxPEt479qCQj1Jtqf5WWaZeL20zmFGoLptKIFh3RkMggg74/c9
 84O5lr/wL7XTorvn58DELhJjPxlQX2cUdTfenZ2tgKeuGM9VOcBRc9zahlkImv8T8o
 EbAhD8A8gGyiVmbDrrC7/C8ySOEp5iVB6g1RJu6yakqJCX5uDoF1Rxrr9Q0uroUn7b
 j5NKTT+FnyPT1H/+edfp9rLhwpWHfQH+eJhp1wAkNfOEa1N7u0+Mae1pYz2e/cPxlm
 nTjvOnnxxQ8kqbfL2+GX1L5y6Px/DIx1AARsiEHHNPuM/8iS9Ju+sxNizGfs8ROOes
 hQwFselmrWuDw==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 Hy04hPdnuqH9PZC3WdwtJhunFa7DpOd7mvcypNV0q5EiDhdEupubPdAAjTUGr39SYe6KeJS2nRE
 0W6WR76fU2LnFRaCY1LHzlaX+9230azx6jaBqVud5m/Eg+mfoFw/N0v5dSJK9hKCPZWhsMqkyyy
 4whXzd0NObsiGhYvYwkJtdCOF+9TQ5/TpJ5sDOFvdPl8DygYtqV9NRfDwdhe9vTaNUOU+HH3gEY
 VQ5tTI6FLx0xDeyShXKVu9IaYvveUqmfp1ZYc0NlbpKKW0sC9AuWnLPfi9keO58ASd3kY7Q3hBS
 9nEZPK9xqa7jlScDigF1cEILneua/cRzjv+zcwPcMeuWkp+r4/gmlga2/bWiJe/GLid+zTWtqsL
 4Z07vyug4ls0iQcUEKkk6lAtyAosfgEjOad4zdad6KaHWBpkIlDYLPh2N6HJAlGEuWEDQhIG2sy
 xCqpkRx64kqjZD56lMlU5T6gwXN1yANUAcP5v75JhxYcgVXs8s0M0ebd2PWrRzAC5Y0HCE6JwCi
 5BEmVAxhM9YjrDXNqFi7e+TpDoIcrVJ6YHGwfA5BIi21QR+Jny0IrgrZldHNfKNh0LOKH27cHBH
 CKUch8DwDVipihbQ2L3vMAr9FMW7+2QvUydSJSgVO9FrEq+kGoWv2nQ//wvNQVlq+0m8B9XVLQ4
 MQI6Ahx2P880DyhBsELjtSjzTuQIL2LhFn8K/5wcHRNAIF2U=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id A21D6A4C2EBE;
 Sun, 20 Dec 2026 22:28:56 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSe-000000006Fb-2YFA;
 Sun, 20 Dec 2026 22:28:56 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:44 +0100
Message-ID: <20261220212856.356252-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 01/12] package/php-amqp: bump version to 2.3.0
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://pecl.php.net/package-changelog.php?package=amqp&release=2.3.0

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/php-amqp/php-amqp.hash | 2 +-
 package/php-amqp/php-amqp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php-amqp/php-amqp.hash b/package/php-amqp/php-amqp.hash
index 22ed4ffb13..861332ed53 100644
--- a/package/php-amqp/php-amqp.hash
+++ b/package/php-amqp/php-amqp.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  5ae624bd785e299523f6132c204bd562cc73066dd33a10a12aa96389f55a4de7  amqp-2.2.0.tgz
+sha256  05120c822763743d5f2d527d9a57e6d570f00004f21872afc052d098ed0b621a  amqp-2.3.0.tgz
 sha256  ecd004e9ae3fcf54896b562d5e8008e36041f2620076effd58e5f4187299cee8  LICENSE
diff --git a/package/php-amqp/php-amqp.mk b/package/php-amqp/php-amqp.mk
index f47c0ae874..e49ce4531d 100644
--- a/package/php-amqp/php-amqp.mk
+++ b/package/php-amqp/php-amqp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_AMQP_VERSION = 2.2.0
+PHP_AMQP_VERSION = 2.3.0
 PHP_AMQP_SOURCE = amqp-$(PHP_AMQP_VERSION).tgz
 PHP_AMQP_SITE = https://pecl.php.net/get
 PHP_AMQP_CONF_OPTS = --with-php-config=$(STAGING_DIR)/usr/bin/php-config \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
