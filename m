Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A93606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QVNrrFf0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tv4iF6X1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C60A581F5B;
	Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2sgHvIgMJ67i; Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1DF781F60
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895299;
	b=sCKCGIaG6O56kYgHkyuf62VHr5xjY2pXJtHWaSs4KmWdoSqtZuXkAQbZqWk/yzX7tYPe
	 xsjWFwFU18PWeX+Ziq1Z4bMKs2MXGX7sQ7BxUVEVJ7yQKoxDI9OEYCJDBRtiMNlDWS2vu
	 wbYZ41igP5Rf1NNHo2DGTNb0lEBwdbAbIFoNfm8ds5QImoo9jFfPUh+L/maHw8l6YaDAa
	 rwtVLd34BtbhiNxIJwH6SahXUL8amyMr7qjU+ZbHqN+maC612hylvTvTyDImDUVRaos7D
	 elvoh6aW2IHWWHdAeRWUjk0XzsZOyY7grazfr84Tarbe19D0kQnlf6mtowjEM/+Tmlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PxoLqwBoOzkguVgCwSLMwmu7bb4VX2W1JT6NORPVBco=;
	b=N85P/QszbfoHIkKgdj7uMilnS44kMnT6FuZzr//ApuqYkSd8qxd1SYTnEOfc5prohZx/
	 P14TRmFWOkPPefyN2eGRp5lWQSi43U+UyHEiGOcLsE9kH0MZ2tsaNKmhIUq8SFGGrJR81
	 ocffzHTO/zFvXxgiJP7493MEQgFyeXwvldYScTZUayGycKjsYvvch0pwgEvzMbzu1JGDx
	 mYZetZNLldypZMhUzIwfEH4j0xOGl/2e43hsmkLEHHz2Njia/idmm8e5O3j31RTYKSt1A
	 ky+LL60kUSngGo/+NMTNUe0PuwgdsRcCWEkMD8HmCfVEsV2YrwXUVJLnXFV2z3islzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tv4iF6X1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895299;
	bh=PxoLqwBoOzkguVgCwSLMwmu7bb4VX2W1JT6NORPVBco=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QVNrrFf0KGOMkn6cR5KL51RrSjdS4K/Q+2xn91FALs4cAWP6qsN4nsFz4cynK5rxH
	 DmhTuzcUX9EFQxW3Wx4YajHxYQCJ2KHIofvIH52NU+xgUpl/JHaetr4ZkHpAEz7ZAX
	 PxPJ9FEbcr5AzrKbJ4uDbtjonxERe/VqLcb0tUAIJxw/9hzvgpq205ZcHG0ee5gVGY
	 Ra89dJDRWrFDqJciZ5sV5lGAdDL7way+wZ+pW+zbaDlifwW82LEUmSIGQmehL1QLsr
	 cOtlegHknzata/fhGPNr3u5oLruqpW+5oi+efaAFwa/yZ8eW7lnp8vsQh+aSftomBn
	 KZV+vcDrMByFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1DF781F60;
	Thu, 10 Dec 2026 09:34:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 356C2762
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B94881F60
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a9KDbD0PAjyv for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1ED0881F5B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Tv4iF6X1
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1ED0881F5B
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:54 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso13179335e9.2
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895293; x=1797500093; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWgyFqCOrlYEkkrObqgUztQyEsjkSajHhsLYTiK+gWU=;
 b=Tv4iF6X1TJuLRYZnmEwJYaRDeWIr4scfuXm43U6aPB99oWy4GTI374oqkWkk66AX9h
 AhWLOPPiE6ewYg8kAhQuWgj3jfGoOwVJiIbP+lD/Fuv79Ju+LvaJw//0nvLnKpbjuUFK
 CaMsV+0/T5TaLzT2SXqYccMbHN0IHlA1C5q2ixjFFapnLvx778VhlvgaqixUyYqUiPfG
 Ao5CoKWwxkfSAQ/DywkCxhmNkEbzcl2RFOh+Pk55q4DRpA/yw253JxLLt3GdPwdhAhmO
 DUMaK3wMkiR0vLv8CfpQFt81lzWditnX9UDFazay9T3lwVQvgabsvjbgQbHHfM6aAxL1
 vfBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895293; x=1797500093;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uWgyFqCOrlYEkkrObqgUztQyEsjkSajHhsLYTiK+gWU=;
 b=QjKbjqk8HvqYv8VaLUrpCRAU0cML6XPhWNSyKdL//BaoBWHT/ONJ6BayG/sJsioekn
 gTPzcrEffmrVRSZdjv6hqO2qpDd24hL1G/iqOuTWLvd8RDJ7i4UcmC93RJhnNTaEkst0
 AIog/WuwF25C5XbARatP/Qrqd0eUD+bSP6sKmawq0Echa+nZuqCAEtmAGtfbKHAkuZez
 UOEWV2TuvJAnNaTFyt8wnRKxY4LcEYF+7HkMejv3LbexJZzpZQTjVmNXE50ythR/eBmH
 uH2xFhD/WXyZ22tiaL8+1ZY+NnR4H7kyR0+mKIQE6VGv/3ql85owh+5ZqXLgE0HDAGw2
 TDMQ==
