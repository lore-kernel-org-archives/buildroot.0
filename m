Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4062A606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X+HyEVr+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=ZoehTvhu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15EFD606A2;
	Fri, 18 Dec 2026 20:47:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cz6krfvJZx51; Fri, 18 Dec 2026 20:47:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5DFA60AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797626870;
	b=ka9/iow1JYCsK2x9HYstSJsRE3hyJHb8L9K7OSlloVJsQq9hsD11lUz0ZZDEPVcIFQSR
	 mnhtarIPV0IX2sCncKQxthJ5q4RMjr68tNji0uYhAvrw7WMLZ+3jMTd0CPzDXN+VmfNSr
	 oM4wMXL18NrU8EAdZ/ncmka1kCm8v8yDq0aOGRpzFQowS7AjZ0nqkbLtM2ckI6w4j2Jgq
	 V9fI1ZHVhxEJFQIIbWMYTVgDguK15w+99MozPlC2TfnFoiark4FhB/RQSV+bN4qTDcacE
	 s6YoYzqyahLoVGHoJ6zezkmnrAlWYHffnVT2fAhNm6vz8RibTievk2ITNoVHE+14VNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797626870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8fO8GuFr2Sekx9jYVBbC6bqPRwyDLhyWdmUq2GoMb38=;
	b=es0B4HMas9rJ89t+FY6kGGT79kwzh1w8YxrEH1KxHf24lWYGyi/JoTRnBtzonpPm65F5
	 WUlQkAa7+KhCs5YUfXWC1Cy0KPhDxb83REI25d81T5cnjcv1vo1ShdzSsWooZ1bUUenWv
	 ikLVv5HOC/2WH2sWZi122hjCwuTNdNtOkv/JxmUnbZoKsrtDqDEpwOkWZRPiv6I+9LWGH
	 LiKuaMPt0HzaxnOFiL4JKVwphyNbUMHZTXMO52WJ6BBrLZQNbGJEiUIkxUKBbBuSQATKb
	 vICjpnAdwfhB3HtxT1qRFmh9ZpVBFzeQPj73WAK45yXOvbBvEiGYE5poTaw7ZCF+aCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797626870;
	bh=8fO8GuFr2Sekx9jYVBbC6bqPRwyDLhyWdmUq2GoMb38=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=X+HyEVr+CYoFH+DuW2ZCVXapePYZGcRB6x+J4DYjp4OFPjGmtE/VbddLj1+P4k3AP
	 DnKPNtFwY717eL2ZDw5Gjp+0V+fzKlqlaZfArvySK/EPCJlU5Vkat8lOvY/TZ5BGlr
	 yZC+dzHo1KrFm/izzHYWsXUJy81ayMatBgx3LgtkBgsauKD5TgsnbG1Zupzi7nD2+c
	 34zYgWAen6zU3w+fLo5fzP8vUXtQnm70zzn5bkJDjACOk24Ma3il6Grek+Job6OGN/
	 7UWtpjMecVt3KIsVZZ/Amvq/yc543TuAdz63c6fjFK/7ZjYqabG+7iYSVS5B7/FNUj
	 ZSx7mZGAM0LuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5DFA60AC8;
	Fri, 18 Dec 2026 20:47:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B1FEA1A6
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:47:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 97BA44008F
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:47:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iDIoGFy2BQTZ for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:47:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7F58E40286
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=ZoehTvhu
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F58E40286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797626863;
 bh=18kDg0oMnAB8mehJKEvG24iAM4VPkyLc4TSYG/Uthlg=;
 h=From:To:Cc:Subject:Date:From;
 b=ZoehTvhu/7x3ls4WA6Vzh2CgWON6Ra9leMEAeHIUYkLGtvkLrRAgjFr59NE94Y2RH
 lJ7Z8I68PRFSFKoGbm1XoXsBGROGDWd+lmsODgF38KkW7lIhK48KilcSLGP4WMqUl0
 41ILyePtqYX8SJWKybRB7nGAHKfzjzEFR22sYXmQRCNaj0vhsQUapPr7YvIvnfvS0N
 kTXSWbMmbjJy38O2Wvtw+zpBERDBwI0p+8JXFPUFGwFSv7lTq1MKftHEoeDBE3vGzJ
 oykRUzuX+9Ea+U+8jT2jM5RtaZ5RODzUP9btnbGdktsiKhuOejHyIzB3c5ESfSMEeo
 YDy9gnLqAOb9Q==
