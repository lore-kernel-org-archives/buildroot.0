Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C97B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nMc8AtDK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LGHdY/g1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79B5140606;
	Sat, 26 Dec 2026 15:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jWOP6tiOiYne; Sat, 26 Dec 2026 15:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9EBB9405B0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299935;
	b=hn43fBOA/2AZ6fMT0Pe6ejrYI43QVT2Iqp2YUId97qK29uzJRXB2Sb9Y8xm04MhObE7J
	 rPXK0MmvI9c5d8ex/RThqdtCC3TqC9QFipiwuYigdj16yEeiC6TWKJX/A9QPLA30ke+DL
	 kXTBmvfzK00NSC9zFgfjScFWo9nnqIw5WtAHXH0TPBoZ+NohjHX3xMVtYjrbGY8uBSnyw
	 y1y4KOwbDHZeJJNzUcAfSj7M/fLy6ojDCX1YQx+RJIRMISOoeFQIWVCfNXElXGxPfS0Gv
	 uA5C2h8MEyXcnEZO42p0SAscTIsqer5pVrCepnP6maUrfv06d0sqvwl+FOh8jVkK/YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eZKvoy7MDf9tgasLKC/RBnaNxkdLZpZOu6knKWJqOFw=;
	b=tM4WAjMOK2W6ReGun3nD8AmzxkGI6c2MNfHEnqFc1z3MSNMBgPf64T74+CpsZ0EpDZy2
	 oq9wVUFEWyl3f896A0p/aet9HIFonf3DMAXeK/SUwgbl1+eu9ibr7GAGl5o5gGdcpNF0M
	 EJ6OnBoqSB51+1qetVp7iseEklL89NK3Ip0DaJoeZoNLWfxdmGurbVpe0cNF62RyBKBNh
	 cGhVvAAI2JquxxABB5wIA2+Dw0NNZONMBHrUZI4zSjovx8miYZc0+0vE3zdiKFPnbEt+Z
	 DKKNsoy157W263VtslJPCq8KIdC6S5hSQq7/iyI3tRiACZ8cOBo/7r4RMJOcvIA5Qqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299935;
	bh=eZKvoy7MDf9tgasLKC/RBnaNxkdLZpZOu6knKWJqOFw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nMc8AtDKpGWWiTj91THMqrjrmGtHjlGdnmJBLWTr9AzgQa2pB5jmOmCSNsHNrAlFz
	 iH57LR+2ufI6Sb5emT5UkwreSOsmVG7GBvC9dOOelOlp2BfI5gGj9mFtJcI3VwC4In
	 4zPxfIcGWYBEObqUBi1/Oh7GwoNzbPHi+P/FnfywSHkSUlvo9BSECKV1+9n9hvrYUE
	 8NcfKtSPM2emBzdeQSsyBbIZezZS4Zl7hPQKQHPatqeXGf59AcQcxrARZEhSoBFLuw
	 wBClHq6CgINsbuWwp5FPICpqTSjuo67N5G2c47X1vbVbHIc0m8sAHDUMlI6MSY+Elo
	 1R7BiLMy9nGbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9EBB9405B0;
	Sat, 26 Dec 2026 15:45:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 81E1122B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 72E7D80C6E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y97UYaE34xdi for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A4EBF80C7E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LGHdY/g1
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A4EBF80C7E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:31 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxax8CuMct6mhTxbxIZvN; Sat, 26 Dec 2026 16:45:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299931; bh=A64l2WWmpXovascu9RIvkqZJug5Mc8exEYe6DItQEBI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=LGHdY/g14p6pxflzpP84lh8QBjJxf4D0kk50LBAcWeO/uaGnLUMA9anxDNmU2z1Cb
 shkNrMYpUYYvFkXKElIl40WM9zP6N/zvnxhfc6GBLx2s0101HXN7nB0fJkGMygKdIg
 2mJZ1ccIZ+OCgHhGtOshvz2xGQAVNqDhKe70R8K/Y1mpLPKLXD+607K521NLYhluSD
 AqlgChIUEV31WJi7S6C1bor/2ABugp2Ljv1GL2QaPoltuaCS/AJxiBKSoj3lVoMici
 GFsuts+kZScBzkB2FdmolSbYSnBPafPjwsLbcKC46dvYKWW7kcMtL+2rzCrHenoeUf
 Du/O48yiy8Bdg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, noe.rubinstein@gmail.com
In-Reply-To: <20261116100519.2527325-1-yegorslists@googlemail.com>
References: <20261116100519.2527325-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:45:31 +0100
Message-ID: <179829993125.3125045.10764863105194463964@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHigr0TVq6DqTX90Rxj4MI5ZxSn/qAJt8KnifSv8sbcsKBsdQty6gUN/EHAu4OESXi5yg55BaPM6z7XDabVZ07lJXzWa3uN+i+9FKuXKltaawCrqYmPv
 MUiDF4tKzHtpbTVGYB2TDr0aALKaBWNkoE3rrjPKejgkiHEXEkA+QdQ6FAQ9vgCrtbrHKdAwMr1mJUpsypDshqPil4S2Gm0ZUZ+dWaG6reXgYjhk5fzwpHMK
 3nEwtsku8CUYnrGI+G9v0aHAw7t/1B4bLlc5dFA8LtfQztc8eGNEQIVCtqpVc4WZmPSHO6RFfZC9jmw6NAZFnw==
Subject: Re: [Buildroot] [PATCH] package/trousers: needs DES support in
 libopenssl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +	select BR2_PACKAGE_LIBOPENSSL_ENABLE_DES if BR2_PACKAGE_LIBOPENSSL

I needed to turn off MDC2 as well as DES to see the difference. With
MDC2 left on, it selects DES itself and masks the missing dependency.
With both off, selecting trousers now brings DES back. I'd mention that
in the reproducer.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
