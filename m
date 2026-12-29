Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EDB606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kbfM5+tu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5506080986;
	Tue, 29 Dec 2026 09:10:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TYa0B6Qzl_b; Tue, 29 Dec 2026 09:10:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 279DF808BB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535402;
	b=JTZtrP+zzF7MPfDngkqIEK3O4BZeXI2eHTxQ9GlR6ecTRh+1Chv0v2cL3t+8+NOwHCLF
	 ujGaBUQQzSaKGe5okRFca+I/tPXZxhIb3njT/xysDlorPdxEiBi4mKnBr9ImkXSG3NnXt
	 Tg+hYmfNJzG7qLY3m7bU2PhFkOto9f/riZeNwrNy+o0N3PaTbchnqr0AE0nJodH5JYvZS
	 s9E88rvqWOkltMolWatZ1mh7glNWyxwiDPAjKKAw70l33Y3g6oXE7GYbxQO9PbTSJ9FMY
	 GYsX8peU86jhI8b7YkmK6KLyuIROCP7vLn9UhzPPRtNgdlsr/a6KnMs1bM4PByATV8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=S8NjksK2gRiukq/0GRecyHw/obaKK97rpkkwUFGkFUk=;
	b=ECmanzBr0yhzLr9x8bAPNsUqLcSj0gt708OoyCFic+FlvRA0fYTkHzVYpoMgu2cuNTd5
	 SuWxPG6IKZGLL+XepCgk0nqLnJOhzLHitESKuEvFG2fwZegwxt5iUpfu9agwkS7WtSxhQ
	 R0ZfKX8doL2uCM/6XJ0qsrKTG8ZuQyB3BfqMRTdl666ewXAmBpbFJyr051Sd/MfS6jF6K
	 MGt2lZjVF5mo47yToXZiAoNu+VuQXV32vLccUF7C3MozNFzJ9f0U7dxbIgckdOYiA1qnk
	 cfrtHhCGqzh+u2I/N7rWzkUezNW/jQEhWghpZ6PwYkRNVg7S4njMwLVKWCs87iEKAIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535402;
	bh=S8NjksK2gRiukq/0GRecyHw/obaKK97rpkkwUFGkFUk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kbfM5+tuqpfw6hN31UCmvJuKtSyKCcANt0UF9bB61ck68riw5ZLl86TlqdmBiIUh4
	 Xm52y4skxZ2qc6ItI2ZNBdVXD5VU7dRByJjD3H2XYiN2UrekgF1Zvc3uHqfPZKZxTg
	 JBigGuf3TCmKV1UwLW+Z+vjCmg1iz9b3RK5AtzNwNRRfrD63lLcRS6myyYWFhIzXJ5
	 A+zgCTpk2HUFQqL+aLMY88rMFk8gUs3axsgi+KrLslsoVmICQeMlAGU6qxn+p/vE/4
	 5vQmkzeQkyvVRDBOKoJP+o3v7aOmZYOeWQdSxzweHyHi9+hcL5fqZjA6rWDowFRRR6
	 EWx06NnDxp7Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 279DF808BB;
	Tue, 29 Dec 2026 09:10:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BDB533D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:09:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF3B84008C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:09:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ba_D4XyTCpsb for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:09:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DF5ED40087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DF5ED40087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:09:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 466BDC12D6C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:09:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AF9DD60772;
 Tue, 29 Dec 2026 09:09:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E4F7511550051; Tue, 29 Dec 2026 10:09:52 +0100 (CET)
Date: Tue, 29 Dec 2026 10:09:51 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azN4XZvbSd-5hatl@windsurf>
References: <azIk6keXZdzzmYHx@windsurf>
 <20261229022405.1449238-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229022405.1449238-1-jerrysteve1101@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/alsa-ucm-conf: new package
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

On Tue, Dec 29, 2026 at 10:24:05AM +0800, Jun Yan wrote:

> Looking at other distributions, none of them split alsa-ucm-conf
> per platform: Debian, Arch, Fedora (alsa-ucm), openSUSE, Alpine and
> Gentoo all ship a single package with the full ucm/ucm2 tree.

Right but all the distros you listed are more or less "desktop"
oriented distros, for which their installation size is often multiple
hundreds of MBs to several GBs. Buildroot being targeted at embedded,
we have a slightly stronger interest in keeping the footprint low :)

> So I think installing all files and letting users remove unused ones
> in a post-build script is reasonable. If needed, we could add
> per-platform Kconfig options later, but the ucm2 layout changes often
> with new hardware, so that would be high maintenance.

One Kconfig option per platform was clearly not my idea. It was more
about a single option in which one could specify the space-separated
list of platforms for which the support should be installed. But from
a quick look at the UCM directory layout, it is not super obvious
which files have to be installed for each platform.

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
