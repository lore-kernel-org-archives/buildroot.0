Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B76606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 01:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W/7HK6Ru;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HvNmbayW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 535CA60634;
	Fri,  1 Jan 2027 01:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kx6oGwnYeCHs; Fri,  1 Jan 2027 01:04:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6675960665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798765443;
	b=LKph9ijrnl3QzTIqyjpWxg/Iq9+u9cVZ4fu4zP2EGj1jHRnD8uSAdFgBnQGFAtXLlWod
	 eJC5Eot4JFSfsBo8lUzQAWcfhnVXXl/rVIzq3Yyklb8PTGCd/l0B+7dQ5bBpGz95C7FP6
	 y/lA7IhSAnJ3bihXcSrbOYM3GkqWpc4Jt3dX0pkbmLV6mRp3GLTN5Mv4oAGPIdGn2/Kj3
	 gsP2BU848oxHShfHNa7xoI4kc66mmytewSJypFDlrinCV1T3qPOb2epsfEHsgx/iOiRd+
	 deL/b2CBVS1qctUj9zxs7qkPBpnBAyHshlEiuCTP/Ura/7tBOTIsDR3RFSievcqTqeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798765443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=iS0D/B/XfOCWyJp/+yUG2AJOuvp1+Or3q7Olwtj9mlI=;
	b=r//i6DxlBLibxoYrwvHwEGUseyw0MqPjEaDMWixKWIiI/yMQROKiVmklK8RMzm9yrmq/
	 A/8nhkGMJaN3Pyxlm6xq3oA5n/9fiYufDoHzaOouZZW9Gk0Aj/UGCIY1LJBLhrYAQnF+t
	 KMKdVxlsi8dGY0cgx7E0LKCmY4Gy9jPuewkBo9gkiwJURFXZsWd22uu58cuQdr3sfDHUb
	 iAR3aP6F8TWoQJAs4OnwBQLjWOosIGQoGQKHoFyykZkD4VruGG51NnyIms7T+xKk8hs1T
	 C6hckj0KCTaAza7yM+Qba8wZnsmOu1W5K3iIsw+fEziN+GwfIIGnvFjNi3xf27LAVcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HvNmbayW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798765443;
	bh=iS0D/B/XfOCWyJp/+yUG2AJOuvp1+Or3q7Olwtj9mlI=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=W/7HK6RuRNP6//kdhVlc4HbziVF0aCOieIoW07aym+eTP+KaD3jmU5q1vgvT/ODwf
	 pNGfwgUWKlnD/Abb0XJs0mqoNzDZffGZknH+4DrWL06hbd0ctomxmUklkMdmlP+n+V
	 wJjYzTk2xSkDBlJdn5mASBKaep7VWEOAT2pgvIkjVrKWqHcPivot6AM0vLj4+zDh8U
	 zCnYsaX6xOoOMrKoZ0waC2t81/uLkHEt9Z9VOJkLMJ83oAX4+sX4AF/SEEv0DgFUSO
	 jZqWhRO1FAJa6xKjFTLVkI+sTIBkH2rpmh6YJbER0fa1mPBfQUT1Xd/qkht31VFgHE
	 DvfmQKB+UMOVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6675960665;
	Fri,  1 Jan 2027 01:04:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 598711184
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 01:04:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 56D3C60665
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 01:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pyDM8hQ8cozl for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 01:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 58C3C60634
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=HvNmbayW
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58C3C60634
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 01:03:58 +0000 (UTC)
Received: from smtpclient.apple ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id jR3KxgTWLtleFjR3kxy1Pi; Fri, 01 Jan 2027 02:03:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798765436; bh=vh+x+RJCrzQL3QE1e3XP5Gb2qOEYsOEN/75/QEVoYg4=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=HvNmbayWlPnXbARFgPGLqdd9nzS8m7h0j//cCyvRhATNhiBOEGfMu1dwRBQohVxTk
 OF4kCawrxoyz4xp4f/0ux3augGAB9qeo61wKlyrmo6397MFzelXk7rq/H01BA0P8cR
 YetyTU/3kZ9Ub3We+BIriXeJBMGSvqPb7ra4tN9cX/Vy6avfQXer9vmiHcSY3Xc3/3
 6afsVuk2MpG4004RLGZ0J6SQMxIZ+8yV47eV3dM7h7lb/EVKEwGotctkpIDIqz0uK6
 tC7PDc2F3FQNR3HiDIGW56yctvd84f/mAvos9CFmQxtLJJz/vJRfcxOpxtOGrR0cpu
 MDrEtE/4gOfUQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Fri, 1 Jan 2027 02:03:56 +0100
Message-Id: <9065A569-DBF9-48BC-B24C-336316402B36@benettiengineering.com>
References: <20270101001929.2142005-1-yegorslists@googlemail.com>
In-Reply-To: <20270101001929.2142005-1-yegorslists@googlemail.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
X-Mailer: iPhone Mail (24C101)
X-CMAE-Envelope: MS4xfPe8gfrNc8KUtx7RHC/ocGFkCqluSWyv4S+fGefifIyipbT4XFD+496OTwAKVzJ1srtmKCG6I1zzUhkpa4DYerKDDzxAjBV+IX9rMqEt0L8zB1OfHtCz
 IBlZrWKkGnmZ59gvjvvJqTTkSp94JADTq1Mof5G9S6vcd06X5QQDSJ8VDjE1u7UmR88bv3vYItyS86hPF7R/WD0XUq1AcdyuAW/hJIgpaSFsP7jew2T9Nupx
 zsjjNExpdjSFBcwQjRHt53tucOYpw8ydzkSxyAGFY9AX5FYI+S3afPwTxVSEGqe5
