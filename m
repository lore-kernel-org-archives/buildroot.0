Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D707606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LTcUTg/t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=VkQUMl+g
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B90A60663;
	Thu, 31 Dec 2026 08:24:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pSIDjn751qxK; Thu, 31 Dec 2026 08:24:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 52EFA60666
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705451;
	b=NBLM4vHYUFnTjQeMCohp5mxqVLfYnWoyQmQr6uzJxRgbZcefzSbFAZ7KDw07IT3sMR7i
	 gehoO81/5FC2Urf66vN5bbX5HPNdStQ1SadbMvWcyXM0x2OHE2mZLERJXTVn9LnSQLuKd
	 2dnKG/BRN01eA3sxajN+y3XdBT2I7ZNBdVhAVyNvUNsXL+K/K4CVqunp09X5oJai3hh32
	 CCK8a7hs6B+Zcnc1S+dV9vETR0x9ONJulVx4tSJ5ssbOau9Y5SjrE56aC1oGiQp/vIE+r
	 /uD7eJTad/Ht142Aa+ktLp6N+KX1LLQGUfQoubsn0A1lBH//cNcgNY4T9GD1npIAXbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4hyFQ7ZXEeEFoBLHsShVAiaxvoG8/eAQh+1+8/mBiq8=;
	b=Bdo03tFdyIgHP4wAeOV6Mi/5r8AgROIocW0+dbYIX/UpMOQ/DTElAv5QuS7b1hpvoese
	 hQHiuyqN1r2kOT1sDUHxYGJicwo8ML4v8xVqL6Iq4gZVpWvmX6jb+8SMPS/C344ZyUhsk
	 yz3Obqq1QNWZbcdf1CZxdwKjlyyBbf0eWxpKAbY0L4VKI5LAg1UAL0IqdcU4xWtRk97gZ
	 EkG1WqhTLLHu6DkuVIAVjplSc7ooDYKGs80EUcXrkIPvQubl7hwCWsYQ0q8n6/UOhcnvl
	 5rPxQ1jmcSIzZzWAxlzIjMai26esr0FfObdPn64Czddpu9jKWaZwEIbXQ8hx/jCZ/MQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705451;
	bh=4hyFQ7ZXEeEFoBLHsShVAiaxvoG8/eAQh+1+8/mBiq8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LTcUTg/tx+Sv5ADv75/EDlVTDHT7xJk/XQOM8h9XPVciYYnLcb3w9tGtWThO9Sxd5
	 ayVjKik3YvSYFlfpeOI22Qh+HrvO/CW/Ro/VAgaU2MB3hjVh1PsGqN47T+eqSKGmqF
	 XeSNZUGgVZpBnXYzkLLUpS6/n17FlpWT4MFC6BEeXI2ES+1JLB+AcaR2x/m7Q4o8sE
	 +4PVLxkcSSOsQ2Tx4aj/+xKNcvzYAlB0mwCfh9ea9IJpVJEfO/hA1OmJnGAlCUEEy6
	 mnft6110NwklA03o1x6RJsDPQFFahCquLpzd16/Bs+ojrSdtcj6yi2T/Jz8ZCJjgUn
	 o7KyfCnHwKKNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52EFA60666;
	Thu, 31 Dec 2026 08:24:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9046F2DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8100740042
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id unkuC7s7VU88 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 26518400A7
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=VkQUMl+g
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 26518400A7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705432;
 bh=HlhIKjSOYMPVrMAldqCae8RHhjr8k1Ub8fc+KWTFdVM=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=VkQUMl+gGUq33k5XFEd3BUla+xu7NFEkwo/zIOHxJPP+1FPKM77QOXP7jhV8zATl/
 TIJ0JvOomdpEokSKGCrRo1AYMSbOXqQYnB0IO1GIjo6vNWvO1uRjFSS7OdRHSczvKD
 ecTMg2RXLQ/UmBs1V+sqzqX32y3FWiFuu19OtBgvBbslZ49S0W6gmX/u0Cf13ioaoW
 IeTde6KKJt/+goyUXh7vbAyLdYPaUO+d1C0DwrX4mVWg7cPSDKPSgYNX7MYvFO/rzu
 Y0aFHPSp0hXjd70sRX2qyHvahH0smQ4a+qdorU95E8T8tc+rkRb/TmnuWxqjdQNUgm
 yyFKbcl1yVHvw==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 MyFqrwYx/2D56X52ZmHJAfA87OpwL39o6ya7CSrWUJznC/Md0rjfMLqCglMxP9plM2P79mAMUPe
 dnt5ly9mkUl/ypjbpeoMTg4VZWPrjDo+hFwpBxsEfA2mMYgh2nx5KzAo3g1DldeMKIXhrkZJ9Jl
 88CessrFAsnwZbLq1vq+CkS3urohMh+Mc67bHhHmzoVUMaFo0Io7/WIIRy79U6JqubPJnOwfcdi
 kKuUvP9oPewpZQE3M/QF6OWpAGJ9b9reGRxUcNeZkjK/XDJrLIDyYGqnuEz0hesz94PTCa3+Ztp
 mFwVq67MxHlkgOId18N8mCpRnE8iItON9DSEaiErJhAOLJZXtNLwv7H8sH2PUQ35Z2H0qx/DRxD
 ozym7QRXIKcQMnoIjvAqLqQW+Vwf1t1EM4cNqW2o1oARzsjAfqONO6KMiMQkbCqHJGLNIxqvEKl
 E4vyjm+mI36F5inM7z9AQtdswALKoDc+nEndV8fXOqJ4Mm2x0wHJAIpnv/mLpBxQOM7f2ZpcZ5X
 5xBBTgAyc4Kc2fkFA8ibDxBn8nnsy68NCvp1wDSGjNRFwhoO2qQj07La4xNRVmmCPeFTGo/CgxM
 zUVlcw==
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id C15DCA4C0199
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:23:52 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:52348)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBRw-000000002OS-0yTu
 for buildroot@buildroot.org; Thu, 31 Dec 2026 09:23:52 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 09:23:49 +0100
Message-ID: <20261231082352.1181326-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231082352.1181326-1-bernd@kuhls.net>
References: <20261231082352.1181326-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 2/5] package/kodi-pvr-dvbviewer: bump version to
 22.4.0-Piers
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/kodi-pvr/pvr.dvbviewer/blob/22.4.0-Piers/pvr.dvbviewer/changelog.txt

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.hash | 2 +-
 package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.hash b/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.hash
index 73bd0e1c49..935acf7feb 100644
--- a/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.hash
+++ b/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  962c47a949377bf22f45b8af4c271fef409971ff06e24db1bfc379ada84cf7b2  kodi-pvr-dvbviewer-22.3.2-Piers.tar.gz
+sha256  850dd750052ca46088840bde21eb6fba83a41ac403b2191bb1e5fd8d3c6ceed2  kodi-pvr-dvbviewer-22.4.0-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.mk b/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.mk
index 03fbac7f31..5a15a8bfd5 100644
--- a/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.mk
+++ b/package/kodi-pvr-dvbviewer/kodi-pvr-dvbviewer.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_DVBVIEWER_VERSION = 22.3.2-Piers
+KODI_PVR_DVBVIEWER_VERSION = 22.4.0-Piers
 KODI_PVR_DVBVIEWER_SITE = $(call github,kodi-pvr,pvr.dvbviewer,$(KODI_PVR_DVBVIEWER_VERSION))
 KODI_PVR_DVBVIEWER_LICENSE = GPL-2.0+
 KODI_PVR_DVBVIEWER_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
