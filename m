Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A95606A327
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PtHutmH6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A543810C0;
	Fri, 11 Dec 2026 12:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OM-Z2ELPgFjz; Fri, 11 Dec 2026 12:00:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 13B5381045
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990427;
	b=qZyPpTyG/7v73JGfj8RX8uMniAdSA4S0i/Jfk3wR4LOSrbjPRyUPWsj0tHoD178Gu4JD
	 vasDCSB7exNGYozw9FUsvPVFlNRhcnYr98z72+/jqDgWg1O/+rFZCG7d9ASeVolT9GajO
	 tUGOilJDxcgjWr/PBYtituuZY19vLQ6ChbFcrsXaM3kCBDC/mIdSGKwviYRhStM5+0ib5
	 HN8+fIToko5NiL+X4GCoTxZZFIkeLKxFuIxJ/Y0kExK76TWfn7vIa7AQBSBhnmbrDBEL3
	 Gd9NtEEemwoBYo8JRYnLvnC0nU/KWECmOtTAS+9q+ebnSOMbx1xYvvJ4vrI1dDzRlGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:Date:To:
	 Cc:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=LnC0j3nAr06Fe9I3NE/O85eTdMACcIfjnLevXoJX6Lw=;
	b=UUeBPwhYcGZUwesRLKr1kBJ4uihxWRkCesAY5rRlLP3IIM72oLP7Ll2UXKkG0AgXYgPq
	 KcUm6REIdb6zkAlhunnwlP2Uu+bUn1y0kBHFKsHwcXFMfsatOThq1Tsub2tkhAeCWvDo7
	 jzO7d+BeKCwh9zPB3H74Y2Q1MsWddurZgrevzhq4IOIHKctKMm45w+DxXIq/mLFkuA2K3
	 2N2zGIYS4Ayne4rRCHNxRqS3lqmeTyRRRMxTmOgkJdtNwqsTgE0nejuHFy9DNwof0BKGF
	 e7MVgCn34SEhui8wdPOx8meL5K455Y0Hg4gE8WVQLn172dj6f/MiiU8HqRr3HmpSzOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796990427;
	bh=LnC0j3nAr06Fe9I3NE/O85eTdMACcIfjnLevXoJX6Lw=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PtHutmH6CCRJMikiqvsrjz+tSPhiC4LoaaRxw8dquK406jrhVLCYCJx9qvtXgpBfU
	 2TGWiHMH+waRezal5WjvDCRzZjQZnDlcjwTdWRQI9jZEJnOcIesy/XPT97WCwKeGCB
	 pJzEnGXMif2tOx6zQPI3ce6aPZHDHFUVSYo6MLxXX/1pxLjU1oc1e2sCQm8OOksbIc
	 uFquRa/rlyI8QPnxM5ExAAaTkA1h7yaUJuOQ1XaT1lQo/KYCysqo10gY4xf8Ne0j37
	 xalWEevrRzgIZo6JSNTuxz/Awlss8sVI47zC9NV7FF+dSj1jrVRgw6pw9ykpEFqK7Z
	 YM/Z6G2y1xOSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 13B5381045;
	Fri, 11 Dec 2026 12:00:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE114372
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:00:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BFDF940AEB
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id llNLJqgbMQKL for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4016440626
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4016440626
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:00:23 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796990421; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:skqQ5b4dQYt54Q64FEzRAVm3VqS9
 gpcgvzZs+oZaKtfAHXsaXcsO3Sd8yILw15xHRM0s20AGQsxEVMEWDaKZ0TDlp0CtX07EhJcDG71
 nOLyZMCDynWps21nnE8swC1zqqv6GF4ZSi4cq1qhBnA8is8vNr2DQazmnxRV0kxYHxJMvZEBNTs
 cz197qJnAH3bX+q6gFqldmQwkyk1Gnl2/t+egHy6Xf+Iki3yD2oxM+lE5OAZNhY/khXrhOOEF2z
 5C6duRhbZSJLy39lLatuJrpXmMGvLY+NIG5Dhlmut1J7nUwB2use0QB7nVoaQYKSW/b+nV3yisv
 7POg6GaFfM0DKQ==;