Subject: Re: [Buildroot] [PATCH v2] package/mfgtools: remove package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Gary Bisson <bisson.gary@gmail.com>, buildroot@buildroot.org
Content-Type: multipart/mixed; boundary="===============3466653682590222216=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,MIME_HTML_MOSTLY,MIME_QP_LONG_LINE,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_DEVICE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============3466653682590222216==
Content-Type: multipart/alternative; boundary=Apple-Mail-F0394323-7848-4859-950E-43AF853A730F
Content-Transfer-Encoding: 7bit


--Apple-Mail-F0394323-7848-4859-950E-43AF853A730F
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable


> Il giorno 1 gen 2027, alle ore 01:19, Yegor Yefremov <yegorslists@googlema=
il.com> ha scritto:
>=20
> =EF=BB=BFmfgtools 0.02 (2017) is the old Linux port of the NXP manufacturi=
ng
> tool, replaced upstream by uuu, which Buildroot already packages as
> host-uuu. It requires CMake < 3.5 and no longer builds with CMake 4, so
> remove it rather than patch dead code.
>=20
> Affects 2026.02 and later.
>=20
> Fixes:
> https://autobuild.buildroot.org/results/852dda9b63d1a1bda489844159654551a6=
41dee4
>=20
> Fixes: e46695bbe4ab583f39f9448f3ef3e044efa28808 ("package/cmake: bump vers=
ion to 4.2.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio


> ---
> Changes v1 -> v2:
> - move the legacy entry to "Legacy options removed in 2027.02"
>  (suggested by Giulio Benetti)
> - shorten the commit message and add the Fixes: tag
>=20
> .checkpackageignore                           |  1 -
> Config.in.legacy                              |  8 +++
> DEVELOPERS                                    |  1 -
> package/Config.in.host                        |  1 -
> ...onflicting-declaration-of-__time64_t.patch | 27 --------
> package/mfgtools/Config.in.host               | 15 ----
> package/mfgtools/mfgtools.hash                |  4 --
> package/mfgtools/mfgtools.mk                  | 34 ---------
> package/mfgtools/readme.txt                   | 69 -------------------
> 9 files changed, 8 insertions(+), 152 deletions(-)
> delete mode 100644 package/mfgtools/0001-lnx_def.h-fix-conflicting-declara=
tion-of-__time64_t.patch
> delete mode 100644 package/mfgtools/Config.in.host
> delete mode 100644 package/mfgtools/mfgtools.hash
> delete mode 100644 package/mfgtools/mfgtools.mk
> delete mode 100644 package/mfgtools/readme.txt
>=20
> diff --git a/.checkpackageignore b/.checkpackageignore
> index a3db16690f..eadc046b1b 100644
> --- a/.checkpackageignore
> +++ b/.checkpackageignore
> @@ -564,7 +564,6 @@ package/mesa3d-demos/0001-demos-makes-opengl-an-option=
al-component.patch lib_pat
> package/meson-tools/0001-amlbootenc-gxl-remove-non-std-C-convention-in-for=
.patch lib_patch.Upstream
> package/meson/0001-Prefer-ext-static-libs-when-default-library-static.patc=
h lib_patch.Upstream
> package/meson/0002-mesonbuild-dependencies-base.py-add-pkg_config_stati.pa=
tch lib_patch.Upstream
> -package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__time64_t=
.patch lib_patch.Upstream
> package/mii-diag/0001-strchr.patch lib_patch.Sob lib_patch.Upstream
> package/minidlna/S60minidlnad Shellcheck lib_sysv.Indent lib_sysv.Variable=
s
> package/minissdpd/S50minissdpd Shellcheck lib_sysv.Indent lib_sysv.Variabl=
es
> diff --git a/Config.in.legacy b/Config.in.legacy
> index cafc751bfd..8698eda432 100644
> --- a/Config.in.legacy
> +++ b/Config.in.legacy
> @@ -146,6 +146,14 @@ endif
>=20
> comment "Legacy options removed in 2027.02"
>=20
> +config BR2_PACKAGE_HOST_MFGTOOLS
> +    bool "host mfgtools has been removed"
> +    select BR2_LEGACY
> +    help
> +      The old Linux port of the NXP manufacturing tool is no
> +      longer maintained upstream and has been removed. Use its
> +      successor, host-uuu (BR2_PACKAGE_HOST_UUU), instead.
> +
> config BR2_PACKAGE_FLUTTER_ADAPTIVE_SCAFFOLD_EXAMPLE
>    bool "flutter adaptive scaffold example has been removed"
>    select BR2_LEGACY
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 04e48a73b7..6aa89c0811 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -1297,7 +1297,6 @@ F:    package/freescale-imx/
> F:    package/freescale-imx/imx-vpu-hantro-daemon/
> F:    package/gstreamer1/gst1-imx/
> F:    package/libimxvpuapi/
> -F:    package/mfgtools/
> F:    package/sshpass/
>=20
> N:    Geoff Levand <geoff@infradead.org>
> diff --git a/package/Config.in.host b/package/Config.in.host
> index 20db2203aa..7a41bec05b 100644
> --- a/package/Config.in.host
> +++ b/package/Config.in.host
> @@ -69,7 +69,6 @@ menu "Host utilities"
>    source "package/lzma-alone/Config.in.host"
>    source "package/mender-artifact/Config.in.host"
>    source "package/meson-tools/Config.in.host"
> -    source "package/mfgtools/Config.in.host"
>    source "package/microchip-hss-payload-generator/Config.in.host"
>    source "package/minisign/Config.in.host"
>    source "package/mkpasswd/Config.in.host"
> diff --git a/package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-o=
f-__time64_t.patch b/package/mfgtools/0001-lnx_def.h-fix-conflicting-declara=
tion-of-__time64_t.patch
> deleted file mode 100644
> index 7d0d3974a2..0000000000
> --- a/package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__tim=
e64_t.patch
> +++ /dev/null
> @@ -1,27 +0,0 @@
> -=46rom 1af7bc09451e0b779f7bfb0dcc58ffb3abe9c584 Mon Sep 17 00:00:00 2001
> -From: Gary Bisson <bisson.gary@gmail.com>
> -Date: Tue, 11 Feb 2020 15:30:12 +0100
> -Subject: [PATCH] lnx_def.h: fix conflicting declaration of __time64_t
> -
> -Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
> ----
> - MfgToolLib/lnx_def.h | 2 ++
> - 1 file changed, 2 insertions(+)
> -
> -diff --git a/MfgToolLib/lnx_def.h b/MfgToolLib/lnx_def.h
> -index c6869dd..a38bb99 100644
> ---- a/MfgToolLib/lnx_def.h
> -+++ b/MfgToolLib/lnx_def.h
> -@@ -124,7 +124,9 @@ typedef unsigned long * ULONG_PTR;
> - typedef char * LPOLESTR;
> - typedef void * HDEVINFO;
> - typedef unsigned long long ULONGLONG;
> -+#ifndef __time64_t
> - typedef long long __time64_t;
> -+#endif
> - typedef long long __int64;
> - typedef unsigned long DWORD_PTR;
> - typedef unsigned int UINT;
> ---
> -2.25.0
> -
> diff --git a/package/mfgtools/Config.in.host b/package/mfgtools/Config.in.=
host
> deleted file mode 100644
> index f1e7ab58e3..0000000000
> --- a/package/mfgtools/Config.in.host
> +++ /dev/null
> @@ -1,15 +0,0 @@
> -config BR2_PACKAGE_HOST_MFGTOOLS
> -    bool "host mfgtools"
> -    depends on BR2_arm
> -    depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb
> -    help
> -      This package contains the Freescale manufacturing tool.
> -      It is designed to program firmware to i.MX boards during
> -      production. The communication is done over USB using the
> -      Freescale UTP protocol.
> -
> -      https://github.com/NXPmicro/mfgtools
> -
> -comment "host mfgtools needs a toolchain w/ host gcc >=3D 4.9"
> -    depends on BR2_arm
> -    depends on !BR2_HOST_GCC_AT_LEAST_4_9
> diff --git a/package/mfgtools/mfgtools.hash b/package/mfgtools/mfgtools.ha=
sh
> deleted file mode 100644
> index 0b215f5295..0000000000
> --- a/package/mfgtools/mfgtools.hash
> +++ /dev/null
> @@ -1,4 +0,0 @@
> -# locally computed
> -sha256  055d71227d18883d6e8bc9e854c076015f9a7749820a94272e19071bf0b25c89 =
 mfgtools-0.02.tar.gz
> -sha256  2655559a6bb1179eae514f5c7166f4ede4f2453efa9cf4dc3c045cab5d57dede =
 LICENSE
> -sha256  0963b6e5086bf454265b0f57821a02b681d1211e40ad74c310231cb4d94815c9 =
 README.txt
> diff --git a/package/mfgtools/mfgtools.mk b/package/mfgtools/mfgtools.mk
> deleted file mode 100644
> index 3de93936b8..0000000000
> --- a/package/mfgtools/mfgtools.mk
> +++ /dev/null
> @@ -1,34 +0,0 @@
> -#########################################################################=
#######
> -#
> -# mfgtools
> -#
> -#########################################################################=
#######
> -
> -MFGTOOLS_VERSION =3D 0.02
> -MFGTOOLS_SITE =3D $(call github,NXPmicro,mfgtools,v$(MFGTOOLS_VERSION))
> -MFGTOOLS_SUBDIR =3D MfgToolLib
> -MFGTOOLS_LICENSE =3D BSD-3-Clause or CPOL
> -MFGTOOLS_LICENSE_FILES =3D LICENSE README.txt
> -HOST_MFGTOOLS_DEPENDENCIES =3D host-libusb
> -
> -HOST_MFGTOOLS_CFLAGS =3D \
> -    $(HOST_CFLAGS) $(HOST_LDFLAGS) -std=3Dc++11 -lpthread \
> -    -L$(@D)/MfgToolLib -lMfgToolLib -I$(@D)/MfgToolLib \
> -    -lusb-1.0 -I$(HOST_DIR)/include/libusb-1.0 \
> -    -fpermissive -Wno-write-strings
> -
> -define HOST_MFGTOOLS_CLI_BUILD
> -    $(HOST_CONFIGURE_OPTS) $(MAKE) CC=3D"$(HOSTCXX)" \
> -        CFLAGS=3D"$(HOST_MFGTOOLS_CFLAGS)" -C $(@D)/TestPrgm
> -endef
> -
> -HOST_MFGTOOLS_POST_BUILD_HOOKS +=3D HOST_MFGTOOLS_CLI_BUILD
> -
> -define HOST_MFGTOOLS_INSTALL_CMDS
> -    $(INSTALL) -D -m 755 $(@D)/MfgToolLib/libMfgToolLib.so \
> -        $(HOST_DIR)/lib/libMfgToolLib.so
> -    $(INSTALL) -D -m 755 $(@D)/TestPrgm/mfgtoolcli \
> -        $(HOST_DIR)/bin/mfgtoolcli
> -endef
> -
> -$(eval $(host-cmake-package))
> diff --git a/package/mfgtools/readme.txt b/package/mfgtools/readme.txt
> deleted file mode 100644
> index 320e6ec493..0000000000
> --- a/package/mfgtools/readme.txt
> +++ /dev/null
> @@ -1,69 +0,0 @@
> -MfgTools Howto
> -=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> -
> -1. Build your mfgtool image
> -
> -Make sure to enable the following Buildroot options:
> -
> -BR2_PACKAGE_FREESCALE_IMX=3Dy
> -BR2_PACKAGE_IMX_UUC=3Dy
> -BR2_TARGET_ROOTFS_CPIO=3Dy
> -BR2_TARGET_ROOTFS_CPIO_GZIP=3Dy
> -BR2_TARGET_ROOTFS_CPIO_UIMAGE=3Dy
> -
> -Also modify your kernel configuration to have:
> -
> -CONFIG_USB_GADGET=3Dy
> -CONFIG_USB_MASS_STORAGE=3Dy
> -CONFIG_FSL_UTP=3Dy
> -CONFIG_MMC_BLOCK_MINORS=3D16
> -
> -2. Go into the output and create the necessary folders
> -
> -$ cd output
> -$ mkdir -p "Profiles/Linux/OS Firmware/firmware"
> -
> -3. Create your XML update script named ucl2.xml
> -
> -You can find a sample XML at:
> -
> -$ wget https://storage.googleapis.com/boundarydevices.com/ucl2.xml \
> -  -O Profiles/Linux/OS\ Firmware/ucl2.xml
> -
> -4. Copy the U-Boot, Kernel and initramfs images to the appropriate
> -folder
> -
> -$ cp images/u-boot.imx images/zImage images/imx6q-sabrelite.dtb \
> -  images/rootfs.cpio.uboot Profiles/Linux/OS\ Firmware/firmware/
> -
> -5. Copy the prebuilt binaries to be flashed
> -
> -Depending on your ucl2.xml file, the sample doesn't flash anything.
> -
> -6. Run the MfgTools client:
> -
> -$ ./host/bin/mfgtoolcli -l mmc -s uboot_defconfig=3Dimx \
> -  -s dtbname=3Dimx6q-sabrelite.dtb -s initramfs=3Drootfs.cpio.uboot \
> -  -s mmc=3D1 -p 1
> -
> -For more information about the tools options, please read the
> -"Manufacturing Tool V2 Quick Start Guide.docx" documentation contained
> -in every mfgtools package from NXP website[1].
> -
> -Note: All the above commands require your Linux host user to have
> -permissions to access the USB devices. Please make sure to have udev
> -rules that allow the user to communicate with the BootROM IDs
> -(Freescale USB recovery) as well as the one used for the UTP Linux
> -image (0x066F:0x37FF).  Using 'sudo' in front of the mfgtoolcli
> -command would also grant you the necessary permission but it is *not*
> -recommended.
> -
> -Also, if your U-Boot environment doesn't include mfgtools bootargs,
> -make sure to set the following:
> -
> -setenv bootargs "console=3D${console},${baudrate} g_mass_storage.stall=3D=
0 \
> -    g_mass_storage.removable=3D1 g_mass_storage.idVendor=3D0x066F \
> -    g_mass_storage.idProduct=3D0x37FF g_mass_storage.iSerialNumber=3D\"\"=
 \
> -    g_mass_storage.file=3D/fat"
> -
> -[1] http://www.nxp.com/products/software-and-tools/software-development-t=
ools/i.mx-software-and-tools/i.mx-6-series-software-and-development-tool-res=
ources:IMX6_SW
> --
> 2.34.1
>=20

--Apple-Mail-F0394323-7848-4859-950E-43AF853A730F
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html class=3D"apple-mail-supports-explicit-dark-mode"><head><meta http-equi=
v=3D"content-type" content=3D"text/html; charset=3Dutf-8"></head><body dir=3D=
"auto"><div dir=3D"ltr"><br></div><div dir=3D"ltr"><blockquote type=3D"cite"=
>Il giorno 1 gen 2027, alle ore 01:19, Yegor Yefremov &lt;yegorslists@google=
mail.com&gt; ha scritto:<br><br></blockquote></div><blockquote type=3D"cite"=
><div dir=3D"ltr">=EF=BB=BF<span>mfgtools 0.02 (2017) is the old Linux port o=
f the NXP manufacturing</span><br><span>tool, replaced upstream by uuu, whic=
h Buildroot already packages as</span><br><span>host-uuu. It requires CMake &=
lt; 3.5 and no longer builds with CMake 4, so</span><br><span>remove it rath=
er than patch dead code.</span><br><span></span><br><span>Affects 2026.02 an=
d later.</span><br><span></span><br><span>Fixes:</span><br><span>https://aut=
obuild.buildroot.org/results/852dda9b63d1a1bda489844159654551a641dee4</span>=
<br><span></span><br><span>Fixes: e46695bbe4ab583f39f9448f3ef3e044efa28808 (=
"package/cmake: bump version to 4.2.0")</span><br><span>Assisted-by: Claude:=
claude-opus-5-5</span><br><span>Signed-off-by: Yegor Yefremov &lt;yegorslist=
s@googlemail.com&gt;</span><br></div></blockquote><div><br></div><div><div>R=
eviewed-by: Giulio Benetti &lt;giulio.benetti@benettiengineering.com&gt;</di=
v><div><br></div><div>Best regards</div><div>Giulio</div><br class=3D"Apple-=
interchange-newline" style=3D"font-size: medium; -webkit-text-size-adjust: a=
uto;"></div><br><blockquote type=3D"cite"><div dir=3D"ltr"><span>---</span><=
br><span>Changes v1 -&gt; v2:</span><br><span>- move the legacy entry to "Le=
gacy options removed in 2027.02"</span><br><span> &nbsp;(suggested by Giulio=
 Benetti)</span><br><span>- shorten the commit message and add the Fixes: ta=
