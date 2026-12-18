Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CE0606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QgNcpflq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D82A60FB6;
	Fri, 18 Dec 2026 11:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VLAFeSHa_pOR; Fri, 18 Dec 2026 11:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 23E766100D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593101;
	b=X9Qiy8MdXvRtT8QAAQOiSAxd8P6QYohLJm04pDkLQok16odgIe9ITEI28icaRwfMwaTS
	 vg2LQZFpsQGccqdYxDOTF33Tm89B/4IiP1I5J/7cBn8yIpIj0XL0lloh0EQMK2Vf+O3Pg
	 L3YeHuz1OYIXDuSmfwLP8AIVJYXFyUSE/LHLL7UMElzMswTNScOhyP16uYbuQ9te5NbBZ
	 xY70akiAJc87Y75q87Y1OHQBuBRXlCMU/tD9Sj462Oh2ixOcf4tn2S7TZryIIR33N4F+w
	 s/x2vBGLH+G7bqa0Ek/FQ20uWg+dBkRfu5D84mynzy5gZcaP2ISQ6h/bKT/W/vtgXyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ArVg42oUxeNwG7M9YsVwxN4KyBbKgt6geUmhYNU/96Q=;
	b=cU3aRic8yZA1XhFaQhEMHjlz2AUh/OAqYSOL6qBFNyViCg2tJkbbEO0QHhfhGYZF+NI/
	 i7lvKT//wiydZnLqqNlLYTxN4NMXhTPLh6bP5JpAawDDiZGw1+Yc5LhsZKBa9n2JZz5Yi
	 RfE+hg5hPY7uKtJUPjCW17pcj3TOEOiGP+6urUtgoVBMJCHuvDSVb9an2/CBlTbvcZKz7
	 Rd07jcHAhDsWxs2MiOD5m4LXAXaOuQDAa5MAGcqmjsvBBdN1efaQyQIz445RtxEnLwly5
	 P7Zyg0JDRRBBlMmm7aBA68sCKvED7gBSIos5/oTu5rDTJLl+fsn4Y0/ldoT+OTQ/Qow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593101;
	bh=ArVg42oUxeNwG7M9YsVwxN4KyBbKgt6geUmhYNU/96Q=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QgNcpflq6DeISUzSD21E8fiHZ2EVkildXFMgTSFDb33v6It6wN8UzDAhdrn7oXIVj
	 hif0S7IMpwesaT270FbjdahImDBVsHDkrpHFMc5oYr10LVf6T3hEwUWQYL33Koq6in
	 vPkYhYXzR3vOC0XnyOD1vEBdHyCqOBeaBEJIaTde0AoMzUjcJ+tSDfyJfLt8p9CBC5
	 jatXyKXX2FUJ9EwlmOIErwiSrvMne0nqJNrv5BV9jM7DYLDKGDueP7b+IYzFblnWtu
	 xI62k0sd9qoAkhp6SkXBY2lrmq20yXytOWefRyvXXp6+OWGNCjl0YZH/kL/9qAXVtd
	 oernhI01/z/ZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23E766100D;
	Fri, 18 Dec 2026 11:25:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 07AB7475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E1596822E9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id asFgkH7xXgyZ for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 48D3A822BB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 48D3A822BB
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:55 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so347056f8f.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593094; x=1798197894;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=koiKg17jGVXnPqGrdY9qbtgdEQgIAzFRpe+8lAmF2Ok=;
 b=CusxmB7o8AfaZN+ZO2GqrsOxqE2nxMBvsp1lIREn3qbaaSv3Nqkq7rMfQ7IX/TkDot
 B5mfCHqVbxAx6sjl+2hCbxL1mOXl/edtbzz7ENrGsTi/RuwajlUG5B0YuFoulRRpLDEw
 eXrZHGzAKM46z0pEeMXkyhvIt0H/CEJjuVFs+5lXvjkII2wPMpgokVeT/CNAlviBzF7F
 0jv9Ir+TAQrU7vX0T3mbeEViQeCa3rlDCnBO/wBh7VVbH/cbEyfQQ3K8juR9QWqokY9Y
 GA+6GAfPA/DCxzc81a1XnPgViWleAdvsfA562LXhFFuEjVvqCGZOOqMGNxY6j6ECDDgz
 d5bA==
