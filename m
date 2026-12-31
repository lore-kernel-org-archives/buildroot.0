Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87588606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 21:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mj+mblJr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDcetP3G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63120404EB;
	Thu, 31 Dec 2026 21:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fuznVzMGcVqH; Thu, 31 Dec 2026 21:33:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6838840583
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798752807;
	b=lwq26sOWieFD0WX858BfP88YfMI3cvH1anEfyYZZIDEzfVxxzEWmJQbeh7biTLGJ+Q1S
	 uMsIzWxZjuMlGgMHIpxu3x3YtED+Z6/wQbJInq10GQ3RZTMo9vJ/u7zjG6KvHeaNDWlPL
	 3GGr8Oan6dUNcYD0Bg4axEZodXv86G6o5Xw83Z24b8GDJPk4IjHe5WQRacYtmeJIpxhCa
	 rPlxLqmrSnPOlhBkFvdOTRrvfqLtz2vCojOOPKXctqJeulqrLUUh5GYqci5mLXyibDJhV
	 PgVxobEzz4a4h3WPdGkIBTlPeahJHm+MxNonjPjooW/STZ7bpRmIxmlbeKIXosfigfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798752807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hrGSHt6a4MUrAsXcqb8Sg3+eO2sHRgL/Wq0l1vVryxo=;
	b=JMVd3wPxEVZD3RbLghqV1+ma83V0xR6qS/lwZkhqmvc0stZNTmWng6X2I1hCB0pTrrJl
	 ougBlaTkbG0oOW1HipRWTp4gduu7ezFivk4ZDeIfLVoLDb0BULXr+o3YxmTHZ1PGy/sYo
	 K/LjkjTImPdvdiSyNpj9oLS7cJ+d/6kqrs6hvnmxlfBTd/HABzPh7XA9hanMZIX1c3wxL
	 I3Fjh1PKeKljMp1qzLH4xeSTPrxu91pQEjipp+IfW31sLaA+5xh9tf6JGuR38X7FCmWt2
	 E3MegKUVVgkjIUfv7XYFEpJiXMse+n3KNHjUe4karMD9l86wbctg750xFr1crofDCjA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798752807;
	bh=hrGSHt6a4MUrAsXcqb8Sg3+eO2sHRgL/Wq0l1vVryxo=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mj+mblJrmmK4KYLbfGQRhR7M+7FhuGsMthTFVTJ+oNtwH4jjn3Yh981lxOnjm3YNw
	 DGcF8WW0EvEUeWLwkTOA/mLeN/RcPxRi9S2TLnzWQpHh1+LedOOCbqLvUMxlXm50hw
	 CVxH6NP2CNGSFL2S7MtlVJ+q34lXIvepF3/Qwgv1LwdFIRCXeZZ82+C/pIU5fydIpm
	 A/fLGfcG0qgPDtmtnUWcrP9ZdWvHdwC7fjpXJ75ksy6kqwVQjQKDZNRcMrMt8uECOa
	 mkzSSA63xmR1MRb7+2uXKdcpMWHGMhA3uctlloOH8aX8dQoheWj3Lnw9iW9II9ZlYk
	 mdkWHmUzsdCcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6838840583;
	Thu, 31 Dec 2026 21:33:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA72C2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D098F8073B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-qwWYZtMTpE for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 164FD8071B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com;
 envelope-from=joseph.kogut@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gDcetP3G
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com
 [IPv6:2607:f8b0:4864:20::630])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 164FD8071B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:19 +0000 (UTC)
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f712c0186cso48354465ad.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798752799; x=1799357599; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dYDNS4Ygam02lvtXV059lGw824hhBfhnQ08iZH6iUHc=;
 b=gDcetP3GO/5HWayuEKUJtdV4MWncG5OaSCgzpuyKjOOz91t0a2vKCxHvZDFHagznfI
 wJjQ/7/ce27TRIunZVgHN9AYcHTZt+/DvaJlQU3dzusmlszaeLc0F0I6+/LHnMLG/0QR
 GkXrhde4hlTCrETTplGt7dbQsdc/dJPqByS94dhbXFrbrMLixaSupOOfE3Q+c12syv+b
 BO0/+z0FBeBGDHEJ4JXopijDqWzIk4sfx8dXHSAUSfu8Nb6Sg2XDdB5FzhIesnfOT01+
 EhvYxp9hMIwDw1SpS7Gu3GQcljD5xZBJLRgkZd/GyioBT3X7AO7l4UejfUEgR+MPXI1h
 Q4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798752799; x=1799357599;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dYDNS4Ygam02lvtXV059lGw824hhBfhnQ08iZH6iUHc=;
 b=WFxpUA1/xFMBmXOAZEkTqo4yNwh9a0HiMMrwQcedHhvvDUHUcECQRuPxUOdm+s+/FW
 /Yv5Jl0aeAqZD/Kw94x3r7CGsBYpKUkTZ8Hs3UNx+g97coN6gGYoa+fEAX+R+/oKF5jJ
 8SETZ3UplkwrWCSkjHvDDpO21HDotCAlkQs+i7JIdvxmNgJbMnsZ4OW76Px43HBKgPi4
 h4gqeX/dVL5NgMB4s2OKth3qa+AKaksuqoyl6dOFPuH1LTxAgydueyhz10hSnIS7e4eJ
 ysquXbjcjtWgmHYyOE0Gw1HqvAVrw0sB1R/AKwi+je6K8xeI1dQjW5zOeHXOo9HsYQ7e
 cMPw==