g</span><br><span></span><br><span> .checkpackageignore &nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;1 -</spa=
n><br><span> Config.in.legacy &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;8 +++</span><br>=
<span> DEVELOPERS &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
| &nbsp;1 -</span><br><span> package/Config.in.host &nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;1 -</span><br><span> ...onflic=
ting-declaration-of-__time64_t.patch | 27 --------</span><br><span> package/=
mfgtools/Config.in.host &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| 15 ----</span><br><span> package/mfgtools/=
mfgtools.hash &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;4 --</span><br><span> package/mfgtools/m=
fgtools.mk &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| 34 ---------</span><br><span> package=
/mfgtools/readme.txt &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| 69 ------------------=
-</span><br><span> 9 files changed, 8 insertions(+), 152 deletions(-)</span>=
<br><span> delete mode 100644 package/mfgtools/0001-lnx_def.h-fix-conflictin=
g-declaration-of-__time64_t.patch</span><br><span> delete mode 100644 packag=
e/mfgtools/Config.in.host</span><br><span> delete mode 100644 package/mfgtoo=
ls/mfgtools.hash</span><br><span> delete mode 100644 package/mfgtools/mfgtoo=
ls.mk</span><br><span> delete mode 100644 package/mfgtools/readme.txt</span>=
<br><span></span><br><span>diff --git a/.checkpackageignore b/.checkpackagei=
gnore</span><br><span>index a3db16690f..eadc046b1b 100644</span><br><span>--=
- a/.checkpackageignore</span><br><span>+++ b/.checkpackageignore</span><br>=
<span>@@ -564,7 +564,6 @@ package/mesa3d-demos/0001-demos-makes-opengl-an-op=
tional-component.patch lib_pat</span><br><span> package/meson-tools/0001-aml=
bootenc-gxl-remove-non-std-C-convention-in-for.patch lib_patch.Upstream</spa=
n><br><span> package/meson/0001-Prefer-ext-static-libs-when-default-library-=
static.patch lib_patch.Upstream</span><br><span> package/meson/0002-mesonbui=
ld-dependencies-base.py-add-pkg_config_stati.patch lib_patch.Upstream</span>=
<br><span>-package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__=
time64_t.patch lib_patch.Upstream</span><br><span> package/mii-diag/0001-str=
chr.patch lib_patch.Sob lib_patch.Upstream</span><br><span> package/minidlna=
/S60minidlnad Shellcheck lib_sysv.Indent lib_sysv.Variables</span><br><span>=
 package/minissdpd/S50minissdpd Shellcheck lib_sysv.Indent lib_sysv.Variable=
