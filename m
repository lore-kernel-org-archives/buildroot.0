Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA67A606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JEPOfeHE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9060C40BF9;
	Fri, 18 Dec 2026 11:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jJx1rIgX0GSP; Fri, 18 Dec 2026 11:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 999D6410C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593097;
	b=TjDUz1FJNELPH8o7lf/7Ur9pwYl9U4K3JFCKCYZY/n/goIqqZFSWUgOW+e4BGCywChmu
	 nWoHJpgNgXfjaCp4uTMM2STDi2dhaavW9q54xTKIu1mqWe9VimSryBD1/Dldv31KzbH2z
	 FG9qZ93Hoaguq+/NxQDSLt3dEjothndQMXRA2+hnlrjgjlJW1hYCqwt/rV9B6a1htzg5h
	 kcic+Ez4mgnQr6HygfoHMQXMa2O0cxAVB6/13m1+xwvW7IoLS9ztZ4FEhLAfLlFvYGLRI
	 MdM/H4EWKDC6ieFxQRUWAssmGGgZtjMdXFChJoPEwlaKhk00PP8jV0aaTSHS6CI0+aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=y/EgEb60ElT5K+Lx33CjBV2CYIJQNXzu9MnbF+uNwkI=;
	b=g3KO+y1b8lL/esU+zcUbA5qNUWHZnLRpSamNHL66p4+3IcblYiBEXvPZ+yUaXIAVLOfd
	 /U85ldD/lm2PDUG0DvRUVuzfOKvkcjCJbIZ296QmAd+5HBfCk8m+SOpJXkVe+jzjCxyf6
	 mRTe0VGW2gXZzzMjVEOXo+kDXdLVyJu8ah2EBAOXYNAhEgClIol5o/Jg9/0qttURObwkd
	 CfSPhgBPW5Booyc6Ul6LHxGGp141sgCOxL6j2t/O9o3h21nW0ib5kwxxLZNGMN4rTx4qf
	 OZpOAb+KOBZGVI2x8Ik42zs1RtMVJ5U1QwktezmO8yB5RWRJNNq2LjQKUIRGZiEd8Uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593097;
	bh=y/EgEb60ElT5K+Lx33CjBV2CYIJQNXzu9MnbF+uNwkI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JEPOfeHEmZBRCPN7tXhnLaTgQphVLRZ/yyl8xMnSy+/6sfPK4tFtCiWikOSEgNGlX
	 slj4KmLhSecNEF1V/SR0/IS4sGQff2ZiX8fA2ujeo3OeeiNJ1Y4VPGdGLTLYiuaq2i
	 Y7Qkk7c7pAIBDdX5u0uYxUtsskDXqw1WE2wb8dHXzheJ93B40E0rbbDNhySfXTvoWc
	 DJg/jl3g67f/7VpJPZt8Ye5l77/hC3pyjgCnikhm84Ckhsv9/eDOVctFXHJamgv6eC
	 NRGyhd9Rb8B2pPH0jG436SC/Tg5hrfj6wXjD/QhNSbYZfuUhHBE/6+DF+185zwmSoR
	 ZTUSk/6spEYLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 999D6410C8;
	Fri, 18 Dec 2026 11:24:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4CA8475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D69EF60FB4
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nwKXdtFDKwWM for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E83E460A6F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E83E460A6F
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so18146325e9.3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593091; x=1798197891;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1joiuZOtn4EhlkgbV+4howNDe2modPAzUCxINuRkQ18=;
 b=EJsaheu+K/LTtKxsQMWgTDr1tTegkWYdoYDrmitvEtOGM0fuDMJN96JH89e81I8VWu
 OTmzrnHVW3Wb+iDsGOyJSgFSgt1dHirERXR/KVaORsIi7FBe2KjAAgdGkXNldn15ogMS
 amdG7kBYYkaaIWLoFsZOH88V+/fNxy2kNCpUEr2JGfeShJCeeHDsKHaNsBkNVZKLrnEB
 b4NmGuiJYN1TldfsQl/IbI5BTlIgvWwxFvjYTRjCG1Kx20OnrDQ/7/Aor9TAf0AFQ/A0
 5IUTspqFHuDJvDRSVJINlYKq2/fOHG4CUEx8yiNAT9B8PLAe0c7XBCYPAoAx6lNfU1lS
 8JDQ==
