Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F769606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DMN2vdUu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D1A360617;
	Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SmxB5QJCdgMh; Sat, 26 Dec 2026 15:45:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 19E1E6061B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299933;
	b=Z565BX015feCV4vp9p03I3Bi+AnXDF4f55SwPwuKcfYo0H4tybnnu8BnHmT/biQQrnlr
	 HAMBPC4YjfjiU3co3eCZq1CXUxEQJ2HP1l/sc+o6lYWtAYroeqE/C9Pc/orJJVRXsvxGo
	 3OV8Bdq0y9F7qRC/KHzOJV9ZeTEdsdXVYHZO7VLXq1XmVjAatMcfZvw1jUu5EeHG2OEui
	 OJX2E0IM0seqHZ452ZKExLsCLRL74xE/nYYsC2GJ2VJOGdPwdg+F0sHkLGx5sbn2IVBE4
	 gJjRiMbgxf1k6tqXG/BxK+j8Q67MTyfnE1t4m3mVy3pR19g+ewsQRC46pNLN6tEjfEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7nTXLCfB/ecqFMODFqoe7lC/tkr7yzGrt+1T4KVtA4A=;
	b=LhwgLK1heTU8pVpx1nEVUcPEPDosYRPfwilGu1e/wfrqY3xdq/H3ssr3eegZ6CcQYYib
	 hhk1/LkQS9oNRRndX8Tbf5fIQ6iIfo1cTuEiOg+fCI8Xl+oOzdEhtxQeTkSO3/AUnID9P
	 HpeTvxiwK2PKpRM9WXm+QPKzW8sIzeiCUPOOyYg7KnigHOrUlldpDs2pz9f3Sd20j9TsP
	 7QqxVOyEvBrRzptceXFwY2sah9APbwF+a76iF8Qgi7dyBJ5XG4EiQ9MbSDCYZh6EO7LDU
	 V/9tLgmWWngo7i/eJmeN0BQjISOSo1FZ0bMUycrFn/CinwoxI04KLlLgD4I4Dt4B35w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299933;
	bh=7nTXLCfB/ecqFMODFqoe7lC/tkr7yzGrt+1T4KVtA4A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DMN2vdUuHVB/pvhRI+aKdef3yPyh8tY9hL7QUVOxg13D1x7wd57e8JiQel2OQzoHQ
	 xdrgJYdwCqbv6u3aqj2+OLXSr+9DndlZXdwNaaBF3LSgAf/mGtFcfDV7G2MBSv00kL
	 tacKA4kgLawTa1WKNp6A0D7HFZ7D/pnSSogY77u7Thl5Pp3Cz3eWQuzoOepsskWXq8
	 jXLmiJnsj7n1CadD8C+10nSMlM7P3ByIN8UkYYT42gFAB7ZWSfnkpLullNY302wNNx
	 FaoObpT/+ZDNKxJIN5qH6R7JLdfq6Sjv3uKM2BTvR7+QVZN9QdLQRH+ebxGflfdeVk
	 O/IowF+tDPlPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19E1E6061B;
	Sat, 26 Dec 2026 15:45:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8ACFA75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6FB2D80C8B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 78rtfYYJ6zCP for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 19CC580C93
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19CC580C93
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B60911A1C43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 84280608A6;
 Sat, 26 Dec 2026 15:45:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7FBB211550051; Sat, 26 Dec 2026 16:45:24 +0100 (CET)
Date: Sat, 26 Dec 2026 16:45:23 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 =?utf-8?B?SGVydsOp?= Codina <herve.codina@bootlin.com>
Message-ID: <ay_hDxLdCes0wlRa@windsurf>
References: <20261125093330.194145-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125093330.194145-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/alchemy: don't copy the C library
 into the Alchemy staging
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 10:33:30AM +0100, Yegor Yefremov via buildroot wrote:
> With BR2_ROOTFS_MERGED_USR=y and a glibc toolchain, ulog fails to link:
> 
>   SharedLib: libulog => alchemy-out/build/libulog/libulog.so
>   .../ld: cannot find /lib64/libm.so.6: No such file or directory
>   .../ld: cannot find /lib64/libmvec.so.1: No such file or directory
> 
> For eglibc/musl targets, Alchemy copies the C library from the toolchain
> sysroot (lib/libc.so*, lib/libm.so*, ...) into its own staging
> directory, and passes that directory to the linker with -L. Normally
> sysroot/lib only holds the runtime libraries. With merged /usr,
> sysroot/lib is a symlink to usr/lib, so the glibc libc.so and libm.so
> linker scripts are copied as well. ld then finds alchemy-out/staging/lib/
> libm.so first. As that script is outside of the sysroot, ld does not
> prefix its absolute paths (/lib64/libm.so.6) with the sysroot and fails.
> 
> Buildroot already provides the C library in the sysroot, so there is no
> need for Alchemy to install it. Pass an empty TOOLCHAIN_LIBC to Alchemy
> to skip this step. It has to be passed on the command line, as Alchemy
> overrides the environment variable. This fixes all Alchemy-based
> packages (ulog, libfutils, libshdata).
> 
> This issue has been present since commit 7f1f3f87868f ("package/alchemy:
> new host package"), which added Alchemy with the libc installation
> enabled. It therefore affects 2022.02 and later, including 2026.02.x.
> 
> Fixes:
> https://autobuild.buildroot.org/results/60397b107a5c09de5fd444babae8db538690ef33
> 
> Fixes: 7f1f3f87868fa333833dbba9f4f07adc338b34ed ("package/alchemy: new host package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