s</span><br><span>diff --git a/Config.in.legacy b/Config.in.legacy</span><br=
><span>index cafc751bfd..8698eda432 100644</span><br><span>--- a/Config.in.l=
egacy</span><br><span>+++ b/Config.in.legacy</span><br><span>@@ -146,6 +146,=
14 @@ endif</span><br><span></span><br><span> comment "Legacy options remove=
d in 2027.02"</span><br><span></span><br><span>+config BR2_PACKAGE_HOST_MFGT=
OOLS</span><br><span>+ &nbsp; &nbsp;bool "host mfgtools has been removed"</s=
pan><br><span>+ &nbsp; &nbsp;select BR2_LEGACY</span><br><span>+ &nbsp; &nbs=
p;help</span><br><span>+ &nbsp; &nbsp; &nbsp;The old Linux port of the NXP m=
anufacturing tool is no</span><br><span>+ &nbsp; &nbsp; &nbsp;longer maintai=
ned upstream and has been removed. Use its</span><br><span>+ &nbsp; &nbsp; &=
nbsp;successor, host-uuu (BR2_PACKAGE_HOST_UUU), instead.</span><br><span>+<=
/span><br><span> config BR2_PACKAGE_FLUTTER_ADAPTIVE_SCAFFOLD_EXAMPLE</span>=
<br><span>  &nbsp; &nbsp;bool "flutter adaptive scaffold example has been re=
moved"</span><br><span>  &nbsp; &nbsp;select BR2_LEGACY</span><br><span>diff=
 --git a/DEVELOPERS b/DEVELOPERS</span><br><span>index 04e48a73b7..6aa89c081=