X-Gm-Message-State: AB4q+uHt3RYglEdWTkNXajnc90z9CDtjlR7r15nXGhAHmcdPZ57NRG/n
 O4GhuPdbAVmR6dL/4LHVE6zcVPF7TbTd7vyz9O58MVNM53Gp7MwTIHmQIdJJtbf2uZ71ao85f11
 dWjlzQOQ=
X-Gm-Gg: AZFdTZclluQk8hf0Vj6idvIRo3o+aZdSB869y7ewCNp3SyB49O4CB00ABrPeOQ+5oLv
 ebeRsgUe/UO8z1VJRhAF1kX2WB3Zhdi9n0q1m2oDaH/uhGSwb8IKX2QXwgWjdiBoMZCAPcXsiEC
 uB1xwIPthblBG+35LDMk2hUJdHpIzcz2fNm054CdE+TbzeRWkiRK/rtaBCblNN/GipnQVcCP0cR
 aowV7Ujo7XNoXkfCJPsyHg0J3XZNDjuEUZRKdESMkG4NnJK6Fi7Adt5uYgNF7LqPmlxxKHi9Erq
 uLbngdsgtL2AZlFqmGOq1H+SRU8fn/SKIdd4iMcP6ygYUju7ZUAHjbQ4yn+LAYows6EnTCJwczE
 AULOzmGetG1uKNWEkqeSkOFIV+G9JO21+PwjYJqmt5sONs+BdEqfk8mmjqgNb5ktR4RY08maG0n
 ARfbdpfLkYp3sHR0A2xb4Cv8ujT673p5/Gc4h7AKNko127MnYlMAMHHyAqcf4hXWSVha/Cs9aWo
 nAhaiEiHaWinazpwM9N+4XUS37KtpkTouUw83E03IzFLE0Jcn0wanMEjQaZ3i6wsZvMgyrd/ZKN
 mrh6QheKKPO0NnlrAzTnpBuueZ1HKYLUnIvkJ5UYclHsqCuFG9+SXMGVUeFoKgzs6E17WPYHkmL
 JoR+93Q+XW5SaSFezsUad21BwtCuiH3zc/UFZdQo=
X-Received: by 2002:a05:600d:18:b0:4bd:94ff:c1e3 with SMTP id
 5b1f17b1804b1-4bd9e0cfbb1mr71753325e9.32.1797593090878; 
 Fri, 18 Dec 2026 03:24:50 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:50 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Bernd Kuhls <bernd@kuhls.net>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 18 Dec 2026 12:24:15 +0100
Message-ID: <20261218112427.2019985-4-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218112427.2019985-1-raphael.melotte@mind.be>
References: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 3/6] package/libffi: bump version to
 3.7.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernd Kuhls <bernd@kuhls.net>

https://github.com/libffi/libffi/releases/tag/v3.7.1
https://github.com/libffi/libffi/releases/tag/v3.7.0
https://github.com/libffi/libffi/releases/tag/v3.6.0

Updated license hash due to copyright year bump:
https://github.com/libffi/libffi/commit/4f7ef24565eb60e8a093bfeba0bb77d5c576c311

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
Signed-off-by: Julien Olivain <ju.o@free.fr>
(cherry picked from commit 102d5c2c918af677ab996d6cdc73e980abdaaf75)
---
 package/libffi/libffi.hash | 6 +++---
 package/libffi/libffi.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
index 11e30e0e44..5f34afd392 100644
--- a/package/libffi/libffi.hash
+++ b/package/libffi/libffi.hash
@@ -1,4 +1,4 @@
-# From https://github.com/libffi/libffi/releases/tag/v3.5.2
-sha256  f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc  libffi-3.5.2.tar.gz
+# From https://github.com/libffi/libffi/releases/tag/v3.7.1
+sha256  d5e9a6638ddbd2513ddb54518eb67e4bbe6fa707bcc01c10f6212f0a088d819d  libffi-3.7.1.tar.gz
 # License files, locally calculated
-sha256  d5699fa516968e3a1550e6c902b7441c78856f2603d61bedd0b0662a26655366  LICENSE
+sha256  17b64dc60f3b6897a60f971e288b973f655c2edcdf08b25f3c3dd5549857881c  LICENSE
diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
index 2f3208333c..c24ce22c84 100644
--- a/package/libffi/libffi.mk
+++ b/package/libffi/libffi.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBFFI_VERSION = 3.5.2
+LIBFFI_VERSION = 3.7.1
 LIBFFI_SITE = \
 	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
 LIBFFI_LICENSE = MIT
-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
