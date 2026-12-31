Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FA4606A684
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nXbKWYyO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=FiSq0xb9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 557FA6071B;
	Thu, 31 Dec 2026 08:23:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SO5YktsGvsG; Thu, 31 Dec 2026 08:23:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B8D4560663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705404;
	b=kF2gTo9Y/wljWVsp78ZMLJIhLBCdeFyUzqkWgnJn5s4hsYOCbNLyKTNZ2w4RtgfVb3uf
	 gnG8CTC0PLQfUKTWEpz7FL0b5UZ9CI/1az1ArBCyiryG+bGbbIFhP+usFMVL6IPq4Mdf8
	 rf7TJRg6nb0UwR97rhgnud8qTRPbVvCcsb9PdeVxRJbj/PHCLuIc7JGAZcibJ16ULSuuO
	 yCFR33YhiuYImrp26ZROO/2DYw5a6qJnLijkZBAI5s6OGnSg62dbWkDQAbtmXFA2reqPX
	 RKexuDLRWg5Rl6pMLMIi+tBGeZr7SxrpBX9pW8k3RBVrBkIqtd54y+iF5XDYUPZvJtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1mIihFg1F/QXL9M/EfmlzpO1DEdh7jHWv4nJvmnBywU=;
	b=rK9ITeWhWLdlvU++YFQ6vu8I6wWY0nbDnF+QtvnOYuzdk+pMLC5WKpK4OFiqcNJ1tEhZ
	 xS1u+UiqNppz8jbPj1QT5HQnaTnjdrznG0nJhsaxntQXY2Uqay27X8H4wWrEw38F3WXqb
	 EHG5uRjAjhhETPKSqc/j4lhBsblWa/HlpChddEkhW7JmxEV1j/MvB2x6WnYtjA/x0wOkG
	 ivpczpWXW3hQviN5ARLLspevY7OBW+/Jr6ep+h4z2pyb03Tca9CLVLM8yDWnmDmWuGrtN
	 AASekUX9pFYgVJ6h0OLCKurrqRR9EfN78I4GshXDBMfrJ3wIoHMIuYY/pZPWswdsxtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=FiSq0xb9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705404;
	bh=1mIihFg1F/QXL9M/EfmlzpO1DEdh7jHWv4nJvmnBywU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nXbKWYyOkG2AOVth+75z+DgcasSY/UQEXnlhk5BTT1fwTNnLawWmXtGRaaC/09LTt
	 retqhNO3F8HC/UNq+fJVPm0nZlozT2hVzU/eNZ+vBS1A1tEYbHjYTFKNrkOUwOPIRR
	 cY7dWpF7p/g+Kl/Mw6EbuzzupIDiXqHa4CtxPx8syXgRSmDiqtXYyS9SjjGgZ0X9lZ
	 CBjKNkGh2//74SWdszWq+FkAzLMLg1LjOepKcgauRgq5EHURNC62Ij/uQILcukPMvM
	 YwlWg19awHzbRXDWbmxa64bxGTQ2D5i53/n3QFbuxlUZPeN9eF9ZYYOAgTownRvH7d
	 J0wBWwELcOt8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8D4560663;
	Thu, 31 Dec 2026 08:23:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 92AED3D9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:23:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 788B160663
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:23:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DDj0xJjmhJAM for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:23:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 43BE560651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=FiSq0xb9
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 43BE560651
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705397;
 bh=TjW1QPYzr/lyK3xH1DcHMpiuz4IVJXOVJsdHzZ9MqH8=;
 h=From:To:Cc:Subject:Date:From;
 b=FiSq0xb95450fyrTu6Zpar8ExEki+FrUo/iqhoRVoxGfhkludiXUz6BKbLdSAzHSK
 9YKfAxIauRMjJt7lL5vo7LqzbPQETk6Hzo4H9S8UtXUEak7GAk9i/1z7omynccG1it
 0ePcaWz9Dw/MBmxV3LcBLWBImjVAnqF9Ticd4cSm8z/L3FJb4gB+Q4ztYai28Jw9Og
 +4pu406TsYPDj/pQoWh3ZHHD02NOV8U96YvCoOErec8+Tr4g9gDE6rCfmbWMBgoRoX
 bD2IbilwnltB3384kWJAup3pXYX+0vSmQOLNV62pJ0tW3FQ0ehUv9597xdL0A7T7rX
 skqK4wYBMpYNg==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 099a5hiMyw4R0u8ZAJaPNTfgN/YyFEgLhDL0os7wNC/xN5mV1qZqIuNC6SMYGJkGSXLgVTJFPXk
 cA5Muw6dusmMp927xCYj6h++a1v50y6LP2Yw5zdNUiJq0+FI9aYWtUMw6vBLyNQ4kBoga6MyFOi
 n+q3gGQzAwoYCMe6494qZ7+vF6fz619Zp7lIjIN5g5q+UuZtgEeJUvxbbrIfkQRSDcawZyDk1FT
 YimbnbH6z9DUMftGi7to1dLVGVoWEDBIvA3nqNm2rGE05i/2vPcuogw3H26TR82EgTF9d3N7j5R
 PE+nDJjOfmfQDn8XEMjTgTE8acYBjM/O6aNsBUSC23ys9uToLyAHtxRA+NwdB1J8Gg2bPnZhouR
 +V/LHx3kjmZMmdzVRJvHhKHVEBwQiEi85HhsYk9NJQU8Ledda6qRNsZEd5H3QrI5Zap3iaPFLrK
 ONW0vcoG9Mv9N8TQq9wLmJCIIF6Bw17Lfea0R9/xMs/TLcoT+L6EzWlmLZTsrSBAyjOIXzbvcL6
 4oR974F9FzbMeBne7Awvh/74pb+JQ63/8bUqNZOZ3WJtdVbHOcrmYyqAc0Xxp7EECGGqSsT4llO
 1SOk
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 3BBB6A4C017F;
 Thu, 31 Dec 2026 09:23:17 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:58558)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBRM-000000002GQ-2Ele;
 Thu, 31 Dec 2026 09:23:16 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 31 Dec 2026 09:23:16 +0100
