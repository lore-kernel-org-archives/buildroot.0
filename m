Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F67606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V/qVaqSP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DDBB8469A;
	Fri,  4 Dec 2026 13:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CdKn7KM55tfO; Fri,  4 Dec 2026 13:03:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2399182349
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389380;
	b=r1d2liDN7CxpwrRJILZdBDD0Nh2v/f2kLLK01TChigj/h1TU+xlRIG4Yo9Xc5Up7gZc6
	 ORX1CV5/jqkbt6Jnq3Z/KjsLC1C0FMneZtm+ctdB2+j07JqDnfg/PWSDvlg51HlLyZ61n
	 x919DZfKlw7WqVvmVzQa70Y186H0rEmVSO+lVZLOCs0uImxspO0RgGOWBn2VZrBZpvvzr
	 1VwQTXEqUB7sG7nqDIzCEkjsXcOHIZIBEON6vQyM9q830Q0Bk/ZsIllNV548UwYPPmGW7
	 /n4hDoZGX7o11mbBFUb6j7sjXtKNKOWywL1B6uqcxiK9u3sNXuZL0LojN0Xo8qGwdwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RglpPirKjfMbzWoYQYnuPk7/ULW21VcxxpnsWKNVP+8=;
	b=JMULq27xZRF6cLhqRF0B7e1UQxWA0CxrtJEhwWqqc6m8LBDo8HYrFkV+RhYEP95xlAnj
	 YZW7mnuztkXkZ2BE8Ep6t8NDyqrkwTKZDDuFz3uQevjwN3e1t6+JzJYJexD6nvN2LRaUh
	 va1LtXDPb62+woiEEeWxtWDW99sn7bS5yUfM81vLvUijJjiFgRn75XGlzrI8JDAZLYtwb
	 2lRKeIujwsHzK7gBq/1IyMqES4AurzRa/NYqLMgT6xqqGTHuzaC2g5ppzg1FrT6mUV/ip
	 WveNZ3ZDGmLH0crWcW3xCGeoHOgR6epV+2TdfQWn3w2m8KTK18D0pCB3ebiw/eqZKWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389380;
	bh=RglpPirKjfMbzWoYQYnuPk7/ULW21VcxxpnsWKNVP+8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=V/qVaqSPla8zo01CWLVx1+tHrpLpRFc9nqa56lYnJVm7wBlrN5nvxCvde5i+ct5Xe
	 76CXnjlqQy/OtGivpCqYTjBidG8fufUuw9tT2tkgzf/hwOpfwORDLL9OAMlUgjiVS/
	 +P/Z2KlsHW2YxVzOMojIK9DcQ2WIBaj1aXE0wg90KXvLBvi+DqOJHTtMBt6Ct4cstb
	 SA/N0Jemr2ph9ymD+ZWel/C4QFMUQBhRlvBQ1BpWyCytZ5hy6PZ6RNU7V0o9XgG2ig
	 PBRWH//o6H9lF9F85sPDMEPxhvQIfEpR4dP22XQ7Eoxv/MNNquyApaOWSVoepZcsVz
	 ataoXChhMOYLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2399182349;
	Fri,  4 Dec 2026 13:03:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0461E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A2701400A7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NlP5A8xrHNiS for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8507B40048
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8507B40048
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:56 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so8619665e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389375; x=1796994175;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pjXm33Kd08cXvfXfLzH708Ea2sxcgyyil2O7XdZZP14=;
 b=jAq457ROM1/5A2mkTKdfKGRBnU7opUqSCBOhnG/ZUG98zw6RCHl+vg6vm0rCKB2/dt
 mtPf/ju1i96wpbBpv1P6xdJ7P+uQrUCIdj94C0PVmhjGDRWqgyOES8W8sxJZM9Q0Z0X8
 Kfbi1abbASHwUCpPYynsxeBh6pZ2RlUZLOF5ZwE7xq7YEflp63603jSy3rJqgek+MA/h
 dHVH0Su61veFXKXEUsVOFr9DqeDvxtTCtoM1Zke7hxcfs5Q6uN+2pKjcKZ5WRwS619k8
 NiRtCepSnf9v7eezcU1v24HTcFxibY9bq8duXVYy9CEfIn1Q4QDXOcUzELukEJRzXV3Y
 ABBQ==
X-Gm-Message-State: APuU4Z+CNpndjW1mFnDueYbYn2w/GZzj3tbqII3XoJA2j16f+6+suOYB
 4/JnpzCL81u9rcjvUrxb75zYPpqbhHR08sMeuisGFkHvsnn9uZaESZeC1oideL44h/3e4bKiGjT
 LjSl5RUA=
