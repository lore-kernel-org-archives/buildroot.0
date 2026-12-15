Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06980606A322
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 09:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ADqVtCB9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFEC780D5B;
	Tue, 15 Dec 2026 09:39:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 36ARDtoY8QlZ; Tue, 15 Dec 2026 09:39:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7CD980D48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327552;
	b=fIeU9MFhBEXRiiyqW7or3FGfHg52zH9ZtYDidUSut/VDvzKPhiWW4ZJGXFHfL7d6UFf/
	 /dKsSriW68kciTiLr1cZQRaj1HAgDaO8Z79EzMA/M3ZKD10h5RDuuuojLSUJxpMvoyJCx
	 42XIMSqI1ds84sLvkl2xNQGQ3caEFgaADqPLJ4EIWKYSwFdqf9XHgv6aBcZoQbRcY3foE
	 VhSxyfb2xtD8meaXkj9NNgTH3az5SAY7oVZryJRo2OSZaP+HL71z/Tti//O3uxx31ZGon
	 DdwS7UspxHnDCQ82a27d50f9M0B7gFtF0TMVuQbtcIOGPSzSuRFQKC4rZkPtV4/m6NA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:Date:To:
	 Cc:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=MEKhVMYNCgA2+SGeGlInAMZ97poBGDkKbtlzSMsIgd4=;
	b=PAYzVAB3D0pi+Tj5OxDiZNF2t4PhoeXuD2PFT1W7bKS7B2zRxeXEVKyL9StsIQJUwslw
	 CxpIhtclBGkjWb9e92doXKnd52orYEa7PCaPHeKFuhImf+SbwHV7nQiBvnF3/fXvO74pB
	 USvJNhJoaOBSzbt+Rkj/h8i9D2reofs2s8y4X/VbzjvVEJJdVBBpPer3jAiJ92S6Jdt9U
	 Hr/G3TY/s+3A12UM3iQNP/mwT3Ib8HhJT8d6pwFTO7UwUXKUGGCP8oRq3xJ08kwHH9u9U
	 9yE6XKtJRvw6xzyY3RBIY9FJupei3RAnugyjLOBOOvs/LHnJYRaquTYK5pj+MGNcAGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797327552;
	bh=MEKhVMYNCgA2+SGeGlInAMZ97poBGDkKbtlzSMsIgd4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ADqVtCB9XL/cQ6WFWo1LfZXUN5QknhXDws02OuSkVJrmfJOOZ1lxtUL7/QkJZHfZU
	 q6p6MOfExrjIQoRKAca6rhwy6chB8X5xUVQJZWqeH8J29l+cggSaL2zrpNr7c29bgA
	 RT8142EjSyyuClgSBsbCUsbldVj1GKm0KAFM+diWp1HkoWhQp6ljq1iDRAxqoZqGz8
	 Wa8c7bPs5sUfOuzXHFxQ/8KdpxGrQpciAqZSnWszPv2YBVvMpslAZDdvTGCndz+i3B
	 sUMCR/cPEHvgA3NHnIpcwQGJEih1pJWqwX79RntPzwqjOqzL/C7LJfHaulKmoZTaOz
	 VzAu5kwJX45Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7CD980D48;
	Tue, 15 Dec 2026 09:39:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 607021A6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:39:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 465F040652
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaRmisA6boOx for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 09:39:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 53A4840441
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 53A4840441
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:39:08 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797327546; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:OQ3lyn9NPD4Vpo4x6vVnHyKV7Aie
 zRsQ/h/FaR/3dtyq/UVZ2ehquDMHivIdJeqBh12gZfUae/f6oCEa21RNSxgQgDxCY0AuEDQh7+y
 Ia1AcIrqmmvxcMRSHeUT71Un0aEcPE0SQDr2CfCmtYa+81/SuKtpPD200LfUJNMoEDUzNhAq02O
 eJ9BUQJAiTC+zbMdf5J97twYcoI6jCzMBDkd9oVhgSosrWHYh5h8xOZlL9dro1vwZmQ2YyiWx4B
 Kus4kcrFQQQ7mFb8msWms+fTVv5pSwem6cPptRRglNbB6eClXserJLcLnhcBr5wuhQracdOFBSz
 zPJrrY9hf3wu+w==;
