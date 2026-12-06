Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D98606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q71foN5a
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8976405B2;
	Sun,  6 Dec 2026 18:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ffUv85gPbqSx; Sun,  6 Dec 2026 18:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1E70D405C5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583576;
	b=ZEiEkY+iKTt8hKRQR3kbgedgEgFVm5KCaGrVhf/RI8KkZy/2xVMq41Dh0CoztJSJjgW9
	 5DoFUyj05cdam53KBAuv0j1rPNwOHhqBrCvrM2hF1Grd+E/Y/zxsSB1d6Nb63ku6hAKfx
	 l2guzC5NfTn0wQMrV4CxCuGFXtfAbHB5RXKMrpNtGKpdEu4kvgFBARZ9mqewuMvId5VRK
	 xgvYEkKl2d/uve8kynBHOMBjrDTHwtCik6O33ElFKFglwBNJIWRLNB1S7CCesWSlDcJjU
	 HNm0G2Wz4w0IAS2bOw+A+czJIjpUMNaSr4xFSsQegjI4h6CvulmmCjDcHfSnkNzAd9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583576;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SLNNZfVzUCv/coLt/emKmsPrMVa8DFBaZwXMMPa+wXc=;
	b=duSjjXnZyA9CeoTOXSPX02q641/Nirs+ZhK2grxu+LfGvJ+Ap2Mzzma6itlfnB0MOQEA
	 MMb7kjrXCKNj6R8OTVMBDZ8FRJ2eL+sWIl2y1UhXv3C6HY5hWuOHjzDdpH/BsCUCibVuH
	 tNVZExKTDEzGjH46Uzrmw7i07qpVjDRHWUDekRwCdK/naKi+4ftJM0mry8HZnQCs2MWwx
	 jxZULdDipJXGkdwulTSIQWAqG8bzxnY6gIFQBEefBArUnkfhwM2nOZ6g5vXXh90zzyLxR
	 Gh8VnXZ5yL2JqkTlWSDoBeSAvJQvhDCQyLSI4ErLZaVQajxihKNH9LfFmcjeHV5dOZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583576;
	bh=SLNNZfVzUCv/coLt/emKmsPrMVa8DFBaZwXMMPa+wXc=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=q71foN5alE9fe7Z+bF1o1PSfenWR6mVug50dIQ5kPwspy6FQ6bahtpqfMfoMC0eRE
	 dsQh0wVpy7g0hyQLZDWMWqT9rrpAESyE1YsoAmktB3vupKJtIqt3/liWEvwOWvSquE
	 reiZ5y2KzLWodTJV0Zh179RPgCuCVJUnZRQhqmCMslzT60mrudg/s+bgQMYGLYSq3N
	 aeeJUrzv7g2ALSQ0AhUewT5FMFSKemCTY9I2yfPhO5KcxA7hk1aiKjIwDkrLVmEVnK
	 sA8g3FdM95VGclYPPP6cP2ehtPwcwn2yNuZ5uI7EWsQHNSQg2QGS7vXO3lvxnoS8Or
	 sz4S9CNeWHGlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E70D405C5;
	Sun,  6 Dec 2026 18:59:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A7D276B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:59:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 60B0F60613
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1fFWCUxcViOF for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED6FE6060B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ED6FE6060B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:59:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583569; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:E9vatgM1LROTJQD/o42+QdmvrTc6
 xI4dqmnFwrhzHHA1B1jo20J0kcu3VaGEnsHG+Q8e77jiXRki7l//lz97FjIH1rGIvcFJDw64DYB
 XzjLa6Ig3QrBIsXA0b9bUhW+KbFRmz3OZlBpz2MHv1rrwE+YjFd7YiafOqiS65g4AA4bYI9aHT2
 eLRc6PmfgmSt/b432z5e7kcqbgT3hGwgNMfBMaW8VYht6sppYj+l47S58TKvWgig7dfg0+vlH41
 r+RUtaFUUyG/8fLp242vcKNaIbIG3KcRcq8Ayl3xQxiuijfGk7+qZt3pGXXILfw3YF69LP37rYC
 rwvxUFftHebwjA==;
Message-Instance: m=1; h=sha256: g7v5VdFm33eJNQndXN1ZKHK7OxyiWuDxXODvrcqpxNA=:
 SxDGOR//P+AlGfvle+wmZzuwcQ7+7HTQsZYYLyQRfhM=, sha512:
 9QIWyGgHQRPbcjS2+pDpuiiKO4ZnB/aDBVpVgiWOieF2Dh+y+0ZvzwXZv2Wstyr19ssJhaii0BLjrqUfARFf4Q==:
 fQeRPYTT4lbP/FBpMAGvak8kHAfu9oxmXTO4VnKf0Jyk5fqG3mesil3wuM1jceFundWzGUxIMSY07VAy8uWDsw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mj8qj-1y3YOa226f-00akLg; Sun, 06
 Dec 2026 19:59:29 +0100
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 19:59:27 +0100
Message-ID: <20261206185927.371777-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:1bsD7LPzp8/qw4EZyCpDQAlPPnsERcgjhSinqr4KCTHZKqtAUho
 t4fSMw+hnA3DNVXNTtBbO1OOBowcjbCD44uOWwU2xKSQeBU6dt02HkBph1NbJX45GSa8uxX
 Xk12Z69Ch+3TcVbntsmZy/Y9H+S6hvWFnzCiEBv9OT+ZoIsrkc4wN4sCfNKxVSwbIASV20+
 PZ/q8OdNfYwBb00NO/yXg==
UI-OutboundReport: notjunk:1;M01:P0:JMwlu+vDjqA=;zbTe5PP21dQIm4v2F4L65YyOAF+
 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
Subject: [Buildroot] [PATCH v1] package/dhcpcd: bump version to 10.5.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Cc: John Stile <johns@msli.com>, Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 10.5.3 (for details see [1])

[1] https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.3

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/dhcpcd/dhcpcd.hash | 4 ++--
 package/dhcpcd/dhcpcd.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/dhcpcd/dhcpcd.hash b/package/dhcpcd/dhcpcd.hash
index 508189a8d8..29cd6b9a02 100644
--- a/package/dhcpcd/dhcpcd.hash
+++ b/package/dhcpcd/dhcpcd.hash
@@ -1,4 +1,4 @@
-# sha256 from https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.2
-sha256  3e476657fdb6eeb38b277da3a48d0ac0113ecce5858ebdcddff2b629faed52b4  dhcpcd-10.5.2.tar.xz
+# sha256 from https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.3
+sha256  d6ed68a8ab4abe8759c5ec35545d2b3e4abbb9bf3c184d2c7a88eb4cac887fe1  dhcpcd-10.5.3.tar.xz
 # Locally calculated
 sha256  3aeab006b01c1573b42d4440d7edad0adfe61ad05848ca82e02e745424a2b4fa  LICENSE
diff --git a/package/dhcpcd/dhcpcd.mk b/package/dhcpcd/dhcpcd.mk
index 4400c684a6..b81dc032c6 100644
--- a/package/dhcpcd/dhcpcd.mk
+++ b/package/dhcpcd/dhcpcd.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DHCPCD_VERSION = 10.5.2
+DHCPCD_VERSION = 10.5.3
 DHCPCD_SOURCE = dhcpcd-$(DHCPCD_VERSION).tar.xz
 DHCPCD_SITE = https://github.com/NetworkConfiguration/dhcpcd/releases/download/v$(DHCPCD_VERSION)
 DHCPCD_DEPENDENCIES = host-pkgconf
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
