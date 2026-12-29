Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442BF606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oPDoDdZi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1245840293;
	Tue, 29 Dec 2026 21:58:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eo_Y4onr8hvK; Tue, 29 Dec 2026 21:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA025402B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798581515;
	b=fJviNZK4KMnbdCYvaoC1D8IZcTxlhauLzj9+/LNCRtlxcqEoUhnApA1JWE3gdWEBOxU/
	 IGZ/01X9IaT/yDe3ceJ2RWDWHEmndiT5wxjcOnGnH0jYg8AjiGqa6vEUM3xgmehD2NEgb
	 tK6JvtM2Y6pyhybSe3uiW1IMHO9Vn8KiJfiUegsUq5/KzHDWy/aBUxL/5AOh0tv6r2HSH
	 InHQ6pzdccLt79bCnZwFK5/nmY1gsqPW8RafiFwFIBzd1gbu7ELNEKilsnJ5GzCWxjMRC
	 xcj9W/Ch+rwXkAQhkZtgGbOaTuXT3D1JJvERZUT1wbaWG30/dl7EMjB1jQ8CBHlGF4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798581515;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dt5VVaugYMkiFTKZ3nlHAxfxpuWAXiSk+js3V7JXFXo=;
	b=f3WuTl44D7RFaOero43sEw/Jct07sTq5EtaDlPKBz5E54TbxJ5Ff5rl090IRiGnM7JPT
	 01SFi/KlvDcAlpI8C0JTGyiUaMIuE+EaHy+NQafUxfncd78b91V5f4wMcphaK41gziUwA
	 amF7P2UScTZ7gyIifIkXcMYfJMAl8u51yfMBoXgAWCYfHuCUx/V/omnbfpIT+d2w0B/OP
	 qqDgIKdzX8Paqf0WpkqSIickOKT0Kx+zSiOaaCBHARq1RPh9DUhtoJt8vGAvel1XTZ/I1
	 E5Psgrrt73WL2n0344EYFT7mtJmELbx6LAAwl+eP+B1YtTc1slRK5MgrbC81jOvcJzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798581514;
	bh=dt5VVaugYMkiFTKZ3nlHAxfxpuWAXiSk+js3V7JXFXo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=oPDoDdZigjPol35mh/BQNeHYkfHjcQayNQm8lgL5mu1renP3LIaMkGeZJHLrwfBjZ
	 O+DhH7ARj27aALyZ257RjbU+tk1RINc0PbG3tQOZSEa8YQsnMp9h+P2/j0AJzgKBoi
	 q618LCa3bEnHYhgg6vTconRWQCw1n2hFKCYFo7aexb7uBB0LaZj/Og9y5HOE4bejFn
	 g7MYBo1sAU4cUgmPXa/7g0Q6OamxqygLZJFrWJMRRQKMIYaovQ973KP+F7ROL9iAyK
	 wHi6nX9msE8rgSVuEyLEXAfXVUXVkb4T/QOX+ahoIGnApdGxSNbs1smYSfJzO2wx4T
	 rww81Uk/AcqGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA025402B7;
	Tue, 29 Dec 2026 21:58:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 62731D7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5FC8440293
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hgb5HeGd4HXY for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1D859401F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1D859401F1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:58:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B61B8C1BDE3;
 Tue, 29 Dec 2026 21:58:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 40777604CB;
 Tue, 29 Dec 2026 21:58:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E8C1811550051; Tue, 29 Dec 2026 22:58:26 +0100 (CET)
Date: Tue, 29 Dec 2026 22:58:25 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, Hendrik De Vloed <hendrik.devloed@dekimo.com>, 
 Thomas Devoogdt <thomas.devoogdt@barco.com>
Message-ID: <azQrt93D1S9vDbWe@windsurf>
References: <20251223221527.62560-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251223221527.62560-1-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/sbsigntools: new package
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

Hello,

On Tue, Dec 23, 2025 at 11:15:27PM +0100, Thomas Devoogdt wrote:
> From: Hendrik De Vloed <hendrik.devloed@dekimo.com>
> 
> A Linux user-space application to sign and verify application
> for UEFI Secure Boot.
> 
> Inspired by https://lists.buildroot.org/pipermail/buildroot/2018-July/213212.html.
> 
> Signed-off-by: Hendrik De Vloed <hendrik.devloed@dekimo.com>
> Signed-off-by: Thomas Devoogdt <thomas.devoogdt@barco.com>

