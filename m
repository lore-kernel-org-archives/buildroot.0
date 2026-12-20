Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE7E606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mg0C3SvM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=KoTnbhna
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BEA19605FA;
	Sun, 20 Dec 2026 21:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l0USMyZWkP96; Sun, 20 Dec 2026 21:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1D2860603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802276;
	b=p0+rD+aqph/zQvEYBJjKG4M4y+trfnevhsmBjMm0wGw1sl85GayljLSNXG/0WZ43Mv8j
	 VOWJ/Xx8/6fK4ywH5p8uZTdXJXhFpupEedMb/NSq3kfn4eQWgB2TI/EogKZ7VGY9WKAvk
	 hJ5m+KKPtd5sET1mR+Cd1kNrSKlQMFJgrMmK5SDVvxmEgjat+4aRXxczESkqSgqSD/PON
	 bQ9/kVtvGrlSM4I9FLhMclLgevM8YSHb7ld3hrTTovOJMG5ClFJ/WxazpCDGey4iW5pSk
	 gadnhlF3xtYfm4NM+D7/gSX2GW4hYcbNplexY87C8D0UTHlrkNCSDrcwHXyyGViOyNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=sIfXV8skf7TgqbtV5FCEKWXMBIDp7IrEVoX3O2zGJ8M=;
	b=Yq/4Go/cxPQjsMOM8IbscBG0SP7VNDO2C7jIyX8lQNdjkFiosuXRH2d0EeFRi6NxBfCu
	 DwrCNAAJB8588mf//LDSaNJwf14hSBYSxA6DHJyQd+Jaogt37eZH0Pg5G8vgWwZylZWnF
	 ojak72DEe5kDQGkINe15vVWVRaMnYYAo/pqDGkxPRqYqsYCjNPRZa5P6E4f9fAt2c/FHZ
	 XAXz3R30co8sHoP0l+qmK9py+0In472M2mW64Pa2nnBPK8YTqteowwxRXDpwrv4jLtZY3
	 pakmn4tl/p5Got8YqZv8D9vkWviqJ3VrS/kYgEYTQK0t5GTAY6I/XL770RoNmKtrxQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=KoTnbhna;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802276;
	bh=sIfXV8skf7TgqbtV5FCEKWXMBIDp7IrEVoX3O2zGJ8M=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Mg0C3SvMv1ZdOmdVOwP8+HLNdGaQzyKn7i4O0Kq9Vnpdgfj7FmmZQXsafdO1bZFdi
	 uYmeSl0Y3O7W60IRO195DMd8cMw2gIUCPjSAtQj6k8BGaltj2OsM3KdUlDQJdrv22K
	 RyqXVTUMQcAoRlziVzYGHmo2SjPLsqrH10bQWEpMqW9FhHF9O0xKnrTGtTu80V53qV
	 IAv5KM+cUXCD76qZQMHkOZR4QgtLfj+IrjemVvWxe5R7+hB1r4qA6YubUTe6oDwbVF
	 tTdhefe3IUeDHVJLiOURNKTL1iS1pfdS/gRkYaZEEo35oXBjBgwWCI0vP2K1p+1Lkt
	 iw8trtChvuUrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1D2860603;
	Sun, 20 Dec 2026 21:31:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DDE10F3
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:31:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB5D46061B
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KWGSyOm73yEs for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:31:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABE94605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=KoTnbhna
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ABE94605FA
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802143;
 bh=Bhcvvf7NksRI/pePaFT8Kll0+hN9DFwyrRpaJGgGZWE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=KoTnbhnakdH2mUcde0CGL6T7+oa9/tnozid3+0K5NdoKwvGVPfyX5ywiuB5Qsouu/
 ZvSt8tkF7Q04TU9jSPhQ28NmI2AT9AOxK98JiM6Gr+7kcONsiINMh6dttgj5yDwLGf
 xmj6TIcfVIQ1wCR9nYpuBitmVZQrprjYxNLUeaQyE+0yEgpB6xlevklsGfPjH7eBRH
 u5TJV2IHs8CX3Eso4k5y67oVYKPwMXcS5p5CLY6WIbbRPH7f6SCqWOUTf1n79hgWSe
 DhUw+QmZ7tEtax8H7bl4xb5yrwAVCpJgMDLQzwH/GYRZyAv+cbwKm95NAliWPZgpqH
 o4vWE38rV0hnw==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 DwYP7uQGwzcG+JclzqLNv7vR90ojHp/pz9S0Al01aADW8bMT/C7mdswoG55HgqwEDmY3Mjg89aQ
 S3CbOFj7v/WUZMWPE/GXn7HFuuRYQO3dib3eh+2iPiB3h0n08EePx1g1VnP0ekObpQX9WyR5a9J
 BOgeTRPMRzJL0wfVl0AUfBtgzoiyLhgYwgCsCWGmH8EmqHMwnG7vyWUHyMhjEmD9clvUAlNxvxO
 UnPCtI7vrLiVjmg2zYWtu29aLmHSY1Ud4JpCeO1A+LqIcTm3c8PCv+08MgBok5iclOUdbSgpgQs
 nii/kxFyze39dOeNF+kNavQSBfFz39Gfeh3Wt5p2QE+AAQfQR8MpnbbHEIqkKL3lGczED4htvQE
 g7HDOLuMGWEt9PB3LJMi2rJQMrmumPO9rXIXWigcOCGtrN5BwGLidQpV6fwcljAs2ukks/vpJ9q
 4kA8AxWD/E1bJdwYukcQfxVZi16h1lTKgpgKb7hNbNW2SoKABt85ouYLUMJkxIhe0LUvOkI9NNr
 ICLY6M7iJAH063A0zf1iW9DlZGCzs6WtY3H34Y2Os6XJfINe9YlW6XUdgaPKhgbbdXceJWLqOgG
 IWV709yD3Mg/kMNjVkW3Fwvlq0iQMzZhUWOTT0ZblXzVMF8slZl6tRxeWU1J+2KyK0et7+nKBt8
 n64viQXehmMfZssn4/vGSFa9SEpUUFe7cG8M9UN/Ztgc9MA0r8Gl4op/nx0TyO0t2bndebx5xO9
 pYfT0JSluk1SIW/22AH5tn1F4A7Zspbg==
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 28D3DA4C2EF1;
 Sun, 20 Dec 2026 22:29:03 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-45Jd;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:55 +0100