1 100644</span><br><span>--- a/DEVELOPERS</span><br><span>+++ b/DEVELOPERS</=
span><br><span>@@ -1297,7 +1297,6 @@ F: &nbsp; &nbsp;package/freescale-imx/<=
/span><br><span> F: &nbsp; &nbsp;package/freescale-imx/imx-vpu-hantro-daemon=
/</span><br><span> F: &nbsp; &nbsp;package/gstreamer1/gst1-imx/</span><br><s=
pan> F: &nbsp; &nbsp;package/libimxvpuapi/</span><br><span>-F: &nbsp; &nbsp;=
package/mfgtools/</span><br><span> F: &nbsp; &nbsp;package/sshpass/</span><b=
r><span></span><br><span> N: &nbsp; &nbsp;Geoff Levand &lt;geoff@infradead.o=
rg&gt;</span><br><span>diff --git a/package/Config.in.host b/package/Config.=
in.host</span><br><span>index 20db2203aa..7a41bec05b 100644</span><br><span>=
--- a/package/Config.in.host</span><br><span>+++ b/package/Config.in.host</s=
pan><br><span>@@ -69,7 +69,6 @@ menu "Host utilities"</span><br><span>  &nbs=
p; &nbsp;source "package/lzma-alone/Config.in.host"</span><br><span>  &nbsp;=
 &nbsp;source "package/mender-artifact/Config.in.host"</span><br><span>  &nb=
