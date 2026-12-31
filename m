Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC0D606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 21:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DFvFSTM6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tI/apnky
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2602840583;
	Thu, 31 Dec 2026 21:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W3LE3STDFL8K; Thu, 31 Dec 2026 21:33:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B79634064A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798752808;
	b=tcv6ZZtg8V/u6zq2UkoMNzIdlmhV7HF6Q9hoB1EegB5WMIf5yusZUT7IeP89v22gRwv2
	 RE73NBe+BElV5OIKsSFh0WNK1lflBMea55iFTishXwHBrbTroEHAG1ttujAagnfcUj48t
	 lNmBFimfPXIPzPJFNtkxiuB3lYbZrN++LO8Jl808duBRe+iHagYp+lliibzL0tLd7RY9M
	 qcQcHoZYeJeqjOP0mORpIO14SP1WHk/XyBtQJH+RzNJydVcEXcWNZFoyrznSvajl7Pl+h
	 nT6z74TbCSgXjz8khzAvfGhEincLEugMZCEiRI2dxgeqnKRZAKb7OE2Ki1NAsrjHtLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798752808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Amd+Q2pkC8CbQxoWrHw8539WvFZE15Y1GZLYZWxqNnU=;
	b=XACVZqgOn63ZRw+n9XBwkCRE5AJ2UjUp1Of1rwyLzXROsuw7TDmhx5YjfNuTwuUhLm9y
	 L8TrnFi5AONNJrS0UhGUpc1w4AYUgkoSuFvNfKY/MmtD4aFz+HD7m9r33ntxCugVYOgbc
	 KUjEn7YRxZ9KVm62DiHhU82rEWZnjjZ46R3tOCdo3AoV2SWk2sn6qdPsPN2wG0zOJL+Os
	 xo3kMEqHdVazFAtirT8mfkKjHWO7e5Ku2YJuIJwWMXOFA00Ew4yIgjPS7NSo0zzm9w9eU
	 S5Z6z/2osnXHoiU/hEPy69hY4q038N8ACIleKpspeonVZiqxgQK2OGdnG6/WFnVdz+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tI/apnky";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798752808;
	bh=Amd+Q2pkC8CbQxoWrHw8539WvFZE15Y1GZLYZWxqNnU=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DFvFSTM6LDnwA/1bpfRXgO8g8HY2kZ1vd4ZD8EsSfNHQJxFg09p5klAvuIze01jS5
	 lrYfneYXr1zpz0bZLiSDTyZ04Tj9VCbaRGD1DQquc7KZEcZHPr5QigvW7dqlrxLr2q
	 0Adu4OpmW5SomraJFzcMbRLDbLEXzFlYiHFV0DwkoJ6aWGhJtuEHVN/45YbfAznfcb
	 xV0WFO5s3+N9ueY3KxdnezmYVlv/Vo+dcImSnMxUkEcfRyWcNGOFLeB6nGuI7/IW89
	 fVJRQHsQ65JLLzrPxdUQ9NoFo9eKppelGDIOJ8hkeQSaNleiHYbzta68xyuin2tKGG
	 0lJt4N4m7gwug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B79634064A;
	Thu, 31 Dec 2026 21:33:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 483422F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2CEBA405D0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7NfqAmFuy-I for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 21:33:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7E434403E0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=joseph.kogut@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tI/apnky
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E434403E0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f8a016f68cso5046065ad.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798752799; x=1799357599; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lBFoXEsxy32jkvf+Q/Ee6YbOKzV9se2X8JR7KxXYXCM=;
 b=tI/apnkyGSodhL3IKLNaMMo2Z7jYiswj9i9tu6ZsTPZ2tawWMOE2x1jM8ZuLKLuqEe
 1PAmyoRk8l9BBTpShnS+CKN+G+paKdQoFr7xyYcGAlUVgB1aipSo0tsoARGHDj3aE0JO
 esGM2mPO4YutMKXyHwNk8oIRrbCR/ovpEetJrYEMXBkw6cxbaSw6cFQvtE8a3aQUGHRl
 /pn21GGwTfN11daXkr8ctEV1f37i1weGh0iBwfbKh9DUZm8/UB/N8nPj+3cXxpynEe6w
 QNl1NEvY8D6FXt/HVXxRbzFxjWJcso56tLpIZIxOREIYUNPqJm7XgYmxuu+VxnDgrc1p
 0vJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798752799; x=1799357599;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lBFoXEsxy32jkvf+Q/Ee6YbOKzV9se2X8JR7KxXYXCM=;
 b=z6Ubx0vUOXNhofcrK89+/h0V+JxIyinK2QOtzJiXZZPKQ96CL7khOtavnhIi71Ptem
 4a2QPPwS617dxnPVOQjG67RTLV7gBrOL0Vn/n/YEil3zaunlz5L/yIJ9Y8kp2GXv72Fe
 C71vuiE6WLLwYou9AcdDYgKEHwpTVnS+dTqJB+uMQ/WnW3nL1mOS2ZERvfNWZM0lJ4Qa
 uWJWlul+hsuQlv0uVRf3GTK9xHJzWt4bFea9stG09bZztDLmCfX8z2vVgFFpqC0lFfvX
 VHPtdZno3TDUjhC7wnTpVQMEd4K+MFeHJUtvKUREWI6gHjokZteL1H002QZRtG4hCTnz
 J1Tw==