X-Gm-Message-State: APuU4Z8sCxFIaGEndDWXxpXZaq1yT2pbDptTPf64qB7p+em074O4amQf
 MUUlKSg92MAjEp0+gHnh7V/Q+ZUY9uBIjT2Fz/uJ1KIjdEDxT6o1kbx6l8bUHQ==
X-Gm-Gg: AZFdTZcDIOrvzQedj/3nEo1sACDul/cFOhxrY0pAdPA3BYEzAzT6LSfUjD8KBqU08dq
 j/JOcUWVVVPiBsWfsZHrK9CpfuuHJo7pqrTz3jKdkaVLJ8bBE99i6hwEdhCT7M5klhVt8tPAoMg
 0uFaCJlZH+rRsVp1uEEht5LhaUvhz3nH0IvxLbTRpV8lOqGGccYdnnLphehtQLbln7RxxeB78/Z
 gDXwoJhBnjWt+eUwIvtqb4Vp5BkBt/WvDR/Yl2oXmKKArN2Ha3j75DR+cBV3UyCx3iLNguMGqMt
 3Ro8J8a+nBK7vqSbZFCj9WHo2aP+zSbDZCLwD9EhnF75eNzWM5rDjTxgS+MUi6YnPYslP/6ZiaL
 2/MAuJv8bqrYtkzYrPxvnxy9dHdybWk66STAwH3Yrcbi+VVdmNxyNMDBkCUzLGx/U4nT/O9ljM/
 +pwxMN7rW3s8sCKNS5DX920AKP0IET8LpdJSFlk8NZ7hxxCLZfOitniOZJFrS4+0OEOlT6oCPNX
 xxERumRTwzL8YA3OAjPQ0XN/+jHPRlwFAQ1Tl62CYAHzQ8wQhFYrIKyJ4B6NrJWUSKeaWaZKT3L
 ztiEkb62pUoVluWsnJ23NxgUmKwStVsqttC8/NmElMv3f0spd2zahhcUw9leYcHasZFqXmLe+Q+
 FHNOOx7Bk
X-Received: by 2002:a05:600d:a:b0:4bb:65ed:b55c with SMTP id
 5b1f17b1804b1-4bc0ed5d78amr82988255e9.33.1796895292686; 
 Thu, 10 Dec 2026 01:34:52 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:52 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:36 +0100
Message-ID: <20261210093442.2993-2-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093442.2993-1-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/6] package/luarocks: bump to version 3.13.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

this version includes the support for Lua 5.5

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/luarocks/buildroot.lua | 2 +-
 package/luarocks/luarocks.hash | 2 +-
 package/luarocks/luarocks.mk   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/luarocks/buildroot.lua b/package/luarocks/buildroot.lua
index 2b5235866..3b95745cb 100644
--- a/package/luarocks/buildroot.lua
+++ b/package/luarocks/buildroot.lua
@@ -97,7 +97,7 @@ end
 local function get_external_dependencies (rockspec)
    local t = {}
    for k in pairs(rockspec.external_dependencies or {}) do
-      k = k:lower()
+      local k = k:lower()
       if fs.is_dir('package/' .. k) then
          t[#t+1] = k
       else
diff --git a/package/luarocks/luarocks.hash b/package/luarocks/luarocks.hash
index 9c69e31dd..e934a3a9e 100644
--- a/package/luarocks/luarocks.hash
+++ b/package/luarocks/luarocks.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  b0e0c85205841ddd7be485f53d6125766d18a81d226588d2366931e9a1484492  luarocks-3.12.2.tar.gz
+sha256  245bf6ec560c042cb8948e3d661189292587c5949104677f1eecddc54dbe7e37  luarocks-3.13.0.tar.gz
 sha256  660773f53ed17cd0d8be7d67168c25e8cc664a506788c7b5971192bdd2994a9d  COPYING
diff --git a/package/luarocks/luarocks.mk b/package/luarocks/luarocks.mk
index 43d099726..69ce6191d 100644
--- a/package/luarocks/luarocks.mk
+++ b/package/luarocks/luarocks.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LUAROCKS_VERSION = 3.12.2
+LUAROCKS_VERSION = 3.13.0
 LUAROCKS_SITE = https://luarocks.org/releases
 LUAROCKS_LICENSE = MIT
 LUAROCKS_LICENSE_FILES = COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
