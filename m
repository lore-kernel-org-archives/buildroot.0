Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E60606A330
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cJZ4JyT4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44E0B61BBC;
	Fri,  4 Dec 2026 13:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5hdoEgPGjuX; Fri,  4 Dec 2026 13:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2EA4461BF1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389405;
	b=n94DMl8Q7gR7nOJryz5gtZWPXGyJIh7l33d0zBDiAC3GohpND+4E9h2kZbEvdir0U4cs
	 ZwHnIskQNAMcSvjTPthv/Ldf0w9/OJxl4V7PE7xruMOKGSFD1S5nx+jIq0ElIXp4KIDhb
	 Q4mzeSZt0wxgeu2Gef5GN8eF3q+llctwkfgmbUhFVOwaWuavVI3iS49vJRJHpcWxsYOFV
	 +kGo1cXCMKW4xV1sneP28PQ83UyPH0dJ//G3f0y6WdyICqA6VhAjXqOAMQQi+mPEp7y0m
	 J3Iw79ZXBDuqywUmI+9aJw+TqjdPWHlbR9+WGd3oWHi4BkawwDPpSTJKXVn9Ovy7SxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389405;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9hrB79po95xyFWMhRSNBD++USTEAqoOgt9gndrD+O6o=;
	b=UAYc3iApcB3WI/6l48mHVVmBc0oNAvXzaTT0AqVEPuTuA3xmT4D8IvvhjJcv4xWWGfXE
	 SspBeBqgGVw2tIkDYyczfomqh/u3tz1dDmqZNuFlaxtUnwaT49W8dadGxVn3DlzYUuwDO
	 SugLcP7Ud3SzRnGFknCR9iLkq4KJUpUroMltXTE00RXQOGkpSlTcloLubkvB3+fssog8e
	 mW+UtXEWdTglOywz7I/z3ge/3nWJx66/5wAA4Ud5wgSMPipccUf56rdEkdUhCcaPds/hX
	 bDf9ZwojTMyQxP/AbsopVsQrnJmP03/tY2YATHTTwqE+wK/mNXvAtJK80l+ccpjs5zA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389405;
	bh=9hrB79po95xyFWMhRSNBD++USTEAqoOgt9gndrD+O6o=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cJZ4JyT4T5fZ3jkpEL57MnAs06gwPnn+lKvBfLiyWFLRnaCi1IQa5GY2C4UCqgzSG
	 apPthsowcmHhvlHdU7bNn2sPTC6J0Vj3lPSD+3oFXxYEcYcie8dqT5sxFnJyrKSYbi
	 Q/lS6DCbfFPRoCI7kCSOcxg85VHNJ2z/njxVNq7s+ARxiLYX26TKH1rAlsBaJmzxIb
	 ZiOzzbrOrciFbBVYR5c8iIVc2stGK3rmw+bnI535GwqBmPe7Cy+fqlSBrLxH/IxLuN
	 ThhX5dcsdmhavUcZS0dm+pMp8fqKW3D0930HX8veRjGc6Xfs8BdL3PyUpHQnPB4ZNA
	 Q6ZzTVjbyt0fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2EA4461BF1;
	Fri,  4 Dec 2026 13:03:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 67810120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6564A400A7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSMLSfo2d8S7 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 25D2640048
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25D2640048
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:21 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1406207f8f.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389400; x=1796994200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UYsodNTpKCwqJ3SYBYmHac/zU4k7ErnETDaHzNZEIlk=;
 b=yDFdrlEhQFwil72aCXpwzsovucC6WqP/R8wPy0mS0B3QpMorwgl6IGlNwlmqVZe4gd
 wrvkV+HqVEM8I/PgraVteVbavur1PgeNYIEr3eY7Wqu5EgfdxR607gj/E++ZLzYt9QrH
 /3VfbeIAnjJyrZpC+M/4/OVa+54ZDjfKcWEcFIT1wm/YYN74yHZ7dgmw0CePhAOpsENQ
 SiknuKjoyBQujfdi5b0GKw6RMRnnsHV8L+hsrQfadTfBUr+a+Zib+cYFtfIXEEjR893F
 xVjMbvfBukF5MfmWEy4uJJU0qGH6lC1/+T7GFS8eWTcTNmeDcpBkzBBiU/aX95WTFvBG
 2Rbw==
X-Gm-Message-State: APuU4Z+g+L2ES/RulKlLbI2uVSX39aQRF2X0M8eL1TQxF5Xij9TuHnpo
 S96t70rjP+HxWJVwr7Pt5ld/Ew6sC39VxT3eN9mcf0rymFeKojPlkDsMJ1HYG73yA0xawjroxTo
 N1dRew+g=
X-Gm-Gg: AZFdTZfcYxiuL93EKWEqIKfLZmZil9JrwNXfjSildzeuBVRpz6fUPgYLQ4/+O9QqhoC
 rkDW8lId9nmH8i6vfMHHbRCqNobNIOheo/C9yEuy65VLK5log0Jp/IE6/ieLsQtCSkcZzXt8F6k
 smPT4Utf4X2ZK0y5exhXl3jWjdle6MZPr27iR41tojkW0iL54mnyZiaybYtJd7ztREQ2IxKm0Am
 iQ6y83kYMQ+apzffiEAVXipr1kDeHlGpBeMcxkgWaQYs4lxK+mqM90FrPx2gniK+e4qOPcIPiRZ
 CMlYY4aEwLy/qZ0mHtJm9pLxOx8HD/qLa4PG/gO1+yPhGniRqam3GhD0pKZfzsVbJLeKLtacWOI
 2auN4HzEj32uPrRyEv2ReB1PdGaESQd1xvtAKZJcFIAQGeITf70xrYEOVoP447SGPyefcxALXX7
 4uAllkidGulKUqR/NlOx+LgGRoevz+24Hzd5IBUqfSgmSwFT+vD82F7XOUQeZ3YKmyH37me4u+t
 bPRdAjrANy5a7+ddDKFFG5hyvqBqk4qVdVdfAVmhg3XR9Wa4GTuGZYKxluGzg0pr1KGZFRkRcHV
 Rz3NjRTzKzqm4FPFcigGzXpNRLzbiFw=
