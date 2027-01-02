Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B62606A687
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cGAFUeHE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=lK5bfiYP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C0C260657;
	Sat,  2 Jan 2027 09:36:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ighkJk08W-2o; Sat,  2 Jan 2027 09:36:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AAA5C6061F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882566;
	b=HB9IvhewmflESSTjA16w+f04jntfj/7xk1PaO1WdV/yN0uiY3MTLphpBLNrUyGYtXMz4
	 1+ZXz42CwTqEqgUXMyPR80pxXtOhYwtJvxGLyvCmgZYD/fz60iooGzpU8egLal/BfBVzX
	 2D9uYQw6i3hilKHgUxIT8uFSfMLyoHwjog5GHLXrxbmvJdmbhNMW+npOt8ekujFnWRyo6
	 9dnoYSxk4hRCrGFGnzkRaAY/SeC101rRQxZWKlsIrHeEzQZ6GEhAUxAiIYkV5+OVu7F9E
	 pBHgWR2CCFNluDpMW/+17uLK5DBj10UHriYqRCzHnrthVYfBSSyaaQGeJzg33D7LShA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882566;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=PdTTbpwGPqKXwsyUOB6XpcI4DBEtWpWDtUpckPnij/Y=;
	b=Ug90bMrvbFDh4O95BZvclzShFVeeekPH8iZG1f9l0P9sY0GFivJ8ovzxUyBKS1Lnj6Ki
	 WUtXP0as2lZucYxmnssZ2IAqMriiBAOeEE4W6Kfpz/T5aH/eFp4uouK2/Cpsh/byT56m8
	 MfT2FAURMsavEDtLHTCZHisejjNOrYL0gH3kJyBGwDbslHvla7bOPmecng23ClHmz+iOK
	 nGcsXevnZHbeeLBrl0rrgzzJrZ7xdj3foTUbQjHSEQpeWn7tjZ0MOwsGGNyMaQ2C2oADt
	 uzcesCX5fgolxbNhqSEwDJfZTnQrnghkoakts0FTcN6IRpz+pVIBXrpCEbJAeJGSjfw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798882566;
	bh=PdTTbpwGPqKXwsyUOB6XpcI4DBEtWpWDtUpckPnij/Y=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cGAFUeHEdz6ONrTkayyiuHOL+NXlABlArhv2P7XQkQPB2sKJLri2Ff9kLe2UAb9Pi
	 kfyluvU3eRrww2PTEOzL4HYMJmG8kY+tbsP3+9NuKfgi+yDQEotVooC5+3+DO45b5q
	 QhF81ewOdrS9DfUJqmzRuZoGnp0+AAtoiL+CjqDELXW/DNCZnoBizqnutSw1mDLMvn
	 Onitxiy7G8hP4zMdEDT7Q2DwS9N9CkvD6rX2golJm18CclCtS2VhFlSIM6kiUB7XQO
	 8PPjsdZsAzHVoFlolMJ1lh1MjenotjoGILOqgw6pd5XBRgdQaeMS084on5xDqstAn6
	 zZVfkDwCEQ/cQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAA5C6061F;
	Sat,  2 Jan 2027 09:36:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 169EDD7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:36:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F0189400C7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:36:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3yNk1ax74YwA for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:36:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9338A40073
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=lK5bfiYP
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9338A40073
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798882558;
 bh=CXu4QJfwfkh3naMNRyZxZ1pLGCG64Jp6KyOjCEyzY2M=;
 h=From:To:Cc:Subject:Date:From;
 b=lK5bfiYPkMW47VVa0uoQiTwdEm9+/cRIPF8S22PJVQqsWGDA2l4G2Zxc+Jgiu32nX
 73ycb/PV83oNAW9aqNo4GZKlv6GDHwJ45OauuUI50obm7w2nHyOMYomA5EcHmloXO6
 ghoGj7HcJSExKnYEfPEmoIQImWwyIe4x96HK43DHwAStoSicLqfIRqX1x/Nnte7FEF
 rO+FO/eIVE0oqTh5SebRI+CDa1XqpWUXWgPLWMygROjs15e1ov8Lu0z6aaRv6zPR0R
 TlUFZx3fIf3NqCwXOvvBjEraJUVPI3iA1rLA7O0TrUp2hMMoEv+YPcxgBgZO0jZM4q
 bAD9C5rRdYSRA==
