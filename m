Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54DB606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Yi1L42Ml;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmH0JHsc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F55140778;
	Tue,  1 Dec 2026 00:20:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fRYyd68P7FNR; Tue,  1 Dec 2026 00:20:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4FBA40770
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084435;
	b=DoMTc4AOHZZ/ZWjMO9VHsH3YBn/2VSAIFjjpbSHtm3Xerk5msnwBl9Tp/DW0kSdz4Pai
	 0j3XPVpA3aUWNvxf+L7zpHexanP2T+LWb0I1a/U5p28mUZRZoOr/ZoNs2OszuM+hTfjQH
	 7L8DDJhpgXo91z6n8csYW1gPtAVBRBrbpkVGtg34qJXexj9lfI0BbGUXEjlo0r/gAy7Z4
	 xuykklHu7ANM4exTTcZkDYMICpLF4t7XQbiThMeLatpLPduV+iBd9J5NFaqnDoLDxE/FN
	 r9UaNNNFZHcbrYifDQMjQL4QNOKpoa5Eo+kjlGv8KFRVKCbpR7dvbdcngbUYoE8d6xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084435;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3vr4syC8tSkFcyJWjPjIYt30r1MFEy8AeRq6JP0ZqvA=;
	b=hasu3Khe2njli/8Imk64xMJsDdrcAINxEZMBbRJZpK74LQr/UzXmAHlly3FKl7qsB0jW
	 ZDtLD9U/CsUXTJcPvlZCaz4d2UTNSsWRp2iWrBkct1LgQkiNqsA0/g3Tn4IAfoIsUdqq+
	 8gylzBYSCFqIxH//79HbrPFkOzblEPmFrvWlh5lR26FpBaQglO9nEzHn/TMlxim0Gobju
	 x4sY0QkOiJAWU4TJA3dFVfe1ytVss7InG0EHWoFlGNG18GCxxqdsJyrpcMpMTjZWJmOhZ
	 IV9PTj/Y9buvk++zQFtUNjadarV7zp7OWI7Q+7LlvyDNiOncQFrgVNlNEuxvB2Dn0cA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084435;
	bh=3vr4syC8tSkFcyJWjPjIYt30r1MFEy8AeRq6JP0ZqvA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Yi1L42Mliny14R2x3S5emiDFz6n+IBu16zz39ukefLUIW17ze4HskpWFrYgZjW80i
	 Mw4UIzLgekPs9LdsB50NL/5AJtOdkB2i2zRO9v/Detw3iS4pYHIlu1X35P1n3b3oiI
	 E9jXCsMYQa/CPPflyrZDhjnNLLe0vz6k1y7YBnCdoUH82cRgVphl/+Vr8jgiqRborl
	 BVNBNPeI7W1CFBuqScbqOZz2JrsoiGLMJiYecu3neYnjiNKeutdLMphHt3skM4hTsa
	 tKspbYYG1CPYo+nbkRYOWyro7OcfxrYTU6d9HV7bbbcMklZvcHeAnOXa8kexrF5NHC
	 njR88GhqWSp4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A4FBA40770;
	Tue,  1 Dec 2026 00:20:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B9B4F325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B2534607F7
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vrnMkDsKPVWI for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7AA7607C6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WmH0JHsc
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7AA7607C6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:33 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-717080a2d50so10313587eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084432; x=1796689232; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hvn2vrQWooYzcfnyOp2ovj+VHKEopuIodCQmfxmOUnQ=;
 b=WmH0JHsc4xIaojcOL53Kl8ltG6zSnAbTMQhZCzNbbn1I6Xm2CelSxdD7LpMOZNmbfZ
 85vXK6M1cmk/qdQhTDhK0rfYtWi75CUP/Qlz8FD5WMTE+DCShvDyKUyKXZKUCOyO92F2
 8cmfkRCHhOxdCtxjccdje0u34zbZnNG+SWdTad9ZQsV1Oj+BDwu9bV6Lw+z0UsmwUE6d
 m7xMgaltSlizmFkpUH6pt/RXKr3ONMkrlBJZg0yrqN4lnCb5uCZIvZRvquKTAjvJrmRk
 9Jr3Z6A9e7j6YlusRH3vREGGKBW6IfsoYyScM+s+X5reqYqnrB3uD9tvo3J8w3r7paHZ
 f2lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084432; x=1796689232;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hvn2vrQWooYzcfnyOp2ovj+VHKEopuIodCQmfxmOUnQ=;
 b=IRqBlW/dY32elCkoQ1FIXUZ1djzsalfz4cc+YkaQ6mXSXhhQ6WMtyxOh6tmkea/vAj
 9xFI0fN/p6eM8EFtuVAwNX2xp+4HnYPyKXatRE3SXOlC25gOs1H2E7Mw/NQ2p7ZVpmOK
 V687P1afni8gVFTJ2/7tcLG0okYY+RRAH8Cv6DPPWJh6yT5NyMNoWrGZeUkIoqW0NzGO
 bJfGJT4Calz9wyh7+TbWtck2jYIPVcVkjARax5mcIC3pE4U+ELL7vRg2fsCA4ar9Jz9E
 sHonRPK2QVGR09OCV/OzsJunzUkEXDgxg2jJ+OP1+wCHoHR1DkEwb5JAcXaoiGF7c7ua
 970w==
