Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AB7606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 17:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o0fiaM03
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C38FC40B8A;
	Wed, 23 Dec 2026 17:50:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eu2vv1DYAwtU; Wed, 23 Dec 2026 17:50:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B3DA40B74
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048256;
	b=q62K/r7HDY1dHQ7Yf2aNSAD68O8XUuyKKrpzQVGPJVvoh2aOBNOZ82bNb2X0oLQHRyvK
	 QXwRwqi1HdENSvugAQlbP37VMIGdq/HjDTi72uGUGbddBOZHvtmupak+SsNZYCsPbnUHR
	 Uy97nVCtK1/YYBw/l1ZvJ7wER2g51TcJVdbVodLW2t76M7x8NyPi2Zmac3wKQxq++qCML
	 U5BxiBgMqfmV/81ZNS/gRNSrOP/ntr8tT9kGkIF2i3YjtmuivODhobwKr6ipxkBdDG0hG
	 v4UKGmjdEk/jbce6E/OPxRm4YWCFhesZkUJe5nN3raUaFSA1HNYH7XQjA3nkXtuPRlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dD8NvMkaC2ykpP6841jRRtlPOo4gu6yqTcRg2EoVJk0=;
	b=qEMBoBaTJQj23o3IeE7JD2rU6rmo2DE71GmsWSNFjNaCtjp0ZUAPtUpD2z3letRB4BC8
	 YePkpkLi016R1ji4VopA2S3B+xVnGYtdbePm3+GL1/9X/qJpttvhcv0mlPPIea/RX31im
	 nyK2k2A2ekavuu4hGdag3TltokiNYQb9I9Om/1thgFeWMAnZNbukd/axmH96CDBvfDGCe
	 06QNMjvvdr/6Zr+7F47CZn3aWRGspY3fEPR//kzlrR3R0a6Oin/9sJFQQjOLVNceXLc4K
	 l0LARThxO3dzOLsLtnBtOyrJCJJywOG+vTt2w6Gk66CJ3w7Fs+7AtEXkvN5x64SntbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798048256;
	bh=dD8NvMkaC2ykpP6841jRRtlPOo4gu6yqTcRg2EoVJk0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=o0fiaM03NtHVdznXrV/iMoInaZTMXpUCw4XDbKdJzCIES1uWdG35Ttx3yltxZbykl
	 OjuWknU/kvQQefGqt7BQc87fzweL/ZjVQKINI1WIu9gooQd80AZJ+1af/oUTvZavkU
	 r6xHqE2A52jzlKHkZX3jW9cOVKIghoV2u4F9rJmh5GoNTsr1x1GayrnYq/t4B3GSqI
	 4jH6bWxNzFI+xQPp7Fb1e1/ZFkm985Tf6Nfn1/8hJ4WaQvfe66OmC5o3WUe7Urmv0a
	 5IiP9kWrCc01p+DpLlOyQOShPcqkWZYqAnFZoQCwFcTePTvwVcg/pT1xxySV6ZGGKY
	 5mf9AUqaXMCGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B3DA40B74;
	Wed, 23 Dec 2026 17:50:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 26B202A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:50:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0CD7B40B74
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:50:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Da8fl9UHeZGl for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 17:50:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 650FB40674
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 650FB40674
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:50:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D83511A1BCA;
 Wed, 23 Dec 2026 17:50:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A4B916088F;
 Wed, 23 Dec 2026 17:50:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 75D33103C1210; Wed, 23 Dec 2026 18:50:43 +0100 (CET)
Date: Wed, 23 Dec 2026 18:50:42 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Andrey Smirnov <andrew.smirnov@gmail.com>, 
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Message-ID: <aywJ7fRGlC1T6GWb@windsurf>
References: <20261119230736.2981576-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261119230736.2981576-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/zstd: fix libzstd.pc without threads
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

On Fri, Nov 20, 2026 at 12:07:36AM +0100, Yegor Yefremov via buildroot wrote:
> Without thread support, zstd is built with the lib-nomt targets, but
> installed with install-pc, which regenerates libzstd.pc with the
> multi-threaded defaults, adding -pthread to Libs.private. Linking
> statically against libzstd then fails, as there is no libpthread, e.g.
> for gd through tiff:
> 
>   ld: cannot find -lpthread: No such file or directory
> 
> Use install-pc-nomt (or install-pc-mt with threads), like for the
> build, so that libzstd.pc matches the library. With threads, -pthread
> now goes into Libs and Cflags, as upstream intends for the
> multi-threaded library.
> 
> This issue has been present since commit a5cb0ff4c90a ("package/zstd:
> bump to version 1.5.1"), as zstd 1.5.1 added -pthread to the
> Libs.private of libzstd.pc. It therefore affects 2022.02 and later,
> and all maintenance branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/713077327702dc2b8bb127fa8ad5c8e62f23a58a
> 
> Fixes: a5cb0ff4c90a9fcb068d41262946ef6a9aef9f7d ("package/zstd: bump to version 1.5.1")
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
