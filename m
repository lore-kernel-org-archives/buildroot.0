Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F208606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 19:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OM7L19xC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3374140661;
	Sat, 28 Nov 2026 19:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7of4wxQOM3tz; Sat, 28 Nov 2026 19:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CE1840650
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795893111;
	b=cMZKd6aZ+rzMT1IvFkRjG6kGZuo9I/kZqcJTJCERNv8WmH/zO1Hw3uGQJ27KzPMTrCCd
	 1zufc3hQ3rOpPs3pA8qPIk7+ufEoeLg5+wD/iGLSZJaOn0yYB05hEuP96EUOrb+LcrSqZ
	 im6hPPaZn66THwPfWyC45nvPogW5CoKKq0J73vzsjmZx4J3RhazKHw84VlTM+HMGuOfP1
	 8PhE+dRQkLLZ8bMxMgHs+EcoN/6fFBUQXi9CdFFQM+UaQOPBOXREfEkhRIkaM5Qwb+g6U
	 ChFF5yHIoFiq+9VZztedN9BoKtHzMIfpGvqpqeNzoeyA7B3WTb0mgJOuIBpiXTCJe8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795893111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=G5/SwKctKuKxgXaoH4dIkDnzPskj4yxqbVmP2YUQxNM=;
	b=bQaQu6tp5yrAVG/t/2iqdiQWo5NST2BruNT6ZQAXPjh+T9RvLMpAfCvpq4Gi16oMIK3j
	 WKSzOUVK1F5ZsUW+wyTrf+k1bqcYUE/BciJ9JTS+QLGuHncbwvt4Szn75NcriDzJhlGTb
	 sSp6QSE1lLdZFqnNHVi1KgXn/x2U0xN6LwKHaqakNNBdKLvSOpQDTFAtMp2/T4HPS23b5
	 H/rvLx4Db2ix41bTZLsKbCkn93BI67FOnrH4mzi881WwVSOF//bUIvJ+2+slv4xLNzKv6
	 A8D0XWOMOP9rYD8m5MW8FDnpXz7BnLvZcTB36Fhffjl8v6+GzM2JVkYoLX8+iU5VInw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795893111;
	bh=G5/SwKctKuKxgXaoH4dIkDnzPskj4yxqbVmP2YUQxNM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OM7L19xCkWDklkDJRGzTn5NEj2b1OiORcVoC6R8LQL42zx3v/Gmg0pBngeL62yBgi
	 gBubTXpHKEG+KgBrWRkS2Rko6SWwyxQUzOgC3zoHaRxHCafvXxcuGtZ55rudgociu1
	 lilY48Et3rBKRsSKqZPajiahN8tLu5Ylgw5bUN1NoqI2m4I5CCKWEpGUv2h5QJLlrR
	 y5ILXNhBvO++L96Bd9P0b80hnoo3vYuf4uLykionsbGWpZc2RLhJe+FbCiY2zIHWdU
	 XZoJdazJwM5DHp3H1tV+FU/G/mtizpVczIclAt2vtOqTEAJbHwkONIB32wxgCAIn9i
	 3BvW2HsOrtPRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CE1840650;
	Sat, 28 Nov 2026 19:11:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6827326D
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 19:11:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59BAF80DA4
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 19:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6j441nf8r-39 for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 19:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB84E80D88
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DB84E80D88
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 19:11:46 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id C422D2C8519F;
 Sat, 28 Nov 2026 20:11:43 +0100 (CET)
Message-ID: <b79081ed-ac72-4611-b661-a4724e6a9854@bubu1.eu>
Date: Sat, 28 Nov 2026 20:11:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>
References: <20261105100736.3688772-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261105100736.3688772-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/systemd: support building for
 musl target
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fiona,
thanks for this patch. I'd like to see this land, review below.

I did a test build, and booted it in qemu, so far so good. (Two small 
warning nits from that below).

On 11/5/26 11:07, Fiona Klute via buildroot wrote:
> Set -Dlibc= according to the selected target C library. When building
> for musl, libucontext is required, and libxcrypt (which requires
> glibc) is not. Some systemd features are not available on musl,
> notably all NSS integrations (because there is no NSS), disable them
> when building with musl.