X-Gm-Message-State: AB4q+uHAdBYW5vZhVIAcMjyTuWYy/jXiSwMfu4dsQoffzyIi4R64wKVK
 49JcESrcXAX2QEt+NoS2aWGlAGvO/QJSyPA0G6pDQObbIcGHF9FhTGAC9KL0l5hO
X-Gm-Gg: AZFdTZfWGlvCLg/dFWHklniebbUuHjRhGR6u8/19kJNeGHHGd2hNgII/K/CmyPF6W69
 MMnFt3Bbf/EfBeiF3dAFGCA5K/M0yWMOO1H922IxefhAHdlgh3VwHROMMMKMEAFieluAcnmufSo
 INQzjw3o4CAgmMDb6eN7de38Xtapj8nZKUSoY8Opy2hEFZYHwHAPcvnA0o95tRcFT5+K64SepqM
 egKidqoDaSJDOVcE8mnB7O36uYsFGAC8W2KEHwpiSw717IJckt/KzB4eG79wmnU2z0RXQsnFUpO
 t7qY6h+SaNvV5Hx+sDAQOKpWkJgDeqzubKZLZ/mAmCQYdOq7+ANQezaG+QAS6iSq0Ioo2KibGMq
 VidNNo3jrSPdB8RR82ijH5nsgAtpTESDM5AAh/BInXi4n1DSGrYVzqxPzgmbImrzbT80ELOjNl+
 4qPGfuTOJEvF5jixjOhvNgbY2uOPkn8npQ5/qZCmhGyiAxKi3TRgYhTY53Ok3bGjoxED4s9Sqxz
 lhUxGWHC1SxoJ8rk/4zWuF083mqXWdmV6TirScsZfojaRD00oprXlSP2EdIEkTN/6Y7PgfdFaqA
 Y5RD+wV4jQhUYHsasC4dCVr67bLg7UXXtBwwh3lJRhErQ1WQhnTUXVVs7poHIAN0JzITQybJG9P
 FXg==
X-Received: by 2002:a17:902:ecc4:b0:2f2:93e:716e with SMTP id
 d9443c01a7336-2f77210ddf5mr260969495ad.6.1798752799512; 
 Thu, 31 Dec 2026 13:33:19 -0800 (PST)
Received: from [10.0.122.127] ([50.47.124.161])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7fcc0bb6esm119288175ad.4.2026.12.31.13.33.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:33:19 -0800 (PST)
From: Joseph Kogut <joseph.kogut@gmail.com>
Date: Thu, 31 Dec 2026 13:33:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-llama-fixes-b10702-v1-4-067c247f92f7@gmail.com>
References: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
In-Reply-To: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798752795; l=930;
 i=joseph.kogut@gmail.com; s=20251022; h=from:subject:message-id;
 bh=lghnwnxWyAqOl3RYrqakkGz1b2sE1R3VDrOjFKCl+co=;
 b=jqGeOvnt0jousSJuW9asGIMWi5r8yc9UDG7Ua5/S+Ou4N4vfy7aqQKUDFuiG8e3f5yJFhQBN7
 2uD5TEBsP+ABeHHmAeo2JlPnnzKdGeCcx3jFwJThhmuWJEcteIxLGYb
X-Developer-Key: i=joseph.kogut@gmail.com; a=ed25519;
 pk=pkWqHIjgowoQ51cQZTl6aTwJnXIFThap40f4w8cEsxw=
Subject: [Buildroot] [PATCH 4/4] package/llama-cpp: disable ccache
 autodetection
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

By default, ggml uses ccache or sccache if available on the host and
warns if neither is found. This can enable caching when BR2_CCACHE
is disabled and cause nested ccache invocations when it is enabled.

Disable this check and let the Buildroot toolchain wrapper handle
ccache, including the BR2_USE_CCACHE override.

Signed-off-by: Joseph Kogut <joseph.kogut@gmail.com>
---
 package/llama-cpp/llama-cpp.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index 82f875db92..1d3145950e 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -13,6 +13,7 @@ LLAMA_CPP_CPE_ID_VENDOR = ggml
 LLAMA_CPP_CPE_ID_PRODUCT = llama.cpp
 LLAMA_CPP_INSTALL_STAGING = YES
 LLAMA_CPP_CONF_OPTS = \
+	-DGGML_CCACHE=OFF \
 	-DLLAMA_BUILD_TESTS=OFF \
 	-DLLAMA_BUILD_EXAMPLES=OFF \
 	-DLLAMA_FATAL_WARNINGS=OFF \

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
