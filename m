Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421F7606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DeebgM06
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0FFDB80F66;
	Sun,  6 Dec 2026 21:03:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3oHXA581faes; Sun,  6 Dec 2026 21:03:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D6F980F45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796591030;
	b=sGNEQ2aPWUO5sU76Qjjw0F32UUO7rfuQVutglNGe6Hz7gtIV5VpSvPl7YQ4c6PLowIVz
	 Y83wup/9fJ/bjUgKp8mqOpZfN9yT5lH+785irhNeopAinXcNzitVwx00wQU4AchG1e4yw
	 vUIXKPvKKiCXsXudXevGKtu/hDYLAuUnoZmQwf6HFZjh+aO3XKzglyQIbrX275zz0QlgM
	 8xdj48NiLcSe23I9jdC1pF3JSlC94Y3BHZGm2yikHyvOacJSitEm3/rqsARpl+CiwIfwL
	 +tSLnXINV7h/vaRvLg9Bff6YmQXrc+l3CVHv20PgAQ31cUzrwy6rXgxSwYRC38k3ZhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796591030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:Date:To:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:X-Provags-ID:
	 UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=5Nj62Ii0WqlpwDlp1dtUuNu7HoaIBr3ivO5bBeUIRlA=;
	b=kwyjA8a6PvQN8NG4b5L6bk3no78uipWt5Vd2dHdmxju6QpqPjEqq3+WFthGNIr0xLxs3
	 DngI561w4H7FNvsK4nxGN4SWOC+5CPU7E7ZTdkFdWEhGeRkavFrle4kTsCPzdYXJZbdIY
	 X5W4MtZ5dmkK+OvBBnxLvISmLFkBhdUm2xiLKEPN4ACa8GFu1JSHyeXv0UgMxjlyjF6J3
	 45NGgdLOJYu/TXwtdLkAm4exK7f5AVlqzxE1JCwRe/wppfTaPosNUHqyOE1WHU0VWvv1o
	 kCpcXLWpQ8F6CbbvA+triR0weehC1WQ+rmTr5MwL/W8FdAiol1/dQueaEhcv7HYs/3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796591030;
	bh=5Nj62Ii0WqlpwDlp1dtUuNu7HoaIBr3ivO5bBeUIRlA=;
	h=Date:To:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=DeebgM06Z9jhZ4H2h3HtmqpaoR27remUydQoDc0whUyBkXwCanRUWo1PdhFieuPWI
	 R0POy1aH3z2o5f6NwAHMxb0NOqU0Fsv1nz79A8TFy6rElQJayJV7URWnqyTk/H92ds
	 FxS2GeaB5l1vNZqVxbOYOidIQo7/2oW1uakEp+x0+7494GRX6bq5o/R0MHIJDizIcE
	 ghvtY7kaLy1PAfm3Pws8dIkH/LBQ92dAVdyO8vMhuWRcMh1w7qellFj5jseH7tYlhq
	 1EHeNad5ugI1zfDnkykUAm4plU8TlFSUi1tYtGfwzth1nf4eV+9sm2d9ezLa9jX3rE
	 sIHEoUdt2gIdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D6F980F45;
	Sun,  6 Dec 2026 21:03:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E10D325
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:03:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5FE9880F45
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:03:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ikyzgVUJuVeg for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:03:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2FF380F0E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A2FF380F0E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:03:44 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796591022; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:Uc+hDe6aWAFzuZ0vMEgy8GAXPGMH
 h3hkMP/fuGSGWMc/lAstq92G/FU5fan8ieVMlctxz0MZIG/1nkc9jyQogHRQZ9DyPNc3Xsb2L0w
 51y0TH2yfheUhyNPYwgTPR4zjEbL2VQOQWdGc6tvgEAYhCxhRUrWXAeRRivnEvZ7g1r823K0JOL
 izDiPe0f6CoQxeyZZoV/Vi9WzX0nJF3inj5k97fcATEjcH2fZsYwxndC7iW8fETvITeMovUj+9F
 /zc5JYnGSPP4VdK0ToCrKw+18pBg88YelpOBUD/65QSh/1kuTKbp5+R3UBCVcb68CBDFX+Pq7/w
 S3nX/2tU8eOlZg==;
