Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2691606A335
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CFvu1wuK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD38A616B0;
	Fri,  4 Dec 2026 13:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u_cojVVGIp8h; Fri,  4 Dec 2026 13:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C32AE61BF1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389367;
	b=R3aGXbm21pptY9dMh3DxZh5H2mjDXfrmGO7EDBFEpv27Lbjz31fgfUolI7vg0Dbhr5sC
	 /gBoM0kKPviiuDvy1dpVx2zsnG8qZuHqvSYqxEao771TaoZoU7OZjYvHHBqX4CR96obXD
	 4cMN8+DZmzZWffcxZ9bQjIf3bUkOsx6srscw8k2xhT22paDNSY288WM98dHPbwS4+1k/8
	 uLdnf1R9qrfkulepShZerC8kRiY/XJI1X0cnkL4DUmas1f3hiIfVKbWHTTCCTJExYKndM
	 pObvLDkDOO9uoFVAfao24I/x61gbpuGe3ZeUDlRLtIlch2E00+3oWrPt+KV84dyHF3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HnFGdYMivNkh5qrds0D+VDYqXmNAepDpfEsGfRyaatQ=;
	b=H08R6FpfP9qDAojMF8/Ggz3vLys5BdLOx91/eWeoSLtRj+6giHOkJ0YtLPhYS6e9eikT
	 DseBLEpdtxwcSA/+IhF/gLbuzFblybXdgsssgOC9wmnHu9DwXPDAXYQ1qvBZAs2lIPK3E
	 WQ6AICDksvC+Q7WhBmnNPZIgV1KTAA1lKG0IAj7Ib/tKB3SIiBInFDH/tj3TRA57O5IMd
	 XT9TusnU3sKpHrqizym01cHlYk3xda5EDQENNFKpQEHeF3FynKEZCs8IFj21EJD+ZTpyI
	 MEtzTArgXIRUEJ+8lL8/3bm1oIAea4WmjeFz3DpRKbFv2+2qt/h/ltz/uUGGjzdLToA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389367;
	bh=HnFGdYMivNkh5qrds0D+VDYqXmNAepDpfEsGfRyaatQ=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CFvu1wuKT6SQ147uEfTpMFZ9cysu2cyY3nGwrswJINH0zqMoO/uJ2D2eu8aQ9tPAo
	 K3NsRuxTOQhLSoq6e/USlsEQSRivRaraNW7DZucSCDa1qwuubdHiT8Bj4g8erbOp18
	 Rd9yptJsJvzomQNhNYkr3ahiSFY4pTyI1dI5BZKNltEYe8LRR1IZEjbcrRF264ftSO
	 Z6Kqtf/66ZktOUsgI7R5D3D17DX4x5F4KbgoXsJfaH1RJEC9XTEqozmf6hInCuiw1v
	 iO16lDeVJCZZVagQY8jovNlTBYrwnBeKU7HNGvdqkblkWoh1fH58wL22QaSPS737D6
	 J/ckAx97+JFag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C32AE61BF1;
	Fri,  4 Dec 2026 13:02:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 32D81E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 24BB440A30
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9UKmsZjLLeq5 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8E30440048
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E30440048
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:44 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so6913065e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389362; x=1796994162;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ztEQYC04VUYSvGKtad4XZG1eW5v9DqTOQAyL3wpOkSU=;
 b=bStxxxeDB7285FLnu4godx9mSOXdxHxk62CX05trtKaIm2g/HwsvmR1jmN0l13oPx6
 NR4NW8wKu5EFZd10xjNoRUjam9meHqH4OtM7ksP6pJ3xiGFOJpPxdCjyhjBBKHFB56UL
 rOLwpk1tMmJwhemTRu4fBbMpCbj3Tu1k2q7daPBMn7QDCoHebNCVjTutQGAYqpmQpL0i
 cBha4aqiSBrf13hn1LqIls9vhPihtoYwWGaHC1QtzZqfgaAwh7Mwy0enC0c80i347Imf
 +eZAOmunYsDRZ6rQefxf/Ma7+QWP0yJWdsQQ+/hXVOzRzylPj7Pwzk4qtJB7Ya4esg+v
 E+5w==
X-Gm-Message-State: APuU4Z+znIwnBQaai7hNfsvdvKqIg43Rr5mtCPp1uBg7z1s0L0cXAnwY
 P7HzN6h2twGnTPhggt4+KHRFN5JcHwX6uLrEIVTk3d4SRADs5ipTm+GWrat97Cj6URriuR0F45X
 O1rr3/xE=
