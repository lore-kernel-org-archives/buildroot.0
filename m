Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBCC606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G4V87vln
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5FF760645;
	Sun, 27 Dec 2026 20:45:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WkDOwoqTGwCv; Sun, 27 Dec 2026 20:45:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C215E60615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404309;
	b=Jg9A9bwDA+Ugwez0Tt9zSHpUVnc7S1AjgqKb0/pKJ8d0GCUChMWUatHjeSqixYJUrtIh
	 9a03HBSnbEg+3q9m6N+oDtJSMRV8Cv/hJadKA5siB5tE86opdau+BGWKNm6VBRmHo8unC
	 CWLE5N0K7r4b/bohWb+WoCTB8ml/m0B3GOwgc++cNIBklZRpUvLi3zY34vyRUd9vH0cRV
	 Njr1BERh89MDH6WpcYRlxQ0V2T4lwEerGKCpyExw4ijVEnlescAI9MnLBLKeTqbZGGp07
	 zubLjhlNZA3ZqpVKPlLfcE7zHsVmbNHPF3FFKLLbS9kxt5fKMsUrQqBBrxaHj1zEs+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=26XpS/L1oth6P0VXhdXanCn0QS5bJ8XmiUQcFZvZA5w=;
	b=OuOrZ0Sn9nGTEGFiFJ3ooVj6nzuAmzkymMEfe5lpPWwhBkUr+o487VIVOWOBkyxyNdZ+
	 bxBdeMBpFer5i+kvI/Ue9j/raNGBC44xx/Pd5zU6xuRYnXK4wSuK5iXM8bgIWHpOAoVoZ
	 046gXWvnt5AMMD3YWLE44LtEZE4hhj/SeVqUgTp76mk+ERIpQClthQ2QSlQ1VKqwJs9Bu
	 We7Yei0UcQMEdjXvVwN+MaYpNMs6LrNF75IdVtEALS3VI7Qaq8KCa8K9oegXyVpK69nOq
	 V9+KCUD6vdJbdF15wBvxnCSBuTes5gHRZXr4qy/ObDu91l6NDa20m6bhE68VBCUcTWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404309;
	bh=26XpS/L1oth6P0VXhdXanCn0QS5bJ8XmiUQcFZvZA5w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G4V87vlntMWPVht4eyMHFhHXtjRH0KwN6mGZBqCcXPQTsQLcxxF1oML87u/jJD2kG
	 3WqxEi0bVrVfDPs8KNNYInTaDIkOPFkVo/bYOyYA/FWTOYwhYGwKvGuMzCSnFkDCRr
	 JluiAVeiYbE+9XpB9JzH+A8JM1ch4M9k6bBSFrNcpHTlu1SMJHnO855k0WuNVHvu5O
	 prTLH7ydUZnyxWboNIycs3hpQInfQ6BLAdAGv8SPcDoq6KKEiNn/4mhUsycvUtpqQC
	 6RnZkGsfmCRiEfCj/KTXIdCR3X+WRzZdPlrCob8FwIZo2yOtL4M7nMp5mby75lvyEN
	 aaRZ9BMyRo4ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C215E60615;
	Sun, 27 Dec 2026 20:45:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FB5F2A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:45:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2CC8080874
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:45:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z-AWiLmwds6U for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:45:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 460D680870
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 460D680870
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:45:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 499E14E41AEA;
 Sun, 27 Dec 2026 20:45:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 16AEC604C9;
 Sun, 27 Dec 2026 20:45:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 15DDD1155006C; Sun, 27 Dec 2026 21:45:03 +0100 (CET)
Date: Sun, 27 Dec 2026 21:45:03 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Saeed Kazemi <kazemi.ms@gmail.com>
Message-ID: <azF4pFYcAmwNS7RJ@windsurf>
References: <20261209185429.22325-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209185429.22325-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/parsec-tool: fix build with recent
 Rust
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

On Wed, Dec 09, 2026 at 07:54:28PM +0100, Giulio Benetti wrote:
> parsec-tool 0.7.0 locks picky-asn1-x509 0.12.0, which no longer builds
> with recent Rust versions, as the never type fallback changed:
> 
> error[E0277]: the trait bound `!: Deserialize<'de>` is not satisfied
>    --> VENDOR/picky-asn1-x509/src/macros.rs:14:14
> 
> picky-asn1-x509 0.12.1 fixes this, but parsec-tool has had no release
> since 0.7.0, and Cargo.lock cannot be updated with a patch, as the
> crates are vendored at download time, before patches are applied.
> 
> Backport the picky-asn1-x509 fix to the vendored crate instead, and
> update its .cargo-checksum.json accordingly, so that cargo still
> accepts it.
> 
> Fixes:
> https://autobuild.buildroot.org/results/658/658c57b2fe14c4e49894d79f75c493aeb5bd321c
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

"recent Rust" is too fuzzy. Does this need to be backported to LTS or
not? A Fixes: tag pointing to the commit updating Rust to a version
that breaks the build would be relevant.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
