Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4182F606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ye6tuSFM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXkJsU8X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B0B76089E;
	Tue,  1 Dec 2026 02:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eRVBtbLn8Kzw; Tue,  1 Dec 2026 02:02:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37B1D60DB6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090560;
	b=Kff5fwgrOMJQ+EVnNBAVDHU5jW7AsUwn0ozz/+8XRRhd+URUiqn6q/EByCw5CKqcw2DL
	 7/fMQ+wnTtz3ElDhroQt6+Tff4auGuasKkMY4M88z8fOhPZGvqMsHFqHrlCBrWf+Qekk0
	 CKqNDTcdfQR68ldM70xd6kX4a/BnM2UsHJvZPBWiBU9GTAeA1blgfTQfdS9xTTZZhBePG
	 4cYoMrNRs3IAiPiNaAHDgK24YK4PYE6lJpo7z7YSHduSV2UtMyaqf25loFRGrZxJVpuO3
	 oKlnmnxuL4cbtVtF7IQfOE7zvzoUdznn6bBmpaR64pVsjGRTZKdajoq5EpQrmw1Xwtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fvMGDiOA/5trFgwCZmy4LyGCAGQdtXKMLtNDgW3IWvM=;
	b=sOrkndB+T+u4fdNNq/XXjY7cd8Ur17YT0QZzNlLi6iQcBy4OP7VfFBrO/73R6tzDRO7v
	 yQaItMHztcl+EGW5re0Hlhhf03vXet08X1wWyw9A5DxnhtVfJhYCPSUapSSLe114RB+fW
	 rOAReVyFy5hwr9TkAfhAnVFJUhZWl+DMSDlR6zg/B8eR6h1oL9E6Ck4aydfFQkhK+6n9f
	 8wY9HBnDnaeyHLK+nTr7WxufQPpH0xbeW7reTWwcoSE5Go4kQncU5iLPgoYTJXQA1Or6p
	 SW2PVIY7uaO1snDt8foHn0iCFnOgpc3p6ySyb357e9V7lMdm+EGeQ8oBkYU4nwIYQyA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090560;
	bh=fvMGDiOA/5trFgwCZmy4LyGCAGQdtXKMLtNDgW3IWvM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Ye6tuSFM++XjPXLZCVG6glWrQe3Ca1dObepdQyCWY7pq0KTf1IZHe4pOzpIgMzASE
	 GRt6tIrB0eqQOHFSfJUAEEGRlWFFn7G/HK1FIgb7FpJqNaYdxVOVPL+YitjBBPrc94
	 Uhqmir/c/EV717LLicnSZfjWTaYFzN3yml42FR9Ib4BW5QDgP46ET/+tzWvsiY/T0s
	 9iao5kUlg7O4M5/tz0yscJp+wnio/VzG51yEVB9G7Ad6PdX1tYEo427FGI30HxTwOq
	 QGUzFdHrA98KlpqbXTRGteqVjy5PBDrTFpy0I/icEM7oP+Ah2s7r2EloUO5fVkqtS+
	 0x403NafeBGRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37B1D60DB6;
	Tue,  1 Dec 2026 02:02:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B559325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5D36040079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qvgGiyqvgT6x for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E45040024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BXkJsU8X
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E45040024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:32 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-6d68de53053so8656320eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090551; x=1796695351; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3xFyFtju/cOrP5/sGkia2T839o73PIOAmQT/1q0w+1g=;
 b=BXkJsU8Xajdx/ZjY/99zE6tW/0jCaMiMc4iSniIk1RFVQB7CoKPDL7QSfpvXbOL2qy
 Lt1eCMaAkRsUVcEC4E4WOcQQ3SVcnnn2iIkRcsJ8HbsQaEodMsrUoOozl6V8jR8Gdqlz
 oPIrQj8l22YjhSCG38zm9hbn1tbrlvxS9Z9cujoIGyzgSRfY6qPGnoLPgPSkHZdQokrl
 geVWszKUCQRpZrsdfpdBUOzem5BHLnkTREL4aBETwW/7t50vuR/ia53ELPKdCks/hbq7
 o6SIhqpdKeYhNrYkvIFg18xw9a+dp3C3jOpWJlkCpDY/aVSayU9ty/thVhcTES/QONmc
 Lvjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090551; x=1796695351;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3xFyFtju/cOrP5/sGkia2T839o73PIOAmQT/1q0w+1g=;
 b=vMOxlKdcZNJ9cX6W2itzUyPoDGYMEFFlwbU+marHWtZ2IJaS8WK1YDz4+iXewp9h4x
 9vZYbjfGa6xmAxtWRdc+jz1yzIxM8RwKZFwHSVNa8jFiNCJEbvBte7ZZghomH8w5+wG6
 mKdlCdAMtQ51jhy4K+36z+/+gWsUPhQcMTbyEWfqGpgVwRqNuHiI1tbBpSm4JcjyfjIA
 qXZoR0jy5ufbbisAWRRaSdrOSEiWaJghOpjX2r/4I0eowCKOlXJxkhAbpUNcMsSEg3cx
 EGj6B1OmE868AhHKeAPdxI9sTO3LDzma6KzazKh85mulYCMF6/7+A846wAkn6fKHBrkf
 pWXw==
