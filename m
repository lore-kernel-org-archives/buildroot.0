Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DD3606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=erHBY6jp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7338F605D8;
	Wed, 30 Dec 2026 10:59:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YcI9XYmzROBp; Wed, 30 Dec 2026 10:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DD13E60667
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798628360;
	b=j0SfskMcl4qjg1WbDVdIJhYnXbZIl0cEnLaLD8gmiSv1YML9co1qXqhsHB9gf27HPBWK
	 m7wJ2YZOonbodFrfzIRCTchi2s4l4W3gddLbY4jqsY8lQOxlq330kJh9/LBi7REcWkQnR
	 FGOJruZOH3XUg0/XSo9zOYEIjiXjvkESrslxAJBLmkCagXHD5i1JzF6qV1dCPl46aiw6L
	 KXENghcy6bWUmBr+iVUU76HOgzYVJtViJLI2pt9tKMvxzjSSqzaJWzAdYNQe845Kf0tem
	 Q9gBBviibEuRLqfYAgACEJIr4R4Z1dPqmEL4e5rUPTncNVhDyTV/IioTaDSNDTIzyTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798628360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=s2uRcAAlGJHqpstq+qumTw2kLPeRYRVHLmhVMBJrrig=;
	b=GaUYk1txvDLN640tXghn27d848t/8vUzVHOxLWxtJKKzMF88Gnwmi240LTm1Mg0OpzKa
	 eKGR9hRTsPPeuW84NGk+7Vh76AxiVYV3avaFYjmegnlHa9s9gxT2CiZ3UODSVEGt6Df8F
	 kRac5K75s7JFaABoYyVMmTcPt/rj5gokcQ9pacmW5V4h6rqVGzC8l+dvciERG/VyidGkT
	 X3UrgbOF+tVC2OWQASvACJftu5suRteQK2RQ0/AhvZW51EM7x962FUiQuOxmM1ybTsR2Y
	 wG27d9oDpKibYHsFcJ3vdtECwm9J/rMuPmJ6cMI9z/Mr3VUr5fizqSqR/hKMgZjNZkg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798628359;
	bh=s2uRcAAlGJHqpstq+qumTw2kLPeRYRVHLmhVMBJrrig=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=erHBY6jpXXUcfnpRKl4439P5Q/cLdZW30l4tpoeW5f/3MRMPcvOu7ZxbxeuJxQoNn
	 0VkKck3hOEUttwjmNTJWOWCXjDwrNk7nfp1F31rw8RI0rkaqOfPPJrmv2ylLErkG5i
	 l6g0LZ7BvZnVp1msRh6e9fAhc6autgkRMJg5o+NutO8Uj989kpYosrWpi9tDhEPNwm
	 IPzZy/t1r7H1lellMeNlG5yAmPRki7P/wlHinH4Kb4r2o3pOlJAZU4EhiCVtosNNdi
	 PL5sK3dLWg3EqsXc7C1qipbG3656ICf8FcranarTw3IMVhCTix1nqCSSuNnOT9KOyA
	 nYu5qWTql5U3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD13E60667;
	Wed, 30 Dec 2026 10:59:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BF15D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:59:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 40FDF4052A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:59:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sGAnVwwieamv for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:59:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C0C3140536
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C0C3140536
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:59:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3AA43C21C3C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:59:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DF6A3604C9;
 Wed, 30 Dec 2026 10:59:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 88C0D11550051; Wed, 30 Dec 2026 11:59:11 +0100 (CET)
Date: Wed, 30 Dec 2026 11:59:10 +0100
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>, 
 =?utf-8?B?S8O2cnk=?= Maincent <kory.maincent@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Message-ID: <azTi6LHCOlvIEk69@windsurf>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
 <20261210-ti-sgx-updates-bbb-v1-3-9fa12ce11d8d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-3-9fa12ce11d8d@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/5] package/ti-sgx-{km,
 um}: bump to TISDK 11 versions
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:54:11PM +0100, Luca Ceresoli via buildroot wrote:

> diff --git a/package/ti-sgx-km/ti-sgx-km.mk b/package/ti-sgx-km/ti-sgx-km.mk
> index 8ca6dbde2ccb..1498ae8a8b5c 100644
> --- a/package/ti-sgx-km/ti-sgx-km.mk
> +++ b/package/ti-sgx-km/ti-sgx-km.mk
> @@ -4,33 +4,35 @@
>  #
>  ################################################################################
>  
> -# This corresponds to SDK 06.01.00.08
> -TI_SGX_KM_VERSION = cf7f48cb30abfd5df7a60c9bf4bbb1dde0d496d9
> -TI_SGX_KM_SITE = http://git.ti.com/git/graphics/omap5-sgx-ddk-linux.git
> +# TI SDK 11.02.05.02 + further commits to fix Linux 6.13+ build
> +TI_SGX_KM_VERSION = cfcc733d3d59f3287574fd4909e2cd4cd9346f3f
> +TI_SGX_KM_SITE = https://git.ti.com/git/graphics/omap5-sgx-ddk-linux.git

I can't even fetch this Git repo. TI's infrastructure really isn't
great. And this repo doesn't seem to have a clone on
github.com/TexasInstruments/.

