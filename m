Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41478606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 21:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q8Z7dnJp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=SS+UqCc9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 131D640C8E;
	Thu,  3 Dec 2026 21:01:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQPbznmXxQrP; Thu,  3 Dec 2026 21:01:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBE4440A46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796331702;
	b=FBW0W/NVr/fPP2eyhXPil2YUALFpMAteJwZtFGvPdhEVzXcbFH5Yk9k2saK4sTgXZDDs
	 B03febMfgt4d7GJswVdOdZRXr8ANRFBv6ZJfMmRULlb60v3T6QXzN4Qk6yC8lTz8YwvW/
	 OS3BXfSxTiwdike5A+034NMMmwr7LD7LO9gP8qIfT1HB/FfaIu0VHpV9RWHPpKKBjA9ea
	 xq9DX5vO0OnIvAHCDWteCUcohCc+UHsQT92aN1WSpG2H3oguE9VZlTdY6a239WFntPM7c
	 9xjKGJfPd591ZoJ0qYQpuw6e97oKqFjU6TL+vN62cFWtZ3qEszYStCttRN4hyTHI+xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=F8l45VfPUV5dBV2zQqIxYLVvhDxHJqG+bAnwsUYHeLE=;
	b=Sce5enVYa4QyltYQMe/UDUi21OojOcfztEcPkWDgjBX8tRD4Llk1SFwc3o6uJRT0+5xP
	 Y4FZSD+8fgZxQmy2m4cDNZFaCSlut3GIeCHDcwhG4vxEu+jY5A47LCq1CHAtlx2tIkywE
	 4WtY04bO6qevVN/MPjUggmrN5SXZbt85k5vp9V79Jz/hKwQVAKHrnbG4HSFDYEam16+Kp
	 MHCv59Eja4urStwgKsSmXfQP5znwU1cYs9XUvstxn8QWqZV1zxWZ49FqAMHPfv69q4ACz
	 Bd3BYr47aTMF7NS7EMVjUY6STQ+gK+0XY/ZFtlKk2qHx3m4UCMG0oHRBRmv8jkUKT+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=SS+UqCc9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796331702;
	bh=F8l45VfPUV5dBV2zQqIxYLVvhDxHJqG+bAnwsUYHeLE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Q8Z7dnJpHXk7QmKGhb0jxKSRz8IhpYeympFmiOg80pwbJb1JgrXm7qKbXpZpdKEvD
	 foP6XpWB7fcTD/oEnXHwauWq1oRX4smcBDnB/DkMcHlAadpk2Zvf82xiz4oqcFPLei
	 1cWoaoGJnPSDHqsVPlcjNJdwuJRscvycsDCCt6X0hAM3BlYbSsB/S78Bu/mcWxfLJ/
	 ZvUkBQ6TvOtCaSADp6JyDQ3JtUAc18/qB5Tp4RUuxioJtz1jMznt0x56YbRawoh6mH
	 VIuvw38INt45sYhgtryd/GB5PLfzTQszbc7smqfliYJM6yIE5LDw1V3hnWMki6Oi0x
	 bzIZkWU5JCh4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBE4440A46;
	Thu,  3 Dec 2026 21:01:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AF4239B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:01:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 21AF240A46
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:01:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bl5GtS9bDaag for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 21:01:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7E4B40A2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=SS+UqCc9
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B7E4B40A2D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796331693;
 bh=kYRf5nIzKj1AWzMFp5OqDGP2IcZzBHqPx0ZQD9eiUak=;
 h=From:To:Subject:Date:From;
 b=SS+UqCc9mqLSM+H3nFz7JoGjMOMQmL2QHv3BCiwihVhnv0hi8nbr2YGZT/0M6xlaM
 HhZCl8beeBxGPSHiZSYcXSICjj3I6RfwrehhfKHjeR32rm4OXbuqH5LXYs9C/5XK4v
 znvlBmJ3xKc2HjF8YtQWwSXsrrL8REv2c4x2kpviHLrmXEQGggupx2aCPz5nVzo+1i
 ExMhLEFHOKJrdVn/o+7w2FW31ZaTL5M1QvI9BHStrJzwpG9bDHxCH1lLKqZJ2SLzC8
 ggED2fowUclWVfWuqaXzOaMi1190wjkT26J7TQXj1fXzY1gNnI/7iqQ++WM0wevU+M
 MDeedVFajZ4Hw==
