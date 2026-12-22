Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15AA606A33E
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V5y9ma57;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZpVW9AL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B793660AA8;
	Tue, 22 Dec 2026 18:30:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nimjhRh_7t9F; Tue, 22 Dec 2026 18:30:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7E1660AA2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964225;
	b=lJcXPbdoMf7YpFDBnr9i3kYbvc+CiQrNbu3lOXxgolc3GQ7uGlqiaGdagMVWh6W3j/y4
	 LESchI3IJnzCpLrXFdlC+c6Z/MdJAI0kG7OhYrIEZlqsFge1s+o61Mf6wl80kJojcWGC6
	 ne4Q/pCMIYK+Odql+zZ41xAq4aH+1EDbCcvMSrSmWenn+y9Q53wO+DwWrAlEzO6iq6zYA
	 cSgLDprvmNJB069f4h2Knpgs5lZRcEb7qwFLoYU7gsFxxxuiQ9fQHepwftUzWMieReDpt
	 ZA3lc5jp9kespy5VcudsdXQeb4+nUstb3WtUGdsWOhoq2YYB+6wTM+4bEwlnO07jyhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=292qZSabdXhKJvOjSboCc5Q9baIk+EcqAq788k9QULM=;
	b=jEly7gRK4flNeajF+thMjtzqjXwVDDP2pTqAUodV9S4p+B8ZlVzRfyjvFIVXZXaaN44D
	 GEwG2uJjKradEyHBndYuLuokYM8/FIktIGECBHwMkQj/3lz8MKUUpEWnliKTX5PonVcEg
	 qZG+IN/WayiEns2RJKS2OIi7vh0xqgDwacKwxcXHG7dA7dq9nwjE0CRhB2Vk4nX9h60mH
	 e43wUTVUUMDSzSQLT3XUlyMwLKSL7ySsfOx60+4WnSoB2WX74G8PlJengkJEHZTJa1TRS
	 /fvjJ2OTYc/nJAXV2x6n4FgH5Y++EWKwlKkCOwkfEZcR7/+/orx1paAVsSJQ5SSL93w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964225;
	bh=292qZSabdXhKJvOjSboCc5Q9baIk+EcqAq788k9QULM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V5y9ma57ChOcN71c3uW3k3onbKcKYvKJqf7aCX3hB4Hw+7dO3mjcRqO0MGHcY3i+0
	 26PNJXQGqSdVoRqqqseXj7V/NhQsycAdzihcjPf+pm73xcbPEPouNZ+INWfituFhLk
	 57NEpKTPS6t/F7RxXHDR6Y2gpuFRjqNnPINd+axRkCjt0eIIEQq78JNddzy3KW6d7W
	 a/NlYyRA0w+NUx4nzrdkUlqqlZhZTSm8jM+EI1QPEKvt282IRcsgvWr/3dx8nlTOQr
	 4kDWNvFv2o0S0DHsdgrT6HzmPGKhWVS7TV5aserEyVadSVLHXySVpIQGtNUgkxdYpH
	 A0+7tYLW3hw7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7E1660AA2;
	Tue, 22 Dec 2026 18:30:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 89CA9352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:30:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 705A580E67
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:30:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3NsFTWDtIGyb for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:30:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 868E080E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0ZpVW9AL
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 868E080E5F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:30:22 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so9446935e9.0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797964221; x=1798569021; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bRIn05Xg3BXpg64LhSLiIyIOXCcIbYp8ULoVfY4+n0o=;
 b=0ZpVW9ALQJXEWZycvlf2v/kJr8UzhYBiyo33Y+eGMFdFPw22UvOGivzE6P3DAYLH4S
 etFmWA2AzncW9GY1CZr36znI2pqAI0HFtA2dWhKLt+3I28Jvnf10kHKsPdK/Va03DhdY
 9eDRa63/f1El8MoBH0AMlu4XPffHv7NHspFf5L65ooryW+CKnTjJLFqNjVcZGdgMh5eY
 HEP3xJqtzWjvSD7zNNkP4nMFUHwSwoY5p9YxVmnV+NE31JlptdXjC1/yfLvfgQwHN3ys
 vnpnDbnMdOfNfqijx1kShmJDGd8i/Rj+XnbXsdEhIz6va3ufbq5xzdo0qsLZ8XKn25sG
 gDww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797964221; x=1798569021;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bRIn05Xg3BXpg64LhSLiIyIOXCcIbYp8ULoVfY4+n0o=;
 b=KUAQohNFIhUVMf09s1smmmlIq38DGJDxnierAv/SXDoxJ0yyghiRYpHdtX1e5l4HnK
 LgIfj/tNzh8IZa5jDnAmSnoMW/WmTHyM/A6omvcO5icK+gGRXZBVG8eG1Ffy4yF9Sy8u
 cMAywBEhH6T7J3SmtDXp6ybhOYs/3PNwR7F5GJCAZrj9EZW3hG8aGv3UIo6qMVgm3vIF
 E8dvqI4b+Kfve8YHViVES8wMSmdapRpJR+PogiD2tFXTHiaPBsnR+LasEEymQZdD+8cx
 qVFd4CN02WCuGPyQxiNJkd19XwB85zMvXObtH+crO0PVuZ6z29YZ1SkZLUYMdtdwRz/2
 Qcsw==
