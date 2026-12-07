Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2191C606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 08:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P4pL1iap;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp4t3W5v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2DF940698;
	Mon,  7 Dec 2026 08:03:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OxXA9g5tWkXE; Mon,  7 Dec 2026 08:03:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F11E44068C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630632;
	b=K4lqZwZ4+T+tGPuvKHwmBhTJ0NJ/8HhHJT2OZSNAU75DIlygZuwesslPpbIcD6U12iny
	 0uogAf35dGZSNxiN4rArLYD9AGhvV7AEPohfP7fxWMx02VyMottq0Sa34f73aKV+76vfz
	 3MoXbUwpt2lSQmnEvsLLAgxRxqfmcMllIDzmRaZVZL8iVD/1zfY53SZvhQvBbDifMxZ6Q
	 5FuRuSfaLQSEWZGpo7peUzpp/AekmlazSJXgnNSUV8SVVv4BM8pXIWumZEAq5D4Xe6a0m
	 1HHfcHp4QnWy5aVFSvYvIWn9I++E79diZYNX9RD6YbRQy0fsuCyjmC8wv0vAhHaq6yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630632;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=au6i8iBJzMmwo68HEarF3hfDY0YT2adIFF6V4WcPaKE=;
	b=hZ9CNJG0uW8kb6z7PcQvV9peobFgCgss1RY1TDYUpJL+3KwLb/ivj3sEeS/Sf24uj6at
	 SIeIWCJGfWy0/hdTzBhmy0i9b0FkPpyWzTtlLfY6nrGd5lfd69cN4HVDItuOebUr/1kxk
	 SNovjArPVDv+jUfM8pA9QJt2BW+R8Ti2YAqTvr9gjXxcP5NckTzvySxRZHhh58MgRtKd6
	 THsmS6E6FqPW49V4keyUjcVJQMI2hgHDe3cITd+HNWoOzNbWsr98CKMEV067g7m1pLnN/
	 tO7JsQPA0nCnct16/IQbz0SdaX2h7Aw64GCWRO4ob5SciJ+RhPDbopWeHsQlLn+NcSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630632;
	bh=au6i8iBJzMmwo68HEarF3hfDY0YT2adIFF6V4WcPaKE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=P4pL1iap16YP40b4coQhSXSgFEqqTb4qOmhVArBs8VP3xKYxeE2fTObo6TwIHLa97
	 vE80GuMqK7HmNUIEQaFkrAXsmAwZd1OcKxZvNzBobRPe0kVulZSFs/qKB92v1NG1hv
	 NiLpLhKL76sgR3O6+II7j9v6WWzfQk/LHxOI5ahxCsZUcc8aKwCyLWZANdhZ46tPnT
	 Am54t5XE2sUmYXxwFxOl0jVIj8sX5t3jpRP93c5cQ4tSUWdxsqBrAlAzVNgtTEzCcO
	 AdqXj+HNxBwsGdAIDJnYWj44DJX7oje89In6bJtP5CRT1etLV5rPeFKbcMYOfWrdU2
	 IyodRIRSOZulw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F11E44068C;
	Mon,  7 Dec 2026 08:03:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A1E3D25C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:03:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9F22580F66
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:03:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 69vA8ZkzMS3e for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 08:03:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8393480C0D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cp4t3W5v
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8393480C0D
 for <buildroot@busybox.net>; Mon,  7 Dec 2026 08:03:49 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so1731352f8f.2
 for <buildroot@busybox.net>; Mon, 07 Dec 2026 00:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796630627; x=1797235427; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=agleEfzzSndnQjFhfLBv5r6Y5krV+Z9D61Z8b7ugYs0=;
 b=cp4t3W5vVVUKiLzgmATautf7SdtZzSp5rBNPI3iFuZxTUc99nPt9TFWOaKy/kxYaUt
 3hyzblIb7CxU9cyqFxhQjhzQs1bDn8/qfsIjnwtrzMK5X+gBtkqSjQxzRqmwooPTl8ai
 AWgs29KzWMe0XTBB0b/9HzATLaWAUQ88qGQfxAShBEauxd0f4bBFTASOcLCAsnI5tNbE
 SOdkeXVOIpyxzp2bCSuphsyMIGn72z7WqY5as/bJLvtCuj1rg3JCDPqi5pURJ6bpiZ1n
 cGGoholoEcICcjIVkzSWweB1QjABPiW6XojPQIycNtw1SHYfwCiy0gD470KGkFg+HgHz
 /Ffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630627; x=1797235427;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=agleEfzzSndnQjFhfLBv5r6Y5krV+Z9D61Z8b7ugYs0=;
 b=kd02rvwatyfDwOws4FlxX+4S8q9ku8rFBloOPH/XpMEqlRL6nUUK0uwvBZD/4ai0Gq
 lYXxN6QWQj2mfYOqPPpirnvo4flDlKsMF0CbVQcXXZLjhFsRKcV25RfxPUiB0Qx7jllL
 QnuLbTfhvYBF4x57pFfCMAsl0aoNRHy4chACWsU1dCWfXc/n3LX+BYZT0SlohTA/XFai
 mqqHNZ1YQmeGvlYXg480w12k+l7+JAwEAm7Qx7OBvXsgm7XCIDjwhFDKI35Fp/cvWhN6
 OEYyeVXagI4pP+b+aqkvU9x/XE0RggDazifGaIvgYD2D7Umdw6LvHLMUDDbg6Ev0tQje
 5UPw==
