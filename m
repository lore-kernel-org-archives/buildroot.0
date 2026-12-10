Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fAPZVtJ6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DU5XdIsI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F71740C0D;
	Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lOV5iDiOEpta; Thu, 10 Dec 2026 22:38:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE64740C6C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942335;
	b=WfoVx1MzQn/Dz51tVA3mxjWymgMFuc1GDkX15rjwcMDaahMCrH0eCK4+nGhJ0KYxMQdQ
	 5OswnK30kaYm9aa0crQSl1zbM2hCdfI8soSDAeDa4tygB+4zfCES8MhNxGN3J9wfjPG9S
	 yf3Cx136Wi1e5yS8yPdMTOwc1H5vFeHywFsfshc9EWuX0XZzMNykDu7aTUr4BN9zjWgL9
	 Stv96mi3+KMTOn2E9x6taCi5TnqOCyvTlPgc4Rsz5ashh6IUuSicOZX/MhNtJN7n9zkYX
	 f2IMjhY7Qngrt1RAa078iN/EW5Fjc2X9hr1nclaP4TykiAb47fQP75ck/67RhuNACUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wMqNwQmFUPkVzuzPHwp//Sfk8WqICw2Ej33u5hhQE+A=;
	b=k5+zzhts6vCn7cOjMQXePe74zbhxbelNlTEYVYrEGM1EzRIyuCAeoMIKk/l3ZlQtDSN5
	 1a6w423asteJ3lOpfn0tvh7zm7uq4HtLD3PgtKN+3jlF19TP9YVUN254BYRko3dNFt8HO
	 zSBTiRsWLWumLj/lWlWjLkzeEw+8M1JWKEyHcuYGTxoHEajLQfgfL0jQC/67iFXNlCJpZ
	 9aAEZPflu6N4fKsg/JvwiDM/3e7TvPke2b3tTkv+Lw/65DbO87z8AVJ2PYq7yUFED5del
	 ikyq2boJ9ky1VtafykljZdw6niR/6NxZTkgSWsbqGPAjtV52751guxuudDSUbVDppWA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942335;
	bh=wMqNwQmFUPkVzuzPHwp//Sfk8WqICw2Ej33u5hhQE+A=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=fAPZVtJ6tMm3b4dASoxKiUnSxxXI7M1meZx4Ftgbcppb4tfvIWETlwVA61dKt3jSM
	 mIJ512NoGraBF+Yz9ncH38Qo7qijO/uF0DKaFXcmHsE/0OpRx2BvXDZpk2pY7EvuME
	 tJUtCaBv5C2XUiZNFCvlAEW9tI775hJMWBz4Aa7VWIVsP4d8kzyj5wpMzsGS8PVqw3
	 l3BY/O28yDFvOgS64SpsRHYswJSDaClId59VEnatCKkhPxSxGsiAtp18Duq7WCxD2M
	 VkiJ0iTGT/fxhwQtul7SV10P8s4j8G7MSdAGsTwb9U7Toz8v5BvQ/XrN8ZwQJO+LPH
	 aw3kqcU70e5cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE64740C6C;
	Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A0C5D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6C43E60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lqutDYWwyD-8 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A7EA607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DU5XdIsI
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9A7EA607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862b98b2e47so186592a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942329; x=1797547129; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o81SiraABXLzuxdYKRv9cFTlCoz84Q9e7qzUfg1DaRA=;
 b=DU5XdIsIFiR5O0unGn6m9DxxceE8DuFUyz1lig3VHKzdQUIoUdo3vS4K2nVCVc3+3C
 XTWTYvkmIMNltmpl+ZUWa/1XoyOT+qYRv8kxMNAykjzgvRL19nMiovDwtJy0ygANDlq+
 +auYfHYDCfLp/gVZ+TH6eR8yss4zA16EiToZ9IiZa9GlnMAgx3kRZWQrO9+IZrvngkAb
 jelWVrbsnWHL+YO5k5mLdBVgZf03Z7xpG/9vaYpfBYhyF91+8bw/gA7tm6+Ae18GBe2O
 AiYGn/blJwmVj2RNMQfNCV2qqPAWkbfpUzJVDU8aIsL/xFJyPOtX8V6ZPeORRcwa5TRZ
 USJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942329; x=1797547129;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o81SiraABXLzuxdYKRv9cFTlCoz84Q9e7qzUfg1DaRA=;
 b=SUqITAofld3FTPYW1smXcnqgBNSUphl/QX7JXG0odthGbDJrxYABXCBOUgPW5fNDOq
 s5PL91r1+/cCvHawfYQ7hBngF52MFSXg/mymVZhdtVY1arGTCctWe7HY61JytUbxYNTf
 tBPmAFgxiuTy1dh3WYPvIiNlO5hWSYEQZrUOU4mVynXUxf/711NfriT1HxjydDOEpDBa
 +X6Z0gN3ZTJtIY5xXqG3jdpUSQr/dyE6NGgIJoFI+1hTe5S2h7f7GHAt8HHUsgCn1LfT
 7PGK/3y7gh+ITZ/OScpfQPw+wveMJJjexjUJs5mr1iSNPq2Hfsx+n1XfMkiZrQV/zcSj
 JVgQ==
