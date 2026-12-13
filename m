Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D893C606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 11:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N7phrGZr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A49880F6A;
	Sun, 13 Dec 2026 11:45:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kdoZ_zlm6zSi; Sun, 13 Dec 2026 11:45:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB9A180F2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797162343;
	b=IFE5VwIgl3F4BRa7nuVLaueG5JhDjgVwIfuKtgrANRseVbUK6ejElpYATBP1W7YD0PTp
	 J2JeXRPH34hKH0m/uMJ2RnrPZGGFeIGcLoXhgte8YO4dmmjp1hNzsg/gnebSJitbc/8Ji
	 l6gLzd8psVVEBDahPYEYY9Yc/pkXmHyacwy3c7pp56B3cjdV3p2lNexiVrjp0uKYDVm5i
	 hC/aCn+lwmp5MZMHcaD6eZp8pawskDyqzMxWhL05mPLQegMVxzxacnibG3PqINN1MSWnS
	 0Q6nTb2HREJ7wnuglpi8JCDSIjppPDqCbzhgVZMwtfGbaGRGCHrL553MLRq2Ad5IPCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797162343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=UctfwLAU1dCfZYYTTKfROW8pYlOWB3uHtgvHUMHjeMQ=;
	b=F7Crjk9k7/QVPSKWvGF0zZYnMS/z3kZqB+ByNTb4ziCivnjec0oQ+ekIWcT11iL03wAa
	 IXB2IqFaBCOpN5NKOMJO/f9G2aLRSB2ieLBgqxJD9YCe5tjnsHGxcqHaw2nf6ZSYqxWgT
	 gnoHFg99qcXBfjQxMpfK77JGwx8BHay3fzVZqB61Cfd2Ybc7UFOlLoTd3eZUmvM0E3Dyl
	 7GXHcJInDG+x7DjnY9mLUqew/TBtIpViZimuyDRdfn27ic3ItlZgvzXHL8AoHTrwS4HKz
	 GqmS/CLGnKIZwDHeHSJJ2WYSv1/u3sTCeAtMfBzeVdKUjWVy/kqXrmAMt+c5EYUxStA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797162343;
	bh=UctfwLAU1dCfZYYTTKfROW8pYlOWB3uHtgvHUMHjeMQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=N7phrGZrCkLdHOjFTyPfsCJm+PEEwpJiqOgvvymjl030q7eMFkVLntC1u5YDaK2za
	 tgXuFMj2H5kDAowaYAHWgSqzaVNlXdZF4JGMrN7pnpOGW6m/UEMy56pC3b/QtH16vJ
	 Szom0dLBkE9z7egjVo2vF7U03vQVjtyZ/Jy8W4bWqAdCOmtVfQrHcART3EuiA8BpM5
	 EM1xUt+KSzKmVPF1AbVDxJNZda+vQ3yrWmCbJRRrgk6Glgu898BpHt0vTcCevVgr36
	 Yj9ne9lp/JTg37riOLdsyMyJfAVvWDSE+OZH4txwgiJWZCKtdBMUBKfCKyB9fAX3Aj
	 zpVOwypHQaP7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB9A180F2B;
	Sun, 13 Dec 2026 11:45:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BDAE372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:45:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5DC6280D3F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:45:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D0_woEQK7I3R for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 11:45:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 18EE380F2B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 18EE380F2B
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:45:40 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 340EC13F861;
 Sun, 13 Dec 2026 12:45:37 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 12:45:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 12:45:37 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211095944.1369336-1-giulio.benetti@benettiengineering.com>
References: <20261211095944.1369336-1-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <3463ad90ef5f3d42d6343bdbdd466862@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libgcrypt: bump version to 1.12.5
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 10:59, Giulio Benetti wrote:
> Release notes:
> https://dev.gnupg.org/T8417 (1.12.4)
> https://dev.gnupg.org/T8451 (1.12.5)
> 
> Both releases contain bugfixes, including input validation fixes for
> RSA PSS/OAEP, ElGamal and ECC public keys, and a NULL pointer
> dereference fix in mpi_invm(). None of them is marked as a security
> fix upstream.
> 
> Remove patch 0002, included upstream since version 1.12.4.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