>  TI_SGX_KM_SITE_METHOD = git
> -TI_SGX_KM_LICENSE = GPL-2.0
> -TI_SGX_KM_LICENSE_FILES = eurasia_km/GPL-COPYING
> +TI_SGX_KM_LICENSE = GPL-2.0-only or MIT
> +TI_SGX_KM_LICENSE_FILES = GPL-COPYING MIT-COPYING
>  
>  TI_SGX_KM_DEPENDENCIES = linux
>  
>  TI_SGX_KM_MAKE_OPTS = \
>  	$(LINUX_MAKE_FLAGS) \
> -	KERNELDIR=$(LINUX_DIR) \
> -	TARGET_PRODUCT=$(TI_SGX_KM_PLATFORM_NAME)
> +	KERNELDIR=$(LINUX_DIR)
>  
> -TI_SGX_KM_PLATFORM_NAME = ti335x
> -
> -TI_SGX_KM_SUBDIR = eurasia_km/eurasiacon/build/linux2/omap_linux
> +TI_SGX_KM_PLATFORM_NAME = ti335x_linux

Why don't you put PVR_BUILD_DIR=ti335x_linux directly in
TI_SGX_KM_MAKE_OPTS ?

>  
>  define TI_SGX_KM_BUILD_CMDS
>  	$(TARGET_MAKE_ENV) $(MAKE) $(TI_SGX_KM_MAKE_OPTS) \
> -		-C $(@D)/$(TI_SGX_KM_SUBDIR)
> +		BUILD=release \
> +		WINDOW_SYSTEM=lws-generic \
> +		PVR_BUILD_DIR=$(TI_SGX_KM_PLATFORM_NAME) \
> +		-C $(@D)
>  endef
>  
>  define TI_SGX_KM_INSTALL_TARGET_CMDS
>  	$(TARGET_MAKE_ENV) $(MAKE) $(TI_SGX_KM_MAKE_OPTS) \
> -		DISCIMAGE=$(TARGET_DIR) \
> -		kbuild_install -C $(@D)/$(TI_SGX_KM_SUBDIR)
> +		M=$(@D)/eurasiacon/binary_$(TI_SGX_KM_PLATFORM_NAME)_lws-generic_release/target_armhf/kbuild \

And here you could just use ti335x_linux instead of
$(TI_SGX_KM_PLATFORM_NAME).

> diff --git a/package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch b/package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch
> deleted file mode 100644
> index 7509d4ef9d8d..000000000000
> --- a/package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch
> +++ /dev/null
> @@ -1,39 +0,0 @@
> -From afb92e4b1cd05388f519868215d0e8a4672ebb0e Mon Sep 17 00:00:00 2001
> -From: Carlos Santos <unixmania@gmail.com>
> -Date: Sun, 10 Nov 2019 22:44:44 -0300
> -Subject: [PATCH] Makefile: do not install init script
> -
> -Use a custom one, made for Buildroot, instead.
> -
> -Signed-off-by: Carlos Santos <unixmania@gmail.com>

So the new init script is OK for Buildroot?

(Since I couldn't clone the git repo, I couldn't check by myself).

> diff --git a/package/ti-sgx-um/ti-sgx-um.hash b/package/ti-sgx-um/ti-sgx-um.hash
> index ff83d3865915..0b3eb2e628ed 100644
> --- a/package/ti-sgx-um/ti-sgx-um.hash
> +++ b/package/ti-sgx-um/ti-sgx-um.hash
> @@ -1,3 +1,3 @@
>  # Locally computed:
> -sha256  1d82e42ed7114759424cf25167e95b20f2babbfad3ee2ae8ac60d12c908bc73d  ti-sgx-um-909e237baf47d0bde006ff25552f5403fd7e359d-git4.tar.gz
> +sha256  9196a7ee85a0dc5ce53a59437bba8d013c384577aa279a042a53ac4fbab329f7  ti-sgx-um-84a396a4fb379f10931421e489ac8a199d6a9f2c-git4.tar.gz
>  sha256  368c306246c9130b5c90a6fef2f80085f70b6225b3f552654a288c0f39fc1531  TI-Linux-Graphics-DDK-UM-Manifest.doc

No changes in the license file?

> -# ti-sgx-um is a egl/gles provider only if libdrm is installed
> -TI_SGX_UM_DEPENDENCIES = libdrm wayland
> +TI_SGX_UM_INIT_OPTS = UDEV=$(if $(BR2_INIT_SYSTEMD),true,false)

Why do you check on BR2_INIT_SYSTEMD here? We can have udev without
systemd.

>  
>  define TI_SGX_UM_INSTALL_STAGING_CMDS
> -	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DISCIMAGE=$(STAGING_DIR) \
> -		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) install
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR=$(STAGING_DIR) \
> +		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) $(TI_SGX_UM_INIT_OPTS) \

What about putting TARGET_PRODUCT=$(TI_SGX_UM_TARGET) directly in
TI_SGX_UM_INIT_OPTS ? (not sure why it's called INIT_OPTS, should
probably be MAKE_OPTS).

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
