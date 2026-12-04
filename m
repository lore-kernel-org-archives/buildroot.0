Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D6606A32D
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W9SF5WyI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E504685E44;
	Fri,  4 Dec 2026 13:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e21kjuHRYQou; Fri,  4 Dec 2026 13:02:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1692185EEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389361;
	b=JTdwrRbov5Bmpkg8zMlL4cuovHiyp25v0jgDVSsq3BPiOsBl9Gp7PYIYY+lqfAAr0qS7
	 7Iuh+uZcnHQtrpVh8tJmFvsVo49pLBtuoZdtMpLSKJQD4fzRGlC+DPHUbUugtl1WZntId
	 TrVMA12mJcZ6/vAomCkODEZ4/Rf6+pZMm50ZWonMrC11lfVmes9hy78rMm1L9j8jQIEzc
	 8/K5PVn4SupNe6BhOUwKkT9LKMn7SAhChKyEw4q68RqC9bj96kkaOmBzbmyWK+BOP1Ly0
	 JwvgsLQIr1wfY5R+6xUBS9SLWGEgRzK6S/PtEuTNEsD9uDPwcNhU2R1qZTRTUrNCMLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389361;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4IvlhbRKsNORSnVgeCNH+OcLQtmKYsQkhRChrUUzYCw=;
	b=G+FvZltkZrs7Ubn4EXVjLkIxQZQKuBnYHKY4yYQ6Zuuu+CW/FuMBSxeirixPFF2V9nIV
	 ZW5MpRaKmQuLGjPIGNvcTjz0lqA+iizuGbIUtCdMBGIR19a/T+kSJWfp5bsopAiC+uYK8
	 G+E8TiO4x9gGHZWc9SgJTspTbLxEQGPGpUTRMs67C5NNFt1yqTotV++Rhza2GZkRbBD/m
	 FOXDtCpbE1ptfMlNHS2a9aDJLT1lJIHl7WwjLVyVb8yasE/13MzS/7j4wM0Mlzzvzjb7/
	 2LgR8KQGJF+hH9JDGZ9EHOVRzCzWG2RgalEB0m+UFA4LyqSv3oBFl3uO/V7AvlxHU2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389361;
	bh=4IvlhbRKsNORSnVgeCNH+OcLQtmKYsQkhRChrUUzYCw=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=W9SF5WyIJeRAbYY9uqVimSzWSKo+Lgh+uaNxH6f0oFWmUBHzLzb/Wy9pgnCMh/Yyh
	 e8gWblPHH5HcHUSzuSiXMdCpsUNmRC4Fl1LWK4XfiEeSm1dEpiLRTzO/jT5R6PVpPP
	 qNI2nW6tao36rMGe/bHQ19XhHU2coYo6TR4f2VpXlK5ax2w3gewjvyhRIrfABjZs0E
	 U8cISNp/RudhGbtHX4RGm0L8abKLLTaguacBwE2rYx3Wi3y7lTOl0F4NEdatxsKE+b
	 remDi3SVtjdcKpR/Zf6ah+0HA6jdTu2C+Z+e6ACAYzLA+k3SjpAPHIwwL6uDmRcgl8
	 OUP6F3UTd+M5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1692185EEA;
	Fri,  4 Dec 2026 13:02:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 905189D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 824DD85FFC
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U-YvUCBVvF5i for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34BEC85E44
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 34BEC85E44
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:37 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so9793955e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389356; x=1796994156;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UqFqKdQWXG6Br59VO6Ew7bmnq7+er/qjbMIQD+HOiUc=;
 b=vtVtFfDN88ZM6MGfZbM9HTEHvSRG/+XO0vsKj/MzWG5CvihxlBLQAA/lp3c29NMfKl
 KdJfx9U9lwScuSEw8LxONGqcoGM/vzYtI0Px0XCS8ZsBSbs6D9Zyi5J3svHNM/IAALz7
 3tMRRgibpr+i+9ByRdCS8Cnr+LwhrxnC3M+9vGzgSmhhWGP6Ks5FmAIVsfaSjS+6lOlg
 mggxMT1B8QTRuS2mbAG4+HoZP06hJijGXmU4g6uZzgcgK7ctods+9sjAlemCpzT1cb6x
 UxyIhj78ooEZIKfu0ZH3TBLk/wc+RMped0LR4f1DQ2J6aWwRxbllr03k4LGoLTCLDdBZ
 YFzg==
