Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3361D606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HDjC2uIA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 077D460635;
	Fri,  1 Jan 2027 23:10:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yEpVaHykWQer; Fri,  1 Jan 2027 23:10:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0A09260639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845021;
	b=Pqr3gB0/DAS3q/k1Z/EON4tp+P//LQe6qKVrvbVsgbKznaKNzdZpqOjiVCAY7O2yZelp
	 u4ZjnTPxiPvSR6Fnf7ZoEZ90y9bMl5BxQX7eI6Hm1cXUugWaR5vxSLZz7r+5CL3c/6Pdl
	 9ZPWHe6zmHTEa8oT2kHpk1KhQaLi9QM6d7wovOgxc3xMr5M4WaBX4MhRGXzgp5v9DIpam
	 jVJD3N470x69qhvZV5d+N87zOA8A64yGRlMA+yKyEng67eTHB4mFFbuFDJf9OozXO7nL4
	 3VRAdc8qNFxMwH9SWEKg+hIllAMit99yVyax2t15fcgW8jp42ptvKmAcz2xwOJs0Kqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845021;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=B3AvnykDRirrlLnJqdA1jXx6gLufyOBoWDI2oh46vjw=;
	b=E2bWpTtYx9qpZ9kPEtNiByqFq/Si1/4rp0RLjja5LNy2bcWj82FWHptDhaSHceqzRdGV
	 5H3xTE+YF44ZxD5ruOy8D91a2Qlh5eWylv38tIVDdbc8h0KTJR8Uz6fLuq3ZJOPqpyw3X
	 EY/UcrbeAamnGmCSE/zWKs/LfcVfcyfKzPbQ7GeI+Wpq2jbgBdoaSD+ioR7hPWYKjgbPo
	 ZVc5qKtCJyyBY6C3X768ZqzIChZqUVd3UoBBTUXwQCZXFAi5HSTnjJh4AdumwVThYjzOQ
	 WmTrqQiFLS/YzMimy3D1ID3+ds8YeG9cDAtpiIL03P+wzZ4bhQ3Myo1YzYclOJSORpQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845021;
	bh=B3AvnykDRirrlLnJqdA1jXx6gLufyOBoWDI2oh46vjw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HDjC2uIAypamg9pLHY1vw8L2Osz2T+E9JeVbsrGDxsS7blR7OfgKIDCItV8yV/6mi
	 gLOa1yTvptHPltE5jJ0vYVR5ITgz6+m6GbMK4MO8iCFegLeoKSnLGqueA2jig9aeY+
	 v/UgVcPeIfUMo8MR03cE21MFC01cbo41j0ksXf2DljeE567Ajx9R5x5TU761x/zBLY
	 7c8/6q+lCEVtJi3WPqsRJGzBfCWUJB1o1PYlMoMgjs1FPcPeTU+ok5pEXCk3JZQNPX
	 /BHbPUXnh+Y1DPceTMqm2Q9aOZqYYE4B7BjTJqR82iNBn9GwngiO+VHZb/WNEQub9Z
	 mFK/4dHGXRZpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A09260639;
	Fri,  1 Jan 2027 23:10:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 43B64960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:10:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 34CC260635
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2varWsQyVtqf for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EC10A60639
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EC10A60639
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:10:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 285AB4E4059C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:10:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D2651608D0;
 Fri,  1 Jan 2027 23:10:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9C29011550051; Sat, 02 Jan 2027 00:10:15 +0100 (CET)
Date: Sat, 2 Jan 2027 00:10:14 +0100
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: buildroot@buildroot.org, Andreas Ziegler <br025@umbiko.net>
Message-ID: <azgxtBNAbpCm7izK@windsurf>
References: <20261125090424.4176559-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125090424.4176559-1-alexander.sverdlin@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v4 1/2] boot/syslinux: Bump to 6.04-pre2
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 10:04:09AM +0100, Alexander Sverdlin wrote:
> The revision to build comes from Archlinux syslinux package, the archive
> from debian (to save time for git clone).

Which git repo? In general we prefer building from upstream. Is
Archlinux using the code at https://repo.or.cz/syslinux.git?

If so, why using syslinux-6.04-pre2 and not syslinux-6.04-pre3?

> 0001-bios-Fix-alignment-change-with-gcc-5.patch became upstream commit
> e5f2b577ded1 ("bios: Fix alignment change with gcc 5").
> 
> 0002-Disable-PIE-to-avoid-FTBFS-on-amd64.patch was dropped after upstream
> f2f897a1762f ("gpxe: delete long since obsolete snapshot of gPXE") dropped
> gPXE.
> 
> 0003-memdisk-Force-ld-output-format-to-32-bits.patch became upstream commit
> c05fde2f0f71 ("memdisk: Force ld output format to 32-bits").
> 
> 0004-utils-Use-the-host-toolchain-to-build.patch became upstream commit
> 6cdeb9ceb8b5 ("utils: Use the host toolchain to build.").
> 
> 0006-The-VPrint-definition-is-now-part-of-the-exports-of-.patch became
> 7bed3e157a64 ("The VPrint definition is now part of the exports of gnu-efi").
> 
> 0008-efi-wrapper-build-it-with-the-host-toolchain.patch became upstream
> 2ea44cbedb29 ("efi/wrapper: build it with the host toolchain.").
> 
> 0009-bios-Don-t-try-to-guess-the-sections-alignment.patch became upstream
> 0cc9a99e560a ("bios: Don't try to guess the sections alignment").
> 
> 0010-core-Clean-up-the-i386-bios-build.patch became upstream commit
> ff859050fa4e ("core: Clean up the i386-bios build").
> 
> 0012-pull-in-sys-sysmacros-h-for-major-minor-makedev.patch became upstream
> 1a74985b2a40 ("extlinux: pull in sys/sysmacros.h for major/minor/makedev").
> 
> 0021-load_linux-correct-a-type.patch became upstream commit
> 83aad4f69065 ("load_linux: correct a type").
> 
> 0007-Update-the-longjump-calls-to-fit-the-new-declaration.patch was solved
> differently upstream and became
> 22d32c15ea96 ("Update the longjump calls to fit the new declaration").

Are these all upstream between 6.03 and 6.04-pre2?

> -SYSLINUX_VERSION = 6.03
> -SYSLINUX_SOURCE = syslinux-$(SYSLINUX_VERSION).tar.xz
> -SYSLINUX_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/boot/syslinux
> +SYSLINUX_VERSION = bf6db5b4
> +SYSLINUX_SOURCE = syslinux_6.04~git20190206.$(SYSLINUX_VERSION)%2Bdfsg1.orig.tar.xz
> +SYSLINUX_SITE = https://snapshot.debian.org/archive/debian/20260905T023709Z/pool/main/s/syslinux

What does this Debian tarball contain exactly? It is just the upstream
Git repo at
https://repo.or.cz/syslinux.git/commit/bf6db5b48ec25f83939f1fdebb59028bc3c40b00 ?

Did you check the different patches that Debian has on top (see
https://sources.debian.org/patches/syslinux/3:6.04~git20190206.bf6db5b4+dfsg1-3.2/) ?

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