X-Gm-Message-State: APuU4Z9vVxIB9Kjt/hPwPMhZDfgncaG/g4LP9+0TyfBOsMqsFWNdYBfJ
 alxvsvO00lqgpz/9aXuQixLIXRXDV/n6if0fNtSVKCx2RdBFTpzdcVAM+I+DVyuaHCo=
X-Gm-Gg: AZFdTZesMA2bXQfevIm1QrI8Z4OSHW8UATtXXMpFv8TU9o3rI8Nvdy2K8AsUWNXLkuB
 xFj63vrpKUJmKbMdJBgOTzDGbGzwtE1U3hJiQRpjHucR0Ph/l/U5vTJ8L0Hdfa8STzlKNKN2n58
 M/wuYWHoqTHvyHyweycsvN1dKeKqTOzJrqnRFiXrmREEPoPs9gRMDcJlqlnN1D8wQk9ElZLHQtx
 +SZZOklnezFzyIBduN3BoxPolWY/5RSW92f04dSIIynntXTytH2ePPHyPMYj7qx9pTPG2JSDiE4
 zpDAi3XLFTnYdPSwWOx/jY+JrZGnPZYaOvzkjV787lEHwIWv1SuMnCJ1WkX+JO92XvJ+BGqUbxm
 GSInt0+Ng84RsfQMhuELZnRtDKYJ/XA4rVNHaDaa3KqnAp3JgKshW4qk+uEFMGKTb6LYux8bPcy
 YCkgLjmgsJzDWlNJ4IhiSZghB0j3q+MQFcYybX1aUaUNvZ5KwWJH6pRky6L/okKprh12HfW52d/
 +0GaytRhYjiTQ6uaczkWpObU4ibL1iaB3IPwpbrhuqGyDvoVWdnamwiNQjl7oIq1xt8pqgCDrCX
 CgoEakSJw0ySxu2NuBHlOtpaXI/sXs1VcKYzoiyIKTTsehYqhVihqwgEBHKexucSDrMNRp48xwp
 AO6exElXF5pktHshuYxCcybq9MfGsgmqjsfmtJ2iGNXoCNJSZWpCFAr/u+q0Z7gzY9i/0j8f7Ie
 NkdPn4SFC3febAz6I7ktjUkArugNgISTsfKKbAwD1eWM4MVKMBdzvvYbIqHw/4cMmK5GcpzVThS
 cv1IJRI24lWKtpaNym6yQN5
X-Received: by 2002:a05:6820:169e:b0:71b:bfdb:69c5 with SMTP id
 006d021491bc7-71c4cf6b634mr492652eaf.53.1796942329545; 
 Thu, 10 Dec 2026 14:38:49 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:20 -0700
Message-ID: <20261210223840.3536640-6-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-distlib: bump to version 0.4.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-distlib/python-distlib.hash | 4 ++--
 package/python-distlib/python-distlib.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-distlib/python-distlib.hash b/package/python-distlib/python-distlib.hash
index f1aa34beaf..bef130c9b2 100644
--- a/package/python-distlib/python-distlib.hash
+++ b/package/python-distlib/python-distlib.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/distlib/json
-md5  027419d731f53771b20d66578c4abc13  distlib-0.4.4.tar.gz
-sha256  ca4175b4ac7f71223cc30ed7248c45d2b38c2439d8ee6e498ab67ed63cf3508d  distlib-0.4.4.tar.gz
+md5  23d823dacf5783f206cd6574781fb4fc  distlib-0.4.5.tar.gz
+sha256  0e40821787eb8831fad1a5a240bc1492f4b206dac47b2f6307576109a6539020  distlib-0.4.5.tar.gz
 # Locally computed sha256 checksums
 sha256  808e10c8a6ab8deb149ff9b3fb19f447a808094606d712a9ca57fead3552599d  LICENSE.txt
diff --git a/package/python-distlib/python-distlib.mk b/package/python-distlib/python-distlib.mk
index 2354d8bb33..452c969471 100644
--- a/package/python-distlib/python-distlib.mk
+++ b/package/python-distlib/python-distlib.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_DISTLIB_VERSION = 0.4.4
+PYTHON_DISTLIB_VERSION = 0.4.5
 PYTHON_DISTLIB_SOURCE = distlib-$(PYTHON_DISTLIB_VERSION).tar.gz
-PYTHON_DISTLIB_SITE = https://files.pythonhosted.org/packages/68/bc/d36966de7304047a1001a7559fbf266c464bb5d8cc85464536ef8c9bcc32
+PYTHON_DISTLIB_SITE = https://files.pythonhosted.org/packages/45/30/f92307340139a1313826cf048b116353d3d188b2df690f4c67cfbcfd23e2
 PYTHON_DISTLIB_SETUP_TYPE = setuptools
 PYTHON_DISTLIB_LICENSE = PSF-2.0
 PYTHON_DISTLIB_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
