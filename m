Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D33606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F0qc3t25
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBF9440560;
	Sat, 26 Dec 2026 21:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5VYjGF3lolc1; Sat, 26 Dec 2026 21:40:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D052B405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321235;
	b=iSp575RE6I22CVG+F9zD39qwBQbYLOhslKMdPgp86DIpgM/0noBGRyfExps1ov63zITQ
	 0EI8oVv6ZNitD7AfL0xf6hpRDaf1gsHope85B4PJ87fCT2QyHZFOAgaSSyJ947vVfKKNi
	 SB5Dbwl7IelE120QMuY7l2VvqQkG1iItXzOIDVYBcy4T1auzFcHRC9zZhBVQN+UIt94G9
	 KaHq24SJRna4zHJomqQFxePFjYq0OSJIpHX5lCHK4Zu0w81do+isNoQVoVppnYH7GecW5
	 H4o4UTepH8g9R5JxcCWE3NkIIt7qOk5qqj1xqz4JW2vlpFTUATWbKgy5gjT3ItIQOkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321235;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tBUOR27FeQLtW+M27dSqPU7GGE4HaCD9oRkYejlUxUQ=;
	b=KrlITWStIA37HoBFXT4NRDSHMsnJS5ZpzcAuGZ7XtZLssNqQCyZlpbFEGpa/XCfCz9el
	 gXTSdb8f8/F/wL/JJGLUZVBNX6al6QP+j2ei2Pks0pQWX4zssY8GtM5kbo8C+oYC8wr1N
	 XN3vRHcGFt19Oje7fdKoXgeiWl2cr6qG0Ymnd2fgcrIql7y608+f1s42j6+N6PWbVdJaZ
	 E6CQqE6JfKlSoivfilYO8W9oymfJOkquKbnojFt9levLCPyXzB0ABnJUEes1+0QR1QakA
	 947yHmOhhIQ+4XX4+j8n8Uy1TiSnJq+XGNCG22DLUN7g9W/+buh/MSKodSoVhcGXUEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321235;
	bh=tBUOR27FeQLtW+M27dSqPU7GGE4HaCD9oRkYejlUxUQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F0qc3t25qAvBYLjSTUlU+GMuNJQkEQYxHho+bNJr2ONn+NfcSHxAOpD6SHFMMwaml
	 CRPKmIAMCGhGm7FFReOqs8zUVp8kone4okc36UcaKnPfhAJsBTMJRhLy6DqhHLZnGW
	 QfDGyERmyt2TmMXsEosep5zivwQ3YJtwwUtR90XH5Odf7Bu4vlutsX5C0Qaxs40Df9
	 RfZxF7r5rxoYxZGAokl+dBjoK1aR4nw0rj0h/LeAV5tZQxFcj9srqwpt5uaeckR+lt
	 mKH7NjTkgC9nN+1w75lDp5SJvfxuP3YCIPCuSQYLS5s1wXBbSYn/h3JePcV1YocQwQ
	 uibBwzn7R6s4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D052B405F1;
	Sat, 26 Dec 2026 21:40:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FB7475
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:40:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4119A405F3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:40:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6E8POgyHyCSj for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2E307405F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2E307405F1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:40:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 883B5C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:40:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 89216608A6;
 Sat, 26 Dec 2026 21:40:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3F6E511550051; Sat, 26 Dec 2026 22:40:29 +0100 (CET)
Date: Sat, 26 Dec 2026 22:40:28 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Brock Williams <brock@cottonwoodcomputer.com>
Message-ID: <azA0SNMCvrd0n_UD@windsurf>
References: <20261029111100.563775-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261029111100.563775-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/pdmenu: remove package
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

On Thu, Oct 29, 2026 at 12:11:00PM +0100, Yegor Yefremov via buildroot wrote:
> pdmenu has not seen a release since 1.3.6 in 2020, and Debian dropped it
> after jessie.
> 
> Its tarball can no longer be downloaded: the upstream git server
> answers the snapshot URL with an error, which has made the package fail
> on the autobuilders since at least May 2026:
> 
>   HTTP ERROR response 503 Service Unavailable [https://git.joeyh.name/index.cgi/pdmenu.git/snapshot/pdmenu-1.3.6.tar.gz]
> 
> Rather than relying on the Buildroot backup mirror for an unmaintained
> package, remove it.
> 
> Fixes:
> https://autobuild.buildroot.org/results/c41b5f74067c44b4a48f7c6231c66ba25e377fa3
> 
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