X-KAS-Sym: v3:f51bdf72230551df:bHJRQL5qsW4YZOW1iJAOB79FsfWHru+crSCNIc6ou8O+V
 OBU5282rJhaqEnIuPPhjDV1GaVh1hlFqSi3Uj1cLt/DP5g6Ce3hCa3uZzWP+9E80jkhsR9jX9eC
 5jHFm9ejokWZ1Y4Sq9yUn9AHs4jZZVBHnHBZNx9IDvNi22oMWntgZpAxmr0eH40vPWYlTKeiHQs
 x88jfpI2y0oPkM8Sl+r0Azf1gpusC2LwRiHJUeNh87Tt78sC8BkyXGZT4HyNpMo73ebzEooq2rg
 7DpL33m5cW7Oz5xeBKmjwjqZ4ZXRwZGg+QKctakk6ZSmFlhOTHu2ubJHpREStfvqHkNQv67Q==:
 uk+et6U252h8/iNwU5saPbg1KK+EHWJ8DSIiPFPN5DDJfoiav0tLTZnEFKjE0oHY42+53+IHf8P
 NjfHVdPV2qIjoSohDubCoPJ6XKBuliez+J0EdSQMjj0r1IdqIn3l4lrP0TlXxvQJg1bx3Acs7Ln
 du7zXqCVDMjeFSTydBVyMZQQyn4HKy+Krs5obGeuehEQSTmvRyskwe9gKvWebcojkjBk84micuz
 hpHcaoyLRYK7HHJCjSkkpqjxx0BvgCwAFae0mVwrf+NycsyX+giBZlzdh6s4qw/pLQxfByLw8LO
 9cPYG+hG6DwmHpNcbuaQwUnIPnzw3FdH2S+RzCtbDoNc2UNC0VVu9k+7Qh1Ad8SB+zfW2BGWw9O
 HvbZIsGHffZPrw/4yxzU0fn70pNBX/+NxaaToBSNoNmjMKVUMit4m2CWlG/prRuwEHCODDrUKZ2
 zUt1qGn1MeSTIXY8CDtRNAKJKOXq4ma3YEGY5SUEwaAjxe1dTKRmFTIZTG5gnkn1w4XCQ2zERQp
 62WmCm7bDZBJnc994nATfvh0H3CywW8VJ55P5gflteIe1/0UUzDVKQeqSTM62Dzgu8cNTRNUf+E
 NRVG0Fp8m+zrQkJ69575ihGkhYhYuTasFBGagDRWPuBjbq8=
Received: from fli4l.lan.fli4l (p5b3a0bfb.dip0.t-ipconnect.de [91.58.11.251])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 6A464A4C07BA;
 Fri, 18 Dec 2026 21:47:43 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:33772)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xeere-000000002Fe-3FvU;
 Fri, 18 Dec 2026 21:47:43 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>
Date: Fri, 18 Dec 2026 21:47:42 +0100
Message-ID: <20261218204742.1263386-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/php: security bump version to 8.5.14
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://news-web.php.net/php.announce/521
https://www.php.net/ChangeLog-8.php#8.5.14
https://github.com/php/php-src/blob/php-8.5.14/NEWS

Fixes CVE-2026-151113, CVE-2026-150630, CVE-2026-150739,
CVE-2026-151070, CVE-2026-151083, CVE-2026-150690, CVE-2026-150691,
CVE-2026-151055, CVE-2026-151056, CVE-2026-150728, CVE-2026-128988,
CVE-2026-150185 & CVE-2024-8928.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/616b3479fe30a9a5596472930982d5026e0e1d56

 package/php/php.hash | 2 +-
 package/php/php.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php/php.hash b/package/php/php.hash
index e9982a160e..f0ea67c9ce 100644
--- a/package/php/php.hash
+++ b/package/php/php.hash
@@ -1,5 +1,5 @@
 # From https://www.php.net/downloads.php?source=Y
-sha256  607602acaf0c3061818e9916ec44a058e8b3d43959a83862b9cd3ec7bf5b785f  php-8.5.13.tar.xz
+sha256  1aa2b57cb65747377cb76c54c21780b6fb5b1906af431f8e2812e5ab3435e17e  php-8.5.14.tar.xz
 
 # License file
 sha256  b42e4df5e50e6ecda1047d503d6d91d71032d09ed1027ba1ef29eed26f890c5a  LICENSE
diff --git a/package/php/php.mk b/package/php/php.mk
index b91c6f9258..be39045602 100644
--- a/package/php/php.mk
+++ b/package/php/php.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_VERSION = 8.5.13
+PHP_VERSION = 8.5.14
 PHP_SITE = https://www.php.net/distributions
 PHP_SOURCE = php-$(PHP_VERSION).tar.xz
 PHP_INSTALL_STAGING = YES
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
