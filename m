Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8289D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TDpBSlFL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F5B140D90;
	Thu, 24 Dec 2026 10:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VoZJXNdfPf97; Thu, 24 Dec 2026 10:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3CECC40D9A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109960;
	b=BReWzXkacLKzzOo/zsyyjYcYJ9pesuOC1G4sZmko5zmioWx7Khk/LLd/PRlZoW5zJmoE
	 td5zBFCXQxVBXmL9NI3hktQXt7Nb7xCW1ZMdGatx/KdaLmAqdMu0PZ5pWvogZs3V7QMpx
	 aD5lvFL6T2/bPOWZJtyQi3tXjElgguBhcVLpu8SXYDIn6lyqSGc9L0o8LIpEB8CZa0A8K
	 GSfQBhMloQC4OfMy2bSn5wepkKZdKJaNhi7ne3gZfVFNtDINVkt/4jQ1RXl4gpkJ+LzG/
	 OmCoBy39oIFU9KnZIe67RRQ6R/y7mfkyH4RzYjFZGOgBeSOk1cYXo0b/y+dbOllgFtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109960;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=l9UAP0efYtOVSiVIkVC2pZZhgVxRLvl70VrhUkptgTc=;
	b=snWYiiKsfPZy8GG+3+lhtj1e1ZyDqsTWC6YAHBPgoKU6US2z4mRIStJnmDsmywqoLlKa
	 D/F9BDttbT/RdMMN4KVvFyGVAAvojJc3fzI6GwnMch+7T1xEfcbO4Q60PDJpTHEVSM7GN
	 gTUjY/BNRDCkBSy7PQK2UkYroHjAXZpU6rbcp3/MIdgBufk2xfVAajMV51x9oaO9wlUXI
	 gCndRWKhgB4uadDiYy5uNZA7Zor50UdgPZSD0LVALWSaUuwxc9sHMXJDdgLM/EQNRuNVk
	 lGzaIbyXgBnJEOShpqN9A2GBlDK+14IeTXc23oSRpOMi51Rh1lcKSGXfGeG+5rtqrgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109960;
	bh=l9UAP0efYtOVSiVIkVC2pZZhgVxRLvl70VrhUkptgTc=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TDpBSlFLHQi56z1+mkKjdIwqh+4vT4J4pjNB5iikCiruFsv4eARSWnOEHs4omFvte
	 d9Skldgf5EDWgdstFYuCgNgYGhxH2jRARmn15R/DvqrG6EKiyclcGY+r86sdjLSbfH
	 jvuxbe9OyLKAOJpk/P2tHCXcA9ZpqbBYbBbsbFSpcjTLWF0KOxPkCsBOC9uX1IK0tn
	 ESsEzQXvWNv+4I4GeG8mBX9XJc33ubn4HSAbzdcUBSp11qkRUx6Zkil8YB45wlsds8
	 Kk0zbLfiZIjht2HN39Er5XGcTqYa7E7tzz1pXIVvebFfozLEFLEA9MZyywFJdq1j9i
	 etUDShFmvhDSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CECC40D9A;
	Thu, 24 Dec 2026 10:59:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5B19330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8EA9781182
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dStP0F2x10Ua for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0E2C581225
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E2C581225
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:14 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so21809275e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109952; x=1798714752;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PZn+P3gyM1/EQSUUslvbHNsebDUbG7YaTgEZdowuZ1U=;
 b=u57mInfCTPr9PrzpDV2L9VyMkaYOdgFXDMdhuE1TeNlWssX5gKONYpTvj3ONlrQVKc
 MUMrZVwAT6rMJV1WBEdatBCjK4pwKhNwtwdIu3OgJqqW3NnDZns97TAd4NMgH/ldxUlA
 F5dzs91HR7QQAcbrts0LcO51k6cqatgYUE44AxOMcrUILii3vmVcVy6fTUYDPYxlTmxm
 GTx14Vp8a+6gwaWdlbPf0nqo1Wu/4DKaaT7+ueXJEO5H2lGs+ITgID0ktdYtGh/0m/XY
 AJCPGLLxP748iBfLa4iGBC/VsWoQqVDJL6zPpIrlKv4w7WVWEPRnA1XbejEEo+LMVoNC
 8cAw==
X-Gm-Message-State: AB4q+uF7nLKqhFhsWImv2EjA8YaCqizjttDW3naGp/CYvl3LmJ56wX5w
 V2BTD7w5w/QopVkcc/Qsw00quWpBs58ODyDudmqYCFpqjv9AO7q4V4jlZgcr8XWt3Ea+ZKJhzBg
 IDqvdmOY=
