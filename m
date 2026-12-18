Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF87606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jfGdNIHd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 130D560A6F;
	Fri, 18 Dec 2026 11:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PDIao6lz-Ojw; Fri, 18 Dec 2026 11:24:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C2BD60FD3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593099;
	b=P1FaL8Iy/SoXNTB3hudUnKOkfEQuPDqsNiNIh+s3/o6YOMfB5t7WBM12/YQWNahr0meN
	 6yBmg5rZED55RG7SkA6mAirhcdQLVh/a68RuwedqZr97SbfCQBOkNmFcdtbQ32smCan86
	 4C+YqBchZOr6Gb32n8dbOT3YHfiUymyej0psRnPdlV2cYhMg+x5Dfk4qJB1lpgpQuN2S0
	 DK4rQZTeez7un36NpGDbOvZ2ARE/hgTYm9zWBJ7lCeJy6N2oYpHv4wCUOIqJMmDqW6BLd
	 9cIi4VoW0W2Z/5HJ32NSAlJOVDN3uMVl66AQ2a9MrZHq6FfunSFP6qffzUERwcAE58g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uJ6ifkiDQy/V83B2WDBsFcPFP9TXvfwLRX61KZ0/YpY=;
	b=tbQk+FTDYy2a14fPz2s9dn1GMidPfv/NB+JU0kzfz6pYoIiFpWFj1Yznkw96BrncZBIu
	 IahbfMl14Tyha/9zHqq2p7Ns/s5Yil38HjZkY7xXLAmRIZKGDwsXh9fK4+vm/X3LgZTZu
	 JiE1rylxmJkaYbQ+f3oCj6oxgF1sX9whkn3ya6QjXb21TZ2oc9f7gMMfuk1SPJYlJLjtJ
	 dAmtPiAw8Gp6+q/n9MbbeGhnFHSXuJW1EkfDPwBW6SPTIvyjH4yequ0FhD1Hp/0aigA23
	 ObI0fEJ0x2II++V+CTNlf8dkcNl2UBwIYNUIDkSHVkuehC99DiS/dMXSFVm6QN4kbbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593099;
	bh=uJ6ifkiDQy/V83B2WDBsFcPFP9TXvfwLRX61KZ0/YpY=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jfGdNIHdp8tnGHmS1gH2ZNgMxZjjlrrSkYEvTjC3+kyhqgr4y+cNccA0lCX504CY9
	 uMixac2mXQ/b7fo/hx9uCCtVY7dOu0kdRkKHSLJD4ZDmbR7DpL0/VZneLzfkw53FTc
	 hM4pzW9evfnwlP+ziCaMljqnruP0Zxit01ZRW6av0cGtMFT5GaInmh7xUS04jNBcCC
	 ExLavOJGRIAXqqd5V0wOAneRHSX9zAHXVpC4BR3rLLAH414LTzuW83xt3QIxtuI16t
	 nR2Sl+QBPy7FmwDxaxACxhJ65aHw9pyOlQMGNsMOOf1wNiLJ6TnAbL0eWX62r6/i8b
	 ALAupcJ4VVZFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C2BD60FD3;
	Fri, 18 Dec 2026 11:24:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99A86D7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 95868410C6
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dYORnwHqJ-oT for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 984AF40C07
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 984AF40C07
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:54 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so13844435e9.1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593092; x=1798197892;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gG763NTOePi8QL0oJB8pMd5napTQEYWaxfYEfJ1FoY0=;
 b=X/8ekdNBhz3ltfVkKPMDjbRTUOmH629Y1aV9pERSXbFfJBzQgSWkwipCjMeeVjt33T
 zJKhdtQhONr4AzpgFUCAv79X11pHYVjI5Laq/5fI7iTYwC9NrMdv9RPxx2Oepe0ygrMY
 0m107HIRoaZOu9Jm8pN6e8/71ZSNRWNNYeIk3rMQ53DeoyUG3Hi8F2LiGt5QjJUOOvJC
 MoTUSgtHKgJJBJFPtqlfmh5ryCYUGXHWKhC7nUQLOqnlrDV6cg5u30aApj4XeTTT2yJ2
 JnOm3KWZoQGinLYO8YUq/e+Ps4UOvtraN6ShdYY/izIu+b5VvtYwuRoO6mzdrILr0yuy
 k40A==
