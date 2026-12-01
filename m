Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7408606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NoNpoHVM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8FyI9Hp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7D5C60857;
	Tue,  1 Dec 2026 02:01:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iUmRSUsQVZF6; Tue,  1 Dec 2026 02:01:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF3256086B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090512;
	b=gkC+R3gqodpJTnIL2ajnr9HqWwBylOXX16qiE1Fr2SMejtfD4XgTyyAFtRh9H8W+ZACa
	 lggf+G4OuzC+gQCYbHVOHVzR9NM+T3Dyfj0K+mufc4ZvZvtRN6UPCofjZDtEhI+dTpi6P
	 Zq8SQ1SSR+hiQXxTP4oBBNVQQC4bA6uN3Z1fJhdgWo6vd2h7vnxR6wkphCqYIR1vTghgT
	 ykG73KKcUUJQ+gDu32088HBR86XVKJJMcJ78CtZYMtmBjvUoZT2z48nIycmdguTx1C3Of
	 sIpzbcpfxDwx+qHhaTO6vk5FFfVLZVSGJM1Vc9Outhg0dQwrLIRa5Qubcat2A+8A5Xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KYG99OOsRNdnILWN1YzSXZ5t6VRmvvzfh5P3fGbe+XQ=;
	b=NfclzR7OhT5E6uN050btTZPknQ94k+fW7VVt1qG9w2W6em7t2VkqFLhtK6X3essmxo0H
	 Bz1sTyNT9mXXFgpcR9fPlnfTLmnzAL/pPgCXa9CNomFhq/ydJXCWfsse26nJHKmkRBqL7
	 Njkk1G32ni+yOMCM+bVYW2UQ2M46Ale5eXhsaYi1cSVD5i0Iqqn7T8+jPSRc+UPlseJoS
	 qszxH9CjhRcJg/mI1XO7OohLsiS1D6sFMLXQ0EoPj+skNp4zgYvIuhVff/GnVAn4wGY6W
	 TJzCCmob0SHFr7URcdLyChzONRqtGsPJXKNYTp9teSPDz9NvHdYCifFLfOv/CnVyGsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090512;
	bh=KYG99OOsRNdnILWN1YzSXZ5t6VRmvvzfh5P3fGbe+XQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=NoNpoHVM7flOeo0g1jusjWX2HWapcTXtn5X3qvxqGoeQak1+Pi5wkw3PjMfu9gXfj
	 tw+tW1pO53bVO2ebvYB0vS/2/k0rgYTJmKBV8abFJHj2n9pXj3qAkr6nu67hOeBTSh
	 XbgcwsprdO2stikWikcmMYpBVO4JnzzqJKeeBteYbEyYf/EVAiM2yFbXT/H2q8DNxT
	 OEYy87A9mjlhSEYzbU1PlacgT1YL06+q3TUQAE4sY0JrWO7ws75mgIJc9mO/Hm8yQF
	 aH4vSX1qUwGpprIKg9/FQXnGdUQyKW3gqqQwpoGina1QcThfzA3kYpC8QipdBUhHKT
	 A++cRJr2UC4Og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF3256086B;
	Tue,  1 Dec 2026 02:01:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E25E285B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 50E3980FF8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vWmOJISoACfw for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7093280FA4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=g8FyI9Hp
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7093280FA4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:49 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4b8587b395aso6297433fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090508; x=1796695308; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RR9pObT7vUZRkciAB3RGhXfIcq+OuZPEHue4QVlJu7A=;
 b=g8FyI9HpX2dPWJg+eWyR2+IQkXLMSVKPmXrmYAUnNMVNi1x6+iDTsoXlSjmFEtehTE
 PFSH52CQLHukfehxVeQwK/ieNBs6+Ld4FSPR+174pS6Kvc4O+2pcEtsWF2AMcfyiTWc5
 39lJ4vhX06ZIa9Zo7hE2Ry+4BHky6M2GJ+2jHGFlG3kaYwOp/e2HhkAA39sI9sEv+pXy
 1yQfY81ta0DC10EafiIbkFdAR1yckbzovWW/Zi+O6ewTG6xfDISHRWB3HL9ZOaAlKv9t
 KBAdUYREfFuqQ0owIVw1T1Tki3C6zh6lXH+2BEq4OFI2sIrpInFQrit01mZA7o2tHStO
 nhDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090508; x=1796695308;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RR9pObT7vUZRkciAB3RGhXfIcq+OuZPEHue4QVlJu7A=;
 b=tiWxIMll+gVx1AJ2PXjIsZ+pVBYaMuzUL8KHaOG2ws38pMuytX3li6w1IPo13PZ81J
 w2fSDR7w049+gkFSuFkILtiLskbqwedfj4dtEtsyIAjD9+3kb8jFZtPplO+oI+A8mYRL
 GoOWYlma4K/Ev/ABYaAWTxwa3Ul6culwDzWZm1Qg1Thnz3O4Kfm4znQtsX5wX7/UVj9o
 CJme1FHJWAt7x56tRujlZEJNnXUfOALQjeMqdY+ao7PionPVuXZXPKyOYR/ehgcS2c6l
 nti6RpsIOErLg1PS208itcEAYcoJb3ThRjqtgWLtnnwjFlsw2z0F1esY0W4Etvjw3CTd
 30Nw==