sp; &nbsp;source "package/meson-tools/Config.in.host"</span><br><span>- &nbs=
p; &nbsp;source "package/mfgtools/Config.in.host"</span><br><span>  &nbsp; &=
nbsp;source "package/microchip-hss-payload-generator/Config.in.host"</span><=
br><span>  &nbsp; &nbsp;source "package/minisign/Config.in.host"</span><br><=
span>  &nbsp; &nbsp;source "package/mkpasswd/Config.in.host"</span><br><span=
>diff --git a/package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of=
-__time64_t.patch b/package/mfgtools/0001-lnx_def.h-fix-conflicting-declarat=
ion-of-__time64_t.patch</span><br><span>deleted file mode 100644</span><br><=
span>index 7d0d3974a2..0000000000</span><br><span>--- a/package/mfgtools/000=
1-lnx_def.h-fix-conflicting-declaration-of-__time64_t.patch</span><br><span>=
+++ /dev/null</span><br><span>@@ -1,27 +0,0 @@</span><br><span>-=46rom 1af7b=
c09451e0b779f7bfb0dcc58ffb3abe9c584 Mon Sep 17 00:00:00 2001</span><br><span=
>-From: Gary Bisson &lt;bisson.gary@gmail.com&gt;</span><br><span>-Date: Tue=
, 11 Feb 2020 15:30:12 +0100</span><br><span>-Subject: [PATCH] lnx_def.h: fi=
x conflicting declaration of __time64_t</span><br><span>-</span><br><span>-S=
igned-off-by: Gary Bisson &lt;bisson.gary@gmail.com&gt;</span><br><span>----=
</span><br><span>- MfgToolLib/lnx_def.h | 2 ++</span><br><span>- 1 file chan=
ged, 2 insertions(+)</span><br><span>-</span><br><span>-diff --git a/MfgTool=
Lib/lnx_def.h b/MfgToolLib/lnx_def.h</span><br><span>-index c6869dd..a38bb99=
 100644</span><br><span>---- a/MfgToolLib/lnx_def.h</span><br><span>-+++ b/M=
fgToolLib/lnx_def.h</span><br><span>-@@ -124,7 +124,9 @@ typedef unsigned lo=
ng * ULONG_PTR;</span><br><span>- typedef char * LPOLESTR;</span><br><span>-=
 typedef void * HDEVINFO;</span><br><span>- typedef unsigned long long ULONG=
LONG;</span><br><span>-+#ifndef __time64_t</span><br><span>- typedef long lo=
ng __time64_t;</span><br><span>-+#endif</span><br><span>- typedef long long _=
_int64;</span><br><span>- typedef unsigned long DWORD_PTR;</span><br><span>-=
 typedef unsigned int UINT;</span><br><span>--- </span><br><span>-2.25.0</sp=
an><br><span>-</span><br><span>diff --git a/package/mfgtools/Config.in.host b=
/package/mfgtools/Config.in.host</span><br><span>deleted file mode 100644</s=
pan><br><span>index f1e7ab58e3..0000000000</span><br><span>--- a/package/mfg=
tools/Config.in.host</span><br><span>+++ /dev/null</span><br><span>@@ -1,15 +=
0,0 @@</span><br><span>-config BR2_PACKAGE_HOST_MFGTOOLS</span><br><span>- &=
nbsp; &nbsp;bool "host mfgtools"</span><br><span>- &nbsp; &nbsp;depends on B=
R2_arm</span><br><span>- &nbsp; &nbsp;depends on BR2_HOST_GCC_AT_LEAST_4_9 #=
 host-libusb</span><br><span>- &nbsp; &nbsp;help</span><br><span>- &nbsp; &n=