X-Gm-Message-State: AB4q+uEbGtPePIGzSLvCLA++sfy3ZG4eid9s4ZIAlkydpIuQipxxB7tl
 bj5WLRjTn+K0Rxz9z2KangEpZKXFx/kBg/Uq2g3UcMBSLno587gzasfSYu0//D7QtYE=
X-Gm-Gg: AZFdTZdeO37gAX6gnRbrpW0FfMmbmNuVIx109AV5agO6U4Q3bsVUVqOcSfyBFbPSFsP
 O5gcEL9+gRNkgtsjYLUCZmJq9Oj/59xfHwBN9i5+gs83mbLELgdqM1LSFM0uZVkh5QF/qwHiqnf
 Ken3EqPiM9Ptgt8L8wvOS/TT2c1EBK8jD+6Bn9sKQf8uMWZTPonjv+DDovvj3S/jaGXR/9HtmaS
 +mZJnrsSMlDZ0QCyrSPlyjG41d0BuKqeDYrC55k11BPULvr0trd895PEt4s+++YAY+P5IyY22KH
 veZGupQm2HgVfhG1JYzz+uydmvwuRqDRyVaf7zq/+bpsLDxTSItImq4t2+ilMdHxo44KVbJ0ePZ
 PobveJEzsBonphuTSyRjAUWSGIAJtAp7Vkk1aELQMqDfU6MHizRPfFTP8vTd034Y1DGL3qNgR8S
 oG/2CXmW3wMU4+3pTs5xIfXRofhRu8nTklDGDT0asggl9M028M1/ddCs1zMmjzrOmrSLWaWiX/4
 gq2H4z4Z2gm9Y9cRFL0g18X6lxH7FtYQpBC8+bdC1JSlU1ea1ccCKNOtoUoPR3PFRBkpOi1j2LM
 k7NlDXlEVtQ+1KJizxjouP/or5ULctgi8k4hRv21VVkpN9JlHLxlFm0ygz517jL0Na65SzecATM
 DkKWi91z3B20NIm5xQg==
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id
 5b1f17b1804b1-4bdcf85bc2emr55432895e9.4.1797964220930; 
 Tue, 22 Dec 2026 10:30:20 -0800 (PST)
Received: from jamse-laptop ([138.199.63.85]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm61434225e9.2.2026.12.22.10.30.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:30:20 -0800 (PST)
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
To: buildroot@buildroot.org
Cc: Janne Heikkinen <janne.m.heikkinen@gmail.com>,
 giulio.benetti@benettiengineering.com
Date: Tue, 22 Dec 2026 20:29:15 +0200
Message-ID: <20261222182915.881940-2-janne.m.heikkinen@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222182915.881940-1-janne.m.heikkinen@gmail.com>
References: <20261222182915.881940-1-janne.m.heikkinen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/ne10: reintroduce ne10 using a
 maintained fork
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Added fix for these:

Removed ne10 from Config.in.legacy
Removed accidental "X1" letters from package/ne10/Config.in
Restored source/ne10 to package/Config.in

Signed-off-by: Janne Heikkinen <janne.m.heikkinen@gmail.com>
---
 Config.in.legacy       | 6 ------
 package/Config.in      | 1 +
 package/ne10/Config.in | 2 +-
 3 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/Config.in.legacy b/Config.in.legacy
index eae9d9c5ee..030aedde6d 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -152,12 +152,6 @@ config BR2_PACKAGE_MPD_LIBMMS
 	help
 	  The MMS plugin was removed in MPD version 0.25.
 
-config BR2_PACKAGE_NE10
-	bool "ne10 has been removed"
-	select BR2_LEGACY
-	help
-	  ne10 is unmaintained and has been removed
-
 config BR2_KERNEL_HEADERS_5_15
 	bool "kernel headers version 5.15.x are no longer supported"
 	select BR2_LEGACY
diff --git a/package/Config.in b/package/Config.in
index 143b0f318f..9c14ff4b6c 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1906,6 +1906,7 @@ menu "Hardware handling"
 	source "package/libxkbcommon/Config.in"
 	source "package/mraa/Config.in"
 	source "package/mtdev/Config.in"
+	source "package/ne10/Config.in"
 	source "package/neardal/Config.in"
 	source "package/opencsd/Config.in"
 	source "package/opensc/Config.in"
diff --git a/package/ne10/Config.in b/package/ne10/Config.in
index 0d7383d4fc..11f2c85a7a 100644
--- a/package/ne10/Config.in
+++ b/package/ne10/Config.in
@@ -1,4 +1,4 @@
-X1config BR2_PACKAGE_NE10_ARCH_SUPPORTS
+config BR2_PACKAGE_NE10_ARCH_SUPPORTS
 	bool
 	default y if BR2_aarch64
 	default y if BR2_arm && BR2_ARM_CPU_MAYBE_HAS_NEON
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
