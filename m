Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E39F606A682
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=myf/2Q8s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10B4640525;
	Wed, 30 Dec 2026 10:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R7c4SvbHE2dN; Wed, 30 Dec 2026 10:46:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A03EF4052F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798627588;
	b=Qe0JXF3zbMjUbmUSvHMx6hnx8I8Z4vmfwWmODaJW6cXBMUuxjyaPvlBpleD85pirYwrp
	 Svf/ZBOrgLORIJ3rk5Nw8HrNyAcHTNcERd54O8NlZ9ZxWbbU8r7kXSfLg36l7N0vs4cLe
	 QCFRk13MQZcaXWF5kZePeg+PX6mA9wf4c7JdU0NbEUovQbVVJ3ZWaHD0bymWafNFsqZxo
	 ocE67DEvIFPIPcMb3Dxh2qclmBtfCfMEfja+iWDDUBbjOP7Lt3bmFEO/ocCZeXRSC6bHX
	 io0HNd2sg0cz/6DKkPgTF9h462HKJV6Berl1HyHIQ4m8CqjcQQt/EiEhHIvtE8TDNFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798627588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8I2BCxKA7tDZ7/n4whBLS44UKOs1XGUsOO2CzNQRtHc=;
	b=l/ceMGAX5NcdocxVuMWVEKzpaGqxIx3Ik+yWONllO85SYf1iZkat6V6/0mvtVL0i2TIl
	 MzMmQejfHkw65GxR8NGPDDf/JvekWQZ9gQ1fKoxVREdVH/iZZIdLWah5GfFsoqUTA2YsF
	 6PdND5Fcj+4xRVISbR98Dy1uy3zW0hbnLLUD84Je/znLIh5g754x5E7xwfhM9/jDtOok1
	 jxS13MqCKYS1Ff63VUNFeYY1u5bre4I8GHb0JNEG1LXXx7u4yehF9+PvFzcWpp+X4zmkM
	 ym2+7m8T1IAK7QwMPa54484qaOg+1cWxxN7tySOyqxkuEKEzmUo2IMdsCa3zCYv/zcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798627588;
	bh=8I2BCxKA7tDZ7/n4whBLS44UKOs1XGUsOO2CzNQRtHc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=myf/2Q8s3+XYv/DLzWFVHTygGWAe82T55quxv53kfYbr0K5TmT0mExWoSSdOgcpfu
	 G8qT560s+LPIy3XihNKJoNWNlp3x5hGcND6eEAOFaC2GOZOx2mIFm/tyKcVNvawQdd
	 m4uZdep9J9MNUC3Wn1Mb27XXrrbnosWZFMwm8d4t5ILYb5wjSeUo5+PcUOM7crfQkh
	 Lr0telzdauG99x4aGE1W7J0T42e6pzYezqPzoX5buiH8kUOjfy7aj18XgjKLOHUt6S
	 W3W/r469YSPlK1QwJGhZwIELzmidcHPs8rnHqDoO5af8EPw3Z8tGWdkBWPD7h1w2a2
	 MuoDkA7lI+xPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A03EF4052F;
	Wed, 30 Dec 2026 10:46:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C47D2D32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:46:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C1D55808C5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:46:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8c1gf59UikXL for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:46:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 42F9B808AD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42F9B808AD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:46:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1F5A34E41B49
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:46:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E721F604C9;
 Wed, 30 Dec 2026 10:46:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5185111550051; Wed, 30 Dec 2026 11:46:21 +0100 (CET)
Date: Wed, 30 Dec 2026 11:46:20 +0100
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>, 
 =?utf-8?B?S8O2cnk=?= Maincent <kory.maincent@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Message-ID: <azTcAAVkFeXbE5Z5@windsurf>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
 <20261210-ti-sgx-updates-bbb-v1-2-9fa12ce11d8d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-2-9fa12ce11d8d@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/5] package/mesa3d-pvr: new package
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Luca,

On Thu, Dec 10, 2026 at 08:54:10PM +0100, Luca Ceresoli via buildroot wrote:
> mesa3d-pvr is a mesa fork providing libraries for the PowerVR SGX found on
> the TI AM335x (e.g. Beaglebone Black). Package it as an adapted and reduced
> version of the mesa3d package.
> 
> Context: the PowerVR SGX GPU used to work with ti-sgx-km and ti-sgx-um
> alone with their 06.01.00.08 versions (as well as with the 08.x.y.z
> versions). The current versions as of the TI SDK 11.02.05.02 do not ship
> the graphics libraries anymore: they are supposed to be provided by mesa on
> top of ti-sgx-um. But upstream mesa does not implement the SGX, and TI
> published this fork for that.
> 
> Use the latest commit on the powervr/24.0.1. The 25.x branch removed
> support for the SGX.