bsp; &nbsp;This package contains the Freescale manufacturing tool.</span><br=
><span>- &nbsp; &nbsp; &nbsp;It is designed to program firmware to i.MX boar=
ds during</span><br><span>- &nbsp; &nbsp; &nbsp;production. The communicatio=
n is done over USB using the</span><br><span>- &nbsp; &nbsp; &nbsp;Freescale=
 UTP protocol.</span><br><span>-</span><br><span>- &nbsp; &nbsp; &nbsp;https=
://github.com/NXPmicro/mfgtools</span><br><span>-</span><br><span>-comment "=
host mfgtools needs a toolchain w/ host gcc &gt;=3D 4.9"</span><br><span>- &=
nbsp; &nbsp;depends on BR2_arm</span><br><span>- &nbsp; &nbsp;depends on !BR=
2_HOST_GCC_AT_LEAST_4_9</span><br><span>diff --git a/package/mfgtools/mfgtoo=
ls.hash b/package/mfgtools/mfgtools.hash</span><br><span>deleted file mode 1=
00644</span><br><span>index 0b215f5295..0000000000</span><br><span>--- a/pac=
kage/mfgtools/mfgtools.hash</span><br><span>+++ /dev/null</span><br><span>@@=
 -1,4 +0,0 @@</span><br><span>-# locally computed</span><br><span>-sha256 &n=
bsp;055d71227d18883d6e8bc9e854c076015f9a7749820a94272e19071bf0b25c89 &nbsp;m=
fgtools-0.02.tar.gz</span><br><span>-sha256 &nbsp;2655559a6bb1179eae514f5c71=
66f4ede4f2453efa9cf4dc3c045cab5d57dede &nbsp;LICENSE</span><br><span>-sha256=
 &nbsp;0963b6e5086bf454265b0f57821a02b681d1211e40ad74c310231cb4d94815c9 &nbs=
p;README.txt</span><br><span>diff --git a/package/mfgtools/mfgtools.mk b/pac=
kage/mfgtools/mfgtools.mk</span><br><span>deleted file mode 100644</span><br=
><span>index 3de93936b8..0000000000</span><br><span>--- a/package/mfgtools/m=
fgtools.mk</span><br><span>+++ /dev/null</span><br><span>@@ -1,34 +0,0 @@</s=
pan><br><span>-#############################################################=
###################</span><br><span>-#</span><br><span>-# mfgtools</span><br=
><span>-#</span><br><span>-#################################################=
###############################</span><br><span>-</span><br><span>-MFGTOOLS_=
VERSION =3D 0.02</span><br><span>-MFGTOOLS_SITE =3D $(call github,NXPmicro,m=
fgtools,v$(MFGTOOLS_VERSION))</span><br><span>-MFGTOOLS_SUBDIR =3D MfgToolLi=
b</span><br><span>-MFGTOOLS_LICENSE =3D BSD-3-Clause or CPOL</span><br><span=
>-MFGTOOLS_LICENSE_FILES =3D LICENSE README.txt</span><br><span>-HOST_MFGTOO=
LS_DEPENDENCIES =3D host-libusb</span><br><span>-</span><br><span>-HOST_MFGT=
OOLS_CFLAGS =3D \</span><br><span>- &nbsp; &nbsp;$(HOST_CFLAGS) $(HOST_LDFLA=
GS) -std=3Dc++11 -lpthread \</span><br><span>- &nbsp; &nbsp;-L$(@D)/MfgToolL=
ib -lMfgToolLib -I$(@D)/MfgToolLib \</span><br><span>- &nbsp; &nbsp;-lusb-1.=
0 -I$(HOST_DIR)/include/libusb-1.0 \</span><br><span>- &nbsp; &nbsp;-fpermis=
sive -Wno-write-strings</span><br><span>-</span><br><span>-define HOST_MFGTO=
OLS_CLI_BUILD</span><br><span>- &nbsp; &nbsp;$(HOST_CONFIGURE_OPTS) $(MAKE) C=
C=3D"$(HOSTCXX)" \</span><br><span>- &nbsp; &nbsp; &nbsp; &nbsp;CFLAGS=3D"$(=
HOST_MFGTOOLS_CFLAGS)" -C $(@D)/TestPrgm</span><br><span>-endef</span><br><s=
pan>-</span><br><span>-HOST_MFGTOOLS_POST_BUILD_HOOKS +=3D HOST_MFGTOOLS_CLI=
_BUILD</span><br><span>-</span><br><span>-define HOST_MFGTOOLS_INSTALL_CMDS<=
/span><br><span>- &nbsp; &nbsp;$(INSTALL) -D -m 755 $(@D)/MfgToolLib/libMfgT=
oolLib.so \</span><br><span>- &nbsp; &nbsp; &nbsp; &nbsp;$(HOST_DIR)/lib/lib=
MfgToolLib.so</span><br><span>- &nbsp; &nbsp;$(INSTALL) -D -m 755 $(@D)/Test=
Prgm/mfgtoolcli \</span><br><span>- &nbsp; &nbsp; &nbsp; &nbsp;$(HOST_DIR)/b=
in/mfgtoolcli</span><br><span>-endef</span><br><span>-</span><br><span>-$(ev=
al $(host-cmake-package))</span><br><span>diff --git a/package/mfgtools/read=
me.txt b/package/mfgtools/readme.txt</span><br><span>deleted file mode 10064=
4</span><br><span>index 320e6ec493..0000000000</span><br><span>--- a/package=
/mfgtools/readme.txt</span><br><span>+++ /dev/null</span><br><span>@@ -1,69 +=
0,0 @@</span><br><span>-MfgTools Howto</span><br><span>-=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D</span><br><span>-</span><br><span>-1. Build your mfgto=
ol image</span><br><span>-</span><br><span>-Make sure to enable the followin=
g Buildroot options:</span><br><span>-</span><br><span>-BR2_PACKAGE_FREESCAL=
E_IMX=3Dy</span><br><span>-BR2_PACKAGE_IMX_UUC=3Dy</span><br><span>-BR2_TARG=
ET_ROOTFS_CPIO=3Dy</span><br><span>-BR2_TARGET_ROOTFS_CPIO_GZIP=3Dy</span><b=
r><span>-BR2_TARGET_ROOTFS_CPIO_UIMAGE=3Dy</span><br><span>-</span><br><span=
>-Also modify your kernel configuration to have:</span><br><span>-</span><br=
><span>-CONFIG_USB_GADGET=3Dy</span><br><span>-CONFIG_USB_MASS_STORAGE=3Dy</=
span><br><span>-CONFIG_FSL_UTP=3Dy</span><br><span>-CONFIG_MMC_BLOCK_MINORS=3D=
16</span><br><span>-</span><br><span>-2. Go into the output and create the n=
ecessary folders</span><br><span>-</span><br><span>-$ cd output</span><br><s=
pan>-$ mkdir -p "Profiles/Linux/OS Firmware/firmware"</span><br><span>-</spa=
n><br><span>-3. Create your XML update script named ucl2.xml</span><br><span=
>-</span><br><span>-You can find a sample XML at:</span><br><span>-</span><b=
r><span>-$ wget https://storage.googleapis.com/boundarydevices.com/ucl2.xml \=
</span><br><span>- &nbsp;-O Profiles/Linux/OS\ Firmware/ucl2.xml</span><br><=
span>-</span><br><span>-4. Copy the U-Boot, Kernel and initramfs images to t=
he appropriate</span><br><span>-folder</span><br><span>-</span><br><span>-$ c=
p images/u-boot.imx images/zImage images/imx6q-sabrelite.dtb \</span><br><sp=
an>- &nbsp;images/rootfs.cpio.uboot Profiles/Linux/OS\ Firmware/firmware/</s=
pan><br><span>-</span><br><span>-5. Copy the prebuilt binaries to be flashed=
</span><br><span>-</span><br><span>-Depending on your ucl2.xml file, the sam=
ple doesn't flash anything.</span><br><span>-</span><br><span>-6. Run the Mf=
gTools client:</span><br><span>-</span><br><span>-$ ./host/bin/mfgtoolcli -l=
 mmc -s uboot_defconfig=3Dimx \</span><br><span>- &nbsp;-s dtbname=3Dimx6q-s=
