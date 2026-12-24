Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1C9606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KWuq0mSo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 28E0F81182;
	Thu, 24 Dec 2026 10:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wyIpzQQfQTDf; Thu, 24 Dec 2026 10:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EE75B81154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109915;
	b=JY1t5DlNSO1QXSAWs6RfXoB1EgUYTx5hKT/u1pZNECfPGPkaCEBPmxtTKtBUHRg6rbDy
	 Sql6XfIWk5S5EEuRtodH9rJRe5qejGRJZdxF3Qq9LPERY2mwqwdB++y8MA57vTmUWcVFP
	 6Z26cacGgODPoIyPNS/Hf+pEJLFOOoLW4+RqyjBc2ph7ngwjAfC8m5M2PLx1OMC8hvkNh
	 9osie614v1TrQzAlJtXnudh5xO/BLLN80oY65oAj8g4B5bTQ6+jCZO+mvx2VxlVBlEWEy
	 OIP1eDGCUUySUQjo712LbQXiEo8guQ/TTcn8RWc2WGfbWHYvk0kUmgc8nG7mRy3gEhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109915;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HFajnpvKc7xacmVlLU/jx/iEot3qN+HwLultzpACJ5M=;
	b=djwyWvhItjih9tdkbE2v+1lfkNrWkWIZHUWZVkSuf2h04v9doKDJxnHuJOmY9wdyNrpd
	 7/d694Ty33NReYOyADeJ39MKOsqHwPl6PHr5hvFRSwFK7lc7oBFsjSB87L+AjY9bX5HH+
	 USNdz31oCqsHfBaqzNmKiXAO2Bi6t6Eyli28ELWSqpkeb+21Rramrc3o1DZ7CdwAoHAVs
	 FZh9v2AwgAAHRPPyRgGdzbIPk6HxHu9DgcOOCvdU3czFAjYCyeZdjnqLQXFLpW1u8+NW0
	 eDXwf/0ZUtxcAFyvtJaYKWcCKdLenUpMH5g5p7n0IQH4qYCwvh8TIfjf2v0xmUKoZgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109915;
	bh=HFajnpvKc7xacmVlLU/jx/iEot3qN+HwLultzpACJ5M=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KWuq0mSoFcpWDjPXllxLnwysiiuqGoPulz18Lp8igvqxExu6QGNIBL7nxI5tVue9S
	 iLKEMPQXW1bXJwOQimmV9OMMBL9vtd78GloKszCCBoV/AF7Bi+SbSLzAUen7cJE7xx
	 nmlIJdz+jsS69bgClhlYezEYX63TKMmL3yWK2ckKX1FFQROguVQZlB6q3f1wq9+qFg
	 BDI2e6eUYifkUGD4sXEwxvIYZEvEgc0Jbg9WX51vcfhyelVLUvRszSpmub380sEbT1
	 sLUKTr2u0wITUlxnCG+mxzHtvRLicoglLG5hjLLvMU8opomSmIpmuYaHE8dVFg5k+W
	 i960cDs0v5Q2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE75B81154;
	Thu, 24 Dec 2026 10:58:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F3226D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D975D81061
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rvOyRbRzx05K for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ECE24810CF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ECE24810CF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:28 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so25457335e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109907; x=1798714707;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g0u3nf8G9iF/JrudBp83OBkjTucrEc+duYsuJ1aXn7k=;
 b=mO6t215BA/3SgQeOIwAyjsy6DZ582pzqQu8COfwP9wQlEfJhhNxaa7ol4iRr45AYyH
 rbdqkloNbSeNmWrT8HFvcYcwj+fKnIqrbYjhSogn4r+0Mu2bDlJBWjjYyZcvOBPiAGyA
 QyeEGGMDIxQI4y+mtmdSSXxzCX1hI/jZZ2duGiMa0FpcYiv0s0yi68IjE3RH4Z60MZvR
 ra4lDcsziwJZWOXe7E8uFojs5OQn7HmLSZyyiDD1HJwvpUZ0vLGAsrJJiAU0xHmgTUDC
 1fMQsRpV14N+vGVsLhZBG7d2a6PJoqXyLy1i/CM37JVg+UPoOiBC0ALlCd0ofdiLm6uJ
 MucQ==
X-Gm-Message-State: AB4q+uF7Kd681JPia7kncC6AKttXNpEOfDPa/3gLgSkt011xnYO+L5Mk
 1LE+Q5m9x64WRm3lRlYJxCaaUaGtyJsUY0YDL8lhtGP8gP175KNySy0Xc/l0xm+zIVrGeP84G29
 uJ/FA3dg=
