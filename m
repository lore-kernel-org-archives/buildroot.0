Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9038E606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PU3sl0RE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BAF84034A;
	Tue, 29 Dec 2026 21:00:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7xuhPjLQ7SXL; Tue, 29 Dec 2026 21:00:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 78A49404F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578003;
	b=jMLIS6YWyQl2GQ4+lAu/8K0IgyrrVl9Jmiu2lKtimpgQAhsstZsbqIAulPVCF49ItcsX
	 x4ym4oW2SxcUpeIztByA2ZkMlb9NUi5SM6j415XOnsZATF7CdgWBtDQ+y4UP/dZ0rMYgo
	 As+pkK3GJM9eJuyvZMVLF94ze/rQXCxich0TtdSl7Nk82VGviuhBvvwkMBTBlDY7Pel4q
	 sDp9eVNw6QBpv5q7xlSMJwU1drK3VGKa8H9gSKnxt+Fp3CwYXW6S6om1CCW8xwmJ1yw0q
	 +C5LSE4m9LER5NQAa/rB7Qlz+/nP/klQUo2fPfmIgupWU5Z4TVobHYIrQiPAVnHH/Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oajoCQhNZdtpZFWWEh5nPE7gr8sdg/BSIONWxUCR8pA=;
	b=KhXoU043xKLloq86N2PfYueqXH0NxHa48mwJwH7d8DfhhZtWbvW778+pFNSwwal4rkpK
	 C4rNqcaSUJIJCwGKb3oVJfh4mNXz9lmrxhGfuNldAPk8FWMd8WpukWPCHxyON0PbgOzek
	 TndKa1qORLijgMR/o52g/QAw7/O7b93MxgIOmPYSG4qFjLBSR7/x6NLE9AtKUXk+yHheB
	 pEV9ip7qUEVps4CvYmCbqD16LKyb72qbBBQORTW5HCbNsal2gZi6AreKXb2GDv99w+Q/h
	 dS+aSjSP7Y8b9g+tQk2Z/qUpuFo4eV1MlMZkNPOZG0cihCPNXaYDwVJ/0RYHRpTRInA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578003;
	bh=oajoCQhNZdtpZFWWEh5nPE7gr8sdg/BSIONWxUCR8pA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PU3sl0RE6QnpiODUXFHmvy6Oeg/oB90XeNV+uEkzuPa0Y5MzTRAtpAos87k2mny0L
	 a7g7lQ4d74Xt/jbJjqyIUouUOp0BWBjHh5WJgeBiY4AqHbLXpvHdFuCQL50tDYx/0o
	 T7uPcg9vBd3s5aKkXnD42ErYmub5QZZxamBkH2BvpYNFjerwxU2v6MGQKzobYjVhWE
	 fKfJKvJ17lURjVh1B0xBohUE4UuqUYTv9X3ooEF4MEMwRPslu/ibb+xieYikF4jQHt
	 J22OJixXBmpotDUitGA+OSINLlyvGvl8gawRAs594JcuE7rB4e6kZySDehBrNF4L02
	 GLLBKE15huk4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78A49404F5;
	Tue, 29 Dec 2026 21:00:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA2FD3E9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:00:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D7BB440519
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:00:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZEeNdddDo0pd for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:00:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C028D4034A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C028D4034A
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:00:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A8AA04E41B30;
 Tue, 29 Dec 2026 20:59:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 71024604CB;
 Tue, 29 Dec 2026 20:59:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B5FF51155006C; Tue, 29 Dec 2026 21:59:52 +0100 (CET)
Date: Tue, 29 Dec 2026 21:59:51 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQefZZmUn6s1VaI@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-5-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-5-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 05/11] package/libsoup3: bump to version
 3.8.1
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

On Sat, Dec 05, 2026 at 03:03:03PM +0100, Thomas Devoogdt wrote:
> Move from the 3.7 development series to the newest stable 3.8 release.
> Drop the dlopen patch, which is included upstream.
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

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