abrelite.dtb -s initramfs=3Drootfs.cpio.uboot \</span><br><span>- &nbsp;-s m=
mc=3D1 -p 1</span><br><span>-</span><br><span>-For more information about th=
e tools options, please read the</span><br><span>-"Manufacturing Tool V2 Qui=
ck Start Guide.docx" documentation contained</span><br><span>-in every mfgto=
ols package from NXP website[1].</span><br><span>-</span><br><span>-Note: Al=
l the above commands require your Linux host user to have</span><br><span>-p=
ermissions to access the USB devices. Please make sure to have udev</span><b=
r><span>-rules that allow the user to communicate with the BootROM IDs</span=
><br><span>-(Freescale USB recovery) as well as the one used for the UTP Lin=
ux</span><br><span>-image (0x066F:0x37FF). &nbsp;Using 'sudo' in front of th=
e mfgtoolcli</span><br><span>-command would also grant you the necessary per=
mission but it is *not*</span><br><span>-recommended.</span><br><span>-</spa=
n><br><span>-Also, if your U-Boot environment doesn't include mfgtools boota=
rgs,</span><br><span>-make sure to set the following:</span><br><span>-</spa=
n><br><span>-setenv bootargs "console=3D${console},${baudrate} g_mass_storag=
e.stall=3D0 \</span><br><span>- &nbsp; &nbsp;g_mass_storage.removable=3D1 g_=
mass_storage.idVendor=3D0x066F \</span><br><span>- &nbsp; &nbsp;g_mass_stora=
ge.idProduct=3D0x37FF g_mass_storage.iSerialNumber=3D\"\" \</span><br><span>=
- &nbsp; &nbsp;g_mass_storage.file=3D/fat"</span><br><span>-</span><br><span=
>-[1] http://www.nxp.com/products/software-and-tools/software-development-to=
ols/i.mx-software-and-tools/i.mx-6-series-software-and-development-tool-reso=
urces:IMX6_SW</span><br><span>-- </span><br><span>2.34.1</span><br><span></s=
pan><br></div></blockquote></body></html>=

--Apple-Mail-F0394323-7848-4859-950E-43AF853A730F--

--===============3466653682590222216==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3466653682590222216==--