X-Gm-Message-State: APuU4Z/a9y23dt2XkG5YkjUszP3R3/fGQzc6YJzGlQnAQisdZQJApobu
 Bf4F+IpIoqGHgoNRYVpt+ISwcDC5FJl7ZHoOHmwlqvC5iC6VUTT9HR76I5IM4PkxvPz32z9AzKa
 Fl3vnkos=
X-Gm-Gg: AZFdTZeM/5ePwF0KzMuVU7kj73unWjGW+MTNxC0ziUwrT1xdY7cFMzwDcMLg392xYty
 cHdG5+XmGRxyb8pUl8EErgtObrEzWoLkwA2e5doWp8eYZOZ1lCtV6s+FHCxFITHHwRE4p23cCT1
 1hkjcJOwkjl3Uz1Hr65FJfZkMR84yVKvEPh9HjhqEEPrbzgx93cLEH5Zzf/gQFBCb9r9dm4rEgh
 qEObv9PbXN6pgKP8kgusIqWlihe++6F6Osf1eJFGXmmJlbtkxpZjm6XFG3z1WokiTOeOU2Jg2LO
 9SR6j/5DXZ/C8EufAKoI4ual138+4w6auUy4wlkHPSm8s17WwSpXTuTxdbEYrAIJY18hMSFIyt1
 lJrRVKRBeTKwdi3Lk+4LDji1FXaXA3ylN9+lz9RbkuwoWtAkKAw2EnDvKrAB6G/1nhrXS5R0FaI
 nsiDbTpWX83ejZ8AJttfobrqfR2s2fEIb7o2Q9EttnUM9+S1GuFKyMM/bENgjUjLtwPSXFbdbpr
 uu5FzUMKKP95I/k/FHBe91ZjnDQVRp9FXi2BURd7Ly7jv4f7AJBwOEcu6s0v4riFqvSOOK69RgI
 UW0qjxTCYnnkyyjZk7PElKJjKgfd0c8=
X-Received: by 2002:a05:600c:34c8:b0:4ba:4928:8aec with SMTP id
 5b1f17b1804b1-4bbeb895c31mr38974715e9.9.1796389355684; 
 Fri, 04 Dec 2026 05:02:35 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0030c6fsm169658235e9.2.2026.12.04.05.02.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:35 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:32 +0100
