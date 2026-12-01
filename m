Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE63D606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aGZ7jE37;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4un8g87
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A663860DBF;
	Tue,  1 Dec 2026 02:02:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aq2cWWoao4rM; Tue,  1 Dec 2026 02:02:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D36F60DD1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090565;
	b=hpjWIotPh79jyMIJsJpDE8i/FVRJsgffc0JryixOIlHqsGuuCUGmVDKjChU2ScsjrAKE
	 Cf6Xiq6S5nsHAwdx5dDVDCjgYyuEcBBFJUb0QI2fFL2INuq1Q1eC+bl/eN/9jmkEVsh+Q
	 U1UrGaj58AC/YhkRJMKwewsijrR94DqXoCgY77RcyeDlFT7hlFUBjqv8Jsn6ISbstGcBm
	 R320C3W3RqhuU8qkan+w27QnXPFZ/ZKAgFqmXBLcYW/GQtfAZ/mZckgQG3ST/RFcv0he6
	 WZQRQcCH6VsblrLhO9T1kKx+HT2yaBG2/pt6whegh00hYWZXbbZ5Ya/K4vMe3DZ4vpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=a0q2NrzGDqNWWARb3ASZd9GiRKxbiQ0vV7cRYK8yFKg=;
	b=Lm5kRc0dE++co6f1KPjzsxlhcaG+FPaj5JqX4zqFURUPZ9ebd6ZYUvarNse7wvENl1I8
	 Iq1HDMmuNUm6/oWjBn0jX7pxgV7FouZ02gmzdSVvsqrnxBChHzkEJ1vUjVfIcZFPT2KfX
	 AhiVRoGHr5JROm0cLRZ9/z6E2ENIpPsq9EYTkSNOqrSJFkSoKEdQErv9+Rthnv/vRM+sQ
	 ILtgF4WnGQAKbq1eAc1yOdXBGbIoxZxh6p+KCJxI77yurmuz8HXGcbPd11DKjQqYd4B3u
	 vYJxDJ3/YZplx5IYDSt8cHta0Ynu0cvYX0hoF5A5RG8zPgu7HAjITXAeqNgx2Taws2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4un8g87;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090565;
	bh=a0q2NrzGDqNWWARb3ASZd9GiRKxbiQ0vV7cRYK8yFKg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=aGZ7jE37y6sGMJIj+pPeQzC08mk/fVf8wJquLWquZnwB10mwimZtNKNay0hEsLNY0
	 FQ8rlLjDOsAcVBPnyMcR0PERDQv+z6eNVwvQ/cqeEz03vSrxJBMg4jZmk8LrFfc9H7
	 K8bqWTst6mDuoCmuDHLi4gt83ZPd3CiSQ2L9LUAyvujtIByGcJ9etNhFZdq3o+0kRq
	 4O/eBj5UeRiAXWxtx5poz9NIo6qLjxP7VW1edZWUOVohKmkJ1VoeBgU6Efhj2PfLPh
	 yKl0jZIWA+OR1IDhe+xpyYGitwxjbvLYMADRdH0Wdpe27gGLes6ZvX/gIKaBYvBc4f
	 7VaDr4r4GlchA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D36F60DD1;
	Tue,  1 Dec 2026 02:02:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B498AD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9ABB160DA1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FMdGEj95bjD2 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 504F660DC3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=o4un8g87
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 504F660DC3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:36 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-43bf9548df4so10620645fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090556; x=1796695356; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VRfEwfsiC9/KvJCHvAVhkuIoiOAzRIYPeoCHzdAAXkw=;
 b=o4un8g873Aa9Yk1qbF3mHb9EUVYMK17xJxg/iOZNmJavkXibWPhnMRHxk3FRnD/iWp
 AuSjgNmLOt6AaPBsw9RrDXoET6G/0Q4PdOOTGaeIVnIT/T4L/kPp/GUXWUN09/65JHxk
 V6dOv8IILDyDXi/46VDzH2LW+bfDCTe74wKydSFYyRmL5DdVWB9pAM1xVQ18wE8Fdm7L
 ahj4AMMGG7evVphGBn1bXOvSkgPHhT8tuFz6O7IRbyn7dwhHrM5MSWuJvoY+1E1XeFUi
 OSBZWHZKfDmRs/zLHVSUJyAbd/OsxklnO3so3SrvT+dNVeHmrGosPy/GRX55DHkx98rA
 fSMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090556; x=1796695356;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VRfEwfsiC9/KvJCHvAVhkuIoiOAzRIYPeoCHzdAAXkw=;
 b=ZUumoRUlwENb4HNhZCaLDbiSNFHNr1FLwl0KhO/AYyyUXD8+aoRo+9MsoQM3a/Zzer
 Mo/5TRwt7NDt5CiDgbKaBGD8zJB8XCMlYXTgPyVu15ozpx1wGHa81gOG0b2sRScpZ7Su
 mSK+G5mRPyxChZt3uw9fRLlubvsqu/psyyo8M/Prelq9GYzX0/UuBg625hucAwLM7sTA
 cRAVVHfdDw0uTNAYUskEk9dL9VuSUdXJ+49bzAJL5jBHdSHqAHNIspKBwxTGxJ7uNOWv
 tYP45hPQnWHfdYupOhLNYV64mA99HkXymvNKynFrAPt93GSnFxKeJnVX2G0R0/NEcYkZ
 4SKQ==