Message-ID: <20261220212856.356252-12-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 12/12] package/php: bump version to 8.6.1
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

https://news-web.php.net/php.announce/521
https://www.php.net/ChangeLog-8.php#8.6.1
https://github.com/php/php-src/blob/php-8.6.1/NEWS

Updated license hash due to upstream commits:
https://github.com/php/php-src/commit/ada74006907ec630d6dce764ddc2f5d9e0e18331
https://github.com/php/php-src/commit/a9fad08a2ad708585e0e479a202458ea4394e2cc
https://github.com/php/php-src/commit/a6eaf954a9707691270b5e665ebac319a81138cd
https://github.com/php/php-src/commit/e4394946c2feeab74e79ae5c289a4c0120967dd1

which changed the license to BSD-3-Clause.

Rebased patch 0004.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Series passed Gitlab pipelines:
https://gitlab.com/bkuhls/buildroot/-/commits/f574db80eb3774dd2a5c78f185067c51aa7f95bf

and php-8.6.1-tests.package.test_php:
https://gitlab.com/bkuhls/buildroot/-/pipelines/3225458274

 package/php/0004-Call-apxs-with-correct-prefix.patch | 8 ++++----
 package/php/php.hash                                 | 4 ++--
 package/php/php.mk                                   | 4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/package/php/0004-Call-apxs-with-correct-prefix.patch b/package/php/0004-Call-apxs-with-correct-prefix.patch
index cf8fe2cbfd..b75fc2e2e2 100644
--- a/package/php/0004-Call-apxs-with-correct-prefix.patch
+++ b/package/php/0004-Call-apxs-with-correct-prefix.patch
@@ -18,7 +18,7 @@ Signed-off-by: Fabrice Fontaine <fabrice.fontaine@orange.com>
 Signed-off-by: Adam Duskett <aduskett@gmail.com>
 [aduskett@gmail.com: Update for 8.0.7]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