X-Gm-Message-State: APuU4Z+zqyAQcql3/axyeSOE4KNCe+duznDzURnCPDSG1umLFGWpjx5W
 q2g0l6+gkEZhZmvWnPIP5t0aaZOprB//nYyjhfvzHKYCnv/mm2C4JXpHPj4TeVk+
X-Gm-Gg: AZFdTZehtE5cL7bqMZyBHekTaDXkDxQ/4Xt6MKv5xfHMKlOHs7Al8ekntwsI3JJi3f5
 Q0xcjQIs3gXU3vt51Hnl+FyQ+HC++4NmFmGSAtxZZaE9hml2zPslK1wSrcGoUo/tuB7lDjVBZIQ
 67SpGpD72Ab/SwvvJXuSWl5eW3SmCrLhsEMAW1KROQpxLUmHRupzHAIYtVEYgK4yyIFC5bafo4L
 NsZUD7prURkRLKH+Rk4evMoTVBpHD2gTriBnjqXyARe2+ErKzSHDOTpcqgjI47E90g2ZHNuqQd2
 UYaJKoqNwA+sKq4Jm9jz5e/4yGeGphRrgYq4/f4LV0pTY4aNmPRNLvTzJH/63AkS2RnVYzuzHsi
 iOTfVahPVXsKH4VNQQisvN4yE6zhiL94g0j1pvnHNEpRV86sf0EHV+BnrpGJwTif1Ydx1K6e0WW
 jTrzeWI+cb6+KaL5+n9TGL3JkunIIVehKNZV7bl45cZDadxBISLxfLoZIadkL32u5LEACYLQ8K/
 2SrvUrzOyTheRRnPeuaYLtW684tMpfPG2h92JwUAGpGEx0W8YN+K+CjbXrD1nljxMG4jVb9wfJb
 jJA6izzA57ykw9hoQQwvN3+MsAl/uY5Vg5AIQ63MZl0uq5BaQLsEZQ3/7zwY6KTXLWjz3x0cI5r
 ZVsVwXdau8MP610drphXtEhWdM+gPAwGJJ3SypA4XxTaQCQ7jr+dB9EsmCha5r0SrufNAHhKgwn
 tlbjIw67BJzOFpo8vwrKTQENuqSMkduSAW9jVvE81k8ce8wUg87JLSKVrPi43e3ubqasdJSJOPB
 YHX
X-Received: by 2002:a05:6820:1686:b0:713:9556:56b with SMTP id
 006d021491bc7-71b39291ae6mr31281865eaf.6.1796084432425; 
 Mon, 30 Nov 2026 16:20:32 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:00 -0700
Message-ID: <20261201002025.1461003-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-bsdiff4: bump to version 1.4.4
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-bsdiff4/python-bsdiff4.hash | 4 ++--
 package/python-bsdiff4/python-bsdiff4.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-bsdiff4/python-bsdiff4.hash b/package/python-bsdiff4/python-bsdiff4.hash
index b6a706911c..c9f47632f7 100644
--- a/package/python-bsdiff4/python-bsdiff4.hash
+++ b/package/python-bsdiff4/python-bsdiff4.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/bsdiff4/json
-md5  a96b7596b75e444f2e39dc791fdd836b  bsdiff4-1.4.2.tar.gz
-sha256  3ffd4d8b2d5b9f0f1c427e4fb58512dc88a4cc807623b72bc0e95e0baa21c70b  bsdiff4-1.4.2.tar.gz
+md5  f28c6dc00911ac7a4cdf094e68d7f5a4  bsdiff4-1.4.4.tar.gz
+sha256  8fccc83b422385cc0227acb0ad2c3d86f8d32668c7c75752bff5b56700aaf28f  bsdiff4-1.4.4.tar.gz
 # Locally computed sha256 checksums
 sha256  409b960b948de9fe1ed54308394b225572661fd9cb6378002488bb318a7f1c66  LICENSE
diff --git a/package/python-bsdiff4/python-bsdiff4.mk b/package/python-bsdiff4/python-bsdiff4.mk
index 3b6414f392..c2768608ac 100644
--- a/package/python-bsdiff4/python-bsdiff4.mk
+++ b/package/python-bsdiff4/python-bsdiff4.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BSDIFF4_VERSION = 1.4.2
+PYTHON_BSDIFF4_VERSION = 1.4.4
 PYTHON_BSDIFF4_SOURCE = bsdiff4-$(PYTHON_BSDIFF4_VERSION).tar.gz
-PYTHON_BSDIFF4_SITE = https://files.pythonhosted.org/packages/ae/89/6933ddf0a7d1d117a1c4c8e33b893c686935a8b392e36a8ae098189faed8
+PYTHON_BSDIFF4_SITE = https://files.pythonhosted.org/packages/11/67/8037bcfab6467f053231ddf70c2b3876ef7c38d13f04d6c3ca680103a004
 PYTHON_BSDIFF4_LICENSE = BSD-2-Clause, BSD-Protection (core.c)
 PYTHON_BSDIFF4_LICENSE_FILES = LICENSE
 PYTHON_BSDIFF4_CPE_ID_VENDOR = pypi
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
