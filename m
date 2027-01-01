Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34DF606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 14:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=esUtwmKo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9570A409F1;
	Fri,  1 Jan 2027 14:40:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q1gDJh_hKc0I; Fri,  1 Jan 2027 14:40:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C3E440781
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798814444;
	b=Gb9i/jciXC8BsmhjvYu0ONRZt83QMEkHQIyoD6vqddzcrxsiXYqcuWHTASToBv/ynPcQ
	 4kWaTB6CcI3fAJYetm4MrD3+a/PYaefh7tKLq1S3y/nq1oB816DawIvHX+5oTXhxiHN8Z
	 kOrPCP8dB/Zl0/x4i7Lxv3M5iNEOxRqmYl+SO8Tic4d3XbZLWFEi363SZtgeWthxx+Jbv
	 heWolw/y8xNzK60nsDM/CulqPcWqRVi3YGvRu8OoamciFiBsDBexY4EpD5POXnJTqIpSF
	 TwEtGcmbMlf0NrUvKct1O9YcVCy2r3YKhB6EvY4maMnkD1XCf8w/1zklvtUSAsSg0pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798814444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=wE7v/vPtYepVIpnJ0ftYI8BT6RTOO/kaUfs7dqvpJHM=;
	b=T3s4wMHIHTJPybm1j3/m/nV+sUC5NwWlgocYhmVdGSfQy0piwf+Ke6sLkDBjJEx4r1iW
	 GX/01k2DL+jC1hLyqwBAslPhaWh2t0q53B/7v3l4GTWnHDcViFK9tO4cwFBToozsKATuC
	 /lUaaxJwkPB1bgfhJGotjqLvzxgonwzFp1vozCxTXGxE8+utpZuTbtG5+DtB7KJavXA+v
	 9Y7Q52TF0/hTcG/CDCVU1xd+tLS+m8RIHmCCAhQPK/GcfDyV7kzqr+ie2K4nVeAImS7N1
	 39NyBNX0bdSaYI7afC7i7Cqc7swQkJoi+9marI5N0WWvhNd0rsUPV7GgDAvUqXvOtaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798814444;
	bh=wE7v/vPtYepVIpnJ0ftYI8BT6RTOO/kaUfs7dqvpJHM=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=esUtwmKofak9sdSlzdrk0AGIXvdjvETXrjCnpNAhLU6Nnv4++TWmqZskVMiSTZaBi
	 gDFDEja3H4dcq4MpX+YfzQ1VMe8GXijiyb0QIAOj2mSOXw6AmAVoNB1kHpmPfN99mW
	 CXwr+/rQnqs92kbbVYy7LuznqWn0N28PVXHgwzxDVn2MT30r8WjDHuzWHjxaVVABkF
	 FxXs1py2x3ll1N0tUIC0SrfGIfebX5ICOmTkzpXaXiihVJ0Zc3EYHSUixvvJcmfe7w
	 etfKQhOm2xHLJCI++Koo59PDJP2mrW6B+ywc0p91Vhk6wsI4Y1DAULFgLfNEqce3h3
	 U3/sEguUldRlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C3E440781;
	Fri,  1 Jan 2027 14:40:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 062DB106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:40:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC52E402CB
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:40:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ogJM2heLWDUl for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 14:40:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A0BBF400C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A0BBF400C7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:40:40 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 35FB019F593;
 Fri,  1 Jan 2027 15:40:35 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 15:40:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 15:40:35 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Giulio Benetti
 <giulio.benetti@benettiengineering.com>, Romain Naour
 <romain.naour@gmail.com>
In-Reply-To: <20270101111811.973991-1-thomas.petazzoni@bootlin.com>
References: <20270101111811.973991-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <36134aade42e3b7fae0d2bd29b06d7ba@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/gcc: disable libstdc++ backtrace on
 FDPIC with GCC 14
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/01/2027 12:18, Thomas Petazzoni via buildroot wrote:
> libbacktrace in GCC 14 does not support FDPIC: its elf.c assumes that
> dl_phdr_info::dlpi_addr is an integer, while on ARM FDPIC it is a
> struct elf32_fdpic_loadaddr. When C++ support is enabled on an ARM 
> FDPIC
> target, building libstdc++'s bundled libbacktrace fails with:
> 
>   elf.c:7387:62: error: incompatible type for argument 6 of 'elf_add'
>     ...
>     expected 'uintptr_t' {aka 'unsigned int'} but argument is of type
>     'struct elf32_fdpic_loadaddr'
> 
> This has been fixed upstream in GCC 15 by commit c6803cdaba7
> ("libbacktrace: support FDPIC"), but GCC 14 does not have this support.
> Pass --disable-libstdcxx-backtrace to gcc-final when building for FDPIC
> with GCC 14, which disables <stacktrace> support in libstdc++ and 
> avoids
> building the incompatible libbacktrace code.
> 
> GCC 15 and 16 already contain the upstream fix, so they keep 
> libbacktrace
> enabled.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/c2b23243eba612f04b1d5226ae1f3ea6147ac144/
> Assisted-by: DeepSeek Flash Latest
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