X-Gm-Message-State: APuU4Z8R1uki8TMvu2HkTaCrznESE0TnsP73eu4XERn7Xou7UTQzzdiB
 0+2ST3skf7aePHzuG7bazxepOjaVXpmLAcfNc5ma/8z5l5jngXtZZiDLcHHElfgn
X-Gm-Gg: AZFdTZcuBco79WfONVZPel/c7kYfPtLTpFS6R7Gagvo9YacVw7xx8fqIn5wYErZTfbU
 HdVMkk2eLEoFQEc8VlZLi6doVCZMFIbh3j2vt7Y/rSRgLFSwDEUC5tpW3caIJilpRfGZjjNAkhd
 nLrLqeq/h1YVTUp9ljIdKfBmvqJf8DLMEwYsaW4eT4vg/HdJ0ufC9wJWVzYpP5qWWvhJu3oHHKS
 ASOOS/8a2AwJdzl4UtOogRdsnEMDbKJK8Q3qmkX24jaTJwOHqNun7u+AusNdjPkVW08hlwzvksb
 EN2j3V4ofJCuWL81XP16HkcHyffIJAe8jDUpMKBjE7RV4Cp37LBECSmlwcnGp2Pfzk/asZyriY1
 phVWvS1yjgtETHGeWTwvm+eiAmfD/8FeFVayqRYeUipZspjV5q55P8AoTlFREGzo0I2NXha+3gb
 Qy58g+T2ToI/0ucTwSGweQBHD8kOdzPXIm9CEXL6W6rTJvkCIdOi+uGc9FH+jTItD7cH5c7onPT
 s0Rvy4XG4Bd9cgqMdHiiDmI0VI/bpkpE1fYcXt288GjCdCwetJlg47WtEryd0vqnLqtqSEO3/0U
 WmtO9epdj4EmdauU5okRYAmSEJqEOviJZowJYb58TVT+ucKrBUDMKk1ZwcEVVA6hL3zYa85IHbp
 6gd/bcLmvFiiE40gmIwRgGcI9Z20oSivJmJ26v94or4q8XG0VVP/+dm/CebFdCEHzoD/mBwgmXd
 HpAQVygIJObXtw8UG+OzSd0f+LDHXSVimhcnZqEXFazlwNzrInK6dhCNYnxc6r5yKqjEPkesRNQ
 0sj
X-Received: by 2002:a05:6870:6111:b0:493:3299:f1fb with SMTP id
 586e51a60fabf-4bc85bf6f6cmr33650363fac.58.1796090507852; 
 Mon, 30 Nov 2026 18:01:47 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:44 -0700
Message-ID: <20261201020116.1873731-19-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-glslang: security bump to
 version 16.6.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Bernd Kuhls <bernd@kuhls.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix out-of-bounds reads and writes when compiling shaders.

https://github.com/KhronosGroup/glslang/blob/16.6.0/CHANGES.md

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-glslang/python-glslang.hash | 2 +-
 package/python-glslang/python-glslang.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/python-glslang/python-glslang.hash b/package/python-glslang/python-glslang.hash
index 5b53cd882a..10ad80c387 100644
--- a/package/python-glslang/python-glslang.hash
+++ b/package/python-glslang/python-glslang.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  32c605822ed63a0cdc2d24f318c3d912fa14e58573aff1d8eac0cf69f1a6b6d2  python-glslang-16.1.0.tar.gz
+sha256  9c09b901149c729df745057dafa815278aaa101b84d2b6e14f16a42de52f97f2  python-glslang-16.6.0.tar.gz
 sha256  17e70c676e1521ff3e4686f04a2053d93a7e28a33be8de7ec37ab0ff72feb677  LICENSE.txt
diff --git a/package/python-glslang/python-glslang.mk b/package/python-glslang/python-glslang.mk
index 92dc86bf6d..b4eef71ddb 100644
--- a/package/python-glslang/python-glslang.mk
+++ b/package/python-glslang/python-glslang.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PYTHON_GLSLANG_VERSION = 16.1.0
+PYTHON_GLSLANG_VERSION = 16.6.0
 PYTHON_GLSLANG_SITE = $(call github,KhronosGroup,glslang,$(PYTHON_GLSLANG_VERSION))
 PYTHON_GLSLANG_LICENSE = BSD-3-Clause
 PYTHON_GLSLANG_LICENSE_FILES = LICENSE.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