X-Gm-Gg: AZFdTZe7xgCof/Vg6eb6tgv3l9G5Y6mHNbMuR2qnFFP6ABRrjMrBCar7QrpY44BM5iv
 vXcGyp1ptSgqX1RPQEgX0QZZM0HO5qEPNI8jGWPk4niF9gdQnfBbL5PPpQMFKj3wfdNVnQ43SH2
 fG6IbA+eWpwjjnwjU7FCy1gR433bWnVJg8sgdeIuO926ChC/zWVgf6SQhcJHF+iCY2PxvJR6JPa
 A5U4qQwKWXhO/QOGfUrVcQtGTbPIdY3Svrc5Uk7fUJib1q/pJV70bsiEIWZCm5y0p8r9BF6IW2R
 0XLvCezqKffJ7NDjHYAiX6nITp/uzOI5aqRQumD1nU54lrUDphCF3kP7aM+J+qZdrjnRucqA2ql
 E1ehiOo1MOUyaJT4sdGCPcot4S3ZqhSqkA5O4PAhBXQcM4LkizTjMNduLJE9jJxhXQM9xybHl0e
 +nWxbshNbdoES1yKBBpYGsz4GwAhMXp6StiEk1sQmSwVvq41rYFv+KTA9YmkeaRYT+tPHXyc3ae
 qYXqpOyiWaSrY10NbFpfm0NiMDYkIzVk2SuJeK5eyUy7aIZApD+aaA3hb9TRZEoR0p4kF3W1fNG
 GVrfFJPAUfBkBlfAWIju5q9C8aAovH8=
X-Received: by 2002:a05:600c:1d9b:b0:4bb:e7b4:31f0 with SMTP id
 5b1f17b1804b1-4bbeb60139amr39606535e9.0.1796389375017; 
 Fri, 04 Dec 2026 05:02:55 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2aa993sm45677275e9.2.2026.12.04.05.02.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:54 -0800 (PST)
To: buildroot@buildroot.org,
	Frank Vanbever <fvb@funkworks.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:52 +0100
Message-ID: <20261204130253.1526057-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124103554.696850-1-fvb@funkworks.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] package/libmodsecurity: needs gcc >= 7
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
> Since version 3.0.13, libmodsecurity requires a C++17 compiler [1].
> With older compilers it fails with:
> 
>   configure: error: *** A compiler with support for C++17 language features is required.
> 
> gcc 7 is the first version providing C++17 support, so a dependency
> on BR2_TOOLCHAIN_GCC_AT_LEAST_7 is required.
> 
> [1] https://github.com/owasp-modsecurity/ModSecurity/pull/3079
> 
> Signed-off-by: Frank Vanbever <fvb@funkworks.be>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/libmodsecurity/Config.in    | 6 ++++--
>  package/nginx-modsecurity/Config.in | 6 ++++--
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/package/libmodsecurity/Config.in b/package/libmodsecurity/Config.in
> index da14b21669..1abf088f23 100644
> --- a/package/libmodsecurity/Config.in
> +++ b/package/libmodsecurity/Config.in
> @@ -1,6 +1,7 @@
>  config BR2_PACKAGE_LIBMODSECURITY
>  	bool "libmodsecurity"
>  	depends on BR2_INSTALL_LIBSTDCPP
> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # C++17
>  	depends on BR2_TOOLCHAIN_HAS_THREADS
>  	# libmodsecurity embeds several mbedtls source files, causing
>  	# various issues when static linking and other dependencies of
> @@ -19,6 +20,7 @@ config BR2_PACKAGE_LIBMODSECURITY
>  
>  	  https://github.com/owasp-modsecurity/ModSecurity
>  
> -comment "libmodsecurity needs a toolchain w/ C++, threads, dynamic library"
> +comment "libmodsecurity needs a toolchain w/ C++, threads, dynamic library, gcc >= 7"
>  	depends on !BR2_INSTALL_LIBSTDCPP || \
> -		!BR2_TOOLCHAIN_HAS_THREADS || BR2_STATIC_LIBS
> +		!BR2_TOOLCHAIN_HAS_THREADS || BR2_STATIC_LIBS || \
> +		!BR2_TOOLCHAIN_GCC_AT_LEAST_7
> diff --git a/package/nginx-modsecurity/Config.in b/package/nginx-modsecurity/Config.in
> index 94f0ff0a45..130190ecbd 100644
> --- a/package/nginx-modsecurity/Config.in
> +++ b/package/nginx-modsecurity/Config.in
> @@ -2,6 +2,7 @@ config BR2_PACKAGE_NGINX_MODSECURITY
>  	bool "nginx-modsecurity"
>  	depends on BR2_PACKAGE_NGINX_HTTP
>  	depends on BR2_INSTALL_LIBSTDCPP # libmodsecurity
> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # libmodsecurity
>  	depends on BR2_TOOLCHAIN_HAS_THREADS # libmodsecurity
>  	depends on !BR2_STATIC_LIBS # libmodsecurity
>  	select BR2_PACKAGE_LIBMODSECURITY
> @@ -12,7 +13,8 @@ config BR2_PACKAGE_NGINX_MODSECURITY
>  
>  	  https://github.com/owasp-modsecurity/ModSecurity-nginx
>  
> -comment "nginx-modsecurity needs a toolchain w/ C++, threads, dynamic library"
> +comment "nginx-modsecurity needs a toolchain w/ C++, threads, dynamic library, gcc >= 7"
>  	depends on BR2_PACKAGE_NGINX_HTTP
>  	depends on !BR2_INSTALL_LIBSTDCPP || \
> -		!BR2_TOOLCHAIN_HAS_THREADS || BR2_STATIC_LIBS
> +		!BR2_TOOLCHAIN_HAS_THREADS || BR2_STATIC_LIBS || \
> +		!BR2_TOOLCHAIN_GCC_AT_LEAST_7
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
