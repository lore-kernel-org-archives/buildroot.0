Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E477606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 10:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H5T1FVBZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=RGHZk3JU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A8D540A56;
	Fri,  1 Jan 2027 10:36:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJiIPZategsd; Fri,  1 Jan 2027 10:36:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A902F40781
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798799777;
	b=Ux9l3JCIYpKRYTcTGxHccJkuPmJ4I63zqfww6NZAHankoBjOe3WKqhvCSC6ipAsUieYe
	 6kYDUoA87bwMK5l5pLRfcXjwDjpcHCZiEVOf9GDQaDAKA7IY4ewwz7AmDLv/8QfZzobuZ
	 FDfxobD87pWyK0x1pusu5gjHFb0aaXCTz3CjajUM7F/SYHtbuTJC6V+FJwhtSO8mQbdfd
	 eXc5zosaj7LuboB6g3fgmo7J/CAJ9qq/J9Wdg8KozjNR7VlvAV8Ixi1qp91NGHw4aP0j9
	 qAaO1Pv/zhz7CHcZTnRodKJor2HszpoJWzj+TdUAaY0gE7uZQuPifejg5QCGo3BdRQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798799777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NWaqj2/nkb6q9JvOeTUxZQ1sW3Jy/zsOnoU55P7cfso=;
	b=Gtm/epKgTSCxXmnK7UHCpCphnRyeaGOGDwDF/4Reurdl0KWaT4X/55pRSjn4qI9LaeQ+
	 2pef1mS4PZQBhX8hTcptqlt3qQt0iGCTcx3/UtTTIbAwYogWZfPWrvaH2tpOO1zQPODt9
	 MECCUi4jxOKNn8x23gSf8EckKQAslrFkbQTUh8pEoXN0aCGn0pS/xA89CelVIoemnbz06
	 DXBP80J5XtWHCyw7Baqh5oGs5RmTgiUwgruyMInFXcJjPP7z319ADZy8woLMCj3g6rJuc
	 p+yy4KvnXtxEgoxEJyWz0MlBZnPRlzPvprvWDGMCUdyWGkZ3v/15us8MeAbf7f0W/ww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798799777;
	bh=NWaqj2/nkb6q9JvOeTUxZQ1sW3Jy/zsOnoU55P7cfso=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=H5T1FVBZA2qc8CtT2nvDpemyoezOzCVURkGMaQ9SPSIZOr7TSyZECSI5juaMTxatC
	 hTp5sUiGejK6xQosUPnHywS5tVd8UJPNIJ4MBmXzY0T6GbB9w2eKpve4lMcfBwLLzm
	 N6Vmxc+cyoV3XkvG6YAhGuhh9dRZ4+yXvUDZ0J25RBIHjkIiNbRzhzk1NGeOyOSu3t
	 n2AwtZc5L4HsJLs81hNJFkxg+ak35VkuOxRKt7Ok/TCS4jajlilovX2M4jhIbDC4Bb
	 /QsnGNUxFV0FersvMxuD0oT2E7mDKfTfg/m4oIB3ZA8tnWafgtz96LweRj9I7gRiqD
	 DxIexrjahKdeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A902F40781;
	Fri,  1 Jan 2027 10:36:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BC9CE2E
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:36:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 617E860877
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:36:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sWajdx3WD9aK for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 10:36:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 87A446068A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=RGHZk3JU
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 87A446068A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798799772;
 bh=UtDVruHYGwVNoWLpflb6IYcyBTpR1XRurqJ1U9Bmi4o=;
 h=From:To:Subject:Date:From;
 b=RGHZk3JUt8ocJhllQYV3OW5gcUC5kL3SDZxFrIkjeDAiT0zluhCFFuR7gbN4CzdiR
 /1Oi/nVES4Ghc5oLGYFL1pTKUBibA0ltnGrfOCKXiDUMJwL86RkuqzlmZS2JjvXapE
 74w+N63VZ13fp0oOky2bnuyFJltOHi5w2yc0a0uELOGvg4sg+Hx7X4G/neqekOEtz2
 +psO30NZYsv7r/T8Q3wK3tljKyKD7OcJGQDO14IJXc12a9pPQWV92QUoeFIk4sxJJ9
 A8MRQGtON3Gq7ZD7sRdixN/nqBhrBYwCT/TvDqtE0UGmmFFPXNdjYOaFFC0apn1p5E
 vT+g2SX1ZObGg==