X-Gm-Gg: AZFdTZeGjnSsMuPMQtIcxH1fKuOuopwlyd/fxcXpJmiwljDK/nJ/tppmlCnisgzN6kf
 sbKDc9fRv3LLfA3xTBV2MpDFHU/vKnJNQkrLzm6S3GN9zO27et2hEkrp80CG7MMHHwbm3g4j+x7
 k3pmjTnrqukFWRjKVHxZbF5I9hIBwA/yFhYEsqNAqk21wHLyGxk6tOBvtnrvJRuoWID+VEioRBd
 fd4Lk7pa8vh/MhXqGTpSNwOOGjJzAGFbQfRwPjaIh4j5E6RMU5J4RwipthfwRRPdvWOPn6ZMMnK
 /kP+PKfV1OsYFKUCCVpMKHXC10GXUPIT4QLcxcUcuG61+aD4/CIAF1HeQsjkjHAEiccFKj0hTI7
 Z5o+2DaRg9+oqOW/vmIy1p1NjLs0Reo0EIRqZBtP4nEwTWZD4HZ/VaOKY9GtrCUQ3PhVsz/KOoV
 0cCrPw8YJ2hZeUYvoNhJWhtezmCbyR8N7CqVYfAoJ0ygfvkkSwI1vTnsNKTy9sEH2P38ca94Oqv
 LVGRaCU3Z+nLaQggQGeKx/GgF6jYCJYdmUZhI8Q+XWNTX8PGwb7HXroQ0kMZHId4bW4uzAGA8gV
 g8h+QQuuEGE6ISeCu8WfwUXhQ+w168QxS6C/ZDHsqI1BRpzJDRf94g==
X-Received: by 2002:a05:600d:406e:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bdcf89557dmr145243955e9.11.1798109907133; 
 Thu, 24 Dec 2026 02:58:27 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm506773775e9.2.2026.12.24.02.58.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:26 -0800 (PST)
To: buildroot@buildroot.org,
	Peter Korsgaard <peter@korsgaard.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:24 +0100
Message-ID: <20261224105825.688156-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214165037.819616-1-peter@korsgaard.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/{glibc,
 localedef}: security bump to version 2.44-101-g30ff431b19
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

In reply of:
> Fixes the following security vulnerabilities:
> 
> CVE-2026-124024: IBM1390/IBM1399 encoders may read past input
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0031
> 
> CVE-2026-121757: CP949 decoder may read past input
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0029
> 
> CVE-2026-146838: Potential buffer overflow in wcrtomb and wcsrtombs with the
> CP1255 charset
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0036
> 
> CVE-2026-136270: Privilege escalation in AT_SECURE programs using
> OUTPUT_CHARSET environment variable
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0033
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to 2026.11.x. Thanks

> ---
>  package/glibc/glibc.hash       |  2 +-
>  package/glibc/glibc.mk         | 14 +++++++++++++-
>  package/localedef/localedef.mk |  2 +-
>  3 files changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
> index dec3d5b4b5..4e58881fad 100644
> --- a/package/glibc/glibc.hash
> +++ b/package/glibc/glibc.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated (fetched from git)
> -sha256  5721806a1c59122cf9746a907381ebc73d32b82bf8b22a07d8345c61dd8e795f  glibc-2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791-git4.tar.gz
> +sha256  e9439d22243cecd710ebca1424ab271b415fda942b7b15d2c98a32a2215e9a06  glibc-2.44-101-g30ff431b19ff87d122dcfab5b6f44fca7361f053-git4.tar.gz
>  
>  # Hashes for license files
>  sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYINGv2
> diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
> index 7cc6e851be..62a15945c2 100644
> --- a/package/glibc/glibc.mk
> +++ b/package/glibc/glibc.mk
> @@ -7,7 +7,7 @@
>  # Generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
>  # When updating the version, please also update localedef
> -GLIBC_VERSION = 2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791
> +GLIBC_VERSION = 2.44-101-g30ff431b19ff87d122dcfab5b6f44fca7361f053
>  GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
>  GLIBC_SITE_METHOD = git
>  
> @@ -67,6 +67,18 @@ GLIBC_IGNORE_CVES += CVE-2026-121758
>  # Fixed by 2.44-87-g809fd7179d4391debd553459e58c414ef59a32c8
>  GLIBC_IGNORE_CVES += CVE-2026-126765
>  
> +# Fixed by 2.44-93-g18d998ebe1af122188e5b08f6904f38a0d2ec217
> +GLIBC_IGNORE_CVES += CVE-2026-124024
> +
> +# Fixed by 2.44-95-ga19add984c222ca8da3a788990126a05e358b97f
> +GLIBC_IGNORE_CVES += CVE-2026-121757
> +
> +# Fixed by 2.44-97-g72f64a83d56c1cf5108b6d991d5750e00570944b
> +GLIBC_IGNORE_CVES += CVE-2026-146838
> +
> +# Fixed by 2.44-98-gdbfe61f146a2360cae7c1a02f1b2df7cdb053269
> +GLIBC_IGNORE_CVES += CVE-2026-136270
> +
>  # This CVE is considered as not being security issues by
>  # upstream glibc:
>  #  https://security-tracker.debian.org/tracker/CVE-2010-4756
> diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
> index e0f1f0acb5..48eecbb30f 100644
> --- a/package/localedef/localedef.mk
> +++ b/package/localedef/localedef.mk
> @@ -7,7 +7,7 @@
>  # Use the same VERSION, SITE, and LICENSE as target glibc
>  # As in glibc.mk, generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
> -LOCALEDEF_VERSION = 2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791
> +LOCALEDEF_VERSION = 2.44-101-g30ff431b19ff87d122dcfab5b6f44fca7361f053
>  LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
>  LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
>  LOCALEDEF_SITE_METHOD = git
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