Systemd upstream says [1] (at least at the time of release of musl 
support, but no changes have been announced since then) that homed, 
nsresourced and userdbd do not work on musl. These should then be 
disabled at kconfig level and with the usual comment noting why they 
cannot be selected.

> 
> The option to build systemd with musl has been added in v259. Since
> v261 musl >=1.2.6 is required, so toolchains with old musl versions
> will not work.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
> This patch only enables building systemd for a musl target, 

I know I keep saying this for basically every patch, but I think we 
definitely should have a runtime test for musl+systemd. :)

> building
> host-systemd on a musl host has additional requirements that require a
> bunch of additional patches.
> 
>   package/systemd/Config.in  |  9 ++++++---
>   package/systemd/systemd.mk | 31 ++++++++++++++++++++++++++-----
>   system/Config.in           |  6 +++---
>   3 files changed, 35 insertions(+), 11 deletions(-)
> 
> diff --git a/package/systemd/Config.in b/package/systemd/Config.in
> index 7fd05be41b..6c7d16911b 100644
> --- a/package/systemd/Config.in
> +++ b/package/systemd/Config.in
> @@ -19,7 +19,7 @@ menuconfig BR2_PACKAGE_SYSTEMD
>   	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
>   	depends on BR2_USE_MMU
>   	depends on !BR2_STATIC_LIBS # kmod
> -	depends on BR2_TOOLCHAIN_USES_GLIBC
> +	depends on BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)
>   	depends on BR2_TOOLCHAIN_HAS_SSP
>   	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14
>   	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8
> @@ -29,7 +29,8 @@ menuconfig BR2_PACKAGE_SYSTEMD
>   	select BR2_PACKAGE_HAS_LIBUDEV
>   	select BR2_PACKAGE_HAS_UDEV
>   	select BR2_PACKAGE_DBUS if !BR2_PACKAGE_DBUS_BROKER # runtime
> -	select BR2_PACKAGE_LIBXCRYPT
> +	select BR2_PACKAGE_LIBUCONTEXT if BR2_TOOLCHAIN_USES_MUSL
> +	select BR2_PACKAGE_LIBXCRYPT if BR2_TOOLCHAIN_USES_GLIBC
>   	select BR2_PACKAGE_UTIL_LINUX
>   	select BR2_PACKAGE_UTIL_LINUX_LIBS
>   	select BR2_PACKAGE_UTIL_LINUX_LIBMOUNT
> @@ -353,7 +354,8 @@ config BR2_PACKAGE_SYSTEMD_NSRESOURCED
>   
>   config BR2_PACKAGE_SYSTEMD_MYHOSTNAME
>   	bool "enable myhostname NSS plugin"
> -	default y
> +	default y if BR2_TOOLCHAIN_USES_GLIBC

You don't strictly need the 'if BR2_TOOLCHAIN_USES_GLIBC' here, this is 
already handled by the 'depens on' and just introduces something that 
could drift.

> +	depends on BR2_TOOLCHAIN_USES_GLIBC

Usually we have comment for everything that depends on a libc choice if 
it's not available, so:

comment "myhostname NSS plugin needs a glibc toolchain" depends on 
!BR2_TOOLCHAIN_USES_GLIBC

(A bit pointless/redundant for this specific option, but it's applied 
consistently so far across the tree, so we might as well add it here as 
well.)

>   	help
>   	  nss-myhostname is a plug-in module for the GNU Name Service
>   	  Switch (NSS) functionality of the GNU C Library (glibc),
> @@ -574,6 +576,7 @@ config BR2_PACKAGE_SYSTEMD_USERDB
>   
>   config BR2_PACKAGE_SYSTEMD_UTMP
>   	bool "enable utmp support"
> +	depends on BR2_TOOLCHAIN_USES_GLIBC

Same here and maybe not quite as useless:

comment "utmp support needs a glibc toolchain", depends on 
!BR2_TOOLCHAIN_USES_GLIBC