X-KAS-Sym: v3:f51bdf72230551df:JFQdWxibjfffMaeSZm3Yp1B6ntdi7G/nHxaxIWnBr3uxR
 wV14GOh33FQ+/YoL0LWiWNA5O1LcXBQPXghF96afsOs6S2Wp0jRofkAfd9IlvGU7Nh/kIp5KCpt
 Yq4BiM+2KLXEQJLSNhFkm+F3Gngy0OIhEXtiSmkuk1kKcIi3gQ0vknihl/TF2y6zVSJleJZmEUd
 0CClf6zMOsCKNKCEsZkLMNHGT8kd2Y0ZyRB8aGtJ+K/WcCuv1Mer5dKr4Awzb+Knbe2nffMbfbG
 nSjLuRmQtdU3wziezcG1gu7c7SxKefVHSijo/cETNmoRLvl48gFE6jeTwdlbCiu+d219dDvQ==:
 O/krN4I1Rq8tIgoLhdrp4bqDY9IE9/YTMnc2oNUTBse909yJuCS90dLa/isEfIgIW+mddMLDI1y
 RRVvLfljilbDLXqKPIk8v0cCgw203ZXmdfrI70dGXmi2MPzpbEk9Qkez4jiD/X3HZjQ+kwaOd5G
 0iBxwm4IaD4etc8OvFeDROKVLShJFMvqXHrU6XbwPZqMj1pd9HXzL66RqkhFPB+1PX1IQUz5OLm
 qoE8W32Nf4jTYguWz9tVCidsOgXsAZ1oui0SBSG6dPVSg7Mjwmdago1gDefoSbM/+C+WLW+wLXG
 i4iz2PfHauJbh/gMIwjk6I8+He+PiVe/qv4Py4xWPzKllnqKmDcvtBDMCwqvPGMbFJ/WFg4DGPz
 GhBtO+MCO+IIMkTNBAqhnzZaO/96/eEx9zhJC+PQB3vVlCnT4O/rwWvLWKlIBDM2PKsnRSmlfOU
 ZqQzM13sBQduXiv9+CD6lo7mZzjGdswzT+7C61O/WInNhMtjJTIM+Hc/VaHvAz6oJ3IubvGEI30
 Hv0+I3gi18PEB457XmWn8MA0XEXEox56Pff9mSG/jvJHNm9gGHaOTorUyxujB4LU2EtDisatHUH
 ZvXqQQ==
Received: from fli4l.lan.fli4l (p5b3a0c84.dip0.t-ipconnect.de [91.58.12.132])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id D6917A4C310A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:36:12 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:35200)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjZzY-0000000013t-2Vkt
 for buildroot@buildroot.org; Fri, 01 Jan 2027 11:36:12 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 11:36:12 +0100
Message-ID: <20270101103612.3084409-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/dtv-scan-tables: bump version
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

https://git.linuxtv.org/dtv-scan-tables.git/log/

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/dtv-scan-tables/dtv-scan-tables.hash | 2 +-
 package/dtv-scan-tables/dtv-scan-tables.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/dtv-scan-tables/dtv-scan-tables.hash b/package/dtv-scan-tables/dtv-scan-tables.hash
index 4c5d2b787e..3def7848e7 100644
--- a/package/dtv-scan-tables/dtv-scan-tables.hash
+++ b/package/dtv-scan-tables/dtv-scan-tables.hash
@@ -1,4 +1,4 @@
 # Locally computed
-sha256  39d883bb4b1ae1397977903ef4d18edb083daa2202389bb62499cd8339c21b19  dtv-scan-tables-15661aabc342b72f539d4600ad87df6663e23aa4-git4.tar.gz
+sha256  de312630b7179d0b7f5442465ec8fde262ff11e2ce8aaf3a1a0ecece8c239fdd  dtv-scan-tables-9d31c27b30b8a485afb3949bd9053c0c3a112525-git4.tar.gz
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
 sha256  4fd46f32582c29007657e2daad8d0a6d954cf4e9d2e47bae8f8d8c32765fc987  COPYING.LGPL
diff --git a/package/dtv-scan-tables/dtv-scan-tables.mk b/package/dtv-scan-tables/dtv-scan-tables.mk
index 5ee12e8bfa..22cfbfc9f8 100644
--- a/package/dtv-scan-tables/dtv-scan-tables.mk
+++ b/package/dtv-scan-tables/dtv-scan-tables.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DTV_SCAN_TABLES_VERSION = 15661aabc342b72f539d4600ad87df6663e23aa4
+DTV_SCAN_TABLES_VERSION = 9d31c27b30b8a485afb3949bd9053c0c3a112525
 DTV_SCAN_TABLES_SITE = https://git.linuxtv.org/dtv-scan-tables.git
 DTV_SCAN_TABLES_SITE_METHOD = git
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