X-Gm-Message-State: AB4q+uEX5RfoU3q4S6XHGB+eQoUlzOp/S9Q67yYFjZc/yvK9bTZWpSl4
 UaEEeLD1Ux15yZW1pYkBFd2ASKnH3ayyQ1ax/NI+8bpbQAWlJUSnkXxr+zu2D0jS
X-Gm-Gg: AZFdTZeVjlEOiNj3sNAJSZEOvYPLj4L7SXkjMYy2aWFrZSQD1UFb930blbh0NLFFM8M
 MYBFsr0bHB+0KEHxFzVy5Vqw5zZdN04YQA3j02Bn5PYAR3uJBO2VIu6+Gv8rhiYYg2fql3lO82a
 uqebMcVnqB2Le82YiHEfQzgbPD/Zi73/HfDjgEbwx3mjqO96Y+fBjd+1OHCuCBN7gKm2J9XzNg5
 gWqyE5Rs3uV56pFPujCWvzEMa9ttqGl0LkPwLLKUTFCKZkkGLS2Xten2WSHZlPYgybrj2tn+Z7M
 o1IEqqN+kENioqnbQ80dV/bgDtVcg61deMVVid8E/TrcGnseZDzRkCGqvbg1p7i9OJolbx1dDoX
 nedTCtzKP1FZypMYTmBBzbNzT/WUXktvrf9M8nPHMO6+c55x7m+dgI3S3BlNPB2wYWPfZ/BdkQS
 Ae8iWy+4yGXIBW+B0KOI7DsgTIf4yeQ21Lwdd+/v1OLxz87BOGbX3BU6/CyKSuy0hw++xIOtz0l
 oY41q0Byll/D0fsp+RguNR4zgY1rPTkR7h+cKTzeWXFIecxZbAe+xOkIMY05SDOW+0d93em1Upk
 S4LSG3XIVOeo61rEbEyQFh6QSBOkB3wg8c8DY0jia6onikaRrMvPwlR2
X-Received: by 2002:a17:903:fa4:b0:2f8:99e:7ae4 with SMTP id
 d9443c01a7336-2f8099e805fmr124813585ad.20.1798752799000; 
 Thu, 31 Dec 2026 13:33:19 -0800 (PST)