X-Gm-Message-State: AB4q+uEn7Sct/+kv8vYwwe+vnjOa8MWTZmJ9Rt6OiP0CZSZ/fnDGdTrf
 rgnsLKtDYowlbJhX2CAtF2xJ3lNkC+aUFbKEY2e8ofZk/1+TNUqUkvAcXLF5LvyTkWGfPMvg84e
 EwlZZLn4=
X-Gm-Gg: AZFdTZeKgEsTGtcMzch2w1TNoPe8jLEgmY2G8P5k2DlnKou7Bbx3fIX+o1oYiIxxRmO
 8jV+G2MRY3gfMFOJaCp8tOmszU+dXh2ezRvR/p9x5Xlu1akXZq97cK/C952kul5MLc6etrcHTmK
 514IGHpZniQvAY9ns0i+8FO+TuqIlOp40q8EE7675xKAFoD6nl7AEs4gxX2VXyol9DKRyqZd8f+
 bmywvMnQe7QWFyGTPQhX3Z8LK3ZmUCkjQ3I4pWGO8o1hYmoBhc27bkS/x8j5qOldHu5UQDX7kiZ
 e0CawAqzyCZVZSgPbh3154HbZHhFrVa9r4Avwkcxz/t55yuyEF5gLlmxQzCm+e93Ku2MsdP/jN1
 Rxg9pjGupo8U4e++hnzXaFFTth1ey9NAtYkhFfjT+o04NqD9ckUSYusm7paYLdb4ZrI7ajVqJTC
 cehv37jnJ/9it0tKsT9oa9i/pWkWJevEGba5srGYTuo+ppO+EpG/QXQZXEv8AeLHoCjOpn818a1
 28oGFUoLI0DKwL0nzsoxvQX9FINmFXu346NjRrSEcMUhzPpVitMIGYXFi3ojmqroRJtdesL+Ceo
 dlOSG3L3QH8LpJHqRJDGo/GXX9ttIzd/aLArOpCwEmnF6UB1eNuwpiRkdLDgKQ2Pr96LBgSA4am
 7AFDjpdMBmDF/j+BZcqc=
X-Received: by 2002:a05:600c:314a:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bd9e0bba58mr93506095e9.13.1797593092682; 
 Fri, 18 Dec 2026 03:24:52 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:52 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Bernd Kuhls <bernd@kuhls.net>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 18 Dec 2026 12:24:16 +0100
Message-ID: <20261218112427.2019985-5-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218112427.2019985-1-raphael.melotte@mind.be>
References: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 4/6] package/libffi: bump version to
 3.8.0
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

From: Bernd Kuhls <bernd@kuhls.net>

https://github.com/libffi/libffi/releases/tag/v3.8.0

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
Signed-off-by: Julien Olivain <ju.o@free.fr>
(cherry picked from commit f1f7f6d77600a5b9a30c6d6a196825ab1d58282f)
---
 package/libffi/libffi.hash | 4 ++--
 package/libffi/libffi.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
index 5f34afd392..2a98652d2d 100644
--- a/package/libffi/libffi.hash
+++ b/package/libffi/libffi.hash
@@ -1,4 +1,4 @@
-# From https://github.com/libffi/libffi/releases/tag/v3.7.1
-sha256  d5e9a6638ddbd2513ddb54518eb67e4bbe6fa707bcc01c10f6212f0a088d819d  libffi-3.7.1.tar.gz
+# From https://github.com/libffi/libffi/releases/tag/v3.8.0
+sha256  7da3e2d9a171eb0a038f592ecad3ff2bb2550f3496d87b3b29ad0cf4430c0db4  libffi-3.8.0.tar.gz
 # License files, locally calculated
 sha256  17b64dc60f3b6897a60f971e288b973f655c2edcdf08b25f3c3dd5549857881c  LICENSE
diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
index c24ce22c84..e022304193 100644
--- a/package/libffi/libffi.mk
+++ b/package/libffi/libffi.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBFFI_VERSION = 3.7.1
+LIBFFI_VERSION = 3.8.0
 LIBFFI_SITE = \
 	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
 LIBFFI_LICENSE = MIT
-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