Message-Instance: m=1; h=sha256: qxifwDNQUmfDts6lVOMiI/uCZEMyEEMSKtQbglDEXAU=:
 FIbL3DMA0dYwezg16oy7a1OT/6JO6LSLzKst2EDSPUM=, sha512:
 uDF7ZO42TgBmzWYOH5jFaOoGmrI7iD5u5lbm2PeOgayICBkEJqEfF3hlxgCDOtcGgIP+3fdNWCBp7Yd5sFJYGQ==:
 ihurhWwc1mAup07hyWqp6QBzCWxCXtG3vMLiKkCB9JF3sgntFjDWq4DTs8ehlw7DgtfszANa8eIYdfEroNN+3Q==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MMXUN-1xtmzq1qpb-00JbaX; Fri, 11
 Dec 2026 13:00:21 +0100
Date: Fri, 11 Dec 2026 13:00:20 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <20261211130020.6b1af1b6@pc-1>
In-Reply-To: <20261211104633.1824282-1-giulio.benetti@benettiengineering.com>
References: <20261103085245.57062-1-ps.report@gmx.net>
 <20261211104633.1824282-1-giulio.benetti@benettiengineering.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.53; x86_64-suse-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:PSdut0CPIWA9LNNsQsf86sv5MOyxxAkZWfDnMyN3z+gsNFfD3oQ
 bOxD0wTFzCEdlQNqOpsPs5SuEpRB1sIzkNcpB5w+zZOoISTsadRElBKE9Az0neRDq3MVfc5
 ccH4KZmrQtGRkiptwxWDUgybfEpt+6uKkWiUMISnBBdb5rhyNISvp7eC8PwmK5A+eRX1PJE
 rDGDaGOqZx0QSvQAT/8JA==
UI-OutboundReport: notjunk:1;M01:P0:Kfe6JzvA8Po=;XGGkyBraIbyg7eNG007C5kFwv9j
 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
 /T3QXRcfXfaoGJ6XG8HfNadQTL/r+aFN/8DJA==
Subject: Re: [Buildroot] [PATCH v4] package/libressl: bump version to 4.4.0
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

Hello Giulio,

On Fri, 11 Dec 2026 11:46:33 +0100, Giulio Benetti <giulio.benetti@benettiengineering.com> wrote:

> Hi Peter,
> 
> On 03/11/26, Peter Seiderer wrote:
> > - bump version to 4.4.0 (for details see [1])  
> 
> In the meantime LibreSSL 4.4.1 has been released (2026-11-11), with a
> security fix on top of 4.4.0 [1]:
> 
>  * Security fix
>    - Fix an out of bounds read that may happen during renegotiation in
>      TLSv1.2.
>  * Reliability fix
>    - Fix TLS interoperability with peers sending more than 32 signature
>      algorithms.
> 
> Can you please respin it as a security bump to 4.4.1? Only the version

The security fix is only vs. 4.4.0 (not against latest 4.3.x), so no need
to flag it as security bump....

> and the hash need to change, the rest of your patch applies as is:
> 
> sha256  290cdf1b53c086255dc302f118b98602a444e9ae6d11e9bfdd8c9b1b60aa3a22  libressl-4.4.1.tar.gz
> 
> I've build-tested your v4 on current master, both as is (4.4.0) and
> bumped to 4.4.1, with utils/test-pkg in the Buildroot CI docker image
> (LibreSSL + its openssl binary). Both pass on all default toolchains,
> including bootlin-aarch64-glibc-old where you hit the aarch64 asm
> error:
> 
>   bootlin-armv5-uclibc       OK
>   bootlin-armv7-glibc        OK
>   bootlin-armv7m-uclibc      SKIPPED
>   bootlin-x86-64-musl        OK
>   br-arm-full-static         OK
>   bootlin-aarch64-glibc-old  OK
> 
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks for testing and suggesting the update, new patch iteration follows soon...

Regards,
Peter

> 
> [1] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.1-relnotes.txt
> 
> Best regards,
> Giulio

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
