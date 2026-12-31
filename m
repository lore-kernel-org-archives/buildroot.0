Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D91C606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 21:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lt2DFcN/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihTbV9Oq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A71A405F4;
	Thu, 31 Dec 2026 21:33:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t8Hdf80ZTQVz; Thu, 31 Dec 2026 21:33:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4719B40486
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798752801;
	b=Cgjm7nZSdBevjmMDToeFeOKzW88Q1gyceKYvErhAj2js5FBStI0IGuQSRMy/99vlUIIR
	 uIPVDYYMC2DvCjX0dJiCXrdYldyTNRjx38uzEbCUsjWNk5cvQV3nuyT2g5CINGg4qFe1Y
	 RHVrC07Dgd9Ubv4RHSZTkQq9ug7Pyti5y4FfSGtinxG++4MwBIkKVwJ6aI/pnekUDEwZg
	 NG6FbgqRUa0RudVIKxA0tSF0vTBPIgT/n7D+bmHwXSnjQtO2GaNPmWqFSkhNDcL9UK9mO
	 6lmJ1JiSeqNEsZl9XNAlYkRf75Jp2DIY1z8spZ5ZOaEUqD0vILNBOy7GVRZRLglTibA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798752801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m+yaQAIxJdEwkw18cL9sBGwGluAA4BYEFv6sZLOhBPo=;
	b=e6JCDyCKE0T2l+0JBIuFp5c1MzPlOUxJyFKams1e66WRc3VfuXsqVhLNcJCkZC4kkWF+
	 uvH6wCeSD00Z1oFzIUTq1lamRe9ITyV9CxW8cj/jh7nVwsT8VOBq/kEea/rKBQZEyRHN2
	 Oro21kCEaYgamWkdFL1JL6PIeRg1U38xWcs0ftiK1AkVLheEaUyM7m4BRGkeqmo5pRENg
	 P/nzVXHVpA33WxDWXQRvOqBbFMO1v6+4FwWoEiBgFEuv8vYSNT1ielUFK4qTVsCppVyO0
	 v61xVfFYHGka0oXjKl45M49rDTArEmeiFrjjPpZdr3x5e6cbIbKnNTdn4GxkEI9NpOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798752801;
	bh=m+yaQAIxJdEwkw18cL9sBGwGluAA4BYEFv6sZLOhBPo=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lt2DFcN/Zgzv04dH5Rrr9x3K/8+2WeiczxdF9udpIsfFRmjjL7kT9TB9fKiIi8Zg4
	 r88P+58KAUu0mLcmfdBRdIZPLkmQmgdRgAqz1rg/kZ7dDobR7EOrUFaQpSdCcXe+m0
	 5dgGnmFJTele0rzs3W50Y3tkUD0orSbIJaReCHSb50iRElN5elhWSUbGfmkHe61OpR
	 ogwnVqA/Nnn6Hg4wTx7Z1nRxefXbTJlxfz2zDTUmKLKWsypNvciLwr53BFtPiuk7hH
	 Sn43Ld+4D53Pmm8f4XEGirt6UbvyKLIa0Z3qGLDnXih70B3QOawS7GD6qZlDLtN8v4
	 yMT/CDAl6WgXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4719B40486;
	Thu, 31 Dec 2026 21:33:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 20D672F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 12AAD60634
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p1Wn-LFFmbFS for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 21:33:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6785E6061F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com;
 envelope-from=joseph.kogut@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ihTbV9Oq
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com
 [IPv6:2607:f8b0:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6785E6061F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:17 +0000 (UTC)
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f738ca2c22so49555095ad.2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798752797; x=1799357597; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oJqxicwcewqyW1hlN2CbCJYxa5fp3DyH7CiDAuTpKso=;
 b=ihTbV9OqrYrhnE69ZlqmUP7K1kAw3m++9Ji31CHzu03CJtIdTKVXJe6G1NZlkL+i0a
 VnDqvLn2K0cYX7BjKAiAg3ANa4JXm4c8WZHGC3eUn+lAaNSkwy2xTB7tlZ4C30xSoofJ
 6rU1xKZVgru0haltQRoJnWTljWjFQ4Hesu37g7oArTL2+4I9O+tjsbWDD2rDdsbLwDNj
 2JzPQJVJjfJ6fHfHC0aGpk6cGFbNrzA0V0ZASbpINShWEEaGzuRWg+h7BUMxkSR6DJgO
 uCpo5Wru4462z5nfxPBkiMGZ+X5pzDcaorKlzCd5hpLuYId49DE4Zt/byBKnz831lV45
 t+ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798752797; x=1799357597;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oJqxicwcewqyW1hlN2CbCJYxa5fp3DyH7CiDAuTpKso=;
 b=2Wu4TR65O9NJ1pIYxCUCq7V9fV4mEYSx2XM4VhjGDwUjkMWGNGZlJltmQgFaEYvPtO
 S78xIFSMmeHyVB2FnQ8AZQlGT9T0ZsDBdrYHI/jOh2bHpS+YtWXNEIHlQVrsBhGV67qp
 oTD4wTV5E0NygC8GUUi3cnI5ibi8yD8WuvWofuu+EXtudLJPIykMKqCDQ1466ZWZpxoQ
 TP37n+jDwbtkTQ+VOHC+16k7WjE6EZeLSDCGqC6ZiTQ3L7RNXwzInzM3ykJ7LeWzxvK3
 2MZ7ZWHF0BK+/y04oZLL0XD5LavJtNGMWDqBIJnQI5AD5735AlHsibeL7TA6AYRRrI6W
 yl4Q==
X-Gm-Message-State: AB4q+uHQWL4UY8e99P/6x7civitFk2Yo3y90GKYhvYMyvXsob/lyHk5S
 tLw2fgqng9kGPljoGrIlstgqr0lf9TVdEyis9ejpzRWbts60FL0F2m1hTGO31Hh8
X-Gm-Gg: AZFdTZddY25JmnQeDWc5x64YF+0vPOE5cnfVk3aShzkH3kV3xBECjl29aul/5fmM/3Z
 XJHD5tIMCZZcdy2p45QqIZ0jqJSnBgDT9MlPv6H9DZKLUpszipPQmxYryI8JNU0QBfEYdJF98+e
 pEfvvNxnGeakwooG2Nfsz88z4JExFGBAxfn6gpFHUHkA3tRlIsrAZKef3Neqw0zJwEmlDe7TE9m
 zQBvb1l0SUjP6kvYAhf6qEAfMKVL4x54V5vJwVAwNTUlo8w/XXt5Zq/a6Cfq0ZKv1VixlXNsBDH
 jU8Hf+ynCf8v5OF07gkC73yA+rKKrSY9pL+sthVJlNfH7EjpYUTT8+WqdjIW3FxxS15+M/mCWPB
 YeHENS70HEeNAswwymS5BA/kfBzPMKFRf9I5kD0a5BIB4+MN5PgFbdM3TKEQ8RrfxwLIVE8eG2c
 +dImATCu3Id54Sbpcf/B/4B9Rr4VIaEdVxi9Yiss2yCs44xBP/WrACTA7vHhw4WsHKuTsxCcIFk
 Gq3DXfPKZvIJUNvtuEc0H8pWJ5NXqvNjVzSpXP4NZL7PsnXD4ob184H+TY8m2uGTeEHo4r8SY+O
 2HLNNaN/K1aQSIi1bo23B3KLmRuYh5CqDHebVBQrN3tT2Sv7AFBWlJeB
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id
 d9443c01a7336-2f7722fcd6emr267012505ad.24.1798752797068; 
 Thu, 31 Dec 2026 13:33:17 -0800 (PST)
Received: from [10.0.122.127] ([50.47.124.161])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7fcc0bb6esm119288175ad.4.2026.12.31.13.33.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:33:16 -0800 (PST)
From: Joseph Kogut <joseph.kogut@gmail.com>
Date: Thu, 31 Dec 2026 13:33:05 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-llama-fixes-b10702-v1-1-067c247f92f7@gmail.com>
References: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
In-Reply-To: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798752795; l=1567;
 i=joseph.kogut@gmail.com; s=20251022; h=from:subject:message-id;
 bh=HS6KnM7OdbSkmUynhanMOZM0G2BCGBmQQD6v8qn9VcA=;
 b=BsFRSYPC47y+yXMJZt97iW1yYp0oj1r2rFE8HcKigoB6Uj+jTj2SYW+pvSXk6uuNT80hORc/p
 mt+qxz73dhsBwn6zIpq5PggW8aOV2F/NbmdNgxGptyqQvfTVg6Ii/qP
X-Developer-Key: i=joseph.kogut@gmail.com; a=ed25519;
 pk=pkWqHIjgowoQ51cQZTl6aTwJnXIFThap40f4w8cEsxw=
Subject: [Buildroot] [PATCH 1/4] package/llama-cpp: needs spirv-headers for
 Vulkan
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream commit 1f30ac0ceac0 (b8793) introduced the dependency on
<spirv/unified1/spirv.hpp> to set the FP16 rounding mode in Vulkan
shaders.

Commit a6d6183dbc5e (b9198) added the CMake check for
SPIRV-Headers.

The bump to b10702 included both changes. Select spirv-headers to
provide the header and CMake package in the target sysroot.

Fixes: 98258e3064 ("package/llama-cpp: bump version to b10702")
Signed-off-by: Joseph Kogut <joseph.kogut@gmail.com>
---
 package/llama-cpp/Config.in    | 1 +
 package/llama-cpp/llama-cpp.mk | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/llama-cpp/Config.in b/package/llama-cpp/Config.in
index 373095f462..dfcf44dcad 100644
--- a/package/llama-cpp/Config.in
+++ b/package/llama-cpp/Config.in
@@ -32,6 +32,7 @@ config BR2_PACKAGE_LLAMA_CPP_VULKAN
 	bool "Vulkan support"
 	depends on !BR2_ARM_CPU_ARMV5
 	depends on !BR2_STATIC_LIBS # vulkan-loader
+	select BR2_PACKAGE_SPIRV_HEADERS
 	select BR2_PACKAGE_VULKAN_LOADER
 	help
 	  Enable Vulkan backend for GPU acceleration.
diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index e8f86304b2..2560cf2253 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -55,7 +55,7 @@ LLAMA_CPP_CONF_OPTS += \
 endif
 
 ifeq ($(BR2_PACKAGE_LLAMA_CPP_VULKAN),y)
-LLAMA_CPP_DEPENDENCIES += vulkan-loader
+LLAMA_CPP_DEPENDENCIES += spirv-headers vulkan-loader
 LLAMA_CPP_CONF_OPTS += -DGGML_VULKAN=ON
 else
 LLAMA_CPP_CONF_OPTS += -DGGML_VULKAN=OFF

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
