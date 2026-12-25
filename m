Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF56606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 21:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JG3aII9B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F65C406BE;
	Fri, 25 Dec 2026 21:42:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7cjvMopyEEpL; Fri, 25 Dec 2026 21:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6BEE84068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798234952;
	b=nxjJ8winZmlKuZhO6fDpOvhvfnt1C1afplN16N+HPYs0nsS+gUQXhGWmlWQV0UG66w91
	 Nc6xcdSXvcSeayBDUqkzmGXa91xA1kMYzZNACiIIuhKLR73VpFicANGNj095Gjput2JM7
	 tEAB2r8RGVN0UszE8EZ0Dvf7pKo5FcVysjKSicX112YKoL750itz6CNAWzAhice8C7vt0
	 S1R4SXHVdxXnkgSVgcQmtNAuxAR51FYWiHZ6PzhxWiE7+b4fvMD9sqS1UcyU3zMcRzy7T
	 7alX7gnX/BAMUIMbIyKCOlRuCe+jj4iuyeMhmTEyBWgo37jBtVQc7DTHXQbZWm4OeoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798234952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kTqeov3sgsE1oXVnZCqz+LkCEOgohH4Uw3bu4JnyOi0=;
	b=N37NWsGfQ1HZCpX68YpEWp1TgW7gABguYcM7uEUoUT5yZO3RsocRGdNpz4lCoNE0pfmG
	 CrgJvHQRJORei4YUcXrMdxQscOvhq784CiyaqBytlfeBv7JPXqCzFXSpCcDscSc5JZHXo
	 8E2Ahq8bMZRDUfm2vWOx/3cmiSkuct9nUFjWH0rmqy/5+Ca7cdIPUg0iDSDW5mqks6s8Y
	 JI2ARAsFtlLsukFhcU8Ns+8EcsIX75vir4QWh6IF/CoTEr+1c8I3oPLZFXEBBIpNPS6wE
	 5G0z6feSqGV6PMbTFA4nqpo+XN5zfBjjd3bZRG6UEiYID0ItjyKTw6lJ+3V/EURcAgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798234952;
	bh=kTqeov3sgsE1oXVnZCqz+LkCEOgohH4Uw3bu4JnyOi0=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=JG3aII9BmpsxRDM54Lp55C8y1yrNm+VEghwAFGczkB4dbh97zwBzR938iTH19fCHL
	 D/tYOiEZvJGERv3UZKuNPvn+1DLgnbUzuM1WMeL5Mqi7GDBrPE7BHyj//KwW9Dd9pY
	 h/OHCmjU9rUzCl6RTCkkwLv/m3Fq+UrfLFzR6yx33fD2KIuAZFqwJlrnG//hOiwW5g
	 9EUTiggq/SXW+vR5rFib/LXoUOxdPM0DeokxPEp6+kB5HhliqSUo6rOh5hPijDH/E5
	 1zRndbHF4RT3xi+Ij/Kirdy8St19fc+hvg7otsgJhVHr8ELU1JfSohWzovu3KCye+e
	 0iZOV/tG4ywIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BEE84068B;
	Fri, 25 Dec 2026 21:42:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63A86266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:42:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 49FCD80AE3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A0m62WipDnzx for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 21:42:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5FB4880A48
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5FB4880A48
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:42:28 +0000 (UTC)
Received: from bubutux.localdomain (unknown [79.140.117.79])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id ADB652C8578B;
 Fri, 25 Dec 2026 22:42:25 +0100 (CET)
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Fri, 25 Dec 2026 22:36:15 +0100
Message-ID: <20261225214219.699837-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/llama-cpp: disable web UI
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version b10702 llama-cpp enables the embedded llama-server UI by
default. This tries to download a UI asset bundle from huggingface and
additionally misdetects the version information outside of a git repo,
so the build system falls back to downloading the "latest" asset bundle
which has a different layout than the one this older version expects.

This results in the build failing with:

   -- UI: downloading from latest: https://huggingface.co/buckets/ggml-org/llama-ui/resolve/latest/dist.tar.gz
   missing required asset(s):
       bundle[hash].js
       bundle[hash].css
       workbox[hash].js
   CMake Error at .../scripts/ui-assets.cmake:291 (message):
     UI: llama-ui-embed failed (1)

Disable the broken prebuilt UI download.

Fixes: 98258e3064a589812eee634dcdd44015f86b295d ("package/llama-cpp: bump version to b10702")

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
There are a few options getting a working ui asset bundle into the
build. Upstream publishes a prebuilt bundle into the github release
archives, which we could fetch via extra downloads and extract into the
correct location. Or we could built it from source with npm. But both
options actually come with the significant challenge to accurately track
license information for the 1000+ npm dependencies that go into the
build (yes, actually that much). Building from source additionally needs
to be offline build compatible and afaict we don't actually have done
that before for npm packages. So given that the embedded UI wasn't
available before the last package bump either I chose to unconditionally
disable it for now. If someone has an actual need for it, it can
potentially be explicitly brought back, likely as an option. (It's not
super small either, like 10 MB or so?)
---
 package/llama-cpp/llama-cpp.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index 3dfc82813d..e8f86304b2 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -15,7 +15,8 @@ LLAMA_CPP_INSTALL_STAGING = YES
 LLAMA_CPP_CONF_OPTS = \
 	-DLLAMA_BUILD_TESTS=OFF \
 	-DLLAMA_BUILD_EXAMPLES=OFF \
-	-DLLAMA_FATAL_WARNINGS=OFF
+	-DLLAMA_FATAL_WARNINGS=OFF \
+	-DLLAMA_USE_PREBUILT_UI=OFF
 
 ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
 LLAMA_CPP_DEPENDENCIES += libexecinfo
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