X-Gm-Message-State: AB4q+uGEzJtPRQ83bbnFhNwpuRfJYagU3Om9mYKHcZGsEP/czHOp1pMu
 WjoAOqWZcBGBqHWnv3XhTBdGNlSAVKEpg0JS04FNkPJImF6BcosHdhryG2V9nQ7wuofUX1xDmi6
 nm9WDD5E=
X-Gm-Gg: AZFdTZfUsuaWCWjzjNfnAG3d0aFb0vARHM0bwZ7OCud+7AEnJopRyd4MZvUhNDngEMo
 jYWh/9Q7Qou7DTdmrHIm89+MB57JXYjZAHReyrGQzHAjsAao5CtXL38RCk2bCn7F0kmQRBi+x4F
 yWWtsR/zHO/eN1UW4kz+YoqUIq+rC28PXL0ZD70jQEAr1aXuTcmbgL2DFLQzuYPjQxEgDSaUPfM
 //PO4BVY90ok1mtWsAPIpJP6dmFLAkc+P4hE+ZFbOsvjBt63s7otnTFetwKvScHn/iA1sAVf6M6
 h1QuHrIbLfGnFbSEEmccOdXPRjA8LRL7sSeYCwlGcmeTNyhmWPPiqbQ7m2wRYW5d6sBUSJ7BAEd
 PRa9CI0VA1kqM/UTVGgCuFVgR4qV0zcFmaxLwB0hHf/8eaUw3Vlw8YHCBQz8X7XGo4FwEJ1OkSn
 niT6nn/0F63bMSI740Bzdqw75xr5ABF8ypqkII8Xex6W94nuS5W9PKKs0monjhBRqkqh4dWdRVa
 p/ka6y+0gKJaoVGHW/c1kNo0fa301ADJmvVWAIsoDo47HIaKehgGrtltRTOUUp5Z7/1ls5Zrv4Z
 apaudzS42tiwl0r/qIrtHdTorZEZZKPUQ8rEMf7YTTHXHoTwiKhWDoB6at/Z/h0oNl908+NhoVK
 MzrcqsTsNO0BRNt6qjw==
X-Received: by 2002:a05:600c:c08b:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bda2c51d6bmr41857715e9.14.1797593094071; 
 Fri, 18 Dec 2026 03:24:54 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:53 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Peter Seiderer <ps.report@gmx.net>, Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 18 Dec 2026 12:24:17 +0100
Message-ID: <20261218112427.2019985-6-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218112427.2019985-1-raphael.melotte@mind.be>
References: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 5/6] package/libffi: security bump
 version to 3.8.3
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Seiderer <ps.report@gmx.net>

Upstream changelogs:
https://github.com/libffi/libffi/releases/tag/v3.8.1
https://github.com/libffi/libffi/releases/tag/v3.8.2
https://github.com/libffi/libffi/releases/tag/v3.8.3

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
[Fiona: mark as security bump, rephrase commit message]
Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
(cherry picked from commit 07c0bc3755d7468380262401c2602ab65579355b)
---
 package/libffi/libffi.hash | 4 ++--
 package/libffi/libffi.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
index 2a98652d2d..3f9b215d8b 100644
--- a/package/libffi/libffi.hash
+++ b/package/libffi/libffi.hash
@@ -1,4 +1,4 @@
-# From https://github.com/libffi/libffi/releases/tag/v3.8.0
-sha256  7da3e2d9a171eb0a038f592ecad3ff2bb2550f3496d87b3b29ad0cf4430c0db4  libffi-3.8.0.tar.gz
+# From https://github.com/libffi/libffi/releases/tag/v3.8.3
+sha256  ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2  libffi-3.8.3.tar.gz
 # License files, locally calculated
 sha256  17b64dc60f3b6897a60f971e288b973f655c2edcdf08b25f3c3dd5549857881c  LICENSE
diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
index e022304193..05bb2b7aca 100644
--- a/package/libffi/libffi.mk
+++ b/package/libffi/libffi.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBFFI_VERSION = 3.8.0
+LIBFFI_VERSION = 3.8.3
 LIBFFI_SITE = \
 	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
 LIBFFI_LICENSE = MIT
-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
