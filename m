Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEB5606A69C
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 18:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S9le3Vc6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D55C81F54;
	Wed,  2 Dec 2026 18:39:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ISH1wddvH_qQ; Wed,  2 Dec 2026 18:39:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 80A3B82305
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796236742;
	b=Kjx7PahWI7AaBJ0AWBTZVcSzDRskrTyTJ2HK5Qydt4udQHnVwbspgyFwC/RuS8OOdraH
	 w7Z5+6sDyWWj7n7XgK/yDKiaYQ/vOHENWbUlVHfvOkbjjIJ/mIPuvgu773yhreHxdOxUT
	 S/vRFwEh0amO/UujBkTX9W464wq0mXga1ZtoYydySrKW39x2v8SVuJpNjpSoQagx/VPOl
	 w8GEZDTesP8uw2Wx6jJ66QRzNlnISBV1VanIx+Veh/UXfqVTMm1P2HYcv5vUd1zlmUALk
	 E3mw8gas7kicY1h4NhN8tXhwrJks+7ibeV/xN/1dpXw8fApQQGLbdMarMseX+o4umtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796236742;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+Tl7lKyltTrt3P67BN604N+vSWaaraA+FGKHmte+N90=;
	b=NObwAwIlPSKedTN527FZtPnAc+7hM5BDDR1bmIRgM83Dw+2XoqqgPH1ZVFi7vQ63EIOl
	 e0Blml5O7yXbsO96NU6vlXBA6Kftj1JtyG1soXTwkoujNSkoe2USoK5mGshMMMA5g/uUq
	 9Z3J6E+dzoi41KUxp0ZSwAu9j7+OdbpPuqijK4ZqGDqA9VwmrUnpNXb4aa0SL+H2JpgQX
	 jJoca+vnoY8O1m2wQzZDLhyYFjI1PlEbq52VLtF19vu5xGqvofLu0FpTWFQ75IUmeX6JS
	 TY+EQhSpOwhBTQXbjZY/02HL6Ozm0I+orZMCyfxOJqbSVdWvUdXVygqscmKBNmqfBuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796236742;
	bh=+Tl7lKyltTrt3P67BN604N+vSWaaraA+FGKHmte+N90=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=S9le3Vc633sq8eM8p7BGcr0jMXoUx7U+xtpgGiKs7JBBFoZyukB/Ff+TnTQh2rCD9
	 9X+Y47d7uSpqTwH4lCQA2QBnRde9lzCQL/232M4QpUEdWv0wId7cIu+z8Bdt1oblPy
	 QXPWfu3vvE2pbSSYZMN0nzJMtOz/PDY2EOtD8+joeU2ywtcLn3pOpP+6pKhcrtQHOz
	 2mqcv0KJDhD0LJZyTqz7TzSmQZ8X965unqs5rK0jiVFlmCk7IeHfl5FtYWssA/qLoI
	 3ohDrKe9ERBe1p+MDRQiHXY5IxQ+yCVhJbCVfY2XgfCpR5iCyw+yVdD9OCamabilaV
	 pbFSlMrg+Pmeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 80A3B82305;
	Wed,  2 Dec 2026 18:39:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFF24158
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 18:39:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 95F28605CC
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 18:39:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1-v8xiLy5sWi for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 18:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 88CE660671
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 88CE660671
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 18:38:57 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796236735; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:qaIPbw8z3r7epCril7Sd3yf3Hl1U
 SXhAr+9DjVfYkLa0e85Xqpz1GUsBP+GQvDWS2dIoAAzdwK2R6jjurnV+W2j3e0+2/ZReKd4WzdD
 9BKX3mNdLB7dLIiPDN38OBwxeT4ajK2Fb5sMUUD/4x0mMLMtNjY4FsgS0A/kt8rgkVEhfaMPyUy
 lm7/HXYBnRCYbf6aTPmGWuhLJdkpToViSWLkm5vp5nb+lk5yJy6D2w+y+iH17CsMsw+TBaxbC3o
 YV0px0rbq0OTmkSxMaVqnQ6YXvwJJJ0INFxum/cHfw0N2gRsJMoEpTcu9wbMqtmmMkq3XFlrQe7
 XiRISiTHpP6aiQ==;
Message-Instance: m=1; h=sha256: 4BHEoWwkynMl0P5wNBtmyo99smM3fI1M7XkJpCP2gPk=:
 PsGWnYndr/rIXnbCaBUPsIMhAqODJ83bNsn7/QbAimA=, sha512:
 5DC+8mg215fyDH5O4vGFmHDAAcuiqUrEJWJoV+qz0o4i6tokLo/mFF2AxED38e+WStimnjp2O1JqQ1Y85YDnng==:
 pIrAst4Ak1Jp+YZkuNDkz/ZAnQ5ROnpY8/ggGi3VPoJV3wg0ay4zFmgTMinxwYx8kveh1PxLgRPc2YBux8KTPg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mzyya-1yMxIp0vGI-017GmE; Wed, 02
 Dec 2026 19:38:53 +0100
To: buildroot@buildroot.org
Date: Wed,  2 Dec 2026 19:38:37 +0100
Message-ID: <20261202183837.367456-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:G+yHDLJO81Ny5iatgMCEHso6W1KR19r5Il5PqUq7ZwIelanrASD
 z0bviwqtmt67bUIjkj8pDq2qy1VoaXyeov/DVYWaWLefxDURPLnU8u0UTBDYmlsXron7eDo
 0wvUduavr71Zs42XwkXP9kvco81ROqwBf1XgegRyh6txVwByi5Frn1R5mueszlkK0YPybem
 4+9TRYLbGugAA6LjNaiYw==
UI-OutboundReport: notjunk:1;M01:P0:HYjLWJBdKzs=;IyccqH7KtzgirPFdooPDnPHc013
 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
 OL3ovRfm+FibdfoFzeSdNXQSwa5xjQdFi
Subject: [Buildroot] [PATCH 1/1] package/python-tpm2-pytss: remove obsolete
 select for python-pyyaml
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>, Romain Naour <romain.naour@gmail.com>,
 "Fiona Klute \(othermo GmbH\)" <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

The dependency on pyyaml was removed in 3.0.0, see (first commit
removed the declared dependency, the second a left-over import in
src/tpm2_pytss/encoding.py):
https://github.com/tpm2-software/tpm2-pytss/commit/66acdbd76abbb666f7d9f80b63dbaca96002eb31
https://github.com/tpm2-software/tpm2-pytss/commit/7c6b0ee2956ada3315207a3efe66cfe5831e8d9c

Fixes: ef347d2bd156e7b6cdd984dd7b3d888cf78f8e5a ("package/python-tpm2-pytss: bump to version 3.0.0")

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
 package/python-tpm2-pytss/Config.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/package/python-tpm2-pytss/Config.in b/package/python-tpm2-pytss/Config.in
index f95b435912..2da250dc78 100644
--- a/package/python-tpm2-pytss/Config.in
+++ b/package/python-tpm2-pytss/Config.in
@@ -5,7 +5,6 @@ config BR2_PACKAGE_PYTHON_TPM2_PYTSS
 	select BR2_PACKAGE_PYTHON_CFFI # runtime
 	select BR2_PACKAGE_PYTHON_CRYPTOGRAPHY # runtime
 	select BR2_PACKAGE_PYTHON_PACKAGING # runtime
-	select BR2_PACKAGE_PYTHON_PYYAML # runtime
 	select BR2_PACKAGE_TPM2_TSS
 	help
 	  TPM 2.0 TSS Bindings for Python.
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