Please add in the same series as host-gnu-efi and efitools, so it is
clear they belong together.

It would be good to explain in the commit log why both the host and
target packages are needed for sbsigntools.

> diff --git a/package/sbsigntools/0001-configure-fix-AM_INIT_AUTOMAKE-call.patch b/package/sbsigntools/0001-configure-fix-AM_INIT_AUTOMAKE-call.patch
> new file mode 100644
> index 00000000000..caee43fc7d0
> --- /dev/null
> +++ b/package/sbsigntools/0001-configure-fix-AM_INIT_AUTOMAKE-call.patch
> @@ -0,0 +1,36 @@
> +From 12ac736442a92d010b6b4bb3216ef93b060b5279 Mon Sep 17 00:00:00 2001
> +From: Carlos Santos <casantos@datacom.com.br>
> +Date: Tue, 3 Jul 2018 15:45:04 -0300
> +Subject: [PATCH] configure: fix AM_INIT_AUTOMAKE call
> +
> +Requires subdir-objects to prevent warning messages:
> +
> +    lib/ccan/Makefile.am:2: warning: source file 'ccan/time/time.c' is in a subdirectory,
> +    lib/ccan/Makefile.am:2: but option 'subdir-objects' is disabled
> +    automake: warning: possible forward-incompatibility.
> +    automake: At least a source file is in a subdirectory, but the 'subdir-objects'
> +
> +Added foreign to avoid complaints about missing AUTHORS and ChangeLog.
> +
> +Upstream: N/A

There is an upstream at
https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git,
they merged commits 8 months ago.

> diff --git a/package/sbsigntools/0002-fileio-improve-error-handling-in-__fileio_read_file.patch b/package/sbsigntools/0002-fileio-improve-error-handling-in-__fileio_read_file.patch
> new file mode 100644
> index 00000000000..fa3c8d38fb4
> --- /dev/null
> +++ b/package/sbsigntools/0002-fileio-improve-error-handling-in-__fileio_read_file.patch
> @@ -0,0 +1,70 @@
> +From ba5a6a6cd4e459acf36f807c854b498b2920b2d1 Mon Sep 17 00:00:00 2001
> +From: Carlos Santos <casantos@datacom.com.br>
> +Date: Wed, 4 Jul 2018 11:07:31 -0300
> +Subject: [PATCH] fileio: improve error handling in __fileio_read_file
> +
> +Prevent compiler warnings:
> +    fileio.c:178:12: warning: 'buf' may be used uninitialized in this function [-Wmaybe-uninitialized]
> +    fileio.c:179:12: warning: 'len' may be used uninitialized in this function [-Wmaybe-uninitialized]
> +
> +Call talloc_free before returning on read errors to prevent memory leak.
> +
> +Upstream: N/A

Same.

> diff --git a/package/sbsigntools/0003-disable-building-of-docs-and-tests-by-default.patch b/package/sbsigntools/0003-disable-building-of-docs-and-tests-by-default.patch
> new file mode 100644
> index 00000000000..44d67173880
> --- /dev/null
> +++ b/package/sbsigntools/0003-disable-building-of-docs-and-tests-by-default.patch
> @@ -0,0 +1,34 @@
> +From d07966827cfa7d4efd6aecf8d8e6d62e96d68bc6 Mon Sep 17 00:00:00 2001
> +From: Hendrik De Vloed <hendrik.devloed@dekimo.com>
> +Date: Wed, 3 Dec 2025 16:10:40 +0100
> +Subject: [PATCH] disable building of docs and tests by default
> +
> +Upstream: N/A

Same. Probably instead of simply disabling, one can add options, so
that the patch can be accepted upstream.