Message-Instance: m=1; h=sha256: 7KI1SKdJHUBfhQERs1bckv7OYjBEZew2Zo/Awy1/4TY=:
 V0whAIqyxHSshYxXa1bx9o2G7tpUXzan0OZvoCbk0dc=, sha512:
 kvjwNAySBIrHRzS1TFC/d2kUFj0vJ3ldtTZs/T8hFhX77GRPui8rUK+V7Tm/gkgeLZhRU01B4lLFBJOjmzYO+g==:
 oYuBzni0po81W8lATXmsnwH/yYd9D3hjfralFwvK0H4PHHOla4YQ7ouBvVz7ITv9cmXSrg/MQprUO0XftL8Tuw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MnakX-1y4nmx1A6H-00jaNm; Tue, 15
 Dec 2026 10:39:06 +0100
Date: Tue, 15 Dec 2026 10:39:04 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Giulio Benetti
 <giulio.benetti@benettiengineering.com>
Message-ID: <20261215103904.737ac0e0@pc-1>
In-Reply-To: <dcd7173e-4749-4424-bced-21e28d6d5945@bubu1.eu>
References: <20261211120222.207691-1-ps.report@gmx.net>
 <dcd7173e-4749-4424-bced-21e28d6d5945@bubu1.eu>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.53; x86_64-suse-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:9BRgsYX2c/t2UKNAOkRemYyOMFpAsEUlsGvHZmXg2TehmZQAbGH
 3pVMYSDkIjXnP0fuUlqfoRy/WPb64QoJE0mSIi0SGRcIKnrN1/4ZmUAzsatnWB78BRonGKk
 J5HXKBn1QEjUmAtxotwdg6mv0on7bVzBjxNR0Td8pVOuY7O0YrmDPkT2nbvI2UZTjv0jTHd
 CIYB9eHR9B3aqL7exJQsg==
UI-OutboundReport: notjunk:1;M01:P0:TOraFeLd5l0=;FCvdJpwcARIrNFiP5X0Wy5oTZWt
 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
Subject: Re: [Buildroot] [PATCH v5] package/libressl: bump version to 4.4.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Marcus,

On Sat, 12 Dec 2026 02:38:35 +0100, Marcus Hoffmann <buildroot@bubu1.eu> wrote:

> Hi Peter,
> 
> On 12/11/26 13:02, Peter Seiderer via buildroot wrote:
> > - bump version to 4.4.1 (for details see [1] and [2])
> > 
> > - enable 'ENABLE_ASM=OFF' for aarch64, fixes (for some combinations of
> >    gcc/binutils/target-cpu):  
> 
>  From what I could understand this breaks on binutils <=2.30, so for 
> toolchains older than about 9 years at this point.
> 
> I don't think it's a good idea to unconditionally disable the aarch64 
> libressl asm code because of ancient toolchains.
> 
> We have no good way of depending on a specific binutils version though, 
> so that's annoying. We disable asm only on gcc <7. That would exclude 
> the old test-pkg toolchain and roughly approximate the binutils version 
> this starts working with. Then add a comment explaining this hack.

Thanks for review and suggestion, would like to change it in a follow-up patch:

- do not spoil/invalidate the current Tested-by
- according to [1]:
  "  - Enabled SHA assembly on ELF AArch64 with CMake."
  so no `regression` against the old version, but a `new` feature...

Regards,
Peter

> 
> Alternatively convince upstream that they should include a capability 
> test of the assembler before trying to use it. Not sure if they care 
> about old toolchains enough to do that.
> 
> I don't have a better idea.
> 
> >    bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:105: Error: unknown architectural extension `sha2'
> >    bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:156: Error: selected processor does not support `sha1c q18,s19,v28.4s'
> > 
> > - add stack protector 'ENABLE_HARDENING=OFF' flag, fixes
> >    "undefined reference to `__stack_chk_fail_local'"
> > 
> > [1] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.0-relnotes.txt
> > [2] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.1-relnotes.txt
> > 
> > Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> > Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> > ---  
> Best,
> Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