Message-ID: <20261204130234.1525868-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123220017.3955658-2-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 2/4] package/qt6/qt6multimedia: fix
 spatial audio licenses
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> The spatial audio module of qt6multimedia builds the bundled
> resonance-audio, with the SADIE HRTF database, pffft and eigen. The
> package lists the eigen and pffft license files even when this module
> is disabled, and misses the resonance-audio ones.
> 
> List these licenses only with the spatial audio module:
> 
> - resonance-audio and the SADIE HRTF database: Apache-2.0;
> - pffft: BSD-3-Clause;
> - eigen: MPL-2.0 and BSD-3-Clause.
> 
> Backport to: 2025.02.x, 2026.08.x
> 
> Fixes: 553c55e9bd3cfa05cb84fa4cdfc5d25d51c3486b ("package/qt6/qt6multimedia: new package")
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
> Changes v2 -> v3:
>   - new patch, split from "package/qt6/qt6multimedia: fix license
>     information": the spatial audio part, also needed on 2025.02.x
>     [Thomas Petazzoni]
>   - add the "Backport to:" line
> 
> Changes v1 -> v2:
>   - add Fixes: tags [Thomas Petazzoni]
>   - say which commits left the license information incomplete
> 
> Supersedes v2 (in part): https://patchwork.buildroot.org/project/buildroot/patch/20261123212022.3748880-2-angelo.compagnucci@gmail.com/
> 
>  package/qt6/qt6multimedia/qt6multimedia.hash |  3 +++
>  package/qt6/qt6multimedia/qt6multimedia.mk   | 22 +++++++++++++-------
>  2 files changed, 18 insertions(+), 7 deletions(-)
> 
> diff --git a/package/qt6/qt6multimedia/qt6multimedia.hash b/package/qt6/qt6multimedia/qt6multimedia.hash
> index 557530a4ef..4f8ea03008 100644
> --- a/package/qt6/qt6multimedia/qt6multimedia.hash
> +++ b/package/qt6/qt6multimedia/qt6multimedia.hash
> @@ -14,3 +14,6 @@ sha256  66a3107d5ad6a058aab753eaac2047ccb2ed0e39465dd0fe5844da3e300d5172  src/3r
>  sha256  ebf65756959aabc5e321d98c04ddf528b80b6982ffec355f3c743ea24018d263  src/3rdparty/eigen/COPYRIGHTS
>  sha256  b522f821df94da3bad917e98ef04817b3af421c3b8c23e8247ae7e517b289934  src/3rdparty/pffft/COPYRIGHTS
>  sha256  a46200592eb193853527250da098e6bb0c75424e7a2c7db8da526c4f301c3d88  src/3rdparty/pffft/LICENSE
> +sha256  2513c5ad87ce9e7feed2c9a159d336f0a0d12ff93adcd411f7a15a1ab678f7ac  src/3rdparty/resonance-audio/COPYRIGHTS
> +sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  src/3rdparty/resonance-audio/LICENSE
> +sha256  48b2d5072817ba4cf7c2ee7af788434d001f43d36ef05e0ce5b76d7cf7262b50  src/3rdparty/resonance-audio/third_party/SADIE_hrtf_database/LICENSE
> diff --git a/package/qt6/qt6multimedia/qt6multimedia.mk b/package/qt6/qt6multimedia/qt6multimedia.mk
> index d0d08cacc7..e6485570c9 100644
> --- a/package/qt6/qt6multimedia/qt6multimedia.mk
> +++ b/package/qt6/qt6multimedia/qt6multimedia.mk
> @@ -18,13 +18,7 @@ QT6MULTIMEDIA_LICENSE_FILES = \
>  	LICENSES/GPL-2.0-only.txt \
>  	LICENSES/GPL-3.0-only.txt \
>  	LICENSES/LGPL-3.0-only.txt \
> -	LICENSES/MPL-2.0.txt \
> -	LICENSES/Qt-GPL-exception-1.0.txt \
> -	src/3rdparty/eigen/COPYING.BSD \
> -	src/3rdparty/eigen/COPYING.MPL2 \
> -	src/3rdparty/eigen/COPYRIGHTS \
> -	src/3rdparty/pffft/COPYRIGHTS \
> -	src/3rdparty/pffft/LICENSE
> +	LICENSES/Qt-GPL-exception-1.0.txt
>  
>  QT6MULTIMEDIA_CONF_OPTS = \
>  	-DBUILD_WITH_PCH=OFF \
> @@ -108,6 +102,20 @@ endif
>  
>  ifeq ($(BR2_PACKAGE_QT6MULTIMEDIA_SPATIALAUDIO),y)
>  QT6MULTIMEDIA_CONF_OPTS += -DFEATURE_spatialaudio=ON
> +QT6MULTIMEDIA_LICENSE += \
> +	, Apache-2.0 (resonance-audio), \
> +	BSD-3-Clause (pffft), \
> +	MPL-2.0, BSD-3-Clause (eigen)
> +QT6MULTIMEDIA_LICENSE_FILES += \
> +	LICENSES/MPL-2.0.txt \
> +	src/3rdparty/eigen/COPYING.BSD \
> +	src/3rdparty/eigen/COPYING.MPL2 \
> +	src/3rdparty/eigen/COPYRIGHTS \
> +	src/3rdparty/pffft/COPYRIGHTS \
> +	src/3rdparty/pffft/LICENSE \
> +	src/3rdparty/resonance-audio/COPYRIGHTS \
> +	src/3rdparty/resonance-audio/LICENSE \
> +	src/3rdparty/resonance-audio/third_party/SADIE_hrtf_database/LICENSE
>  ifeq ($(BR2_PACKAGE_QT6QUICK3D),y)
>  QT6MULTIMEDIA_CONF_OPTS += -DFEATURE_spatialaudio_quick3d=ON
>  QT6MULTIMEDIA_DEPENDENCIES += qt6quick3d
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