X-Gm-Message-State: APuU4Z/Md0jxUwmgdur0qCbC8IikZap+AHhIUu99Q8eC1ydOYx2nm2nm
 /iaQo5urk3B9jMfKLgJckg5HdroC9qWBeToxqhQr49RUIeB6duimdrso32CGmJ9jHH4=
X-Gm-Gg: AZFdTZe+EKhfxeVjMNPFaj09Ngx9pManRAd/JelTEb0TScHAk5XQwWMN5smqsyzoXq1
 k1taa7nOJFOkKUJlRNPk4p8QHGo6J2rhL3AY2vJymGoCdVleY533jYcUxrZ2jk4diaENgDY3wtP
 js6HPBjXRcqfOnVq70DW32OZGY6OLZlkrciydxpEk9J8+smbW61/GP46PUeDH4YVv2kLizyhUrv
 gcCYQ/JrTjnefHAaCDb/RNxF6XbN/qmRkFcqQvlHYe+Wy36pem/9n98YSq4x2M/l5GAvpvTbZke
 0Eo0dhSjKDi20mCGnikiwa9mrPSxBW7FiPPR1jzoo1TL+pJGUqVqAjpF8NVRXRS2XA/MTSEsljD
 KNJsKCV3P8FdzVY+5jNO//aiExRJnRDiB5GYM3hBD5gfr/iqKltQebPXyhEGbX+65xPfA0Qc9pf
 W+RBn+bdBF//5sihVJJRoLGqRoQsYuvWglcrP01+oPVoLZv9aE1DqhK/JYRD9V1OP33Cm0XijRD
 REvbJG4DxsKEcx/Hh8ovj1qnY7+mfejxZ0JlAzfjSZ1ydPjAd9zMDknaaxb8hUpe5rvyig2injE
 +7wksmRDOeNK9p+cGeWASSzSVjwSXy1E3nm3aWT66ReCPcuNdfPVXKMEmkru3r+xtrm+54hf/Il
 VAEdoBC9xadk3MpUh2a/09GmbY2aTpZuvb+Dc6DGA/vmCIm6HJFOE39oazXKLhSKvuvincvLVno
 ymyLUSiKYFmyJv5Vf7h29e77itjGuaoDdxJA93677ZGZy7Pm1/xK3oTn9+JGYLJErV95UndAHyd
 6diMPd8/LhOEZqWHxar1KYI/w==
X-Received: by 2002:a05:6820:5709:20b0:6dc:8f59:6ba7 with SMTP id
 006d021491bc7-71b39574c34mr20792243eaf.73.1796090550529; 
 Mon, 30 Nov 2026 18:02:30 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:10 -0700
Message-ID: <20261201020116.1873731-45-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-sentry-sdk: bump to version 3.0.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-sentry-sdk/python-sentry-sdk.hash | 4 ++--
 package/python-sentry-sdk/python-sentry-sdk.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-sentry-sdk/python-sentry-sdk.hash b/package/python-sentry-sdk/python-sentry-sdk.hash
index 7599d5cef2..3c18244774 100644
--- a/package/python-sentry-sdk/python-sentry-sdk.hash
+++ b/package/python-sentry-sdk/python-sentry-sdk.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/sentry-sdk/json
-md5  0507ff6aaef7fee4d00929df3eee3462  sentry_sdk-2.74.0.tar.gz
-sha256  dd91d75aacaef636006b579ac3ddb2fdbc9dce35f00f4b353b6b1b110c6b256a  sentry_sdk-2.74.0.tar.gz
+md5  334a923f0912b9795495ef8761123c31  sentry_sdk-3.0.2.tar.gz
+sha256  373f0a15aec8faccfac73bc5e2936224b3ed0802d4316065d418ff3898b9a2da  sentry_sdk-3.0.2.tar.gz
 # Locally computed sha256 checksums
 sha256  2a140d660f462812fa290bc740d04633126c5ec45d84b79b569e127b0eeddd0b  LICENSE
diff --git a/package/python-sentry-sdk/python-sentry-sdk.mk b/package/python-sentry-sdk/python-sentry-sdk.mk
index 1a442b1cdf..295bc356d5 100644
--- a/package/python-sentry-sdk/python-sentry-sdk.mk
+++ b/package/python-sentry-sdk/python-sentry-sdk.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SENTRY_SDK_VERSION = 2.74.0
+PYTHON_SENTRY_SDK_VERSION = 3.0.2
 PYTHON_SENTRY_SDK_SOURCE = sentry_sdk-$(PYTHON_SENTRY_SDK_VERSION).tar.gz
-PYTHON_SENTRY_SDK_SITE = https://files.pythonhosted.org/packages/8e/7f/1b16ab4aee53cc5db976bac12e6df5d562aae3880965200cef812e7121d9
+PYTHON_SENTRY_SDK_SITE = https://files.pythonhosted.org/packages/63/94/c83bcad2118a98b6d4c2dd095323a5cc464f773531bbdc8daf4e8fbb3439
 PYTHON_SENTRY_SDK_SETUP_TYPE = setuptools
 PYTHON_SENTRY_SDK_LICENSE = MIT
 PYTHON_SENTRY_SDK_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