X-Gm-Gg: AZFdTZezQPgnRHf2+Be7RPshFH4fKDawUuSg+tLwF+LUbf29fxS1eVVSLx/mkzwOvA3
 nuKxd0Dz507mK5tK8OCuhCFSCFrydzLChQyszuBlJ3XP6bATeT2JX1//WBFtt2NH4Iaj/I0xjPJ
 GfBvNit1zz1vgmpHvSQIQi7l0jHWdoNpQO7aV3XpjRgdt2Yr3jkPspFU52F1jzURKUZ6vlqVEma
 ZKklDYqeIup7PxPMSGFInAscJqPj3F0gz0OIXmy1ci+Kwp8E4Pf7gXRfMXBaNYezcgNWTknOR/9
 7RVcBWpYboXU/MWWSBNetXk6wDCZEr0AuCr3CUWyubF2AZyxPBhzdftqv25zb8G0gfiXf6gRH2X
 h38ueYmsdbHADBNBQmv4FgANEG4AzlIbs3KnKpHyBZAPTw314ZU5kdqilgtXw6G1WZQnk07j2K4
 FrIelnUwSzNc3kVUTlY3OouVUcj6Ipmaf9FE90p7wQT4Ke4W3g344JBgfwsZJBMnDqATBNakc+b
 aSw3Rkpm7/Z4IqdCt88LD2no2e34Mp4jJbHmNiS9H1PWASxfabbw7W/cqlsh1Ox1vbP64m8CxRr
 Y1/L1TbaFHXpv4QVEJmGUztYohbTWUg=
X-Received: by 2002:a05:600c:8b86:b0:4bb:b7a7:8377 with SMTP id
 5b1f17b1804b1-4bbeb8df0dcmr33854415e9.32.1796389362192; 
 Fri, 04 Dec 2026 05:02:42 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2a0484sm52802305e9.11.2026.12.04.05.02.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:41 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:39 +0100
Message-ID: <20261204130240.1525929-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123220017.3955658-4-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 4/4] package/qt6/qt6multimedia: add
 missing licenses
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Qt 6.9.1 and 6.11.1 added third-party code to qt6multimedia, without
> its license information. Add it, following
> src/multimedia/CMakeLists.txt and the qt_attribution.json files:
> 
> - tlsf, always built, since 6.11.1: BSD-3-Clause;
> - dr_wav from dr_libs, always built, since 6.11.1: Unlicense or MIT-0;
> - signalsmith-stretch, built with the ffmpeg plugin, since 6.9.1: MIT.
> 
> src/3rdparty/ffmpeg only has the license files of the system ffmpeg,
> which the ffmpeg package already covers.
> 
> 2025.02.x has qtmultimedia 6.8.5, without this code.
> 
> Backport to: 2026.08.x
> 
> Fixes: 5ae304d96cb7c4df040ba1bdfedfb09b3d5a3417 ("package/qt6: bump version to 6.9.1")
> Fixes: 05cd38635a1c2a8e6c44170b5eae8488b0c7a104 ("package/qt6: bump version to 6.11.1")
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2026.08.x. Thanks

