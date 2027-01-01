Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CD8606A684
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TDvTqBQV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDE8E80C2A;
	Fri,  1 Jan 2027 18:42:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dINvAdES56-O; Fri,  1 Jan 2027 18:42:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 16F7380BDB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798828979;
	b=rpgdp0gXk5i1bnhOkIeOdGopueISDsjSjO+9PREDywsaU5Q6PGD5v3fH266tZ3i0R3bi
	 SZgrk/XyT3zK7FQTQUdykPIs7flRyXzq8UesEQsO90O5EPUgr3e+x6SnnXo09gXu8f4A8
	 50cNg/DytLUUyYGsfvPXod9wpRmFfY8mEPl3ouJQ9uBfimIhuXmDpcO8I/dBW3pm6yDnp
	 OQtwgTSQGA7UEAg8t1L+DdmWCMCvjLpci4ZRT8JpMDmdz7CCgVnRN3B3YRilA9da0OpYv
	 rDue60aYMoFIBmwIVzK68oENwm1tJiYSZ5sTA1xlRyMLXYUEebNxisD84fczAfNF//w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798828979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jviNDlqGxn71de1UFhr9U8nInDLYVei2uPD9/ZCWj3k=;
	b=CHS0Qs6F0SOlGcvJnxAxwkJGcaGVxu+Y4OJcoLoAx1YYr/Z6pOFowSoHkiG25VFaB/5D
	 nxK0MqM4NgFT159OvI9iXc6VMG8coDyjC7LY7akYNhgGzZ7sWeqAFP7JyK2J5YQdSoLMy
	 7J+8hmogK8xDuzHA08CMTJ6oQA89m7PsczEt/0/I0NjF14KixNKGnCSagtDPAY6399gMM
	 PDji73x/jp5AMjb9SUlGIL+aLoOeECbkDax9T2+Z5GwDWxDhqssSObWAUTZNOeY/BKPWK
	 wdi79dFEJVsNyoYnV2FiNVZa8Gv3yKZtB11IQV9w3k6iv0UlA8DPBLSkSXrWdqhATfQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798828979;
	bh=jviNDlqGxn71de1UFhr9U8nInDLYVei2uPD9/ZCWj3k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TDvTqBQVdgxlEWCUpSUnxN3ZDDqDmin5lo6fTdKuRL8S4wFKkIzmp1TjJ61GFe8Rz
	 lh5/rTWMCmud8msSvHU32Cbl0DEvgsijsfWpKKp6Km8uoqNJX+LL4wff83FKARpwkw
	 kjW4aapl5lV9kfY3wQYW1ZQxll5zpWllFPJPrBXcFbOwdb/MDkAKXJvfn3llyPxl5c
	 5E8GfdKRc9hvakqy8PgTvC9V8EXJ7V5JibxfgTKlSIpiw1lhr4s4VhVT/TZjEZoP1G
	 zyocXWG0BsyBHesB/iDS8V/py2J323qH+tD53QxJiBYtGi2E2rYNM14EcNrFtXSvK3
	 1jgXiGQzo5qpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16F7380BDB;
	Fri,  1 Jan 2027 18:42:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 828FAD2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:42:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 688BF400C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LSKtRIAmrYnE for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5526B40076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5526B40076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:42:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 009111A03C9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:42:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B5405608D0;
 Fri,  1 Jan 2027 18:42:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6FE3411550051; Fri, 01 Jan 2027 19:42:52 +0100 (CET)
Date: Fri, 1 Jan 2027 19:42:51 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <azfzpRSfR8kVwsxW@windsurf>
References: <20261117200724.3199105-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117200724.3199105-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/go: cgo linking on riscv64 needs
 the lp64d ABI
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 09:07:24PM +0100, Yegor Yefremov via buildroot wrote:
> Building balena-engine for riscv64 with the lp64 ABI fails at link
> time:
> 
>   ld: /tmp/go-link-3269995158/go.o: can't link double-float modules with soft-float modules
>   ld: failed to merge target specific data of file /tmp/go-link-3269995158/go.o
> 
> The same happens with lp64f ("can't link double-float modules with
> single-float modules").
> 
> The Go linker always marks riscv64 objects as using the lp64d ABI
> (ehdr.Flags = 0x4 in cmd/link/internal/ld/elf.go). Packages with cgo
> code are linked externally, so the C toolchain must use the same ABI.
> Programs without C code are linked internally by Go and are not
> affected.
> 
> Make BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS depend on
> BR2_RISCV_ABI_LP64D on riscv. Packages that need cgo can then no longer
> be selected with the lp64 or lp64f ABIs, and the remaining Go packages
> are built with CGO_ENABLED=0.
> 
> This issue has been present since commit 8a1158f89f15 ("package/go:
> add support for riscv64 architecture"), which enabled Go for riscv64
> without restricting cgo to the lp64d ABI. It therefore affects 2022.05
> and later, including all maintained branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/4c70d9294c31ba4d0bcc84829f8ff7294e03e3dc
> 
> Fixes: 8a1158f89f15fbb7448f39a118e4882bd1b44c81 ("package/go: add support for riscv64 architecture")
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