> diff --git a/package/sbsigntools/Config.in b/package/sbsigntools/Config.in
> new file mode 100644
> index 00000000000..70d48034d7f
> --- /dev/null
> +++ b/package/sbsigntools/Config.in
> @@ -0,0 +1,19 @@
> +config BR2_PACKAGE_SBSIGNTOOLS
> +	bool "sbsigntools"
> +	depends on BR2_PACKAGE_GNU_EFI_ARCH_SUPPORTS
> +	depends on BR2_USE_WCHAR # binutils
> +	select BR2_PACKAGE_BINUTILS

Curious why is binutils needed?

> +	select BR2_PACKAGE_GNU_EFI
> +	select BR2_PACKAGE_LIBOPENSSL_ENGINES
> +	select BR2_PACKAGE_OPENSSL
> +	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL
> +	select BR2_PACKAGE_UTIL_LINUX
> +	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
> +	help
> +	  A Linux user-space application to sign and verify application
> +	  for UEFI Secure Boot.
> +
> +	  https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git/about/
> +
> +comment "sbsigntools needs a toolchain w/ wchar"

depends on BR2_PACKAGE_GNU_EFI_ARCH_SUPPORTS

should be added here.

> +	depends on !BR2_USE_WCHAR
> diff --git a/package/sbsigntools/Config.in.host b/package/sbsigntools/Config.in.host
> new file mode 100644
> index 00000000000..847073482e2
> --- /dev/null
> +++ b/package/sbsigntools/Config.in.host
> @@ -0,0 +1,15 @@
> +config BR2_PACKAGE_HOST_SBSIGNTOOLS
> +	bool "host sbsigntools"
> +	select BR2_PACKAGE_HOST_BINUTILS

Why is host-binutils needed?

> +	select BR2_PACKAGE_HOST_GNU_EFI
> +	select BR2_PACKAGE_HOST_GNU_EFI
> +	select BR2_PACKAGE_HOST_LIBOPENSSL_ENGINES
> +	select BR2_PACKAGE_HOST_OPENSSL
> +	select BR2_PACKAGE_HOST_OPENSSL_FORCE_LIBOPENSSL
> +	select BR2_PACKAGE_HOST_UTIL_LINUX
> +	select BR2_PACKAGE_HOST_UTIL_LINUX_LIBUUID

No need to select any of those options. We don't select options for
host packages in general.

> +SBSIGNTOOLS_CONF_ENV = \
> +	CRTPATH="$(STAGING_DIR)/lib/crt0-efi-$(GNU_EFI_PLATFORM).o"
> +HOST_SBSIGNTOOLS_CONF_ENV = \
> +	CRTPATH="$(HOST_DIR)/lib/crt0-efi-$(shell uname -m).o" \
> +	CFLAGS="$(HOST_CFLAGS) \
> +		-I$(HOST_BINUTILS_DIR)/include \
> +		-I$(HOST_BINUTILS_DIR)/bfd" \

Poking directly into the build directory of another package is really
considered bad.

> +	ac_cv_header_bfd_h=yes
> +
> +define SBSIGNTOOLS_RUN_AUTOGEN
> +	cd $(@D) && PATH=$(BR_PATH) ./autogen.sh
> +endef
> +
> +SBSIGNTOOLS_PRE_CONFIGURE_HOOKS += SBSIGNTOOLS_RUN_AUTOGEN
> +HOST_SBSIGNTOOLS_PRE_CONFIGURE_HOOKS += SBSIGNTOOLS_RUN_AUTOGEN

You already have _AUTORECONF = YES, why do you also need this?

> +
> +define SBSIGNTOOLS_FIX_EFI_CPPFLAGS
> +	$(SED) 's|^EFI_ARCH=.*|EFI_ARCH=$(GNU_EFI_PLATFORM)|' $(@D)/configure.ac
> +	$(SED) 's|/usr/include/efi|$(STAGING_DIR)/usr/include/efi|g' $(@D)/configure.ac

Please use patches.

> +endef
> +
> +SBSIGNTOOLS_PRE_CONFIGURE_HOOKS += SBSIGNTOOLS_FIX_EFI_CPPFLAGS
> +
> +define HOST_SBSIGNTOOLS_FIX_EFI_CPPFLAGS
> +	$(SED) 's|/usr/include/efi|$(HOST_DIR)/include/efi|g' $(@D)/configure.ac
> +endef

Same comment.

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