> ---
> Changes v2 -> v3:
>   - new patch, split from "package/qt6/qt6multimedia: fix license
>     information": the code added in 6.9.1 and 6.11.1, only on
>     2026.08.x [Thomas Petazzoni]
>   - add the "Backport to:" line
> 
> Changes v1 -> v2:
>   - add Fixes: tags [Thomas Petazzoni]
>   - say which commits left the license information incomplete
> 
> Supersedes v2 (in part): https://patchwork.buildroot.org/project/buildroot/patch/20261123212022.3748880-2-angelo.compagnucci@gmail.com/
> 
>  package/qt6/qt6multimedia/qt6multimedia.hash |  2 ++
>  package/qt6/qt6multimedia/qt6multimedia.mk   | 10 ++++++++--
>  2 files changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/package/qt6/qt6multimedia/qt6multimedia.hash b/package/qt6/qt6multimedia/qt6multimedia.hash
> index 4f8ea03008..19aeef8a92 100644
> --- a/package/qt6/qt6multimedia/qt6multimedia.hash
> +++ b/package/qt6/qt6multimedia/qt6multimedia.hash
> @@ -9,6 +9,7 @@ sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENS
>  sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSES/LGPL-3.0-only.txt
>  sha256  66a3107d5ad6a058aab753eaac2047ccb2ed0e39465dd0fe5844da3e300d5172  LICENSES/MPL-2.0.txt
>  sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
> +sha256  dd1c647e6f767f8ff4b2dfae0fed314726600a01e0cf1ef556afddd5fa96ff15  src/3rdparty/dr_libs/LICENSE
>  sha256  51928dce36213c5333ba3172e847d735d4c6e9b7ff2722a326c49067155b82eb  src/3rdparty/eigen/COPYING.BSD
>  sha256  66a3107d5ad6a058aab753eaac2047ccb2ed0e39465dd0fe5844da3e300d5172  src/3rdparty/eigen/COPYING.MPL2
>  sha256  ebf65756959aabc5e321d98c04ddf528b80b6982ffec355f3c743ea24018d263  src/3rdparty/eigen/COPYRIGHTS
> @@ -17,3 +18,4 @@ sha256  a46200592eb193853527250da098e6bb0c75424e7a2c7db8da526c4f301c3d88  src/3r
>  sha256  2513c5ad87ce9e7feed2c9a159d336f0a0d12ff93adcd411f7a15a1ab678f7ac  src/3rdparty/resonance-audio/COPYRIGHTS
>  sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  src/3rdparty/resonance-audio/LICENSE
>  sha256  48b2d5072817ba4cf7c2ee7af788434d001f43d36ef05e0ce5b76d7cf7262b50  src/3rdparty/resonance-audio/third_party/SADIE_hrtf_database/LICENSE
> +sha256  ee2ef82481ffb445ecdd4b3a4c1f82c0cddb2da8fe39d8e8dc384fffb3e7f06f  src/3rdparty/signalsmith-stretch/LICENSE.txt
> diff --git a/package/qt6/qt6multimedia/qt6multimedia.mk b/package/qt6/qt6multimedia/qt6multimedia.mk
> index e6485570c9..2cc61c0d81 100644
> --- a/package/qt6/qt6multimedia/qt6multimedia.mk
> +++ b/package/qt6/qt6multimedia/qt6multimedia.mk
> @@ -10,7 +10,10 @@ QT6MULTIMEDIA_SOURCE = qtmultimedia-$(QT6_SOURCE_TARBALL_PREFIX)-$(QT6MULTIMEDIA
>  QT6MULTIMEDIA_INSTALL_STAGING = YES
>  QT6MULTIMEDIA_SUPPORTS_IN_SOURCE_BUILD = NO
>  QT6MULTIMEDIA_CMAKE_BACKEND = ninja
> -QT6MULTIMEDIA_LICENSE = GPL-3.0, LGPL-3.0
> +QT6MULTIMEDIA_LICENSE = \
> +	GPL-3.0, LGPL-3.0, \
> +	BSD-3-Clause (tlsf), \
> +	Unlicense or MIT-0 (dr_wav)
>  
>  QT6MULTIMEDIA_LICENSE_FILES = \
>  	LICENSES/BSD-3-Clause.txt \
> @@ -18,7 +21,8 @@ QT6MULTIMEDIA_LICENSE_FILES = \
>  	LICENSES/GPL-2.0-only.txt \
>  	LICENSES/GPL-3.0-only.txt \
>  	LICENSES/LGPL-3.0-only.txt \
> -	LICENSES/Qt-GPL-exception-1.0.txt
> +	LICENSES/Qt-GPL-exception-1.0.txt \
> +	src/3rdparty/dr_libs/LICENSE
>  
>  QT6MULTIMEDIA_CONF_OPTS = \
>  	-DBUILD_WITH_PCH=OFF \
> @@ -51,6 +55,8 @@ endif
>  
>  ifeq ($(BR2_PACKAGE_QT6MULTIMEDIA_FFMPEG),y)
>  QT6MULTIMEDIA_CONF_OPTS += -DFEATURE_ffmpeg=ON
> +QT6MULTIMEDIA_LICENSE += , MIT (signalsmith-stretch)
> +QT6MULTIMEDIA_LICENSE_FILES += src/3rdparty/signalsmith-stretch/LICENSE.txt
>  QT6MULTIMEDIA_DEPENDENCIES += ffmpeg
>  # libxext/libxrandr are needed for ffmpeg plugin to build with X11
>  # support:
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