"The SGX" doesn't mean much. As you can see at
https://en.wikipedia.org/wiki/PowerVR, there are multiple variants in
the SGX family, from SGX520, SGX530, SGX540, etc. Which ones are
supported by your new mesa3d-pvr package?

My understanding is that since the 25.x branch doesn't support sgx, it
means that if we want to keep support SGX GPUs, we will have to keep a
package pointing to the 24.x branch. So perhaps it makes sense to call
this package package/mesa3d-pvr-sgx or something along those lines?

What are the other GPUs supported by the 25.x branch?

> diff --git a/package/mesa3d-pvr/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch b/package/mesa3d-pvr/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch
> new file mode 100644
> index 000000000000..421f7bf48a5d
> --- /dev/null
> +++ b/package/mesa3d-pvr/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch

You should rename the patches to have proper numbering, from 0001 to
000N. I see you've added a series file, but that's basically
deprecated. We want a clean series that can be applied with "git am *".

> @@ -0,0 +1,39 @@
> +From fa9cd89a85b904615ebc11da609445b5b751e68d Mon Sep 17 00:00:00 2001
> +From: Satadru Pramanik <satadru@umich.edu>
> +Date: Sat, 5 Oct 2024 13:35:52 +0000
> +Subject: [PATCH] Update lp_bld_misc.cpp to support llvm-19+.
> +
> +Fixes #11896.
> +cc: mesa-stable
> +
> +Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
> +Part-of: <https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/31533>
> +Upstream-Status: Backport [https://gitlab.freedesktop.org/mesa/mesa/-/commit/fa9cd89a85b904615ebc11da609445b5b751e68d]
> +Signed-off-by: Randolph Sapp <rs@ti.com>

The Upstream: shouldn't point at another build system, as it's not
upstream, it really should point to the upstream project, in this
case:

Upstream: https://gitlab.freedesktop.org/mesa/mesa/-/commit/fa9cd89a85b904615ebc11da609445b5b751e68d

would work.

> diff --git a/package/mesa3d-pvr/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch b/package/mesa3d-pvr/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch
> new file mode 100644
> index 000000000000..4ce70995c0f7
> --- /dev/null
> +++ b/package/mesa3d-pvr/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch
> @@ -0,0 +1,26 @@
> +From 3ef37c63f03ad6f2af407de350486fdd25e9132a Mon Sep 17 00:00:00 2001
> +From: Khem Raj <raj.khem@gmail.com>
> +Date: Mon, 13 Jan 2020 15:23:47 -0800
> +Subject: [PATCH] meson misdetects 64bit atomics on mips/clang
> +
> +Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
> +Upstream-Status: Pending

Buildroot doesn't accept patches that have not been submitted
upstream.

But: we really don't need this patch in Buildroot since we don't
support using Clang to build our packages.

And I think this patch could be replaced by a backport of upstream's
f12c107b030b0aacc0c8b11c99fdce13f38bc98f.

> diff --git a/package/mesa3d-pvr/0001-meson.build-check-for-all-linux-host_os-combinations.patch b/package/mesa3d-pvr/0001-meson.build-check-for-all-linux-host_os-combinations.patch
> new file mode 100644
> index 000000000000..a31c85c940af
> --- /dev/null
> +++ b/package/mesa3d-pvr/0001-meson.build-check-for-all-linux-host_os-combinations.patch
> @@ -0,0 +1,44 @@
> +From f2fe76d506f356de055b8eca83a7c9d0744a40af Mon Sep 17 00:00:00 2001
> +From: Alistair Francis <alistair@alistair23.me>
> +Date: Thu, 14 Nov 2019 13:04:49 -0800
> +Subject: [PATCH] meson.build: check for all linux host_os combinations
> +
> +Make sure that we are also looking for our host_os combinations like
> +linux-musl etc. when assuming support for DRM/KMS.
> +
> +Also delete a duplicate line.
> +
> +Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-meson.build-check-for-all-linux-host_os-combinations.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
> +Upstream-Status: Pending

Same, no pending patches in Buildroot. This one would really be
trivial to submit upstream.

On the other hand, this is needed to support musl, but isn't ti-sgx-um
anyway containing binary blobs that are linked against glibc, making
supporting the musl case in mesa3d-pvr a bit useless?

> diff --git a/package/mesa3d-pvr/Config.in b/package/mesa3d-pvr/Config.in
> new file mode 100644
> index 000000000000..8066dc4d9d79
> --- /dev/null
> +++ b/package/mesa3d-pvr/Config.in
> @@ -0,0 +1,88 @@
> +menuconfig BR2_PACKAGE_MESA3D_PVR
> +	bool "mesa3d-pvr"
> +	depends on BR2_INSTALL_LIBSTDCPP
> +	depends on !BR2_STATIC_LIBS
> +	depends on BR2_TOOLCHAIN_HAS_SYNC_1
> +	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8
> +	depends on !BR2_PACKAGE_MESA3D

This depends on !BR2_PACKAGE_MESA3D is not needed. mesa3d-pvr will be
just another OpenGL provider, like the 10-15+ we already have. There
is already logic in Buildroot to abort the build if multiple packages
are providers of the same virtual package (so for example if both
mesa3d and mesa3d-pvr are enabled and provide libgles).

> +	select BR2_PACKAGE_EXPAT
> +	select BR2_PACKAGE_LIBDRM
> +	select BR2_PACKAGE_WAYLAND_PROTOCOLS if BR2_PACKAGE_WAYLAND
> +	select BR2_PACKAGE_ZLIB

What I'm not clear is the interaction between the mesa3d-pvr package
and the ti-sgx-um package. If I'm reading your series correctly, there
is no dependency relationship between the two, neither a build
dependency nor a Config.in dependency. Isn't one "using" the other?

> +	help
> +	  A TI fork of Mesa 3D providing the PowerVR gallium driver
> +	  for SGX (AM335x) on top of the SGX DDK user modules.
> +
> +	  https://github.com/TexasInstruments/mesa
> +
> +if BR2_PACKAGE_MESA3D_PVR
> +
> +# inform the .mk file of gallium driver selection
> +config BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER
> +	bool
> +	select BR2_PACKAGE_MESA3D_PVR_DRIVER
> +
> +config BR2_PACKAGE_MESA3D_PVR_DRIVER
> +	bool

Are these really needed? I know you replicated from package/mesa3d,
but this package is much simpler, so why not drop this.

> +
> +comment "Gallium drivers"
> +
> +config BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SGX
> +	bool "Gallium SGX driver"
> +	default y if BR2_PACKAGE_TI_SGX_UM

Ah, I see a relationship here, but it's just setting a default
value. What happens if mesa3d-pvr is enabled but not ti-sgx-um? Or the
other way around?

> +	select BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER
> +	help
> +	  Mesa driver for the PoverVR SGX (found on the AM335x SoC).

This option should not exist IMO, and mesa3d-pvr should always build
the SGX Gallium driver.

> +
> +config BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SWRAST
> +	bool "Gallium swrast driver"
> +	select BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER
> +	help
> +	  This is a software opengl implementation using the Gallium3D
> +	  infrastructure.

You can get rid of this option, it doesn't make sense to have it
IMO. If you need the Gallium swrast driver, use package/mesa3d, not
package/mesa3d-pvr.

> diff --git a/package/mesa3d-pvr/mesa3d-pvr.hash b/package/mesa3d-pvr/mesa3d-pvr.hash
> new file mode 100644
> index 000000000000..bc312138af5c
> --- /dev/null
> +++ b/package/mesa3d-pvr/mesa3d-pvr.hash
> @@ -0,0 +1,4 @@
> +# Locally computed
> +sha256  5a307c1082ac8e99bee3c102c642ce3ff3e5abb22f058eab70322987d3e386ff  mesa3d-pvr-7c82c1eebc67f5a62a347a84d42fe795cf7f523b-git4.tar.gz
> +# License
> +sha256  a00275a53178e2645fb65be99a785c110513446a5071ff2c698ed260ad917d75  docs/license.rst
> diff --git a/package/mesa3d-pvr/mesa3d-pvr.mk b/package/mesa3d-pvr/mesa3d-pvr.mk
> new file mode 100644
> index 000000000000..bc83c907cd2c
> --- /dev/null
> +++ b/package/mesa3d-pvr/mesa3d-pvr.mk
> @@ -0,0 +1,100 @@
> +################################################################################
> +#
> +# mesa3d-pvr
> +#
> +################################################################################
> +
> +# powervr/24.0.1 branch
> +MESA3D_PVR_VERSION = 7c82c1eebc67f5a62a347a84d42fe795cf7f523b
> +MESA3D_PVR_SITE = https://github.com/TexasInstruments/mesa.git
> +MESA3D_PVR_SITE_METHOD = git

Use $(call github,...)

> +MESA3D_PVR_LICENSE = MIT
> +MESA3D_PVR_LICENSE_FILES = docs/license.rst
> +
> +MESA3D_PVR_INSTALL_STAGING = YES
> +
> +MESA3D_PVR_PROVIDES =

Can be dropped.

> +
> +MESA3D_PVR_DEPENDENCIES = \
> +	host-bison \
> +	host-flex \
> +	host-python-mako \
> +	host-python-pyyaml \
> +	expat \
> +	libdrm \
> +	zlib
> +
> +MESA3D_PVR_CONF_OPTS = \
> +	-Dshared-glapi=enabled \
> +	-Dglx-read-only-text=true \
> +	-Ddri3=disabled \
> +	-Dllvm=disabled \
> +	-Dshared-llvm=disabled \
> +	-Dglvnd=false \
> +	-Dimagination-srv=false \
> +	-Dlmsensors=disabled \
> +	-Dgallium-opencl=disabled \
> +	-Dopencl-spirv=false \
> +	-Dosmesa=false \
> +	-Dperfetto=false \
> +	-Dtools= \
> +	-Dlibunwind=disabled \
> +	-Dgallium-vdpau=disabled \
> +	-Dvideo-codecs=all_free \
> +	-Dvulkan-drivers= \
> +	-Dvulkan-beta=false \
> +	-Dglx=disabled \
> +	-Dgallium-xa=disabled
> +
> +ifeq ($(BR2_PACKAGE_WAYLAND),y)
> +MESA3D_PVR_DEPENDENCIES += wayland wayland-protocols
> +MESA3D_PVR_PLATFORMS += wayland
> +endif
> +
> +MESA3D_PVR_CONF_OPTS += \
> +	-Dplatforms=$(subst $(space),$(comma),$(MESA3D_PVR_PLATFORMS))

So MESA3D_PVR_PLATFORMS contains either "wayland", or nothing? Does it
work if it contains nothing?

> +
> +ifeq ($(BR2_PACKAGE_MESA3D_PVR_GBM),y)
> +MESA3D_PVR_CONF_OPTS += -Dgbm=enabled

Don't you need MESA3D_PVR_PROVIDES = libgbm ?

> +else
> +MESA3D_PVR_CONF_OPTS += -Dgbm=disabled
> +endif
> +
> +ifeq ($(BR2_PACKAGE_MESA3D_PVR_EGL),y)
> +MESA3D_PVR_PROVIDES += libegl
> +MESA3D_PVR_CONF_OPTS += -Degl=enabled
> +else
> +MESA3D_PVR_CONF_OPTS += -Degl=disabled
> +endif
> +
> +ifeq ($(BR2_PACKAGE_MESA3D_PVR_GLES),y)
> +MESA3D_PVR_PROVIDES += libgles
> +MESA3D_PVR_CONF_OPTS += -Dgles1=enabled -Dgles2=enabled
> +else
> +MESA3D_PVR_CONF_OPTS += -Dgles1=disabled -Dgles2=disabled
> +endif
> +
> +# Drivers
> +
> +#Gallium Drivers
> +MESA3D_PVR_GALLIUM_DRIVERS-$(BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SWRAST)   += swrast
> +MESA3D_PVR_GALLIUM_DRIVERS-$(BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SGX)      += sgx
> +
> +ifeq ($(BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER),)
> +MESA3D_PVR_CONF_OPTS += -Dgallium-drivers=
> +else
> +MESA3D_PVR_CONF_OPTS += \
> +	-Dgallium-drivers=$(subst $(space),$(comma),$(MESA3D_PVR_GALLIUM_DRIVERS-y))
> +endif

This whole driver section can be replace by an unconditional:

-Dgallium-drivers=sgx

> diff --git a/package/mesa3d-pvr/series b/package/mesa3d-pvr/series
> new file mode 100644
> index 000000000000..54d59f258515
> --- /dev/null
> +++ b/package/mesa3d-pvr/series
> @@ -0,0 +1,7 @@
> +0001-meson.build-check-for-all-linux-host_os-combinations.patch
> +0001-meson-misdetects-64bit-atomics-on-mips-clang.patch
> +0001-gallium-Fix-build-with-llvm-17.patch
> +0001-drisw-fix-build-without-dri3.patch
> +0002-glxext-don-t-try-zink-if-not-enabled-in-mesa.patch
> +0001-gallivm-Call-StringMapIterator-from-llvm-scope.patch
> +0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch

As explained above: we do not want a series file.

Thanks for the work!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
