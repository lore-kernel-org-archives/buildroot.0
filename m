Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797CD606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 17:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=quQxpTbe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UbKp7DNl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CDEF6067D;
	Wed, 30 Dec 2026 17:42:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5-4XnATvGh1M; Wed, 30 Dec 2026 17:42:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 607AC60680
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798652526;
	b=Tp7PQrgnic4dTUyDmYQSngKlDReBFMOBddEgfsts9KSxNywo6se0T4ZXofMxtNL0h2kb
	 oxuKyMFftdexRAnYnrKGRF+zrkRRo5kcNW9Rh7dFIi3eKKBZOxA9avZHZX9jRI8dYG331
	 PgYl56yF5INJzBCscSh6nChxHzQMDt0NsMySgIhZJcXIPT5cFqcvzGuJ4tqsutBou3tnv
	 GBbEqmXUBQITPUTJ3xD576vXk2IKPKO1pm3MJSlJufr5IWoRq2z8tHQ7myQM7VWa3qisI
	 dZ6Cf8Inb6/dbQjYYjQfMYu6lx75sGCdPSY/BS5LPb+17pLXaVQ6+7iaFxknldgVD6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798652526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=mMfvsU7rpymDltwHDrq6rQus2R4BxfogWQfa4QNiExU=;
	b=leyiiJAjOtSIAokeCwnkej/0J3fzc4BCgCOj2LEELDowv+ZQNq3rSjjF70BXRGS1BZsr
	 l/TYQNo8gEXugjoaRbxS0BQ3o4JXx/QpEqt8wNG1qUAk33tcrgSDEnoPW4obydccdtJ9G
	 BA/GpbL3wMtJ8Y/gAIhx7qufLPeXNhuCG+wg1XexX+dr4LPpBpQysWW3ASEDXSKk1Cedw
	 QbHKBjUb02Wuw4RvJ45KoV0fUl1lPs/I+7q2BxBNRgkByWHwAsnxXyB23BrHg4FZIIa3W
	 uywIItqtIHwS8OtQxsz2Oj8H1+LcF39nhUEKCPvQujgIDYgOPDSCviwQnsnxbog8YWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UbKp7DNl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798652526;
	bh=mMfvsU7rpymDltwHDrq6rQus2R4BxfogWQfa4QNiExU=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=quQxpTbealGtyYEV6vusgRlcRBi3bOmuvfajvKzxZ61z7jJ1bgbmOM6bSu/ZZpXCA
	 6kFGG7AsqdFgscvpVVYhsxvT0P2X9hRNkzMxBj4e00Ro++Bou/LkowL8EkRYEmCzI/
	 0ukIhnWA/8MyDkctsb6TU5++nMlU1od4sVAKrsr9O4vBCZf0n4KIFhUqh0bjbR6udl
	 yaPv3fz2MYagTDnWWSnWXB41GBsqwI2ocFquiJIZIWydWtgHsAbz8PATnFTE2jWxoy
	 Y85ls1b69tTK6b+hfBTe/4GEcidb10AahPTxvBs4/tjXVeirjZ/5Ur9NKopsyFG7wW
	 hb8ME4QXnwsqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 607AC60680;
	Wed, 30 Dec 2026 17:42:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E47433E
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:42:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 33DEC60680
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kr5viY5cxy7z for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 17:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 79D4E6067D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=UbKp7DNl
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 79D4E6067D
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:42:01 +0000 (UTC)
Received: from [192.168.1.4] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id ixgUxrGjNhnl0ixgVxJgOe; Wed, 30 Dec 2026 18:41:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798652519; bh=6f20xK/BdLd7sIXdBnO/3VSo7f7zHe+uJwhZA+4IHIo=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=UbKp7DNl9WO27oFPlyvYJzlb69feriAYezE3Kbr8Tl7dmFLY3dr4XWJ1sStltV7qV
 Z0aPhJl63d2fgTAHZLhBZihyOOofDFoHaOOrKvV3Ey+ciJhLAyvs5wKrvFC6q9NYG7
 7xvUqXacyWpHA5ybN5OUPjon76uGvQVWgus9kseCx6ehxqWGWKDfU47P1rjrn4Eqxo
 VdFpQ8MH+tB8to51xyo9JcqTT+acmBikoqfP15mhck6fveKQSZ4Najuzo/wrkXamvk
 SqAPGoNYF5jcqqlADo0h6FvMs5Xmv13L9JU0fIA7V6iTSEkH1r+N69st7SYoCm8rC8
 OXNXW2E0saNOQ==
Message-ID: <2e4ca35c-c06f-4f8c-9649-b956ae89f270@benettiengineering.com>
Date: Wed, 30 Dec 2026 18:41:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <f26cd2a27fdd371adaccfa22add73a3b947ce510.1797161636.git.giulio.benetti@benettiengineering.com>
 <ay6CTfMUnD1k531A@windsurf>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <ay6CTfMUnD1k531A@windsurf>
X-CMAE-Envelope: MS4xfNdZhJq4XlQwYphKbr31sqd/2+Mzt/DubDEzJlOiFLL7p4qaYiIWGEXbprT8Idplx0k9K2Y7kdp6FlIe6KabBGG/Hz1zsRkVRjF9vUyexT5zLLPPNvm8
 sdxl3BoFL27DkHeg/boQRW5eaYgVjCkNttI6YE/epXoYOU3GJaWVIJaxFqrhpnVoyKhLV6atFSZpNC0/s1uRPw4hakOAVmTZBVEi2XF3j4l8ZPt/Z0kvKiJz
 8XNWDucncR0FEvRc1yP5yg==
Subject: Re: [Buildroot] [PATCH 4/4] support/testing: add sunxi-tools
 runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 15:49, Thomas Petazzoni wrote:
> On Sun, Dec 13, 2026 at 03:10:47PM +0100, Giulio Benetti wrote:
>> Most of the tools need an Allwinner SoC, so test the ones working on
>> files: convert a .fex board definition to the binary format and back
>> with fex2bin and bin2fex, convert it through stdin and stdout with
>> sunxi-fexc, check that a syntax error is reported, and build a raw
>> NAND image with sunxi-nand-image-builder, checking that an ECC
>> strength not supported by the NAND controller is refused.
> 
> But then you're testing those tools on the target... while in fact all
> of those tools used to manipulate images are much more likely to be
> used on the host. So I find the test case to be a bit misguided here.
Yes, it would be a very particular case having them running on target,
but they can already be built for target, so I thought why not test
them?

Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
