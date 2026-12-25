Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0F8606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 18:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XPzC0td1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 515B5406BE;
	Fri, 25 Dec 2026 18:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m3lXYF27L24r; Fri, 25 Dec 2026 18:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A98FD40582
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798225107;
	b=a/l8FoPaGWtSM3yIsX0E0jPtFhI386k4VzDbWDVe0Q7JQ7wNSSaM4P/718wTay020HCU
	 oCZ+2Iw9KCsZJDNNa88gkHWrBhSTOqMPiSUEPy2lAOSXR3N/UxCeP90IksmpsKjVgBIL2
	 lEl38fEE65QQAita9RMBX40YGedYxljFZJE8tuiE/7ypZmGSGZ0214AiMtmOma70Mi9sY
	 20TWM/fhgb2poma+wofg8EHPrEUcYW1zHrfGWRGX2fgTJAWo6E7CajVugFUIwZLC62e9T
	 YvsLDUCvelzGXpT1FNqau1iQHKoXLsNOrUZNHxhzNXZCFJ4/JEhVnq78OGpwy1AwKgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798225107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hkW9c8/5zKrUCKy7ch89GTsrqfUMyevqCvr0d6T5w6M=;
	b=sjTN+CcKRcOdMv7RSxMMmWrxXOX6lYDoMHSAdgO7+r5Nux77l35Bz2y1Ia10IWecJ3yf
	 M0JkiCFGfasiZ3nJ9itfbeZuqiPsNwIK+H6SVL8MDtm0Hns6bTMkSkUMf2aojVUF6pu8b
	 qi03C01h5LW76oRTKqq5lWyYKiF7WeY/owiZvef4Pjus6iXlh8G3UAsujP8sLTKok+5Df
	 KuMzGXK5d9Z9ubZKtmXQWuxj+ZyOxzKQG2oiEWhSlntjV6heCBZAJFPIw0p8+/B/QCuUf
	 5g2RTCCJh/0GMVQEmiO+Sab98OMUSA6edGGrSgWwoDOT3JDeLMQvP4bJmFBXBQ7L/nQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798225107;
	bh=hkW9c8/5zKrUCKy7ch89GTsrqfUMyevqCvr0d6T5w6M=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XPzC0td1rH932oO2p4VRTmdIe/pc9mrejTjUJSDGgbpqiE8e7DN1u64Ah74mKqsGp
	 AqoCRtIiwsC5RoIXONMcptgD94zdsaAMs4hEdxXjDg+gQZ8MqV8rLkkywQWcye4lOj
	 Uo/ZvWSyFSjZ+8slIAjao3aXwxjcLSD78Ar+EznC0gv3jCP1dKnf+RrLEXtRqHU02n
	 UI0WopAwKALrJnaiXWZ6P0+5u72ZCFSRD+uGvKCfhlEg/kUZpg9FcEHHn7AFxKJ62h
	 cq3S0WIe826vNFk7nRxJs8KQAC/3IzUzv9jn1jwbU5s1o7+/4r+jCtWX/G3GrR2pt9
	 zomMGDi6CGJiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A98FD40582;
	Fri, 25 Dec 2026 18:58:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 92A646C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8440960606
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L7DJIaQt9et5 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 18:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0C14E6063E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0C14E6063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:58:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B0C21C0D639;
 Fri, 25 Dec 2026 18:58:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 76EE6602EC;
 Fri, 25 Dec 2026 18:58:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 17F3F11550051; Fri, 25 Dec 2026 19:58:18 +0100 (CET)
Date: Fri, 25 Dec 2026 19:58:17 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay68K2hWR6Ascl-a@windsurf>
References: <20260404114315.206532-1-chakrabortyshubham66@gmail.com>
 <20261223064444.1010813-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223064444.1010813-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/whisper-cpp: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:14:43PM +0530, Shubham Chakraborty wrote:
> Added whisper.cpp 1.7.4, a C/C++ port of OpenAI's Whisper automatic
> speech recognition model built on ggml.
> 
> Followed the same layout and toolchain constraints as
> package/llama-cpp (shared ggml codebase, libexecinfo on uClibc-ng,
> optional tools and Vulkan support).

When this gets done, it's hard to know if what was copy/pasted is
really relevant to whisper-cpp.

Some comments/questions below.