Message-Instance: m=1; h=sha256: N/tZNrU/2LNU8zbTz9Z7vB9s+3z6fdenunrLBZaLy/Y=:
 7VmLVsZQYS64ijhSdCV5QLYmLbUKm/XuYzgKHFHrVlc=, sha512:
 GJuX7xjzwvYzP0ruuJxyEyJXjuDLcofGi3MDDdu3wwDRAIeHPI2uGt7LtD8Tjage0u7Qj0s7TxQwfPrfkb/kyg==:
 xBHmyMcGMIDISoxJIsgvrVZ/dAPLgiN6fSORoQzbbTOpuz4X8ytYPKWvU8sckkqCynGB2wBdO0q1HJ19SSyUJQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MVN6t-1xzqcT10MR-00Z5xE for
 <buildroot@buildroot.org>; Sun, 06 Dec 2026 22:03:42 +0100
Date: Sun, 6 Dec 2026 22:03:41 +0100
To: buildroot@buildroot.org
Message-ID: <20261206220341.7023b181@pc-1>
In-Reply-To: <20261206185228.366739-1-ps.report@gmx.net>
References: <20261206185228.366739-1-ps.report@gmx.net>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.53; x86_64-suse-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:0uzC2Pab96we1Si6bTlBGBbmk9RhB4tThCyUiRLh5bgQ7ElCFEG
 UfkzYdpJ73nYWfvJUG4eK+TFH9DRlKeqe301JE+TbG3+3klf4x3s4RgPANCoMlOTXtlTCDo
 ZM1P1jnD/5Kvf8urcA2wo96hQqx86LJody0FPcwajkjJp+2F8pRsmB5p2WbzzMjbJH9w+Yu
 LlugZxjctULtWULR8LTKw==
UI-OutboundReport: notjunk:1;M01:P0:+eIE7TLQujQ=;5wfvqi6Q89hZB+V8UmYR34rBXf7
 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
 HtknhKUH9dLAW+5y+bIxgYmT
Subject: Re: [Buildroot] [PATCH v4] package/nghttp2: bump version to 1.71.1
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Re: [PATCH v4] package/nghttp2: bump version to 1.71.1

Typo in the subject line: s/v4/v1/

Regards,
Peter

On Sun,  6 Dec 2026 19:52:28 +0100, Peter Seiderer <ps.report@gmx.net> wrote:

> - bump version to 1.71.1 (for details see [1])
> 
> [1] https://github.com/nghttp2/nghttp2/releases/tag/v1.71.0
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> ---
>  package/nghttp2/nghttp2.hash | 2 +-
>  package/nghttp2/nghttp2.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/nghttp2/nghttp2.hash b/package/nghttp2/nghttp2.hash
> index f77eb6a67a..76c19fc68e 100644
> --- a/package/nghttp2/nghttp2.hash
> +++ b/package/nghttp2/nghttp2.hash
> @@ -1,3 +1,3 @@
>  # Locally calculated
> -sha256  e05cb1388eaca3830aded4ccf20044b6e1ac1a61411dcca11b0437c4285c8bc2  nghttp2-1.70.0.tar.xz
> +sha256  c0f55121d88650e4b9227aec28cebaf664d2417ca60fe70be0f8d38829f52116  nghttp2-1.71.0.tar.xz
>  sha256  6b94f3abc1aabd0c72a7c7d92a77f79dda7c8a0cb3df839a97890b4116a2de2a  COPYING
> diff --git a/package/nghttp2/nghttp2.mk b/package/nghttp2/nghttp2.mk
> index 7d02877561..a9e0b35afe 100644
> --- a/package/nghttp2/nghttp2.mk
> +++ b/package/nghttp2/nghttp2.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -NGHTTP2_VERSION = 1.70.0
> +NGHTTP2_VERSION = 1.71.0
>  NGHTTP2_SOURCE =  nghttp2-$(NGHTTP2_VERSION).tar.xz
>  NGHTTP2_SITE = https://github.com/nghttp2/nghttp2/releases/download/v$(NGHTTP2_VERSION)
>  NGHTTP2_LICENSE = MIT

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