-[Bernd: rebased for 8.4.13]
+[Bernd: rebased for 8.6.0]
 ---
  sapi/apache2handler/config.m4 | 3 +++
  1 file changed, 3 insertions(+)
@@ -27,20 +27,20 @@ diff --git a/sapi/apache2handler/config.m4 b/sapi/apache2handler/config.m4
 index 55c16179..68ce66c0 100644
 --- a/sapi/apache2handler/config.m4
 +++ b/sapi/apache2handler/config.m4
-@@ -68,10 +68,12 @@
+@@ -77,10 +77,12 @@
    AS_VERSION_COMPARE([$APACHE_VERSION], [2.4.0],
      [AC_MSG_ERROR([Please note that Apache version >= 2.4 is required])])
  
 +  APXS_PREFIX='$(INSTALL_ROOT)'/usr
    APXS_LIBEXECDIR='$(INSTALL_ROOT)'$($APXS -q LIBEXECDIR)
-   if test -z $($APXS -q SYSCONFDIR); then
+   if test -z $($APXS -q SYSCONFDIR) || test "$PHP_APACHE2_CONF" = "no"; then
      INSTALL_IT="\$(mkinstalldirs) '$APXS_LIBEXECDIR' && \
                   $APXS -S LIBEXECDIR='$APXS_LIBEXECDIR' \
 +                       -S PREFIX='$APXS_PREFIX' \
                         -i -n php"
    else
      APXS_SYSCONFDIR='$(INSTALL_ROOT)'$($APXS -q SYSCONFDIR)
-@@ -79,6 +81,7 @@ if test "$PHP_APXS2" != "no"; then
+@@ -88,6 +89,7 @@ if test "$PHP_APXS2" != "no"; then
                  \$(mkinstalldirs) '$APXS_SYSCONFDIR' && \
                   $APXS -S LIBEXECDIR='$APXS_LIBEXECDIR' \
                         -S SYSCONFDIR='$APXS_SYSCONFDIR' \
diff --git a/package/php/php.hash b/package/php/php.hash
index f0ea67c9ce..7de32d7143 100644
--- a/package/php/php.hash
+++ b/package/php/php.hash
@@ -1,5 +1,5 @@
 # From https://www.php.net/downloads.php?source=Y
-sha256  1aa2b57cb65747377cb76c54c21780b6fb5b1906af431f8e2812e5ab3435e17e  php-8.5.14.tar.xz
+sha256  0f10e14e6ba8727db99623ec63f71db63f7057bb64553b6da5b6332673cb95dd  php-8.6.1.tar.xz
 
 # License file
-sha256  b42e4df5e50e6ecda1047d503d6d91d71032d09ed1027ba1ef29eed26f890c5a  LICENSE
+sha256  76000691f0de039d3080fe8226131f5c4bb29e8996c1de96b94823fad0499fbd  LICENSE
diff --git a/package/php/php.mk b/package/php/php.mk
index be39045602..3c56498d42 100644
--- a/package/php/php.mk
+++ b/package/php/php.mk
@@ -4,14 +4,14 @@
 #
 ################################################################################
 
-PHP_VERSION = 8.5.14
+PHP_VERSION = 8.6.1
 PHP_SITE = https://www.php.net/distributions
 PHP_SOURCE = php-$(PHP_VERSION).tar.xz
 PHP_INSTALL_STAGING = YES
 PHP_INSTALL_STAGING_OPTS = INSTALL_ROOT=$(STAGING_DIR) install
 PHP_INSTALL_TARGET_OPTS = INSTALL_ROOT=$(TARGET_DIR) install
 PHP_DEPENDENCIES = host-pkgconf pcre2
-PHP_LICENSE = PHP-3.01
+PHP_LICENSE = BSD-3-Clause
 PHP_LICENSE_FILES = LICENSE
 PHP_CPE_ID_VENDOR = php
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