Received: from [10.0.122.127] ([50.47.124.161])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7fcc0bb6esm119288175ad.4.2026.12.31.13.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:33:18 -0800 (PST)
From: Joseph Kogut <joseph.kogut@gmail.com>
Date: Thu, 31 Dec 2026 13:33:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-llama-fixes-b10702-v1-3-067c247f92f7@gmail.com>
References: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
In-Reply-To: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798752795; l=2265;
 i=joseph.kogut@gmail.com; s=20251022; h=from:subject:message-id;
 bh=Lm9wE3hJJJiaq7oq+O8Kb2fRhZ/AKHnzZxpKLVIhmV8=;
 b=vDxEESihSoFeh+5nsw8EkOzbr6jDJLLjBVu7hvAVHRyJWHV4goMwSI6ZAlQCfQ1uR0qZhhUcU
 ehUuTOYEj7fA8tWrwSd9mdGbR3NYrbrol2WBR8K2pk9QYOv4CX41Zjv
X-Developer-Key: i=joseph.kogut@gmail.com; a=ed25519;
 pk=pkWqHIjgowoQ51cQZTl6aTwJnXIFThap40f4w8cEsxw=
Subject: [Buildroot] [PATCH 3/4] package/llama-cpp: needs host-shaderc for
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Vulkan backend runs glslc to probe shader extensions and compile
compute shaders. On hosts without glslc, CMake reports

  Could NOT find Vulkan (missing: glslc) (found version "1.4.317")

Add host-shaderc to provide glslc. Shaderc requires CMake 3.22.1.
Select 3.23 since Buildroot checks only the major and minor versions.

Require host GCC 9 or later because host-spirv-tools uses
std::filesystem without linking against libstdc++fs.

Fixes: https://autobuild.buildroot.org/results/91aedbdc314806641224caca0ae5fc5bae293f27
Fixes: https://autobuild.buildroot.org/results/7ffb2cfabbbac85706cb7f601efd2ea472d5f36f
Fixes: 03f35bc63b ("package/llama-cpp: new package")
Signed-off-by: Joseph Kogut <joseph.kogut@gmail.com>
---
 package/llama-cpp/Config.in    | 6 ++++++
 package/llama-cpp/llama-cpp.mk | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/package/llama-cpp/Config.in b/package/llama-cpp/Config.in
index dfcf44dcad..46a090bf68 100644
--- a/package/llama-cpp/Config.in
+++ b/package/llama-cpp/Config.in
@@ -31,12 +31,18 @@ config BR2_PACKAGE_LLAMA_CPP_TOOLS
 config BR2_PACKAGE_LLAMA_CPP_VULKAN
 	bool "Vulkan support"
 	depends on !BR2_ARM_CPU_ARMV5
+	depends on BR2_HOST_GCC_AT_LEAST_9 # host-spirv-tools
 	depends on !BR2_STATIC_LIBS # vulkan-loader
+	select BR2_HOST_CMAKE_AT_LEAST_3_23 # host-shaderc needs 3.22.1
 	select BR2_PACKAGE_SPIRV_HEADERS
 	select BR2_PACKAGE_VULKAN_LOADER
 	help
 	  Enable Vulkan backend for GPU acceleration.
 
+comment "Vulkan support needs host gcc >= 9"
+	depends on !BR2_ARM_CPU_ARMV5 && !BR2_STATIC_LIBS
+	depends on !BR2_HOST_GCC_AT_LEAST_9
+
 endif
 
 comment "llama-cpp needs a toolchain w/ C++, wchar, threads, and gcc >= 9"
diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index 2560cf2253..82f875db92 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -55,7 +55,7 @@ LLAMA_CPP_CONF_OPTS += \
 endif
 
 ifeq ($(BR2_PACKAGE_LLAMA_CPP_VULKAN),y)
-LLAMA_CPP_DEPENDENCIES += spirv-headers vulkan-loader
+LLAMA_CPP_DEPENDENCIES += host-shaderc spirv-headers vulkan-loader
 LLAMA_CPP_CONF_OPTS += -DGGML_VULKAN=ON
 else
 LLAMA_CPP_CONF_OPTS += -DGGML_VULKAN=OFF

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