X-Gm-Gg: AZFdTZcEHKzl8uRU4g7ZF9/0iacMvU1I5hb0AJ7oOdsshOuVU+MQx1FuOvd2reYF6S8
 xdej+6ViwfSdE5VxjS49da6rvAiJBLaTsVWfBwrc8aCYQE8aIIUCrs+vQv3AiVsBmrP2RpWGFHc
 HniJeXpcvzs70xLbCDTweODWhThvxCao/s3KO1BtIQThr8FBEV+xS/9gggIg+e8CZOJ1rbvcYdV
 FJ3Jc05s/j7UzInbyMPQ+M+yc3MjENT/wyMz/UfqsQUo+DSoafUni0MOqAAkHrPRfxJjmJaCp5k
 C3B8eKdCScLJmjDvbFOPNvvkOWQBRTZluuq+oG+DcCp+XpZCo7UJE/xWmBA3yXzCsvnfX4kkyJV
 jfDo+ic9PrvYGbM9R2lrmm4ATUaPLbLwuWzz9MatqBxzI/SDNy0D7Z6BalJfTSoz2mdZRTeIASB
 beAiJiEaV2fS4RzY22YLQ5RKX51kTKrlk2KERNk9s8+Vcet2NB7GT541qCAHgIvAfqMU1eL7sPj
 yyIOM/lUBP0WDPwH0lH7EzkRMvnk1Dy0RbOftWSttQEp6DK0xUiYsp88fHbZgIrj9dn9KJAenaN
 pB0xpU0gFhDY2kGkcpvtn5kAKxJ76WaoA2KTPFmWQUlQHZSKxm4i
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id
 5b1f17b1804b1-4bdcf85bd9cmr156707975e9.2.1798109952582; 
 Thu, 24 Dec 2026 02:59:12 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcf88c139sm188931995e9.9.2026.12.24.02.59.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:12 -0800 (PST)
To: buildroot@buildroot.org,
	Titouan Christophe <titouan.christophe@mind.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:09 +0100
Message-ID: <20261224105911.689867-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221104440.179033-1-titouan.christophe@mind.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH for 2025.02.x] package/{glibc,
 localedef}: security bump to v2.41-194-ge9c59a2443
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

In reply of:
> This fixes the following vulnerabilities:
> 
> - CVE-2026-121757
> - CVE-2026-136270
> - CVE-2026-145112
> - CVE-2026-146837
> - CVE-2026-148716
> 
> As well as a few other bugfixes.
> 
> See https://gitlab.com/gnutools/glibc/-/compare/43be9fab8ec71b445bc4889a2a66d9c5509d8582...e9c59a2443274c9745ec8fee847601ceba682b8d
> 
> (alternative to commit 8932654382d98420c7f17bdaf5b7d3ca8693259a)
> Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>

Applied to 2025.02.x. Thanks

> ---
>  package/glibc/glibc.hash       |  2 +-
>  package/glibc/glibc.mk         | 18 +++++++++++++++++-
>  package/localedef/localedef.mk |  2 +-
>  3 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
> index 3ec8fd7d7b..a82d65bdf6 100644
> --- a/package/glibc/glibc.hash
> +++ b/package/glibc/glibc.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated (fetched from git)
> -sha256  42e6c6bb1bc92c39c97dca4679924a59deedc6e8525ab4a2c6f5445cd26dbbc6  glibc-2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582-git4.tar.gz
> +sha256  806075facd14404713f6caa6001a18819c2c12302b7b016dcee34b4b3c7db177  glibc-2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d-git4.tar.gz
>  
>  # Hashes for license files
>  sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
> diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
> index 15d3100aea..3f133d1ab4 100644
> --- a/package/glibc/glibc.mk
> +++ b/package/glibc/glibc.mk
> @@ -7,7 +7,7 @@
>  # Generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
>  # When updating the version, please also update localedef
> -GLIBC_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
> +GLIBC_VERSION = 2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d
>  GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
>  GLIBC_SITE_METHOD = git
>  
> @@ -108,6 +108,22 @@ GLIBC_IGNORE_CVES += CVE-2026-121758
>  # Fixed by glibc-2.41-180-g8ce0d03441c00092fb8388be62a9f0138d7ec86a
>  GLIBC_IGNORE_CVES += CVE-2026-126765
>  
> +# Fixed by glibc-2.41-183-gcc68b2840b1db99ea520f8a59232d854eb4ba28e
> +GLIBC_IGNORE_CVES += CVE-2026-121757
> +
> +# Fixed by glibc-2.41-186-gd9087f90b8422f76ce07aec025668fb15b3e519b
> +# and glibc-2.41-187-ge54d25883d80ecd66515fbbaeb6d64cf215d08eb
> +GLIBC_IGNORE_CVES += CVE-2026-136270
> +
> +# Fixed by glibc-2.41-188-ge54d25883d80ecd66515fbbaeb6d64cf215d08eb
> +GLIBC_IGNORE_CVES += CVE-2026-145112
> +
> +# Fixed by glibc-2.41-193-gb79b2b10f115556533021a9aa31e8bf9752e0d30
> +GLIBC_IGNORE_CVES += CVE-2026-148716
> +
> +# Fixed by glibc-2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d
> +GLIBC_IGNORE_CVES += CVE-2026-146837
> +
>  # glibc is part of the toolchain so disable the toolchain dependency
>  GLIBC_ADD_TOOLCHAIN_DEPENDENCY = NO
>  
> diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
> index d58658a78a..c0ee9b6556 100644
> --- a/package/localedef/localedef.mk
> +++ b/package/localedef/localedef.mk
> @@ -7,7 +7,7 @@
>  # Use the same VERSION, SITE and LICENSE as target glibc
>  # As in glibc.mk, generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
> -LOCALEDEF_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
> +LOCALEDEF_VERSION = 2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d
>  LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
>  LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
>  LOCALEDEF_SITE_METHOD = git
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