X-KAS-Sym: v3:f51bdf72230551df:e//EOzcOVXbYWa16AlfhwzsJjLhevHiiCsT+W332kR8v6
 Hf3YGIdGjRhhAaupd4SzYpH3w3IDvCba1otI7g8hdc147L7WGACQeM1eAwjeaein0Jv2AHpW46Q
 hkR1aqXXZfDmLqCm2xoDm9KCSxwxon047stb+TUsqvXh6iCSQp1cFe5av10iUb4ycRhKnbAzpUN
 fXMgUyhq8PN3E4JnT18bwAHipyO0PgXBzRWoB10BSFtOPYx83jTn3bTBfwosSeUUZoiy5Y8F3Vo
 dzD/x93mR8xtCi8Wxjp2eRiRirUptd9xEoGJC1qgd/+qZl1pnuVPUXSOt3gGqaWqdNPJuZ8g==:
 btj9xD+WIvggMaCQLnXZVu4sIEuYzxojh8K8+a1oNykWJeXO/OOU7hlADHpkLitRQBLcAmqaY0J
 bWgrQrdSiNlLkU4yOGoqg5TaTbsrO+qoauMmeATAkcJ6Gc2xCytEHDBv9mnHo0OPDNLji2bxaK5
 VGRFxyjn3v2dbBUyZpM8ohiiIHgf6rPjshly3po5XWJMQuceUTwSRVtsrBh6DTQQHTE0qVX5S1X
 HaY1aMlYdmDh5XMvpuTknE5IeWWPNOurZE5DX37nCcLXMzOTF2YJNZOlhcDia18Hh6+DeEi2xt7
 ueVtXKM6fKEQLSEkMq15zG9o/zDe9QEADwiBnlb1Etzb+PJhwX5VCRrqnHdYl6LGyCM/F6z8dDs
 fnPQMGQMhLS3dXiFsryT56zvCWm2p3cIPmCl5GhD9chrnVkFwrkqlBzBGUaLfoVMdLLXuec+wGU
 UhC/DfIEVwt57oAMQOhMuz33EYPOJ3UBARftI82HXQEWrXsXAF5zixVPkVZ2AYSzpePDAnrtEWd
 KFbfaYa1AYTy4G+rvUlkA8R3LEnSnkPQTUXcBzUN5nIxSiTlfxfzlUIizzqUcvGaX1H6FcyK9r/
 FA==
Received: from fli4l.lan.fli4l (p54a1bec0.dip0.t-ipconnect.de [84.161.190.192])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 92191A4C5633
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 22:01:33 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:54682)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZDvo-000000000dL-2ftw
 for buildroot@buildroot.org; Thu, 03 Dec 2026 21:01:33 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu,  3 Dec 2026 22:01:32 +0100
Message-ID: <20261203210132.93306-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/openvpn: security bump version to
 2.7.10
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/OpenVPN/openvpn/blob/v2.7.10/Changes.md

Fixes CVE-2026-142094, CVE-2026-135412 & CVE-2026-142125.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/852a53b25bc4d28470204e3ee922df07155b212f

 package/openvpn/openvpn.hash | 2 +-
 package/openvpn/openvpn.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/openvpn/openvpn.hash b/package/openvpn/openvpn.hash
index 0c4a73a59e..77cdb73f53 100644
--- a/package/openvpn/openvpn.hash
+++ b/package/openvpn/openvpn.hash
@@ -1,3 +1,3 @@
 # Locally calculated after checking signature
-sha256  c42a6ed892ddfe2d6e3317a5040f19bec5827564affb2fe3f2b3904a94daacb1  openvpn-2.7.9.tar.gz
+sha256  0584613ade97a5ab67bf3e7b99feaaf6a70d50f8a2600a66cc32ed2458d64d63  openvpn-2.7.10.tar.gz
 sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYRIGHT.GPL
diff --git a/package/openvpn/openvpn.mk b/package/openvpn/openvpn.mk
index 16f9b7201f..35f7df812c 100644
--- a/package/openvpn/openvpn.mk
+++ b/package/openvpn/openvpn.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-OPENVPN_VERSION = 2.7.9
+OPENVPN_VERSION = 2.7.10
 OPENVPN_SITE = https://swupdate.openvpn.net/community/releases
 OPENVPN_DEPENDENCIES = host-pkgconf libcap-ng
 OPENVPN_LICENSE = GPL-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