> diff --git a/package/whisper-cpp/Config.in b/package/whisper-cpp/Config.in
> new file mode 100644
> index 0000000000..b0163a6a65
> --- /dev/null
> +++ b/package/whisper-cpp/Config.in
> @@ -0,0 +1,50 @@
> +config BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS
> +	bool
> +	default y
> +	depends on !BR2_s390x_z13 # ggml requires z14 or higher
> +
> +config BR2_PACKAGE_WHISPER_CPP
> +	bool "whisper.cpp"
> +	depends on BR2_INSTALL_LIBSTDCPP
> +	depends on BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS
> +	depends on BR2_TOOLCHAIN_HAS_THREADS
> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9
> +	# whisper.cpp needs libexecinfo when built with uclibc,
> +	# and libexecinfo needs dynamic libraries.
> +	depends on !BR2_TOOLCHAIN_USES_UCLIBC \
> +		|| (BR2_TOOLCHAIN_USES_UCLIBC && !BR2_STATIC_LIBS)
> +	depends on BR2_USE_WCHAR
> +	select BR2_PACKAGE_LIBEXECINFO if BR2_TOOLCHAIN_USES_UCLIBC

Weird that it needs it only with uClibc. What happens with musl?
libexecinfo is also provided for musl, and most other packages that
use libexecinfo use it for all !glibc configurations (i.e uclibc and
musl).

> diff --git a/package/whisper-cpp/whisper-cpp.mk b/package/whisper-cpp/whisper-cpp.mk
> new file mode 100644
> index 0000000000..51dca7b3f0
> --- /dev/null
> +++ b/package/whisper-cpp/whisper-cpp.mk
> @@ -0,0 +1,59 @@
> +################################################################################
> +#
> +# whisper-cpp
> +#
> +################################################################################
> +
> +WHISPER_CPP_VERSION = 1.7.4
> +WHISPER_CPP_SITE = $(call github,ggml-org,whisper.cpp,v$(WHISPER_CPP_VERSION))
> +WHISPER_CPP_LICENSE = MIT
> +WHISPER_CPP_LICENSE_FILES = LICENSE
> +WHISPER_CPP_CPE_ID_VENDOR = ggml
> +WHISPER_CPP_CPE_ID_PRODUCT = whisper.cpp

These identifiers are not valid, there are currently no CPE referenced
for this project, so there is no way to know if those identifiers will
be valid the day a CVE appears for this project.

> +WHISPER_CPP_INSTALL_STAGING = YES
> +WHISPER_CPP_CONF_OPTS = \
> +	-DWHISPER_BUILD_TESTS=OFF \
> +	-DWHISPER_FATAL_WARNINGS=OFF \
> +	-DWHISPER_CURL=OFF \
> +	-DWHISPER_SDL2=OFF \
> +	-DGGML_OPENMP=OFF \
> +	-DGGML_OPENCL=OFF \
> +	-DGGML_BLAS=OFF
> +
> +ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
> +WHISPER_CPP_DEPENDENCIES += libexecinfo
> +WHISPER_CPP_LDFLAGS += -lexecinfo
> +endif
> +
> +ifeq ($(BR2_TOOLCHAIN_HAS_LIBATOMIC),y)
> +WHISPER_CPP_LDFLAGS += -latomic
> +endif
> +
> +WHISPER_CPP_CONF_OPTS += \
> +	-DCMAKE_EXE_LINKER_FLAGS="$(WHISPER_CPP_LDFLAGS)" \
> +	-DCMAKE_SHARED_LINKER_FLAGS="$(WHISPER_CPP_LDFLAGS)"

So -DCMAKE_SHARED_LINKER_FLAGS="$(WHISPER_CPP_LDFLAGS)" is needed here
but not for llama-cpp?

> +
> +ifeq ($(BR2_STATIC_LIBS),y)
> +WHISPER_CPP_CONF_OPTS += \
> +	-DBUILD_SHARED_LIBS=OFF \
> +	-DCMAKE_POSITION_INDEPENDENT_CODE=ON
> +endif
> +
> +ifeq ($(BR2_PACKAGE_WHISPER_CPP_TOOLS),y)
> +WHISPER_CPP_CONF_OPTS += \
> +	-DWHISPER_BUILD_EXAMPLES=ON \

In llama-cpp, examples are always off. Also, the
BR2_PACKAGE_WHISPER_CPP_TOOLS does not seem to enable any tools, but
examples and server. Could you clarify?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
