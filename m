Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C30E606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q/ypzs8t
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A3B4405CB;
	Mon, 30 Nov 2026 09:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AsWCbk7vAFPJ; Mon, 30 Nov 2026 09:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45B59405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796029844;
	b=jAn/IwKI2o329ckS6FkGDf0Rv0/fg/WD0IQx99PUQom6K4520aNPE/8KwBtPaVclckDe
	 yGB7yZ6+u/wfXTazlrfLcxLCPWzHsyWiRsK8T33M6rFh7yIZziGTCWwHc6X7JKgbBLAI4
	 n0Q+VZnEJvDHKJFw6Rw4MGTHU+KaTcDlzzteeiklWiH9XxDq7KvlO4O5Y3WumcDnlYd0P
	 mHVPJCpPNoOL0Wg18B5yT0nAlYf++S36Nf55sMPjFgP1qEiYgBU5BuxibTbSW7/8AgdNX
	 Ta1rXbOKoytWJpt6r4ZNcrTy4KKXCc6qQKCWRmc2lv03UC++l3oVDA+yAWYdCO+vWig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796029844;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Received:To:CC:Date:Message-ID:X-Mailer:
	 MIME-Version:X-C2ProcessedOrg:
	 X-CrossPremisesHeadersFilteredBySendConnector:
	 X-OrganizationHeadersPreserved:X-Df-Sender:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dHfWnBSsdamvk4IM1jaEVyh9bcYiW1cJZTMKxgmMHDo=;
	b=sIeMg/5Z/TX7dts+8lPJssIxWIwdv+0pmt6Pru+N65ps7JsXI5hNDV0HGZvXYqcX33uC
	 GA9jc2U0s81e6W8X2JiG+FEHJgU5HTw/gDlLF32dA3EjnyklCgGrzOTAYJTJUubI76slG
	 lxhALTh8T/f0mmACNm52kvUx2VyDl/v2tumQ349ixf0NSYLSjvF/z2Ougj16jzj0gtqVv
	 sTKqBb4pOlDHutZLGoXhjO1uSBIFiuH1fj58wD7gmWqvv92lpSqYxuTk54o5wQs5nt+Hv
	 1DOaJROmbaZ5ZBffT19PeQGEtoG5FFjBhwunkanD/qtANibRbrP+BjF84SaQxVHCCjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796029844;
	bh=dHfWnBSsdamvk4IM1jaEVyh9bcYiW1cJZTMKxgmMHDo=;
	h=To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Q/ypzs8t/8QnEQuGfHgwgUVnGEz3Jh812WLyq25OcxBrdNjlyWIM93Yiyh2svwcpy
	 vHo8iew4auplKLm16t5BjsOL/x6ngI1TUapCjBBR4N1EG4/DKesHNgIUGGasRWCfsp
	 aDPNETloQtNFSiqh8YWpegco/HFF2dVcC/pr7OxvpJ5Oa0njiaazbxtLw6sgOMIeew
	 ttpElnRbILoeAyRSrt+ItfQaDwyZ/Cz/micpnob8NyprWXSsyB/ZKAywYagkZkjXFW
	 9dAFqjjnuVhS1w2FpMzMKoAfg/ygqIyR/FoiitoJCzaNUVlW2r4vjwYFbKBY/tDOnh
	 NaWhMacPcGYAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45B59405AB;
	Mon, 30 Nov 2026 09:10:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 01537A11
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:10:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DC8BE6067E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1u-xuaxC0ztj for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9596460677
X-Greylist: delayed 147 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 30 Nov 2026 09:10:41 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.67.31.39;
 helo=smtprelay01.ispgateway.de; envelope-from=mf@go-sys.de;
 receiver=<UNKNOWN> 
Received: from smtprelay01.ispgateway.de (smtprelay01.ispgateway.de
 [80.67.31.39])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9596460677
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:10:41 +0000 (UTC)
Received: from [80.128.11.17] (helo=mail.go-sys.de)
 by smtprelay01.ispgateway.de with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.99.1)
 (envelope-from <mf@go-sys.de>) id 1xXxMo-000000005VQ-1bog
 for buildroot@buildroot.org; Mon, 30 Nov 2026 10:08:10 +0100
Received: from mail.go-sys.de (192.168.1.9) by mail.go-sys.de (192.168.1.9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 30 Nov
 2026 10:08:10 +0100
Received: from go-sys.de (192.168.1.131) by mail.go-sys.de (192.168.1.9) with
 Microsoft SMTP Server id 15.1.2507.61 via Frontend Transport;
 Mon, 30 Nov 2026 10:08:10 +0100
To: <buildroot@buildroot.org>
CC: Michael Fischer <mf@go-sys.de>
Date: Mon, 30 Nov 2026 10:08:08 +0100
Message-ID: <20261130090808.18549-1-mf@go-sys.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-C2ProcessedOrg: 5fa85167-cd6f-46be-bafe-19070fe3dac3
X-CrossPremisesHeadersFilteredBySendConnector: mail.go-sys.de
X-OrganizationHeadersPreserved: mail.go-sys.de
X-Df-Sender: c21hcnRob3N0QGdvLXN5cy5kZQ==
Subject: [Buildroot] [PATCH] package/sdl3: bump version to 3.4.20
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Fischer via buildroot <buildroot@buildroot.org>
Reply-To: Michael Fischer <mf@go-sys.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stable bugfix release:
https://github.com/libsdl-org/SDL/releases/tag/release-3.4.20

Signed-off-by: Michael Fischer <mf@go-sys.de>
---
 package/sdl3/sdl3.hash | 4 ++--
 package/sdl3/sdl3.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/sdl3/sdl3.hash b/package/sdl3/sdl3.hash
index e7a5eb38c3..0be64559eb 100644
--- a/package/sdl3/sdl3.hash
+++ b/package/sdl3/sdl3.hash
@@ -1,5 +1,5 @@
 # Locally calculated after checking
-# https://www.libsdl.org/release/SDL3-3.4.16.tar.gz.sig
-sha256  7322236cd12090c3eb40b9728be4d49c76f66ad17d04369584d4ecad5cf77c68  SDL3-3.4.16.tar.gz
+# https://www.libsdl.org/release/SDL3-3.4.20.tar.gz.sig
+sha256  f3bb06f55bed9557227a700af2ea62e49497ebdf58037732a731a5fb3ef8581f  SDL3-3.4.20.tar.gz
 # Locally calculated
 sha256  1c040b8271b37e5076359f8fd54240e371114112924d2df81ef87c7d6a1dfdfd  LICENSE.txt
diff --git a/package/sdl3/sdl3.mk b/package/sdl3/sdl3.mk
index 861714385f..164e5867a6 100644
--- a/package/sdl3/sdl3.mk
+++ b/package/sdl3/sdl3.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SDL3_VERSION = 3.4.16
+SDL3_VERSION = 3.4.20
 SDL3_SOURCE = SDL3-$(SDL3_VERSION).tar.gz
 SDL3_SITE = http://www.libsdl.org/release
 SDL3_LICENSE = Zlib
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