X-Gm-Message-State: APuU4Z9uU7wXQYz4O5qfbjYZlBww2fv5m2v169bPbCZ4mGZAMkEh4c2k
 uUJ6Dd06lceAQXHMCrSsvAYI4MnQGo6T7GXgXFSg9AdPRZRh5eg3+F9WYzQUng==
X-Gm-Gg: AZFdTZc0TPtRJXz97et9R2p4OSw756fyb2ey00M0Vk1Jqh1oIAaXGyzswvnAMHyJ0ro
 2ugvkITd7slA2LNY5BZKa3h056rgoWaCh0rvsIfrTZ+SOUWBvlNWFG+GEln9c+XRrEAnDt5/toV
 xa9AolRRE1b5/2X7xdDwcowQ3w4tL2qPv4IqUmbOt4QPlaVzNmc3C+FVh8G/cZ9fcHHkBYlqytT
 sHVUFHXpn093CXwV8KXekc6R0nQcQkqV+aSD2tcMSWs9FOMiId6NPnrt9np90QIWczusnK0EinX
 hV9IK7rH2pI5GZ/7Gbm9Jy13hmIYwHSmiAy8P/qCrL/dxjKCH7BDK9yD1eITfSDATMMgKLOK/5K
 Os3bPVgyKWTpKUTlpkNSEt+LN2RQqP3fJFv/WhoqQEnGcVnyj5N3VDm+kDB0IHQOWSlp6RBxrpu
 mifjg3KqyBISQXj76MdjPdffp+Bz9kFTkp4KMBcFPS7bwsR7B9dm7n1XzoHhT7sb0vvv6nje2Xk
 GlRb8T/jkcD6s5aWqaE19EDHzDIUkDZrlIHZU0wF3ZcIIIvVazjcgGXM5TfWG8/wo/N6jHddzWY
 qyeTbwaibItOFlXpG4+1FAWMjAxYzE6FV4CJUjBGfj227qSv4Omt0LasoRDvYov+IpUqzxsyVrc
 T00y+tdVW
X-Received: by 2002:a05:600c:4e93:b0:4bb:818d:8d8f with SMTP id
 5b1f17b1804b1-4bbeb8c4879mr193288005e9.23.1796630626720; 
 Mon, 07 Dec 2026 00:03:46 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm638912425e9.11.2026.12.07.00.03.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:03:46 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon,  7 Dec 2026 09:03:43 +0100
Message-ID: <20261207080343.272985-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libarchive: bump to version 3.8.11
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/libarchive/libarchive.hash | 6 +++---
 package/libarchive/libarchive.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/libarchive/libarchive.hash b/package/libarchive/libarchive.hash
index cd5943ebb..147578cb3 100644
--- a/package/libarchive/libarchive.hash
+++ b/package/libarchive/libarchive.hash
@@ -1,6 +1,6 @@
-# From https://github.com/libarchive/libarchive/releases/tag/v3.8.10
+# From https://github.com/libarchive/libarchive/releases/tag/v3.8.11
 # After verifying the pgp signature from:
-# https://www.libarchive.de/downloads/libarchive-3.8.10.tar.xz.asc
-sha256  56cad765459d5ee25a3b761f90c47d99379d28297fbfb72d908880d6b875fb96  libarchive-3.8.10.tar.xz
+# https://www.libarchive.de/downloads/libarchive-3.8.11.tar.xz.asc
+sha256  a3dc0872b1b39da34dc18ef1b944f0f11ffd37425d70ae04be679279f1cf43d2  libarchive-3.8.11.tar.xz
 # Locally computed:
 sha256  30e556b3959e3985d66efefec5eaac51d4995053caa1d3cffe6eb916f146f229  COPYING
diff --git a/package/libarchive/libarchive.mk b/package/libarchive/libarchive.mk
index 75cc034f6..39bfea500 100644
--- a/package/libarchive/libarchive.mk
+++ b/package/libarchive/libarchive.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBARCHIVE_VERSION = 3.8.10
+LIBARCHIVE_VERSION = 3.8.11
 LIBARCHIVE_SOURCE = libarchive-$(LIBARCHIVE_VERSION).tar.xz
 LIBARCHIVE_SITE = https://www.libarchive.de/downloads
 LIBARCHIVE_INSTALL_STAGING = YES
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