X-Received: by 2002:adf:ed0c:0:b0:4cd:bca9:56d7 with SMTP id
 ffacd0b85a97d-4d1ebd963d1mr3494571f8f.22.1796389399762; 
 Fri, 04 Dec 2026 05:03:19 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d168a63852sm5166150f8f.0.2026.12.04.05.03.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:19 -0800 (PST)
To: buildroot@buildroot.org,
	Peter Korsgaard <peter@korsgaard.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:16 +0100
Message-ID: <20261204130318.1526291-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126174957.3194898-1-peter@korsgaard.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/{glibc,
 localedef}: security bump to version 2.44-92-gc7f65355ef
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
> CVE-2026-100290: Double free after allocation failure in regcomp and regexec
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0028
> 
> CVE-2026-115819: scanf %s and %[ one-byte buffer overflow in wide character
> conversion
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0027
> 
> CVE-2026-121758: ISO-2022-CN-EXT decoder may read past input
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0030
> 
> CVE-2026-126765: Double free after allocation failure in glob
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0032
> 
> Commit 2.44-49-g6b48c0b29 has now also been marked as fixing CVE-2026-86805,
> so add an _IGNORE_CVES entry for it.
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to 2026.08.x. Thanks

> ---
>  package/glibc/glibc.hash       |  2 +-
>  package/glibc/glibc.mk         | 17 ++++++++++++++++-
>  package/localedef/localedef.mk |  2 +-
>  3 files changed, 18 insertions(+), 3 deletions(-)
> 
> diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
> index f76bdd3d02..dec3d5b4b5 100644
> --- a/package/glibc/glibc.hash
> +++ b/package/glibc/glibc.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated (fetched from git)
> -sha256  f262e6bd4c51015a2a3095f934cd6bfa8f0cfc46724be06a5d8a49cf2f6f8533  glibc-2.44-77-g438677ef498552b28c2060060c9e3947373f1e2c-git4.tar.gz
> +sha256  5721806a1c59122cf9746a907381ebc73d32b82bf8b22a07d8345c61dd8e795f  glibc-2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791-git4.tar.gz
>  
>  # Hashes for license files
>  sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYINGv2
> diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
> index 3e4585d014..7cc6e851be 100644
> --- a/package/glibc/glibc.mk
> +++ b/package/glibc/glibc.mk
> @@ -7,7 +7,7 @@
>  # Generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
>  # When updating the version, please also update localedef
> -GLIBC_VERSION = 2.44-77-g438677ef498552b28c2060060c9e3947373f1e2c
> +GLIBC_VERSION = 2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791
>  GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
>  GLIBC_SITE_METHOD = git
>  
> @@ -43,6 +43,9 @@ GLIBC_IGNORE_CVES += CVE-2026-18374
>  # Fixed by 2.44-48-g1f5026241027260e9280039698bca031484c82ad
>  GLIBC_IGNORE_CVES += CVE-2026-8674
>  
> +# Fixed by 2.44-49-g6b48c0b29c359dfa84c09c32373a48c8f663c304
> +GLIBC_IGNORE_CVES += CVE-2026-86805
> +
>  # Fixed by 2.44-55-gc90398e00571476711792baacb6d92bd2a7b6891
>  GLIBC_IGNORE_CVES += CVE-2026-89092
>  
> @@ -52,6 +55,18 @@ GLIBC_IGNORE_CVES += CVE-2026-97399
>  # Fixed by 2.44-77-g438677ef498552b28c2060060c9e3947373f1e2c
>  GLIBC_IGNORE_CVES += CVE-2026-84243
>  
> +# Fixed by 2.44-78-gfcfb867c58ab5dc402a072fe23534fa3b8ff2616
> +GLIBC_IGNORE_CVES += CVE-2026-100290
> +
> +# Fixed by 2.44-79-g063fdd4c7e034dfc1a0f14dbf3a9718a502033cf
> +GLIBC_IGNORE_CVES += CVE-2026-115819
> +
> +# Fixed by 2.44-83-g625054f30f0e7a961519f045f2364aa3ca6c1c6b
> +GLIBC_IGNORE_CVES += CVE-2026-121758
> +
> +# Fixed by 2.44-87-g809fd7179d4391debd553459e58c414ef59a32c8
> +GLIBC_IGNORE_CVES += CVE-2026-126765
> +
>  # This CVE is considered as not being security issues by
>  # upstream glibc:
>  #  https://security-tracker.debian.org/tracker/CVE-2010-4756
> diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
> index a4655da94f..e0f1f0acb5 100644
> --- a/package/localedef/localedef.mk
> +++ b/package/localedef/localedef.mk
> @@ -7,7 +7,7 @@
>  # Use the same VERSION, SITE, and LICENSE as target glibc
>  # As in glibc.mk, generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
> -LOCALEDEF_VERSION = 2.44-77-g438677ef498552b28c2060060c9e3947373f1e2c
> +LOCALEDEF_VERSION = 2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791
>  LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
>  LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
>  LOCALEDEF_SITE_METHOD = git
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