Message-ID: <20261231082316.1176978-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.4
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://lists.exim.org/lurker/message/20261228.122452.cf8d0ea5.en.html

Fixes GCVE-25-2026-12-93-1.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/exim/exim.hash | 4 ++--
 package/exim/exim.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/exim/exim.hash b/package/exim/exim.hash
index 305caf6d75..c78bb9fe23 100644
--- a/package/exim/exim.hash
+++ b/package/exim/exim.hash
@@ -1,6 +1,6 @@
 # From https://ftp.exim.org/pub/exim/exim4/00-sha256sums.txt
-sha256  7eb66eb6b66bbf521e4bc3e30df6e4d8d7773447853916c0e0b4f290ad2a8086  exim-4.100.3.tar.xz
+sha256  2caedc7838a307ed46cf3d3ccecae1a3988bb212ae13ba1d354bad8c3bf8e4ab  exim-4.100.4.tar.xz
 # From https://ftp.exim.org/pub/exim/exim4/00-sha512sums.txt
-sha512  720505c03b2b6931f112dbf5cf662cb690a7d29addb0c7d3c348de73df61e12704d7f3dd1f6f424afd83fb96d249ed0f21ef9cb5bdc0ce88bb3dc34360367b3e  exim-4.100.3.tar.xz
+sha512 4b7f4c71e0b1254a6c356be88543bf81e2fad110e9666bc0b23d1356fcab8ffd7d1e380d4ce6598f7bec42c965fd4b496e61cb0cd0f12e0f1b2952db4175cd31   exim-4.100.4.tar.xz
 # Locally calculated
 sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  LICENCE
diff --git a/package/exim/exim.mk b/package/exim/exim.mk
index 2e8954f635..d9f9ccae64 100644
--- a/package/exim/exim.mk
+++ b/package/exim/exim.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-EXIM_VERSION = 4.100.3
+EXIM_VERSION = 4.100.4
 EXIM_SOURCE = exim-$(EXIM_VERSION).tar.xz
 EXIM_SITE = https://ftp.exim.org/pub/exim/exim4
 EXIM_LICENSE = GPL-2.0+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
