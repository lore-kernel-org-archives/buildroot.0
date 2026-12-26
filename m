Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67E1606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MY7zvpST
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C10D240640;
	Sat, 26 Dec 2026 14:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qiBDT4lSXn5f; Sat, 26 Dec 2026 14:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DF6874065D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293862;
	b=NVQE0QBS4vmj2AcJSc7Yu1sdx2b+AarzLhUerkAZ8M3SabpVVN6KgXctBQvKbxcgFtJD
	 DAQNv0GVUZewTDYXdm2DVJBXgmr1NcGzlRrwgCOhCLMHM8JYbWkItiY0tOfZWbtRJsrLT
	 otnoi9/1s8HsXteXd6qIjHCuCBFf0g3Z1PkUs2Nc53RkP4+8nXbQD6/bB/ybMavpq7cC0
	 uLFHgjpFYokQA+IY/P9cUs1qCWZG0NkOmRAvLCutak8I5ImoPjToB/74BztMKO/TEIUHr
	 +a4Tdg/B+P4tT+/lGbvBpQzwmm0tyxpB9fsv9m78lqcD0tv8CKwE+7MBy2HbtK5kIZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293862;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aoXbGTOBlJVRq+u25dSs407HGrnRCk1aOkR7KJFGoEM=;
	b=H+7H7gYRBiV7FG5m9xhS10tee4n/7pkTxs3rL9/oDJot+nfHFm0Qc1UM8lKoJKdurozf
	 gKfI7D6hLCGdcoaLKBZ4PQ4xHLD+UWp/0NJwFjU1xPjZV98e95lab72gby+3PJ4vGuJbd
	 KtjLDyBoiLPwg0ZPjcZkKhZntOTdWQxixTpWuhkiXuSyhvy1PNCdgvafwD7S1S22XW9n2
	 Y/PBWT82VnQcZuWFDYSrJsAsMh5aTA95Ghq5bZljjogq6gTEJmvLLqWMessiHzeN98tSj
	 zHDVKzyM6uySxGqJ+VhHuOJih5i2pU4+U4dpsU4oMGJ1j8+lqHzcOWOIwYkGbc9qv8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293861;
	bh=aoXbGTOBlJVRq+u25dSs407HGrnRCk1aOkR7KJFGoEM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MY7zvpST0EUgLLo5j+iD8a7JtBETOiJ/jvizbXkfvB0XlcQV15hT3fEMqQlphoNtb
	 0ESj1pzJ9nKydtbHfVW0qvcTyigGDcZX7H7oaaAK59VLf4s9pALbyfWupsCPV/pfXV
	 NiG1xraph1JTNCRtP4K+hvbXuK5EFxIsakWVUSL2a5ow7glvaYsTUzzZlRk0My/0Ng
	 PuCizvWQV2rGhT33SmpOdlmN3er6vCgNdHk6sUHni6XDP5aQsdJtcwnI/IaeAJHB/r
	 z1wgFJEf/Q/Jp5rmzvpvtKP7TaHPKsi/YXbJGQLmaGBpTwFwGOnD0YMxTFT9GnZ5bR
	 eUIilZtrVUgcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF6874065D;
	Sat, 26 Dec 2026 14:04:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CA9DED3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B648480D36
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PoII_z6IRVMh for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 111D680C8B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 111D680C8B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 77CBD4E41ACE;
 Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3BF3B608A6;
 Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CF28011550051; Sat, 26 Dec 2026 15:04:08 +0100 (CET)
Date: Sat, 26 Dec 2026 15:04:08 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
Message-ID: <ay_JVPWV8DwerRya@windsurf>
References: <20261212111524.1682328-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212111524.1682328-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/bcc: fix arm64 build with kernel
 headers >= 7.3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:15:24PM +0100, Yegor Yefremov wrote:
> Since Linux 7.3, the arm64 uapi <asm/sigcontext.h> uses __u128 for the
> FP/SIMD registers. bcc builds a bundled copy of libbpf (src/cc/libbpf)
> and puts its include/ directory on the include path, so libbpf's
> private linux/types.h shadows the kernel's. It does not define __u128,
> and every source that pulls in <signal.h> fails to build:
> 
> asm/sigcontext.h:81:9: error: '__u128' does not name a type; did you mean '__u8'?
> asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
> 
> libbpf fixed this in commit f90a9c487d75 ("include: add 128-bit integer
> types to linux/types.h"), but bcc only syncs its libbpf copy at release
> time, so bcc 0.37.0 and current master still bundle the old header.
> Backport the libbpf commit with the paths adapted to the bundled copy.
> Updating the bcc submodule has been proposed upstream:
> https://github.com/iovisor/bcc/pull/5620
> 
> This issue has been present since commit b216661a73f7
> ("{toolchain, linux-headers}: add support for 7.3 headers"), which made
> 7.3 the default kernel headers version. It therefore affects 2026.11
> and later.
> 
> Fixes:
> https://autobuild.buildroot.org/results/33d94c115bbc096976ebb82497c541265845ce3d
> 
> Fixes: b216661a73f7b8e21290a1bc9033e7f9b5fb230e ("{toolchain, linux-headers}: add support for 7.3 headers")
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