X-Gm-Message-State: APuU4Z+xrwGmCrhxKaHEhHxKluE2aeeXJdbZ/5ZNANY0ekGfgJ6srAnW
 ktzN7JiumP63hajzcS3rqXedV8H/5sC1AWPorBB7a3O861hwQc2fjtU5VoKYxw+9BR4=
X-Gm-Gg: AZFdTZeqXdhU5vYBRPbDRgwvh6TtR98dZtZlIMHY+JYcMYxkip3CDxQJUS513286+3v
 iZ6pKGH1mLSzAAkZ6UdFsUbjULNFxC+yeZ1E8feHJwmYY+rApYGhKp2fSBwFle2stuUkbSJRaQq
 zOhFg4JiYjGzRigUW7jNXowQlqrQ5wJPYSkBgxIoZ8nMdb8NMPMuUCoFQGyx9fIp8U1oc9H1Pfa
 TH/cOPiHB2o97h7sZNBdb/iyltvqdOlGwQYl07t+YGnlFBnbWwa0m63au4GkUtqu8T3GGINdqEk
 BiFcr+0p9faAOtevBkOAmXfWi1iyjD+uXc8bN0AQNbLuXGEAfT9dqwHkM3vheSL5e+iabcZ90jT
 YcE3Q11EnzqQvZMdVDjPLB4rIR0tMT58B6W+yNy/ksg0wXdxJkOqSSijOU3MF7yGL8BlGooNo6y
 3K9YFWbh8q4zF89iRGK+45EIgbuc9086T+0xSrMANyIPo32x7AEoJ2sYlxPePwzaEkDMe/8agcx
 jz3pEW/X5Tmdx5W9ng8lqBR/i4HjqZpsTf0O5Ix7xKOj+LJV6aqXNI2rrIe1VtP1VAqdsNxnOH6
 L/u4R89+LuPcyoR7iNKfmcuOUq3LHG1fA26vrh+KCh1UCXFW02WWTzqq6d1rgQl8MnpRw2DX1kS
 /Hc7zsSmyhvunfoBHA6k43TQ+VA9IYYFDnXf6ay5JKEyR9P1OqQ7oFDdBJ4sBipLL99y5AAnI4w
 3P13X8enLJERqIBL8tvdBdGm7+Qoq9bxoxMCW6+HbJ+5mj7WdKkBa2q/P4qIi0Hru1t2SzVIxPo
 5IQ
X-Received: by 2002:a05:6871:8ac:b0:4bb:350c:c1d2 with SMTP id
 586e51a60fabf-4bc83766511mr35096952fac.29.1796090555962; 
 Mon, 30 Nov 2026 18:02:35 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:13 -0700
Message-ID: <20261201020116.1873731-48-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-simplejson: bump to version 4.3.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Ludovic Desroches <ludovic.desroches@microchip.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-simplejson/python-simplejson.hash | 4 ++--
 package/python-simplejson/python-simplejson.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-simplejson/python-simplejson.hash b/package/python-simplejson/python-simplejson.hash
index 86aff48b00..e33bc18dc0 100644
--- a/package/python-simplejson/python-simplejson.hash
+++ b/package/python-simplejson/python-simplejson.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/simplejson/json
-md5  a6aa722d12683cbdc7329cfa7b8728ea  simplejson-4.2.0.tar.gz
-sha256  55b121b70a560f4610bd3a355ab2015aca4f39978f6a82353f24d2013fe85861  simplejson-4.2.0.tar.gz
+md5  d08001cac69b9b449694b1faab5020a8  simplejson-4.3.0.tar.gz
+sha256  ffe34ab51a0d37e6d1c661a5672df00d2d5e18804e38eac07abffb83fa5ec3d7  simplejson-4.3.0.tar.gz
 # Locally computed sha256 checksums
 sha256  fcaa1e313a99304322e2e0836ea4ee7d839ce9a480438f3922a853edfdde129f  LICENSE.txt
diff --git a/package/python-simplejson/python-simplejson.mk b/package/python-simplejson/python-simplejson.mk
index 992bb79884..e691dccf24 100644
--- a/package/python-simplejson/python-simplejson.mk
+++ b/package/python-simplejson/python-simplejson.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SIMPLEJSON_VERSION = 4.2.0
+PYTHON_SIMPLEJSON_VERSION = 4.3.0
 PYTHON_SIMPLEJSON_SOURCE = simplejson-$(PYTHON_SIMPLEJSON_VERSION).tar.gz
-PYTHON_SIMPLEJSON_SITE = https://files.pythonhosted.org/packages/2f/f0/ea064bba6c9afda0168ddb834f1c75a93351031e25aee35c046108e7f292
+PYTHON_SIMPLEJSON_SITE = https://files.pythonhosted.org/packages/8c/c1/33e537d655a55e983c247cd794378d8206228621f1420f889f4643315adc
 PYTHON_SIMPLEJSON_LICENSE = Academic Free License (AFL), MIT
 PYTHON_SIMPLEJSON_LICENSE_FILES = LICENSE.txt
 PYTHON_SIMPLEJSON_CPE_ID_VENDOR = simplejson_project
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
