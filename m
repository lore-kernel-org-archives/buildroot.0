Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFE2606A31A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 20:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fbywXh2m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CFB240737;
	Mon, 30 Nov 2026 20:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B27Rd95j01dM; Mon, 30 Nov 2026 20:49:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9995B4066A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796071746;
	b=RcwyJHLaI9MNxMy8Iz3KxWp6uWW/nFujQ8naZHgxLsmbQsqeO7ZvIWefZeCWdZZ9ziJv
	 7FFxYSPZzeJTnEvLaF4j0+YSSq3BAIu/XTlK05MSSKh8r9KhmUKGOa/StVkKS5YJx49O/
	 kshTb/qaSuxEIyQJItueGRNYNM9yfyObLXnC6hTUUwsnHssjjxHs+tKRY3lK4x5AtkdXj
	 giH8nE43fu5Wf7puARau/IIZnBiXk3R43kRvleqJ7wkaNZbs96RoIigP5flDu7zEYwdI7
	 zHkToZd+E8lE0uAKUxKhYnAU0GAAEf3pgpJmQhh7JjM3mI2vWW+IKlEvuKqp+cvBkNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796071746;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=9TzHKZqOHgyYDEnF4xCorzLDMQA8Pi4qzQtcIBB8skk=;
	b=HQGUKoUgoXeL27NgfagRjfiyKNNfxq5T3DJyMjhmmYuIdTk7aUhr9fQLOqQ2p5tnxD4S
	 yuX4X9e6IRULYb4kxtupBS/uyoD0IIRuW+ezOJBahr3F69ouDwK9s8oTagcM+FwUCSOsv
	 E0/lfjxbibQTuK8LtZDCFiEKijbUExSFYWeg8DVRrzj6JXvfcAmBbPu70s/8EfQ39h5OP
	 iZwiOBbxAaUuclVUUdtk+s+/7AYWrNlMM9trF1VaKbiAqh4WuV1wQvCMj3SVTnGwIG8sb
	 t4zm+Q2pi8NhyjhzYK2PZM0C5VL/BBo9Xis3aHRYT1I+8nEOsNtM798RqjbaJMyfdNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796071746;
	bh=9TzHKZqOHgyYDEnF4xCorzLDMQA8Pi4qzQtcIBB8skk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fbywXh2mPv1Qq9On0S//2z4XEzuLGWTiybm07SNMfkUNu2ITW4/qMP3ZdRfnsJrx6
	 v1fHypLSD7/3ZeuARNlQ7jJOFl3YtEAozuDuZ2wzJN9T9L3xk9t0FPLGw4o4JQiNo+
	 IZSgbLbadCFVkYRpXbg2T1CvOF+6f/M+2PB3Zyxn79R+7AklfI4UJgQmUUF2SNPYcY
	 jKnJofVNOatkAa3+Ib4S01oTwtVKyF4lH4HOD7SqmkBkwqPvyHPg5+edsUTJPB1SJC
	 nnL/l0ipnRbhnVdxQhNV0dtQ1sbh2Lg7jx5dFLtGxD26t3GauWWsgJc+pDiwVXu+yi
	 9MSlw92Zl9QSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9995B4066A;
	Mon, 30 Nov 2026 20:49:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A66EDD1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 20:49:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C9DC4031C
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 20:49:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sF7_D9pjpkEc for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 20:49:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6A2E840246
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6A2E840246
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 20:49:01 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 36D505FF88;
 Mon, 30 Nov 2026 21:48:56 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 30 Nov 2026 21:48:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 21:48:56 +0100
To: Sebastien LAVEZE <slaveze@smartandconnective.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>
In-Reply-To: <20261130142240.3859025-1-slaveze@smartandconnective.com>
References: <20261130142240.3859025-1-slaveze@smartandconnective.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <28a8015da9738c84df092d4b0c3d0455@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2] package/{rust,
 rust-bin}: bump version to 1.100.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 15:22, Sebastien LAVEZE wrote:
> From: Sebastien Laveze <slaveze@smartandconnective.com>
> 
> Upstream uses stage0 Cargo 1.99.0 [1] even when stage1 rustc builds
> stage2 [2]. With that Cargo, rustc detects unused crates itself and
> fulfills rustc-main's #[expect(unused_crate_dependencies)].
> 
> Buildroot uses Cargo 1.100.1 from host-rust-bin. It requests
> unused-externs-silent, so rustc skips the expected lint. Cargo also
> flags proc_macro and test in the intentionally empty sysroot crate.
> Bootstrap sets build.warnings to "deny" [3], so backport the upstream
> fixes for rustc-main and sysroot [4].
> 
> https://blog.rust-lang.org/2026/11/27/Rust-1.100.1/
> 
> [1] https://github.com/rust-lang/rust/blob/1.100.1/src/stage0#L387-L388
> [2] 
> https://github.com/rust-lang/rust/blob/1.100.1/src/bootstrap/src/core/builder/cargo.rs#L624-L628
> [3] 
> https://github.com/rust-lang/rust/blob/1.100.1/src/bootstrap/src/core/builder/cargo.rs#L1326-L1331
> [4] 
> https://github.com/rust-lang/rust/commit/daa24324904fa6aa460a22de733068c8dcb0323d
> 
> Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>

Applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
