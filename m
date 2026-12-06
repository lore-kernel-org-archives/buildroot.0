Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3CC606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A8BA11i7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB0588102F;
	Sun,  6 Dec 2026 18:52:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l1_W5zonta0w; Sun,  6 Dec 2026 18:52:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF83D80F7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583161;
	b=NcKCHy/ZcFKpp+TflSsz6MeW9uHQqblaWzndRoAkrh7SA41pqByUphsjTN7qrGzO388Q
	 1DJNeLAEL6DRkv6pcpjn1xT/CLD9qY7AzeLpYsMq70O3FX+Huev5KSa1ltbcYgMHugf9K
	 ORXUlDfNX2/Qe8yeWQVxQC9J1C8dbcS0KnurS2NA8qzyzhUUIHccmn0nbaaAABoV4YbC+
	 XFxi4xpjjlZAguDfCYdSOqJbxp4xC0yhOPccPAtWnODqbKPvQVhEdSaaqvxFZchf+ARRV
	 bcC15BdieziLq3cEj4o7QihzKUMeTWRkHkExndv00V/QuxVNJKqc5jF//gTBsF7z6TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583161;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=rq8v+d+6+C8YwZ1gY0Y9t6PQ8cymmc5QCd09XVLaKdg=;
	b=Uh5BHNhKsTn4596PttAb9UM53hVksgZI5LIOX1VIRWnpifkiVfMllJ3oWIdi/lHV2xHs
	 zeWAWhNiPqj6GD3bFDxAr30cHAcyVA7zLfGkDUwAcA9Iu5S5sPu24x6bZCb9ovkvbdFWP
	 IFf25vm3KmYo5P+9JXSHQxaxQop8hmcDaI/0INpRkb2NIFEyhSwUoBXxwVmBDcd2WwGdl
	 xE3dFDsPAjcyDBosLl8kgqaKG4MzaES2QNgY9pQRYa0ydRCyOTJiovwELmT2xxLH6NYqU
	 NOI7RHKbWAcvIMpXGTNef7IZ3j3y5xTWCyQbHHgOYJDx6VyhOVYeFr54BdtwxDc1Fbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583161;
	bh=rq8v+d+6+C8YwZ1gY0Y9t6PQ8cymmc5QCd09XVLaKdg=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=A8BA11i7cxAZGU1pDiUBQwRrr4ya27zPDRAAe2Srk/oXm6Vv9pR3L/iyxtT4qnc65
	 k0YOzYVktFnZgqK6XTSUkfwtmgrbIQMfS3P6hiouqVWUxL5U+QxpwKt45MXWnEsiB4
	 uCgfEjMf705uPGI+tMA5Sr1bCRmzaopjg85MuWduBWRYhqURxAnqY428I/5m19ish9
	 cxh8pTzYgY8mkjuIT0MzG5S5rHwj1lvnXyhUYH/KP3bbtWC2lcehs3fLCKDw2VZIZl
	 RzqMeujh2X1X186vnlACi8vgH7vPVZ0JIJhLipJZWGmudbfbmeMaxASHf8RPuojxb/
	 kv+zFp56tOiRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF83D80F7E;
	Sun,  6 Dec 2026 18:52:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EA44931F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:52:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E79A86061C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:52:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 47FuQgrzy4PW for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:52:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C916560613
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C916560613
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:52:34 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583150; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:q2yM9IWEclDZ3zMn0VVOmetrkys8
 CvZuH/tKIly0USW1pfHq1gjLO2M+PS+Tz4h5wL/Cl76O4+fg1iioDN3yLF+Q56rX8jziCoZhb2K
 JxSqoEVdC9KaUBTGw80NHxxglZ17rZhbEP2F8iekmjqGCdVcE+kmI7R1+GlOUw4xdofLbiRem8b
 +H7+hawMQEHl61bD0FvM64yGCoOlh5mk4YE0ZagD2OO0ErBJGdw5OWEZEfb41oE5A9Ip5N9KJBg
 hz8MXiDlQi9fNbaXvqnL/OhtDsYHAG+pnN/szWvQiXWoFr3liNqv6hJ1TXSdN16Fmf2i6K2k893
 Oqp8zz0MwyBSYg==;
Message-Instance: m=1; h=sha256: Qm49OHofVRQvxEIczi411QK4+7ST+q2tpn5N09oQ+Hw=:
 9752B9D2kYSLDaZKXiVfmXaQzRDQK1uiZRGN7sSxOqs=, sha512:
 q+uPg+YN4ijASSqCEq6cHCAkpziA+Hy3rRvRan4HLPa+xneElP6K7cTf67/B/sMESrKL7XNAA1IOFLJDsepCpg==:
 vpZr+syD4kQ/bHdHlGzsGnCqT6VE2qe8yY2a9DPV0j0wPl15VPaFXmSNmu0FP/xuzXdD+nfP2se7vsZ+1IU5sg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M6DWi-1xY5UU2Lmq-002FWO; Sun, 06
 Dec 2026 19:52:30 +0100
To: buildroot@buildroot.org
Cc: Peter Seiderer <ps.report@gmx.net>
Date: Sun,  6 Dec 2026 19:52:28 +0100
Message-ID: <20261206185228.366739-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:KMMxiwTmua5R3jLgj9uMFb+y/5dGgPiXusdXE5yhFJ2qCW1nnq+
 aUqJsDRrY3pWuG7UUdoZ0NbgjvRL/E6X/RjSwdRWxGiYYb3uZOkBFOlmy6CrP+rXIgZQbzJ
 tJfX1GwIbmI51cFeBZxreJl6kfT+EF3qKR+n2as/eZnJztO+yC0Lbzyl+m/dbDFDGin4cNW
 S/tiz0LzPVkUbAIabsF2g==
UI-OutboundReport: notjunk:1;M01:P0:S8a/wWqldsQ=;QcIXVENQtiQBz+FuLhg/nCZxFI2
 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
 iCjaVLc5Nc+hhpmccUMxb7cPr9JSfSk2k
Subject: [Buildroot] [PATCH v4] package/nghttp2: bump version to 1.71.1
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 1.71.1 (for details see [1])

[1] https://github.com/nghttp2/nghttp2/releases/tag/v1.71.0

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/nghttp2/nghttp2.hash | 2 +-
 package/nghttp2/nghttp2.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/nghttp2/nghttp2.hash b/package/nghttp2/nghttp2.hash
index f77eb6a67a..76c19fc68e 100644
--- a/package/nghttp2/nghttp2.hash
+++ b/package/nghttp2/nghttp2.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  e05cb1388eaca3830aded4ccf20044b6e1ac1a61411dcca11b0437c4285c8bc2  nghttp2-1.70.0.tar.xz
+sha256  c0f55121d88650e4b9227aec28cebaf664d2417ca60fe70be0f8d38829f52116  nghttp2-1.71.0.tar.xz
 sha256  6b94f3abc1aabd0c72a7c7d92a77f79dda7c8a0cb3df839a97890b4116a2de2a  COPYING
diff --git a/package/nghttp2/nghttp2.mk b/package/nghttp2/nghttp2.mk
index 7d02877561..a9e0b35afe 100644
--- a/package/nghttp2/nghttp2.mk
+++ b/package/nghttp2/nghttp2.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-NGHTTP2_VERSION = 1.70.0
+NGHTTP2_VERSION = 1.71.0
 NGHTTP2_SOURCE =  nghttp2-$(NGHTTP2_VERSION).tar.xz
 NGHTTP2_SITE = https://github.com/nghttp2/nghttp2/releases/download/v$(NGHTTP2_VERSION)
 NGHTTP2_LICENSE = MIT
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