>   	help
>   	  systemd-update-utmp-runlevel.service is a service that writes
>   	  SysV runlevel changes to utmp and wtmp, as well as the audit
> diff --git a/package/systemd/systemd.mk b/package/systemd/systemd.mk
> index 05aefb40cc..090be8b233 100644
> --- a/package/systemd/systemd.mk
> +++ b/package/systemd/systemd.mk
> @@ -57,7 +57,6 @@ SYSTEMD_DEPENDENCIES = \
>   	host-gperf \
>   	host-python-jinja2 \
>   	kmod \
> -	libxcrypt \
>   	util-linux-libs \
>   	$(TARGET_NLS_DEPENDENCIES)
>   
> @@ -90,7 +89,6 @@ SYSTEMD_CONF_OPTS = \
>   	-Dkexec-path=/usr/sbin/kexec \
>   	-Dkmod-path=/usr/bin/kmod \
>   	-Dldconfig=false \
> -	-Dlibc=glibc \
>   	-Dlibcrypt=enabled \
>   	-Dlibfido2=disabled \
>   	-Dlibmount=enabled \
> @@ -101,7 +99,6 @@ SYSTEMD_CONF_OPTS = \
>   	-Dmode=release \
>   	-Dmount-path=/usr/bin/mount \
>   	-Dnspawn-locale='C.UTF-8' \
> -	-Dnss-systemd=true \

We currently have -Didn=true in the global target systemd options. That 
is not supported on musl and produces the following warning during the 
build:
output/build/systemd-262.2/meson.build:1684: WARNING: idn support is 
requested but NI_IDN is not defined, disabling it

We actually used to handle that for systemd on uclibc which we had for a 
while, so it just needs to go back to being a libc specific options here. :)

There's another warning:

output/build/systemd-262.2/meson.build:1684: WARNING: gshadow support is 
requested but musl does not support it, disabling it

We currently don't pass -Dgshadow at all for target build (we only 
disable it for the host build). It defaults to on, then warns and 
disables itself on musl. So similarly we should set this to true for 
glibc and false for musl.

>   	-Dpasswdqc=disabled \
>   	-Dquotacheck-path=/usr/sbin/quotacheck \
>   	-Dquotaon-path=/usr/sbin/quotaon \
> @@ -130,6 +127,18 @@ ifeq ($(BR2_OPTIMIZE_FAST),y)
>   SYSTEMD_CFLAGS += -O3 -fno-finite-math-only
>   endif
>   
> +ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
> +SYSTEMD_CONF_OPTS += \
> +	-Dlibc=musl \
> +	-Dnss-systemd=false
> +SYSTEMD_DEPENDENCIES += libucontext
> +else
> +SYSTEMD_CONF_OPTS += \
> +	-Dlibc=glibc \
> +	-Dnss-systemd=true
> +SYSTEMD_DEPENDENCIES += libxcrypt
> +endif
> +
[...]
> index baac35be14..6e774995ca 100644
> --- a/system/Config.in
> +++ b/system/Config.in
> @@ -120,7 +120,7 @@ config BR2_INIT_SYSTEMD
>   	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
>   	depends on BR2_USE_MMU
>   	depends on !BR2_STATIC_LIBS
> -	depends on BR2_TOOLCHAIN_USES_GLIBC
> +	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL

This needs (BR2_TOOLCHAIN_USES_MUSL && 
BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS) here as well, right?

>   	depends on BR2_TOOLCHAIN_HAS_SSP
>   	depends on BR2_TOOLCHAIN_HAS_THREADS
>   	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14
> @@ -129,10 +129,10 @@ config BR2_INIT_SYSTEMD
>   	select BR2_PACKAGE_SYSTEMD
>   	select BR2_PACKAGE_SKELETON_INIT_SYSTEMD if BR2_ROOTFS_SKELETON_DEFAULT
>   
> -comment "systemd needs a glibc toolchain w/ SSP, headers >= 5.14, host and target gcc >= 8"
> +comment "systemd needs a glibc or musl toolchain w/ SSP, headers >= 5.14, host and target gcc >= 8"
>   	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
>   	depends on BR2_USE_MMU
> -	depends on !BR2_TOOLCHAIN_USES_GLIBC || \
> +	depends on !(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL) || \

And here as well.

>   		!BR2_TOOLCHAIN_HAS_SSP || \
>   		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14 || \
>   		!BR2_TOOLCHAIN_GCC_AT_LEAST_8 || \

I've marked this as changes requested in patchwork.

Best,
Marcus

[1] https://github.com/systemd/systemd/blob/v262.2/NEWS#L2770-L2778
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