X-KAS-Sym: v3:f51bdf72230551df:aQtbLMutGkoL1aqo/IkHfZQ/Xo0Ds/5vtZIMSAKAMb7JJ
 5u975I9/ycXYuq8Jix+I4/AFN5qE0H5Tem7k4RFdjNhy0jJtMBbdxEWzfuY32bfv10uf9f5xlOk
 hzPKtPYbzkLJJ/TdBfXKIV1yM6Lf3XHNIMorE1ZBbcHViOpMOIYjTAuIzSs9ubRrdub0ceMF5E3
 wVk6crlENrwlfCyYZV2A+gilSVd8iP+HoXKd8v/VIXZnxj5KQsSy+qceUww77N3A5t5N2RMfd/l
 dfdaFlDH229ZBskizFFuEb/1nMoURTMHOVMY1rr+vf03XLWCRNNb1xX7Vui2UVkqWqaKdgkw==:
 Yjd9jdbIbgxQgDajYL5j5e/NA7o1h98J/H1Gu2cAt1SE0I54nbBayktWx1UKnBs0V51QPPmYhrP
 UwD+Tk4abIFdkkDiLwR+W3S9LrV2rDRVuz600tsdX6j1vKjVg6vWz8T5U1rAd1wXB5KAaBGmNF9
 +7Inkwlt2HM+zULPCwLx3IB1uvi/BOv8gUo03t3PCz1YfUyYX5Jzb11oKzKYAWWiz+u4DSMT6ht
 GnbxcRAh6fOkhl89vfbZUYAcXguyd0wxok/P0oeKT5dewLxC0sMeUzqAIPoOt+DUw0qT0EjS5K7
 RoXFhjNegrQHER2DauJwewCuNBovyybGm49oaCZg0CFrwFIYQs99D5PWQL2TGKkxrPJdZfyDpAf
 HAOZa4IFVQYHK7zFRKzwvGQvqCRvj13nSXVO/AJHv2F4Vf5afjTwrtHassqb8uWjN6CqZurLGKR
 Fn8lD1Y7q/NcoYQpHU8vBdNJmG8gDFFlbuEIZ2POXiMAwCGszmQDu39urX8sGbcFu3CyamwtGOP
 ffPNTOD4OWDs74ESz+z+4OKMYH4kwDDD68v1z0xBQKN8F8RI6TaUEOPHB+T+cljT7ABctXJ0CIU
 Xnez1NPCth4iF3qyyCX+4w==
Received: from fli4l.lan.fli4l (p5b3a0afa.dip0.t-ipconnect.de [91.58.10.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 985DFA4C18C7;
 Sat,  2 Jan 2027 10:35:58 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:35334)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjvWo-000000002WT-1P1I;
 Sat, 02 Jan 2027 10:35:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>,
	Fabio Urquiza <fabiorush@gmail.com>
Date: Sat,  2 Jan 2027 10:35:58 +0100
Message-ID: <20270102093558.39834-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/bitcoin: bump version to 32.2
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bitcoincore.org/en/releases/32.2/

Rebased patch.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/85483afe59ca9f56a8ea5d33f39724523abe8d43

 .../0001-CMakeLists.txt-Don-t-force-fstack-protector.patch  | 4 ++--
 package/bitcoin/bitcoin.hash                                | 6 +++---
 package/bitcoin/bitcoin.mk                                  | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/package/bitcoin/0001-CMakeLists.txt-Don-t-force-fstack-protector.patch b/package/bitcoin/0001-CMakeLists.txt-Don-t-force-fstack-protector.patch
index cca0b2c92b..371236eee4 100644
--- a/package/bitcoin/0001-CMakeLists.txt-Don-t-force-fstack-protector.patch
+++ b/package/bitcoin/0001-CMakeLists.txt-Don-t-force-fstack-protector.patch
@@ -8,7 +8,7 @@ not, for example to support toolchains that don't have SSP support.
 
 Upstream: N/A Buildroot specific
 
-[Bernd: rebased for 32.1]
+[Bernd: rebased for 32.2]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  CMakeLists.txt | 1 -
@@ -18,7 +18,7 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
 index 892f30d94b..93ccbf71ec 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -551,7 +551,6 @@ else()
+@@ -548,7 +548,6 @@ else()
    unset(cxx_supports_fortify_source)
  
    try_append_cxx_flags("-Wstack-protector" TARGET core_interface SKIP_LINK)
diff --git a/package/bitcoin/bitcoin.hash b/package/bitcoin/bitcoin.hash
index 72b2957879..3eb35ce8fb 100644
--- a/package/bitcoin/bitcoin.hash
+++ b/package/bitcoin/bitcoin.hash
@@ -1,7 +1,7 @@
-# Hash from: https://bitcoincore.org/bin/bitcoin-core-32.1/SHA256SUMS
+# Hash from: https://bitcoincore.org/bin/bitcoin-core-32.2/SHA256SUMS
 # After checking pgp signature from:
-# https://bitcoincore.org/bin/bitcoin-core-32.1/SHA256SUMS.asc
-sha256  a5f2f61e32cf7f790641c9ec306a3c88ca7b5a556946956b1f35ffd7e27813f9  bitcoin-32.1.tar.gz
+# https://bitcoincore.org/bin/bitcoin-core-32.2/SHA256SUMS.asc
+sha256  690b67bddadc5e86f12b375b23524f55d33608d39278d0d0e5391af59d19bc6b  bitcoin-32.2.tar.gz
 
 # Hash for license file
 sha256  b028769f3852a9368ab10bd754ff01ebb741f84a2fa658c9aff82a631bc6ecfc  COPYING
diff --git a/package/bitcoin/bitcoin.mk b/package/bitcoin/bitcoin.mk
index 810f8d3c29..664f12ccaf 100644
--- a/package/bitcoin/bitcoin.mk
+++ b/package/bitcoin/bitcoin.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-BITCOIN_VERSION = 32.1
+BITCOIN_VERSION = 32.2
 BITCOIN_SITE = https://bitcoincore.org/bin/bitcoin-core-$(BITCOIN_VERSION)
 BITCOIN_LICENSE = MIT
 BITCOIN_LICENSE_FILES = COPYING
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
